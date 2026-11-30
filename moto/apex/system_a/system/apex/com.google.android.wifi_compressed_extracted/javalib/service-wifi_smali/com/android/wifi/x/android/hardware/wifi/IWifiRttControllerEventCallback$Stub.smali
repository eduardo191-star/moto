.class public abstract Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback$Stub;
.super Landroid/os/Binder;
.source "IWifiRttControllerEventCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 55
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 56
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 57
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;->DESCRIPTOR:Ljava/lang/String;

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

    .line 80
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;->DESCRIPTOR:Ljava/lang/String;

    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 82
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 85
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_16
    if-ne p1, v1, :cond_23

    .line 89
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 90
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;->getInterfaceVersion()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_23
    const v0, 0xfffffe

    if-ne p1, v0, :cond_33

    .line 94
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 95
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_33
    if-eq p1, v2, :cond_3a

    .line 111
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 103
    :cond_3a
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 105
    sget-object p3, Lcom/android/wifi/x/android/hardware/wifi/RttResult;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p3}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Lcom/android/wifi/x/android/hardware/wifi/RttResult;

    .line 106
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/IWifiRttControllerEventCallback;->onResults(I[Lcom/android/wifi/x/android/hardware/wifi/RttResult;)V

    return v2
.end method
