.class public abstract Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback$Stub;
.super Landroid/os/Binder;
.source "IHostapdCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 51
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 52
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 53
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;->DESCRIPTOR:Ljava/lang/String;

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

    .line 76
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;->DESCRIPTOR:Ljava/lang/String;

    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 78
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 81
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_16
    if-ne p1, v1, :cond_23

    .line 85
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 86
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;->getInterfaceVersion()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_23
    const v0, 0xfffffe

    if-ne p1, v0, :cond_33

    .line 90
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 91
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_33
    if-eq p1, v2, :cond_58

    const/4 v0, 0x2

    if-eq p1, v0, :cond_4c

    const/4 v0, 0x3

    if-eq p1, v0, :cond_40

    .line 121
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 113
    :cond_40
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 115
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 116
    invoke-interface {p0, p1, p2}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;->onFailure(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_63

    .line 106
    :cond_4c
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;

    .line 107
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;->onConnectedClientsChanged(Lcom/android/wifi/x/android/hardware/wifi/hostapd/ClientInfo;)V

    goto :goto_63

    .line 99
    :cond_58
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;

    .line 100
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/hostapd/IHostapdCallback;->onApInstanceInfoChanged(Lcom/android/wifi/x/android/hardware/wifi/hostapd/ApInfo;)V

    :goto_63
    return v2
.end method
