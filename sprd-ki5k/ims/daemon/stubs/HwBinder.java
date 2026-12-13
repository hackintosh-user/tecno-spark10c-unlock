package android.os;
public abstract class HwBinder implements IHwBinder {
    public static IHwBinder getService(String iface, String name) throws RemoteException { return null; }
    public static void configureRpcThreadpool(long n, boolean caller) {}
    public abstract void onTransact(int code, HwParcel req, HwParcel reply, int flags) throws RemoteException;
    public void transact(int code, HwParcel req, HwParcel reply, int flags) throws RemoteException {}
}
