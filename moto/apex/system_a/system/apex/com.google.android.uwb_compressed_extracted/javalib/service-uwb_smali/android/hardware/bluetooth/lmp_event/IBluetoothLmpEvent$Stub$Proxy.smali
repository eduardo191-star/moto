.class Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;
.super Ljava/lang/Object;
.source "IBluetoothLmpEvent.java"

# interfaces
.implements Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;


# instance fields
.field private mCachedHash:Ljava/lang/String;

.field private mCachedVersion:I

.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .registers 3

    .line 130
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 133
    iput v0, p0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;->mCachedVersion:I

    .line 134
    const-string v0, "-1"

    iput-object v0, p0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;->mCachedHash:Ljava/lang/String;

    .line 131
    iput-object p1, p0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 137
    iget-object p0, p0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object p0
.end method

.method public registerForLmpEvents(Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;B[B[B)V
    .registers 8

    .line 145
    invoke-virtual {p0}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 146
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 148
    :try_start_c
    sget-object v2, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 149
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 150
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeByte(B)V

    const/4 p1, 0x6

    .line 151
    filled-new-array {p1}, [I

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {v0, p3, p2, p1}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 152
    invoke-virtual {v0, p4}, Landroid/os/Parcel;->writeByteArray([B)V

    .line 153
    iget-object p0, p0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 p1, 0x1

    invoke-interface {p0, p1, v0, v1, p2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_38

    .line 157
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_2f
    .catchall {:try_start_c .. :try_end_2f} :catchall_36

    .line 160
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 161
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_36
    move-exception p0

    goto :goto_40

    .line 155
    :cond_38
    :try_start_38
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method registerForLmpEvents is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_40
    .catchall {:try_start_38 .. :try_end_40} :catchall_36

    .line 160
    :goto_40
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 161
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 162
    throw p0
.end method

.method public unregisterLmpEvents(B[B)V
    .registers 6

    .line 166
    invoke-virtual {p0}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/os/Parcel;->obtain(Landroid/os/IBinder;)Landroid/os/Parcel;

    move-result-object v0

    .line 167
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 169
    :try_start_c
    sget-object v2, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 170
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeByte(B)V

    const/4 p1, 0x6

    .line 171
    filled-new-array {p1}, [I

    move-result-object p1

    const/4 v2, 0x0

    invoke-virtual {v0, p2, v2, p1}, Landroid/os/Parcel;->writeFixedArray(Ljava/lang/Object;I[I)V

    .line 172
    iget-object p0, p0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 p1, 0x2

    invoke-interface {p0, p1, v0, v1, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    if-eqz p0, :cond_32

    .line 176
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V
    :try_end_29
    .catchall {:try_start_c .. :try_end_29} :catchall_30

    .line 179
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 180
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    return-void

    :catchall_30
    move-exception p0

    goto :goto_3a

    .line 174
    :cond_32
    :try_start_32
    new-instance p0, Landroid/os/RemoteException;

    const-string p1, "Method unregisterLmpEvents is unimplemented."

    invoke-direct {p0, p1}, Landroid/os/RemoteException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3a
    .catchall {:try_start_32 .. :try_end_3a} :catchall_30

    .line 179
    :goto_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 180
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 181
    throw p0
.end method
