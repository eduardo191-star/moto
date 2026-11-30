.class public abstract Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback$Stub;
.super Landroid/os/Binder;
.source "ISupplicantStaNetworkCallback.java"

# interfaces
.implements Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 105
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 106
    invoke-virtual {p0}, Landroid/os/Binder;->markVintfStability()V

    .line 107
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->DESCRIPTOR:Ljava/lang/String;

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

    .line 130
    sget-object v0, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->DESCRIPTOR:Ljava/lang/String;

    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 132
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 135
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_16
    if-ne p1, v1, :cond_23

    .line 139
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 140
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->getInterfaceVersion()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_23
    const v0, 0xfffffe

    if-ne p1, v0, :cond_33

    .line 144
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 145
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->getInterfaceHash()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_33
    packed-switch p1, :pswitch_data_78

    .line 196
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 191
    :pswitch_3b
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->onPermanentIdReqDenied()V

    goto :goto_76

    .line 179
    :pswitch_3f
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 181
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p3

    .line 183
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p4

    .line 185
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p2

    .line 186
    invoke-interface {p0, p1, p3, p4, p2}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->onServerCertificateAvailable(I[B[B[B)V

    goto :goto_76

    .line 172
    :pswitch_53
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 173
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->onTransitionDisable(I)V

    goto :goto_76

    .line 165
    :pswitch_5b
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimUmtsAuthParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimUmtsAuthParams;

    .line 166
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->onNetworkEapSimUmtsAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimUmtsAuthParams;)V

    goto :goto_76

    .line 158
    :pswitch_67
    sget-object p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimGsmAuthParams;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimGsmAuthParams;

    .line 159
    invoke-interface {p0, p1}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->onNetworkEapSimGsmAuthRequest(Lcom/android/wifi/x/android/hardware/wifi/supplicant/NetworkRequestEapSimGsmAuthParams;)V

    goto :goto_76

    .line 152
    :pswitch_73
    invoke-interface {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaNetworkCallback;->onNetworkEapIdentityRequest()V

    :goto_76
    return v2

    nop

    :pswitch_data_78
    .packed-switch 0x1
        :pswitch_73
        :pswitch_67
        :pswitch_5b
        :pswitch_53
        :pswitch_3f
        :pswitch_3b
    .end packed-switch
.end method
