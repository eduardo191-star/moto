.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
.super Ljava/lang/Object;
.source "MdnsAdvertiser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;
    }
.end annotation


# static fields
.field static final DBG:Z


# instance fields
.field private final mAdvertiserRequests:Landroid/util/ArrayMap;

.field private final mAllAdvertisers:Landroid/util/ArrayMap;

.field private final mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;

.field private final mDeps:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;

.field private mDeviceHostName:[Ljava/lang/String;

.field private final mInterfaceAdvertiserCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

.field private final mInterfaceOffloadServices:Ljava/util/Map;

.field private final mLooper:Landroid/os/Looper;

.field private final mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private final mOffloadCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

.field private final mOffloadServiceTypeDenyList:Landroid/util/ArraySet;

.field private final mPacketCreationBuffer:[B

.field private final mRegistrations:Landroid/util/SparseArray;

.field private final mServiceTypeToOffloadPriority:Ljava/util/Map;

.field private final mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final mSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;


# direct methods
.method public static synthetic $r8$lambda$C7zUjDqXDbJzCaAvrPe0D0rPVFM(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;ILandroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;)Z
    .registers 5

    .line 360
    invoke-interface {p0, p3, p4}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    .line 361
    invoke-virtual {p4, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->hasHostConflict(Landroid/net/nsd/NsdServiceInfo;I)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$IpVvq7LALYrfQ83VC_YOf1lW5qk(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;)Z
    .registers 5

    .line 348
    invoke-interface {p0, p3, p4}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_e

    .line 349
    invoke-virtual {p4, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->hasServiceConflict(Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$UXmt3Fh2a7gPeET0ZC6acJH6F68(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;)Z
    .registers 2

    .line 399
    iget p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mServiceId:I

    if-ne p1, p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$YurGZlI2h27zOSFB2ivOESxoJxg(Ljava/lang/String;)Ljava/util/List;
    .registers 1

    .line 197
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method public static synthetic $r8$lambda$bDw49CkCr_vOLpX-zReK43Se97w(Ljava/util/function/Consumer;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;)Z
    .registers 3

    .line 1071
    invoke-interface {p0, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$gloARaiU0yls3yISsxkpnUTanPY(Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;)Z
    .registers 2

    .line 990
    const/4 p0, 0x1

    return p0
.end method

.method public static synthetic $r8$lambda$on638uLZ2u1OokJJaBfnUZ9xhes(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;)Z
    .registers 2

    .line 199
    iget p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mServiceId:I

    if-ne p1, p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$rfCw8itc9NrAtvE4NzcmFagzVvs(Landroid/net/Network;Landroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;)Z
    .registers 3

    if-eqz p1, :cond_b

    .line 994
    invoke-virtual {p0, p1}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    return p0

    :cond_b
    :goto_b
    const/4 p0, 0x1

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmAllAdvertisers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAllAdvertisers:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDeviceHostName(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)[Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mDeviceHostName:[Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceAdvertiserCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mInterfaceAdvertiserCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInterfaceOffloadServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Ljava/util/Map;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mInterfaceOffloadServices:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLooper(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/os/Looper;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mLooper:Landroid/os/Looper;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMdnsFeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmOffloadCb(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mOffloadCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPacketCreationBuffer(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)[B
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mPacketCreationBuffer:[B

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRegistrations(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mRegistrations:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSocketProvider(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdestroyAdvertiser(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Z)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->destroyAdvertiser(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mforAllAdvertisers(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/util/function/Consumer;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->forAllAdvertisers(Ljava/util/function/Consumer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$misInOffloadDenyList(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->isInOffloadDenyList(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misMdnsFilterRepliesOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->isMdnsFilterRepliesOffloadEnabled()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misMdnsOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->isMdnsOffloadEnabled()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misMdnsReplyOffloadEnabled(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->isMdnsReplyOffloadEnabled()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mmaybeSendOffloadStop(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->maybeSendOffloadStop(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mmaybeStartOrUpdateOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->maybeStartOrUpdateOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyOffloadStartOrUpdate(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;J)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->notifyOffloadStartOrUpdate(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateRegistrationUntilNoConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Ljava/util/function/BiPredicate;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->updateRegistrationUntilNoConflict(Ljava/util/function/BiPredicate;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smany(Landroid/util/ArrayMap;Ljava/util/function/BiPredicate;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->any(Landroid/util/ArrayMap;Ljava/util/function/BiPredicate;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 68
    const-class v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    .line 69
    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->DBG:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)V
    .registers 17

    .line 893
    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;

    invoke-direct {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)V

    return-void
.end method

.method constructor <init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)V
    .registers 10

    .line 901
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x514

    .line 82
    new-array v0, v0, [B

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mPacketCreationBuffer:[B

    .line 85
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    .line 87
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAllAdvertisers:Landroid/util/ArrayMap;

    .line 89
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mRegistrations:Landroid/util/SparseArray;

    .line 93
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mInterfaceOffloadServices:Ljava/util/Map;

    .line 227
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mInterfaceAdvertiserCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser$Callback;

    .line 902
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mLooper:Landroid/os/Looper;

    .line 903
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;

    .line 904
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSocketProvider:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    .line 905
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;

    .line 906
    invoke-virtual {p6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isShortHostnamesEnabled()Z

    move-result p1

    invoke-virtual {p4, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;->generateHostname(Z)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mDeviceHostName:[Ljava/lang/String;

    .line 907
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 908
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    .line 909
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {p1, p7}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    .line 911
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f030005

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    .line 910
    invoke-static {p2, p5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->parseOffloadPriorityList([Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Ljava/util/Map;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mServiceTypeToOffloadPriority:Ljava/util/Map;

    .line 912
    new-instance p2, Landroid/util/ArraySet;

    .line 913
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object p1

    const p3, 0x7f030004

    invoke-virtual {p1, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/util/ArraySet;-><init>([Ljava/lang/Object;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mOffloadServiceTypeDenyList:Landroid/util/ArraySet;

    .line 914
    iput-object p8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mOffloadCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    return-void
.end method

.method private static any(Landroid/util/ArrayMap;Ljava/util/function/BiPredicate;)Z
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    .line 1061
    :goto_2
    invoke-virtual {p0}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_1b

    .line 1062
    invoke-virtual {p0, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p0, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1, v2, v3}, Ljava/util/function/BiPredicate;->test(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1b
    return v0
.end method

.method private checkThread()V
    .registers 2

    .line 940
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mLooper:Landroid/os/Looper;

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    if-ne v0, p0, :cond_d

    return-void

    .line 941
    :cond_d
    const-string p0, "This must be called on the looper thread"

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method private createOffloadService(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;[BJ)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;
    .registers 16

    .line 1088
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    .line 1089
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mServiceTypeToOffloadPriority:Ljava/util/Map;

    .line 1090
    invoke-virtual {v0}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1089
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_1b

    const v1, 0x7fffffff

    :goto_19
    move v7, v1

    goto :goto_20

    .line 1092
    :cond_1b
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_19

    .line 1093
    :goto_20
    new-instance v2, Landroid/net/nsd/OffloadServiceInfo;

    new-instance v3, Landroid/net/nsd/OffloadServiceInfo$Key;

    .line 1094
    invoke-virtual {v0}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v1

    .line 1095
    invoke-virtual {v0}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v1, v0}, Landroid/net/nsd/OffloadServiceInfo$Key;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1096
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->getOffloadSubtype(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Ljava/util/List;

    move-result-object v4

    const-string p2, "."

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mDeviceHostName:[Ljava/lang/String;

    .line 1097
    invoke-static {p2, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v5

    move-object v6, p3

    move-wide v8, p4

    invoke-direct/range {v2 .. v9}, Landroid/net/nsd/OffloadServiceInfo;-><init>(Landroid/net/nsd/OffloadServiceInfo$Key;Ljava/util/List;Ljava/lang/String;[BIJ)V

    .line 1101
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;

    invoke-direct {p0, p1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;-><init>(ILandroid/net/nsd/OffloadServiceInfo;)V

    return-object p0
.end method

.method private destroyAdvertiser(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Z)V
    .registers 8

    .line 416
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAllAdvertisers:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;

    if-eqz v0, :cond_24

    .line 418
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->destroyNow()V

    .line 419
    sget-boolean v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->DBG:Z

    if-eqz v1, :cond_24

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "MdnsInterfaceAdvertiser is destroyed: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 422
    :cond_24
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_2c
    if-ltz v0, :cond_5b

    .line 423
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;

    .line 424
    invoke-virtual {v1, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->onAdvertiserDestroyed(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceSocket;Z)Z

    move-result v2

    if-eqz v2, :cond_58

    .line 425
    sget-boolean v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->DBG:Z

    if-eqz v2, :cond_53

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "AdvertiserRequest is removed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 426
    :cond_53
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    :cond_58
    add-int/lit8 v0, v0, -0x1

    goto :goto_2c

    :cond_5b
    return-void
.end method

.method private forAllAdvertisers(Ljava/util/function/Consumer;)V
    .registers 3

    .line 1070
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAllAdvertisers:Landroid/util/ArrayMap;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda7;

    invoke-direct {v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda7;-><init>(Ljava/util/function/Consumer;)V

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->any(Landroid/util/ArrayMap;Ljava/util/function/BiPredicate;)Z

    return-void
.end method

.method private getOffloadSubtype(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Ljava/util/List;
    .registers 2

    .line 1077
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object p0

    .line 1079
    invoke-static {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->-$$Nest$fgetmAdvertisingOptions(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->skipSubtypeAnnouncements()Z

    move-result p1

    if-eqz p1, :cond_14

    .line 1080
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 1082
    :cond_14
    new-instance p1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getSubtypes()Ljava/util/Set;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1
.end method

.method private hasAnyHostConflict(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;I)Z
    .registers 6

    .line 357
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda2;

    invoke-direct {v1, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda2;-><init>(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;I)V

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->any(Landroid/util/ArrayMap;Ljava/util/function/BiPredicate;)Z

    move-result p1

    if-eqz p1, :cond_f

    const/4 p0, 0x1

    return p0

    .line 365
    :cond_f
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mDeviceHostName:[Ljava/lang/String;

    const/4 p2, 0x0

    aget-object p0, p0, p2

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private hasAnyServiceConflict(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Z
    .registers 5

    .line 345
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda5;

    invoke-direct {v0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda5;-><init>(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->any(Landroid/util/ArrayMap;Ljava/util/function/BiPredicate;)Z

    move-result p0

    return p0
.end method

.method private isInOffloadDenyList(Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 168
    :goto_2
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mOffloadServiceTypeDenyList:Landroid/util/ArraySet;

    invoke-virtual {v2}, Landroid/util/ArraySet;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 169
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mOffloadServiceTypeDenyList:Landroid/util/ArraySet;

    invoke-virtual {v2, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 170
    invoke-static {p1, v2}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 p0, 0x1

    return p0

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1d
    return v0
.end method

.method private isMdnsFilterRepliesOffloadEnabled()Z
    .registers 1

    .line 179
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsSelectiveMdnsResponseOffloadEnabled:Z

    return p0
.end method

.method private isMdnsOffloadEnabled()Z
    .registers 2

    .line 189
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->isMdnsReplyOffloadEnabled()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->isMdnsFilterRepliesOffloadEnabled()Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x0

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0
.end method

.method private isMdnsReplyOffloadEnabled()Z
    .registers 1

    .line 184
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsMdnsOffloadFeatureEnabled:Z

    return p0
.end method

.method private maybeSendOffloadStop(Ljava/lang/String;I)V
    .registers 5

    .line 392
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mInterfaceOffloadServices:Ljava/util/Map;

    .line 393
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_b

    goto :goto_26

    .line 398
    :cond_b
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda6;

    invoke-direct {v1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda6;-><init>(I)V

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->indexOf(Ljava/util/List;Ljava/util/function/Predicate;)I

    move-result p2

    if-ltz p2, :cond_26

    .line 401
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mOffloadCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    .line 402
    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;

    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mOffloadServiceInfo:Landroid/net/nsd/OffloadServiceInfo;

    .line 401
    invoke-interface {p0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;->onOffloadStop(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;)V

    .line 403
    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_26
    :goto_26
    return-void
.end method

.method private maybeStartOrUpdateOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    .registers 12

    .line 212
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->isMdnsFilterRepliesOffloadEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 214
    :cond_7
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v0

    .line 215
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->isInOffloadDenyList(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_29

    .line 216
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Offload denied for service type: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void

    :cond_29
    if-nez v0, :cond_3f

    .line 218
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Ignore offload for custom host. id="

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    return-void

    .line 220
    :cond_3f
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->isProbing(I)Z

    move-result v0

    if-eqz v0, :cond_4d

    const-wide/16 v0, 0x4

    :goto_47
    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    move-wide v6, v0

    goto :goto_50

    :cond_4d
    const-wide/16 v0, 0x5

    goto :goto_47

    .line 223
    :goto_50
    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->notifyOffloadStartOrUpdate(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;J)V

    return-void
.end method

.method private notifyOffloadStartOrUpdate(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;J)V
    .registers 10

    .line 194
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->getSocketInterfaceName()Ljava/lang/String;

    move-result-object v0

    .line 195
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mInterfaceOffloadServices:Ljava/util/Map;

    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda3;-><init>()V

    .line 196
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 199
    new-instance v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda4;

    invoke-direct {v2, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda4;-><init>(I)V

    invoke-interface {v1, v2}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 201
    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsInterfaceAdvertiser;->getRawOffloadPayload(I)[B

    move-result-object p1

    move-object v3, p3

    move-object p3, p1

    move p1, p2

    move-object p2, v3

    .line 203
    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->createOffloadService(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;[BJ)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;

    move-result-object p1

    .line 205
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mOffloadCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$OffloadServiceInfoWrapper;->mOffloadServiceInfo:Landroid/net/nsd/OffloadServiceInfo;

    invoke-interface {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;->onOffloadStartOrUpdate(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;)V

    return-void
.end method

.method private static parseOffloadPriorityList([Ljava/lang/String;Landroid/net/connectivity/com/android/net/module/util/SharedLog;)Ljava/util/Map;
    .registers 10

    .line 919
    new-instance v0, Landroid/util/ArrayMap;

    array-length v1, p0

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    .line 920
    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    if-ge v3, v1, :cond_42

    aget-object v4, p0, v3

    .line 921
    const-string v5, ":"

    const/4 v6, 0x2

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    .line 922
    array-length v7, v5

    if-eq v7, v6, :cond_21

    .line 923
    const-string v5, "Invalid config_nsdOffloadServicesPriority ignored: "

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    goto :goto_3f

    .line 929
    :cond_21
    :try_start_21
    aget-object v6, v5, v2

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_27
    .catch Ljava/lang/NumberFormatException; {:try_start_21 .. :try_end_27} :catch_36

    const/4 v6, 0x1

    .line 934
    aget-object v5, v5, v6

    invoke-static {v5}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->toDnsUpperCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3f

    .line 931
    :catch_36
    const-string v5, "Invalid priority in config_nsdOffloadServicesPriority: "

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->wtf(Ljava/lang/String;)V

    :goto_3f
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_42
    return-object v0
.end method

.method private updateRegistrationUntilNoConflict(Ljava/util/function/BiPredicate;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V
    .registers 7

    .line 371
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 374
    :goto_6
    invoke-direct {p0, p1, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->hasAnyServiceConflict(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)Z

    move-result v3

    if-eqz v3, :cond_13

    add-int/lit8 v2, v2, 0x1

    .line 376
    invoke-virtual {p2, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->makeNewServiceInfoForServiceConflict(I)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    goto :goto_6

    .line 378
    :cond_13
    invoke-static {p2, v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->-$$Nest$mupdateForServiceConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/nsd/NsdServiceInfo;I)V

    .line 380
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_36

    .line 382
    :goto_24
    iget v2, p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mClientUid:I

    invoke-direct {p0, p1, v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->hasAnyHostConflict(Ljava/util/function/BiPredicate;Landroid/net/nsd/NsdServiceInfo;I)Z

    move-result v2

    if-eqz v2, :cond_33

    add-int/lit8 v1, v1, 0x1

    .line 385
    invoke-virtual {p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->makeNewServiceInfoForHostConflict(I)Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    goto :goto_24

    .line 387
    :cond_33
    invoke-static {p2, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->-$$Nest$mupdateForHostConflict(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;Landroid/net/nsd/NsdServiceInfo;I)V

    :cond_36
    return-void
.end method


# virtual methods
.method public addOrUpdateService(ILandroid/net/nsd/NsdServiceInfo;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;I)V
    .registers 13

    .line 955
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->checkThread()V

    .line 956
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    .line 957
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getNetwork()Landroid/net/Network;

    move-result-object v1

    .line 958
    invoke-virtual {p2}, Landroid/net/nsd/NsdServiceInfo;->getSubtypes()Ljava/util/Set;

    move-result-object v2

    .line 960
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->isOnlyUpdate()Z

    move-result v3

    const-string v4, " advertisingOptions "

    const-string v5, " and subtypes "

    const-string v6, " with ID "

    const/4 v7, 0x0

    if-eqz v3, :cond_8d

    if-nez v0, :cond_3b

    .line 962
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "Update non existing registration for "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    .line 963
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;

    invoke-interface {p0, p1, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;->onRegisterServiceFailed(II)V

    return-void

    .line 966
    :cond_3b
    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->isSubtypeOnlyUpdate(Landroid/net/nsd/NsdServiceInfo;)Z

    move-result p4

    .line 973
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    if-nez p4, :cond_66

    .line 967
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Update request can only update subType, serviceInfo: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ", existing serviceInfo: "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 968
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 967
    invoke-virtual {v3, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    .line 969
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;

    invoke-interface {p0, p1, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;->onRegisterServiceFailed(II)V

    return-void

    .line 973
    :cond_66
    new-instance p4, Ljava/lang/StringBuilder;

    const-string v7, "Update service "

    invoke-direct {p4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 976
    invoke-virtual {v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->updateSubtypes(Ljava/util/Set;)V

    goto :goto_e1

    .line 984
    :cond_8d
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    if-eqz v0, :cond_a8

    .line 979
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Adding duplicate registration for "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->e(Ljava/lang/String;)V

    .line 981
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mCb:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;

    invoke-interface {p0, p1, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;->onRegisterServiceFailed(II)V

    return-void

    .line 984
    :cond_a8
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v7, "Adding service "

    invoke-direct {v0, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 986
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    const/4 v2, 0x0

    invoke-direct {v0, p2, p4, p3, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;-><init>(Landroid/net/nsd/NsdServiceInfo;ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser-IA;)V

    if-nez v1, :cond_d9

    .line 990
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda0;-><init>()V

    goto :goto_de

    .line 994
    :cond_d9
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda1;

    invoke-direct {p2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$$ExternalSyntheticLambda1;-><init>(Landroid/net/Network;)V

    .line 996
    :goto_de
    invoke-direct {p0, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->updateRegistrationUntilNoConflict(Ljava/util/function/BiPredicate;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    .line 999
    :goto_e1
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    invoke-virtual {p2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;

    if-nez p2, :cond_f5

    .line 1001
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;

    invoke-direct {p2, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;Landroid/net/Network;)V

    .line 1002
    iget-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    invoke-virtual {p4, v1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1004
    :cond_f5
    invoke-virtual {p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertisingOptions;->isOnlyUpdate()Z

    move-result p3

    if-eqz p3, :cond_ff

    .line 1005
    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->updateService(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    goto :goto_102

    .line 1007
    :cond_ff
    invoke-virtual {p2, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->addService(ILandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;)V

    .line 1009
    :goto_102
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mRegistrations:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public getAdvertiserMetrics(I)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;
    .registers 7

    .line 1039
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->checkThread()V

    .line 1040
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1042
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;

    invoke-direct {p0, v1, v1, v1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;-><init>(IIII)V

    return-object p0

    :cond_14
    move v2, v1

    move v3, v2

    .line 1050
    :goto_16
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    if-ge v1, v4, :cond_3b

    .line 1051
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    .line 1052
    invoke-virtual {v4, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;

    invoke-virtual {v4, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->getServiceRepliedRequestsCount(I)I

    move-result v4

    add-int/2addr v2, v4

    .line 1053
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    invoke-virtual {v4, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;

    invoke-virtual {v4, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->getSentPacketCount(I)I

    move-result v4

    add-int/2addr v3, v4

    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 1055
    :cond_3b
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;

    iget p1, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mConflictDuringProbingCount:I

    iget v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Registration;->mConflictAfterProbingCount:I

    invoke-direct {p0, v2, v3, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserMetrics;-><init>(IIII)V

    return-object p0
.end method

.method public notifyOffloadStart(Ljava/lang/String;)Ljava/util/List;
    .registers 3

    .line 164
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mInterfaceOffloadServices:Ljava/util/Map;

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public removeService(I)V
    .registers 5

    .line 1017
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->checkThread()V

    .line 1018
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_52

    .line 1019
    :cond_c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mSharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removing service with ID "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 1020
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_27
    if-ltz v0, :cond_37

    .line 1021
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mAdvertiserRequests:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;

    .line 1022
    invoke-virtual {v1, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$InterfaceAdvertiserRequest;->removeService(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_27

    .line 1024
    :cond_37
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mRegistrations:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1026
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mRegistrations:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    if-nez p1, :cond_52

    .line 1027
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mDeps:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mMdnsFeatureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isShortHostnamesEnabled()Z

    move-result v0

    invoke-virtual {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$Dependencies;->generateHostname(Z)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;->mDeviceHostName:[Ljava/lang/String;

    :cond_52
    :goto_52
    return-void
.end method
