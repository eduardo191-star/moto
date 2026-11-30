.class public abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback$Stub;
.super Landroid/os/Binder;
.source "IWifiEventCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 80
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 81
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 82
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;->DESCRIPTOR:Ljava/lang/String;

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
    .registers 9

    .line 105
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;->DESCRIPTOR:Ljava/lang/String;

    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 107
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 110
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_16
    if-ne p1, v1, :cond_23

    .line 114
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 115
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;->getInterfaceVersion()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_23
    const v0, 0xfffffe

    if-ne p1, v0, :cond_33

    .line 119
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 120
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_33
    if-eq p1, v2, :cond_53

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4f

    const/4 v0, 0x3

    if-eq p1, v0, :cond_4b

    const/4 v0, 0x4

    if-eq p1, v0, :cond_43

    .line 151
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 145
    :cond_43
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 146
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;->onSubsystemRestart(I)V

    goto :goto_5a

    .line 139
    :cond_4b
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;->onStop()V

    goto :goto_5a

    .line 134
    :cond_4f
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;->onStart()V

    goto :goto_5a

    .line 128
    :cond_53
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 129
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/IWifiEventCallback;->onFailure(I)V

    :goto_5a
    return v2
.end method
