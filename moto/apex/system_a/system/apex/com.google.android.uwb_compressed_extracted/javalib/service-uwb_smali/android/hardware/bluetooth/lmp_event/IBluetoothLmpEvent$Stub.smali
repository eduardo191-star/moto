.class public abstract Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub;
.super Landroid/os/Binder;
.source "IBluetoothLmpEvent.java"

# interfaces
.implements Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;


# direct methods
.method public static asInterface(Landroid/os/IBinder;)Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 61
    :cond_4
    sget-object v0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;->DESCRIPTOR:Ljava/lang/String;

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 62
    instance-of v1, v0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    if-eqz v1, :cond_13

    .line 63
    check-cast v0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent;

    return-object v0

    .line 65
    :cond_13
    new-instance v0, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/hardware/bluetooth/lmp_event/IBluetoothLmpEvent$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method
