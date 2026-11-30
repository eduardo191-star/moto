.class public abstract Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator$Stub;
.super Landroid/os/Binder;
.source "IRoutingCoordinator.java"

# interfaces
.implements Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator$Stub$Proxy;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 149
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 150
    const-string v0, "value=no.jarjar.com.android.net.module.util.IRoutingCoordinator"

    invoke-virtual {p0, p0, v0}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 161
    :cond_4
    const-string v0, "value=no.jarjar.com.android.net.module.util.IRoutingCoordinator"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 162
    instance-of v1, v0, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;

    if-eqz v1, :cond_13

    .line 163
    check-cast v0, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;

    return-object v0

    .line 165
    :cond_13
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator$Stub$Proxy;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .registers 1

    .line 0
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 8

    .line 174
    const-string v0, "value=no.jarjar.com.android.net.module.util.IRoutingCoordinator"

    const/4 v1, 0x1

    if-lt p1, v1, :cond_d

    const v2, 0xffffff

    if-gt p1, v2, :cond_d

    .line 175
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    :cond_d
    const v2, 0x5f4e5446

    if-ne p1, v2, :cond_16

    .line 178
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    return v1

    :cond_16
    packed-switch p1, :pswitch_data_10c

    .line 311
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result p0

    return p0

    .line 304
    :pswitch_1e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    move-result-object p1

    .line 305
    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->releaseDownstream(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)V

    .line 306
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_10a

    .line 295
    :pswitch_2e
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    move-result-object p1

    .line 296
    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->requestDownstreamAddress(Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p0

    .line 297
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 298
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_10a

    .line 282
    :pswitch_42
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 284
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p4

    .line 286
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p2

    invoke-static {p2}, Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;

    move-result-object p2

    .line 287
    invoke-interface {p0, p1, p4, p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->requestStickyDownstreamAddress(IILandroid/net/connectivity/com/android/net/module/util/IIpv4PrefixRequest;)Landroid/net/LinkAddress;

    move-result-object p0

    .line 288
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 289
    invoke-virtual {p3, p0, v1}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    goto/16 :goto_10a

    .line 275
    :pswitch_5e
    invoke-interface {p0}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->maybeRemoveDeprecatedUpstreams()V

    .line 276
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_10a

    .line 268
    :pswitch_66
    sget-object p1, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Network;

    .line 269
    invoke-interface {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->removeUpstreamPrefix(Landroid/net/Network;)V

    .line 270
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_10a

    .line 256
    :pswitch_76
    sget-object p1, Landroid/net/LinkProperties;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/LinkProperties;

    .line 258
    sget-object p4, Landroid/net/NetworkCapabilities;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/net/NetworkCapabilities;

    .line 260
    sget-object v0, Landroid/net/Network;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/Network;

    .line 261
    invoke-interface {p0, p1, p4, p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->updateUpstreamPrefix(Landroid/net/LinkProperties;Landroid/net/NetworkCapabilities;Landroid/net/Network;)V

    .line 262
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto/16 :goto_10a

    .line 246
    :pswitch_96
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 248
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 249
    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->removeInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V

    .line 250
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_10a

    .line 236
    :pswitch_a5
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p1

    .line 238
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 239
    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->addInterfaceForward(Ljava/lang/String;Ljava/lang/String;)V

    .line 240
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_10a

    .line 226
    :pswitch_b4
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 228
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 229
    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->removeInterfaceFromNetwork(ILjava/lang/String;)V

    .line 230
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_10a

    .line 216
    :pswitch_c3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 218
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p2

    .line 219
    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->addInterfaceToNetwork(ILjava/lang/String;)V

    .line 220
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_10a

    .line 206
    :pswitch_d2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 208
    sget-object p4, Landroid/net/connectivity/android/net/RouteInfoParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/android/net/RouteInfoParcel;

    .line 209
    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->updateRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V

    .line 210
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_10a

    .line 196
    :pswitch_e5
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 198
    sget-object p4, Landroid/net/connectivity/android/net/RouteInfoParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/android/net/RouteInfoParcel;

    .line 199
    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->removeRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V

    .line 200
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    goto :goto_10a

    .line 186
    :pswitch_f8
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result p1

    .line 188
    sget-object p4, Landroid/net/connectivity/android/net/RouteInfoParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, p4}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/android/net/RouteInfoParcel;

    .line 189
    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/IRoutingCoordinator;->addRouteParcel(ILandroid/net/connectivity/android/net/RouteInfoParcel;)V

    .line 190
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    :goto_10a
    return v1

    nop

    :pswitch_data_10c
    .packed-switch 0x1
        :pswitch_f8
        :pswitch_e5
        :pswitch_d2
        :pswitch_c3
        :pswitch_b4
        :pswitch_a5
        :pswitch_96
        :pswitch_76
        :pswitch_66
        :pswitch_5e
        :pswitch_42
        :pswitch_2e
        :pswitch_1e
    .end packed-switch
.end method
