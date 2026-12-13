import android.os.HwBinder;
import android.os.HwBlob;
import android.os.HwParcel;
import android.os.IHwBinder;
import android.os.RemoteException;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.InputStreamReader;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.regex.Pattern;

public class ImsDaemon {
    static final int SET_RESP = 1;
    static final int HANGUP = 6;
    static final int ACCEPT = 11;
    static final int REJECT = 12;
    static final int GET_CALLS = 32;
    static final int SZ = 144;
    static final int SLOTS = 2;
    static final String LOG = "/data/local/tmp/imsd.log";
    static final String APPLOG = "/data/user/0/me.ki5k.imsui/files/imsd.log";
    static final String APPSTATE = "/data/user/0/me.ki5k.imsui/files/state";
    static final String TELECOM = "/data/user/0/me.ki5k.imsui/files/telecom";
    static final String RADIO = "vendor.sprd.hardware.radio.ims@1.0::IImsRadio";
    static final String RESP = "vendor.sprd.hardware.radio.ims@1.0::IImsRadioResponse";
    static final String IND = "vendor.sprd.hardware.radio.ims@1.0::IImsRadioIndication";
    static final long[] STR = {16, 56, 96, 128};
    static final String[] CMDS = {"/data/local/tmp/imsd.cmd", "/data/user/0/me.ki5k.imsui/files/cmd"};
    static final Pattern NUM = Pattern.compile("^[+0-9*#]{3,}$");

    static final IHwBinder[] svc = new IHwBinder[SLOTS];
    static final Cb[] respCb = new Cb[SLOTS];
    static final Cb[] indCb = new Cb[SLOTS];
    static final int[] nCalls = new int[SLOTS];
    static final Object lock = new Object();
    static int state = 0;
    static int activeSlot = 0;
    static String callNumber = "";
    static int lastIndex = 1;
    static int serial = 5000;
    static volatile boolean regOk = false;
    static boolean slot2Ok = false;
    static boolean slot2Warned = false;
    static boolean testCall = false;
    static boolean external = false;

    static {
        for (int i = 0; i < SLOTS; i++) {
            respCb[i] = new Cb(RESP, i);
            indCb[i] = new Cb(IND, i);
        }
    }

    static String shAll(String cmd) {
        try {
            BufferedReader r = new BufferedReader(new InputStreamReader(new ProcessBuilder("/system/bin/sh", "-c", cmd).redirectErrorStream(true).start().getInputStream()));
            StringBuilder sb = new StringBuilder();
            while (true) {
                String line = r.readLine();
                if (line == null) return sb.toString();
                sb.append(line.trim()).append(' ');
            }
        } catch (Throwable t) {
            return "";
        }
    }

    static boolean androidBusy() {
        String s = shAll("dumpsys telephony.registry | grep mCallState=");
        log("telephony.registry: " + s);
        return s.matches(".*mCallState=[12].*");
    }

    static void pushState() {
        String s;
        if (!regOk) s = "down";
        else if (state == 0) s = "idle";
        else s = state == 1 ? "ring" : "active";
        try {
            File f = new File(APPSTATE);
            File p = f.getParentFile();
            if (p != null && p.isDirectory()) {
                FileWriter w = new FileWriter(f, false);
                w.write(s + "\n" + ((state == 0 || !regOk) ? "" : callNumber) + "\n");
                w.close();
                f.setReadable(true, false);
            }
        } catch (Throwable t) {
        }
    }

    static void startService() {
        new Thread() {
            @Override
            public void run() {
                log("start service -> " + sh("am start-foreground-service --user 0 -n me.ki5k.imsui/.VolteService"));
            }
        }.start();
    }

    static void audio(String what, boolean on) {
        try {
            Class<?> c = Class.forName("android.media.AudioSystem");
            Object r;
            if (what.equals("speaker")) {
                Method m = c.getMethod("setForceUse", Integer.TYPE, Integer.TYPE);
                r = m.invoke(null, 0, on ? 1 : 0);
            } else {
                r = c.getMethod("muteMicrophone", Boolean.TYPE).invoke(null, on);
            }
            log(what + "(" + on + ") -> " + r);
        } catch (Throwable t) {
            log(what + " failed: " + t);
        }
    }

    static void endTest() {
        synchronized (lock) {
            testCall = false;
            state = 0;
            callNumber = "";
        }
        pushState();
        broadcast("END", "");
    }

    static synchronized void log(String s) {
        String line = (System.currentTimeMillis() % 1000000) + " " + s;
        System.out.println(line);
        try {
            FileWriter w = new FileWriter(LOG, true);
            w.write(line + "\n");
            w.close();
        } catch (Throwable t) {
        }
        try {
            File p = new File(APPLOG).getParentFile();
            if (p != null && p.isDirectory()) {
                File f = new File(APPLOG);
                if (f.length() > 200000) f.delete();
                FileWriter w = new FileWriter(f, true);
                w.write(line + "\n");
                w.close();
                f.setReadable(true, false);
            }
        } catch (Throwable t) {
        }
    }

    static class Cb extends HwBinder {
        final String desc;
        final int slot;

        Cb(String desc, int slot) {
            this.desc = desc;
            this.slot = slot;
        }

        @Override
        public void onTransact(int code, HwParcel req, HwParcel reply, int flags) throws RemoteException {
            try {
                if (desc.equals(IND)) {
                    if (code == HANGUP) {
                        log("IND ImsCallStateChanged slot" + (slot + 1));
                        requestCalls(slot);
                    }
                } else if (code == 30) {
                    parseCalls(req, slot);
                }
            } catch (Throwable t) {
                log("cb error code=" + code + " " + t);
            }
            if ((flags & 1) == 0) {
                reply.writeStatus(0);
                reply.send();
            }
        }
    }

    static void parseCalls(HwParcel p, int slot) throws Exception {
        p.enforceInterface(RESP);
        HwBlob head = p.readBuffer(12L);
        HwBlob vec = p.readBuffer(16L);
        int n = vec.getInt32(8L);
        String number = "";
        int dir = -1;
        StringBuilder sb = new StringBuilder();
        if (n > 0) {
            HwBlob b = p.readEmbeddedBuffer(((long) n) * SZ, vec.handle(), 0L, false);
            for (int i = 0; i < n; i++) {
                long base = ((long) i) * SZ;
                for (long off : STR) {
                    int len = b.getInt32(base + off + 8);
                    String s = "";
                    if (len > 0 && len < 200) {
                        p.readEmbeddedBuffer(1 + ((long) len), b.handle(), base + off, false);
                        s = b.getString(base + off);
                    }
                    sb.append(" s@").append(Long.toHexString(off)).append('=').append(s);
                    if (number.isEmpty() && NUM.matcher(s).matches()) number = s;
                }
                if (i == 0) {
                    lastIndex = b.getInt32(0L);
                    dir = b.getInt32(4L);
                    sb.append(" ints:");
                    for (long o = 0; o < SZ; o += 4) {
                        boolean inStr = false;
                        for (long so : STR) {
                            if (o >= so && o < so + 16) inStr = true;
                        }
                        if (!inStr) sb.append(' ').append(Long.toHexString(o)).append('=').append(b.getInt32(o));
                    }
                }
            }
        }
        log("CALLS slot" + (slot + 1) + " n=" + n + " err=" + head.getInt32(8L) + " number=" + number + sb);
        onCalls(slot, n, number, dir);
    }

    static void onCalls(int slot, int n, String number, int dir) {
        synchronized (lock) {
            if (testCall) return;
            nCalls[slot] = n;
            int total = nCalls[0] + nCalls[1];
            if (total == 0) external = false;
            if (n > 0 && state == 0 && external) return;
            if (n > 0 && state == 0 && (dir == 0 || androidBusy())) {
                external = true;
                log("call placed by Android (outgoing, dir=" + dir + "), leaving it to the dialer");
                return;
            }
            if (n > 0 && state == 0) {
                activeSlot = slot;
                state = 1;
                callNumber = number;
                pushState();
                broadcast("RING", number);
            } else if (n > 0 && state == 1 && slot == activeSlot && !number.isEmpty() && !number.equals(callNumber)) {
                callNumber = number;
                pushState();
                broadcast("RING", number);
            } else if (total == 0 && state != 0) {
                state = 0;
                callNumber = "";
                phoneState(0);
                audio("speaker", false);
                audio("mute", false);
                pushState();
                broadcast("END", "");
            }
        }
    }

    static String sh(String cmd) {
        try {
            BufferedReader r = new BufferedReader(new InputStreamReader(new ProcessBuilder("/system/bin/sh", "-c", cmd).redirectErrorStream(true).start().getInputStream()));
            String last = "";
            while (true) {
                String line = r.readLine();
                if (line == null) return last;
                last = line;
            }
        } catch (Throwable t) {
            return "failed " + t;
        }
    }

    static void broadcast(final String action, final String number) {
        new Thread() {
            @Override
            public void run() {
                String n = number.replaceAll("[^+0-9*#]", "");
                log("broadcast " + action + " -> " + sh("am broadcast --receiver-foreground --include-stopped-packages --user 0 -n me.ki5k.imsui/.CallReceiver -a me.ki5k.imsui." + action + " --es number '" + n + "'"));
                if (action.equals("RING") && new File(TELECOM).exists()) {
                    log("telecom mode, the Phone app shows this call");
                    return;
                }
                if (action.equals("RING")) {
                    log("start screen -> " + sh("am start --user 0 -n me.ki5k.imsui/.InCallActivity --es number '" + (n.isEmpty() ? "Unknown number" : n) + "'"));
                }
            }
        }.start();
    }

    static void phoneState(int s) {
        try {
            Class<?> c = Class.forName("android.media.AudioSystem");
            Object r;
            try {
                r = c.getMethod("setPhoneState", Integer.TYPE, Integer.TYPE).invoke(null, s, 0);
            } catch (NoSuchMethodException e) {
                r = c.getMethod("setPhoneState", Integer.TYPE).invoke(null, s);
            }
            log("setPhoneState(" + s + ") -> " + r);
        } catch (Throwable t) {
            log("setPhoneState failed: " + t);
        }
    }

    static void send(int code, Integer arg) throws Exception {
        IHwBinder target = svc[activeSlot] != null ? svc[activeSlot] : svc[0];
        HwParcel req = new HwParcel();
        HwParcel reply = new HwParcel();
        req.writeInterfaceToken(RADIO);
        int s = serial++;
        req.writeInt32(s);
        if (arg != null) req.writeInt32(arg.intValue());
        target.transact(code, req, reply, 1);
    }

    static void requestCalls(int slot) {
        try {
            IHwBinder target = svc[slot];
            if (target == null) return;
            HwParcel req = new HwParcel();
            HwParcel reply = new HwParcel();
            req.writeInterfaceToken(RADIO);
            int s = serial++;
            req.writeInt32(s);
            target.transact(GET_CALLS, req, reply, 1);
        } catch (Throwable t) {
            log("requestCalls slot" + (slot + 1) + " failed " + t);
        }
    }

    static boolean register(int slot) {
        try {
            IHwBinder s = HwBinder.getService(RADIO, "slot" + (slot + 1));
            HwParcel req = new HwParcel();
            HwParcel reply = new HwParcel();
            req.writeInterfaceToken(RADIO);
            req.writeStrongBinder(respCb[slot]);
            req.writeStrongBinder(indCb[slot]);
            s.transact(SET_RESP, req, reply, 1);
            svc[slot] = s;
            if (slot == 0) {
                if (regOk) return true;
                regOk = true;
                pushState();
                startService();
            } else if (!slot2Ok) {
                slot2Ok = true;
                log("slot2 registered (second SIM support is untested)");
                requestCalls(1);
            }
            return true;
        } catch (Throwable t) {
            if (slot == 0) {
                log("register failed: " + t);
                if (regOk) {
                    regOk = false;
                    pushState();
                }
            } else {
                slot2Ok = false;
                if (!slot2Warned) {
                    slot2Warned = true;
                    log("slot2 not available: " + t);
                }
            }
            return false;
        }
    }

    static void handleCmd(String cmd) throws Exception {
        log("CMD " + cmd + " (state=" + state + ", slot" + (activeSlot + 1) + ")");
        if (cmd.equals("answer")) {
            if (state != 0) {
                if (!testCall) {
                    send(ACCEPT, null);
                    Thread.sleep(700L);
                    phoneState(2);
                }
                synchronized (lock) {
                    state = 2;
                }
                pushState();
                broadcast("ANSWERED", callNumber);
            }
            return;
        }
        if (cmd.equals("reject")) {
            if (testCall) endTest();
            else send(REJECT, null);
            return;
        }
        if (cmd.equals("hangup")) {
            if (testCall) endTest();
            else send(HANGUP, Integer.valueOf(lastIndex));
            return;
        }
        if (cmd.equals("ring")) {
            synchronized (lock) {
                testCall = true;
                state = 1;
                callNumber = "+962790000000";
            }
            pushState();
            broadcast("RING", callNumber);
            return;
        }
        if (cmd.startsWith("speaker")) {
            audio("speaker", cmd.endsWith("1"));
        } else if (cmd.startsWith("mute")) {
            audio("mute", cmd.endsWith("1"));
        } else if (cmd.equals("calls")) {
            for (int i = 0; i < SLOTS; i++) requestCalls(i);
        }
    }

    public static void main(String[] args) throws Exception {
        log("ImsDaemon starting");
        pushState();
        HwBinder.configureRpcThreadpool(2L, false);
        while (!register(0)) {
            Thread.sleep(5000L);
        }
        log("listeners registered");
        requestCalls(0);
        register(1);
        new Thread() {
            @Override
            public void run() {
                while (true) {
                    try {
                        Thread.sleep(200L);
                        for (String path : CMDS) {
                            File f = new File(path);
                            if (f.exists()) {
                                BufferedReader r = new BufferedReader(new FileReader(f));
                                ArrayList<String> lines = new ArrayList<String>();
                                while (true) {
                                    String line = r.readLine();
                                    if (line == null) break;
                                    lines.add(line.trim());
                                }
                                r.close();
                                f.delete();
                                for (String c : lines) {
                                    if (!c.isEmpty()) handleCmd(c);
                                }
                            }
                        }
                    } catch (Throwable t) {
                        log("cmd loop error " + t);
                    }
                }
            }
        }.start();
        long j = 0;
        while (true) {
            Thread.sleep(2000L);
            j += 2;
            if (state != 0) requestCalls(activeSlot);
            if (j % 10 == 0) pushState();
            if (j % 30 == 0) {
                register(0);
                register(1);
            }
        }
    }
}
