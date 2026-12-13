package android.os;
public interface IHwBinder { void transact(int code, HwParcel req, HwParcel reply, int flags) throws RemoteException; }
