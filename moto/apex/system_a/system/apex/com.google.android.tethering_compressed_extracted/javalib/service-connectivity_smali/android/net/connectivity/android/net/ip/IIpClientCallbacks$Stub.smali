.class public abstract Landroid/net/connectivity/android/net/ip/IIpClientCallbacks$Stub;
.super Landroid/os/Binder;
.source "IIpClientCallbacks.java"

# interfaces
.implements Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 91
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 92
    sget-object v0, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->DESCRIPTOR:Ljava/lang/String;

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

    .line 115
    sget-object v0, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->DESCRIPTOR:Ljava/lang/String;

    const v1, 0xffffff

    const/4 v2, 0x1

    if-lt p1, v2, :cond_d

    if-gt p1, v1, :cond_d

    .line 117
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v3, 0x5f4e5446

    if-ne p1, v3, :cond_16

    .line 120
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_16
    if-ne p1, v1, :cond_23

    .line 124
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 125
    invoke-interface {p0}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->getInterfaceVersion()I

    move-result p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeInt(I)V

    return v2

    :cond_23
    const v0, 0xfffffe

    if-ne p1, v0, :cond_33

    .line 129
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 130
    invoke-interface {p0}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->getInterfaceHash()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v2

    :cond_33
    packed-switch p1, :pswitch_data_c8

    .line 241
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 235
    :pswitch_3b
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 236
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->setMaxDtimMultiplier(I)V

    goto/16 :goto_c7

    .line 228
    :pswitch_44
    sget-object p1, Landroid/net/connectivity/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;

    .line 229
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onReachabilityFailure(Landroid/net/connectivity/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V

    goto/16 :goto_c7

    .line 221
    :pswitch_51
    sget-object p1, Landroid/net/connectivity/android/net/Layer2PacketParcelable;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object p1

    .line 222
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onPreconnectionStart(Ljava/util/List;)V

    goto/16 :goto_c7

    .line 214
    :pswitch_5c
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 215
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->setNeighborDiscoveryOffload(Z)V

    goto :goto_c7

    .line 207
    :pswitch_64
    invoke-virtual {p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result p1

    .line 208
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->setFallbackMulticastFilter(Z)V

    goto :goto_c7

    .line 201
    :pswitch_6c
    invoke-interface {p0}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->startReadPacketFilter()V

    goto :goto_c7

    .line 195
    :pswitch_70
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object p1

    .line 196
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->installPacketFilter([B)V

    goto :goto_c7

    .line 189
    :pswitch_78
    invoke-interface {p0}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onQuit()V

    goto :goto_c7

    .line 183
    :pswitch_7c
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 184
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onReachabilityLost(Ljava/lang/String;)V

    goto :goto_c7

    .line 176
    :pswitch_84
    sget-object p1, Landroid/net/LinkProperties;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/LinkProperties;

    .line 177
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onLinkPropertiesChange(Landroid/net/LinkProperties;)V

    goto :goto_c7

    .line 169
    :pswitch_90
    sget-object p1, Landroid/net/LinkProperties;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/LinkProperties;

    .line 170
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onProvisioningFailure(Landroid/net/LinkProperties;)V

    goto :goto_c7

    .line 162
    :pswitch_9c
    sget-object p1, Landroid/net/LinkProperties;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/LinkProperties;

    .line 163
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onProvisioningSuccess(Landroid/net/LinkProperties;)V

    goto :goto_c7

    .line 155
    :pswitch_a8
    sget-object p1, Landroid/net/connectivity/android/net/DhcpResultsParcelable;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/android/net/DhcpResultsParcelable;

    .line 156
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onNewDhcpResults(Landroid/net/connectivity/android/net/DhcpResultsParcelable;)V

    goto :goto_c7

    .line 149
    :pswitch_b4
    invoke-interface {p0}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onPostDhcpAction()V

    goto :goto_c7

    .line 144
    :pswitch_b8
    invoke-interface {p0}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onPreDhcpAction()V

    goto :goto_c7

    .line 138
    :pswitch_bc
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/android/net/ip/IIpClient$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/ip/IIpClient;

    move-result-object p1

    .line 139
    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/ip/IIpClientCallbacks;->onIpClientCreated(Landroid/net/connectivity/android/net/ip/IIpClient;)V

    :goto_c7
    return v2

    :pswitch_data_c8
    .packed-switch 0x1
        :pswitch_bc
        :pswitch_b8
        :pswitch_b4
        :pswitch_a8
        :pswitch_9c
        :pswitch_90
        :pswitch_84
        :pswitch_7c
        :pswitch_78
        :pswitch_70
        :pswitch_6c
        :pswitch_64
        :pswitch_5c
        :pswitch_51
        :pswitch_44
        :pswitch_3b
    .end packed-switch
.end method
