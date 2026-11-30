.class public abstract Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback$Stub;
.super Landroid/os/Binder;
.source "IBluetoothLmpEventCallback.java"

# interfaces
.implements Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 48
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 49
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 50
    sget-object v0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 15

    .line 73
    sget-object v0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;->DESCRIPTOR:Ljava/lang/String;

    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 75
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 78
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_16
    if-ne p1, v1, :cond_23

    .line 82
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 83
    invoke-interface {p0}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;->getInterfaceVersion()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_23
    const v0, 0xfffffe

    if-ne p1, v0, :cond_33

    .line 87
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 88
    invoke-interface {p0}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_33
    if-eq p1, v2, :cond_4b

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3d

    .line 123
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 115
    :cond_3d
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 116
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 117
    invoke-interface {p0, p1}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;->onRegistered(Z)V

    .line 118
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_7d

    .line 96
    :cond_4b
    sget-object p1, Landroid/hardware/bluetooth/lmp_event/Timestamp;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Landroid/hardware/bluetooth/lmp_event/Timestamp;

    .line 98
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v5

    const/4 p1, 0x6

    .line 100
    filled-new-array {p1}, [I

    move-result-object p1

    const-class p4, [B

    invoke-virtual {p2, p4, p1}, Landroid/os/Parcel;->createFixedArray(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object p1

    move-object v6, p1

    check-cast v6, [B

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v7

    .line 104
    invoke-virtual {p2}, Landroid/os/Parcel;->readByte()B

    move-result v8

    .line 106
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    int-to-char v9, p1

    .line 107
    invoke-virtual {p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    move-object v3, p0

    .line 108
    invoke-interface/range {v3 .. v9}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEventCallback;->onEventGenerated(Landroid/hardware/bluetooth/lmp_event/Timestamp;B[BBBC)V

    .line 109
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :goto_7d
    return v2
.end method
