package android.os;
public class HwParcel {
    public void writeInterfaceToken(String s) {}
    public void writeInt32(int i) {}
    public void writeStrongBinder(IHwBinder b) {}
    public void enforceInterface(String s) {}
    public HwBlob readBuffer(long n) { return null; }
    public HwBlob readEmbeddedBuffer(long size, long parent, long off, boolean nulls) { return null; }
    public void writeStatus(int s) {}
    public void send() {}
}
