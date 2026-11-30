.class public final Landroid/net/nsd/NsdManager;
.super Ljava/lang/Object;
.source "NsdManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/nsd/NsdManager$OffloadEngineProxy;,
        Landroid/net/nsd/NsdManager$ServiceHandler;,
        Landroid/net/nsd/NsdManager$NsdCallbackImpl;,
        Landroid/net/nsd/NsdManager$RegistrationListener;,
        Landroid/net/nsd/NsdManager$DiscoveryListener;,
        Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;,
        Landroid/net/nsd/NsdManager$ResolveListener;,
        Landroid/net/nsd/NsdManager$ServiceValidationType;,
        Landroid/net/nsd/NsdManager$HostValidationType;,
        Landroid/net/nsd/NsdManager$PublicKeyValidationType;,
        Landroid/net/nsd/NsdManager$ServiceInfoCallback;,
        Landroid/net/nsd/NsdManager$ResolutionFailureCode;,
        Landroid/net/nsd/NsdManager$StopOperationFailureCode;,
        Landroid/net/nsd/NsdManager$ProtocolType;
    }
.end annotation


# static fields
.field public static final whitelist ACTION_NSD_STATE_CHANGED:Ljava/lang/String; = "android.net.nsd.STATE_CHANGED"

.field public static final blacklist DAEMON_CLEANUP:I = 0x12

.field public static final blacklist DAEMON_STARTUP:I = 0x13

.field private static final greylist-max-o DBG:Z = false

.field public static final greylist-max-o DISCOVER_SERVICES:I = 0x1

.field public static final greylist-max-o DISCOVER_SERVICES_FAILED:I = 0x3

.field public static final greylist-max-o DISCOVER_SERVICES_STARTED:I = 0x2

.field private static final blacklist DNSSEC_PROTOCOL:I = 0x3

.field private static final greylist-max-o EVENT_NAMES:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final whitelist EXTRA_NSD_STATE:Ljava/lang/String; = "nsd_state"

.field public static final whitelist FAILURE_ALREADY_ACTIVE:I = 0x3

.field public static final whitelist FAILURE_BAD_PARAMETERS:I = 0x6

.field public static final whitelist FAILURE_INTERNAL_ERROR:I = 0x0

.field public static final whitelist FAILURE_MAX_LIMIT:I = 0x4

.field public static final whitelist FAILURE_OPERATION_NOT_RUNNING:I = 0x5

.field public static final blacklist FAILURE_PERMISSION_DENIED:I = 0x7

.field private static final greylist-max-o FIRST_LISTENER_KEY:I = 0x1

.field public static final blacklist INJECT_PROXY_OFFLOAD_ENGINE_RESPONSE:I = 0x23

.field public static final blacklist MDNS_DISCOVERY_MANAGER_EVENT:I = 0x17

.field public static final blacklist MDNS_SERVICE_EVENT:I = 0x14

.field public static final whitelist NSD_STATE_DISABLED:I = 0x1

.field public static final whitelist NSD_STATE_ENABLED:I = 0x2

.field public static final whitelist PROTOCOL_DNS_SD:I = 0x1

.field public static final blacklist REGISTER_CLIENT:I = 0x15

.field public static final blacklist REGISTER_OFFLOAD_ENGINE:I = 0x21

.field public static final greylist-max-o REGISTER_SERVICE:I = 0x9

.field public static final blacklist REGISTER_SERVICE_CALLBACK:I = 0x1b

.field public static final blacklist REGISTER_SERVICE_CALLBACK_FAILED:I = 0x1c

.field public static final greylist-max-o REGISTER_SERVICE_FAILED:I = 0xa

.field public static final greylist-max-o REGISTER_SERVICE_SUCCEEDED:I = 0xb

.field public static final greylist-max-o RESOLVE_SERVICE:I = 0xf

.field public static final greylist-max-o RESOLVE_SERVICE_FAILED:I = 0x10

.field public static final greylist-max-o RESOLVE_SERVICE_SUCCEEDED:I = 0x11

.field public static final greylist-max-o SERVICE_FOUND:I = 0x4

.field public static final greylist-max-o SERVICE_LOST:I = 0x5

.field public static final blacklist SERVICE_UPDATED:I = 0x1d

.field public static final blacklist SERVICE_UPDATED_LOST:I = 0x1e

.field public static final greylist-max-o STOP_DISCOVERY:I = 0x6

.field public static final greylist-max-o STOP_DISCOVERY_FAILED:I = 0x7

.field public static final greylist-max-o STOP_DISCOVERY_SUCCEEDED:I = 0x8

.field public static final blacklist STOP_RESOLUTION:I = 0x18

.field public static final blacklist STOP_RESOLUTION_FAILED:I = 0x19

.field public static final blacklist STOP_RESOLUTION_SUCCEEDED:I = 0x1a

.field public static final blacklist SUBTYPE_LABEL_REGEX:Ljava/lang/String; = "_[\\x20-\\x2b\\x2d\\x2f-\\x7e]{1,62}"

.field private static final greylist-max-o TAG:Ljava/lang/String;

.field public static final blacklist TTL_SECONDS_MAX:J = 0x8ca0L

.field public static final blacklist TTL_SECONDS_MIN:J = 0x1eL

.field public static final blacklist TYPE_LABEL_REGEX:Ljava/lang/String; = "_[a-zA-Z0-9-_]{1,61}[a-zA-Z0-9]"

.field public static final blacklist TYPE_REGEX:Ljava/lang/String; = "^(?:(_[\\x20-\\x2b\\x2d\\x2f-\\x7e]{1,62})\\.)?(_[a-zA-Z0-9-_]{1,61}[a-zA-Z0-9]\\._(?:tcp|udp))\\.?((?:,_[\\x20-\\x2b\\x2d\\x2f-\\x7e]{1,62})*)$"

.field public static final blacklist UNREGISTER_CLIENT:I = 0x16

.field public static final blacklist UNREGISTER_OFFLOAD_ENGINE:I = 0x22

.field public static final greylist-max-o UNREGISTER_SERVICE:I = 0xc

.field public static final blacklist UNREGISTER_SERVICE_CALLBACK:I = 0x1f

.field public static final blacklist UNREGISTER_SERVICE_CALLBACK_SUCCEEDED:I = 0x20

.field public static final greylist-max-o UNREGISTER_SERVICE_FAILED:I = 0xd

.field public static final greylist-max-o UNREGISTER_SERVICE_SUCCEEDED:I = 0xe


# instance fields
.field private final greylist-max-o mContext:Landroid/content/Context;

.field private final blacklist mDiscoveryMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/nsd/DiscoveryRequest;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mExecutorMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private final greylist-max-o mHandler:Landroid/net/nsd/NsdManager$ServiceHandler;

.field private greylist-max-o mListenerKey:I

.field private final greylist-max-o mListenerMap:Landroid/util/SparseArray;

.field private final greylist-max-o mMapLock:Ljava/lang/Object;

.field private final blacklist mOffloadEngines:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/net/nsd/NsdManager$OffloadEngineProxy;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPerNetworkDiscoveryMap:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

.field private final greylist-max-o mServiceMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/net/nsd/NsdServiceInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmContext(Landroid/net/nsd/NsdManager;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Landroid/net/nsd/NsdManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDiscoveryMap(Landroid/net/nsd/NsdManager;)Landroid/util/SparseArray;
    .registers 1

    iget-object p0, p0, Landroid/net/nsd/NsdManager;->mDiscoveryMap:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmExecutorMap(Landroid/net/nsd/NsdManager;)Landroid/util/SparseArray;
    .registers 1

    iget-object p0, p0, Landroid/net/nsd/NsdManager;->mExecutorMap:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmHandler(Landroid/net/nsd/NsdManager;)Landroid/net/nsd/NsdManager$ServiceHandler;
    .registers 1

    iget-object p0, p0, Landroid/net/nsd/NsdManager;->mHandler:Landroid/net/nsd/NsdManager$ServiceHandler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmListenerMap(Landroid/net/nsd/NsdManager;)Landroid/util/SparseArray;
    .registers 1

    iget-object p0, p0, Landroid/net/nsd/NsdManager;->mListenerMap:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMapLock(Landroid/net/nsd/NsdManager;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/net/nsd/NsdManager;->mMapLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmService(Landroid/net/nsd/NsdManager;)Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;
    .registers 1

    iget-object p0, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmServiceMap(Landroid/net/nsd/NsdManager;)Landroid/util/SparseArray;
    .registers 1

    iget-object p0, p0, Landroid/net/nsd/NsdManager;->mServiceMap:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$misOffloadEngineRegistered(Landroid/net/nsd/NsdManager;Landroid/net/nsd/OffloadEngine;)Z
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/nsd/NsdManager;->isOffloadEngineRegistered(Landroid/net/nsd/OffloadEngine;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mremoveListener(Landroid/net/nsd/NsdManager;I)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/net/nsd/NsdManager;->removeListener(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    sget-object v0, Landroid/net/nsd/NsdManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smgetNsdServiceInfoType(Landroid/net/nsd/DiscoveryRequest;)Ljava/lang/String;
    .registers 1

    invoke-static {p0}, Landroid/net/nsd/NsdManager;->getNsdServiceInfoType(Landroid/net/nsd/DiscoveryRequest;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 151
    const-class v0, Landroid/net/nsd/NsdManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/nsd/NsdManager;->TAG:Ljava/lang/String;

    .line 342
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    sput-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    .line 344
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/4 v1, 0x1

    const-string v2, "DISCOVER_SERVICES"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 345
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/4 v1, 0x2

    const-string v2, "DISCOVER_SERVICES_STARTED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 346
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/4 v1, 0x3

    const-string v2, "DISCOVER_SERVICES_FAILED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 347
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/4 v1, 0x4

    const-string v2, "SERVICE_FOUND"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 348
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/4 v1, 0x5

    const-string v2, "SERVICE_LOST"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 349
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/4 v1, 0x6

    const-string v2, "STOP_DISCOVERY"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 350
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/4 v1, 0x7

    const-string v2, "STOP_DISCOVERY_FAILED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 351
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x8

    const-string v2, "STOP_DISCOVERY_SUCCEEDED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 352
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x9

    const-string v2, "REGISTER_SERVICE"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 353
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0xa

    const-string v2, "REGISTER_SERVICE_FAILED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 354
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0xb

    const-string v2, "REGISTER_SERVICE_SUCCEEDED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 355
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0xc

    const-string v2, "UNREGISTER_SERVICE"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 356
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0xd

    const-string v2, "UNREGISTER_SERVICE_FAILED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 357
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0xe

    const-string v2, "UNREGISTER_SERVICE_SUCCEEDED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 358
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0xf

    const-string v2, "RESOLVE_SERVICE"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 359
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x10

    const-string v2, "RESOLVE_SERVICE_FAILED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 360
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x11

    const-string v2, "RESOLVE_SERVICE_SUCCEEDED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 361
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x12

    const-string v2, "DAEMON_CLEANUP"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 362
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x13

    const-string v2, "DAEMON_STARTUP"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 363
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x14

    const-string v2, "MDNS_SERVICE_EVENT"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 364
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x18

    const-string v2, "STOP_RESOLUTION"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 365
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x19

    const-string v2, "STOP_RESOLUTION_FAILED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 366
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x1a

    const-string v2, "STOP_RESOLUTION_SUCCEEDED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 367
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x1b

    const-string v2, "REGISTER_SERVICE_CALLBACK"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 368
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x1c

    const-string v2, "REGISTER_SERVICE_CALLBACK_FAILED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 369
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x1d

    const-string v2, "SERVICE_UPDATED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 370
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x1f

    const-string v2, "UNREGISTER_SERVICE_CALLBACK"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 371
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x20

    const-string v2, "UNREGISTER_SERVICE_CALLBACK_SUCCEEDED"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 373
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x17

    const-string v2, "MDNS_DISCOVERY_MANAGER_EVENT"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 374
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x15

    const-string v2, "REGISTER_CLIENT"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 375
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    const/16 v1, 0x16

    const-string v2, "UNREGISTER_CLIENT"

    invoke-virtual {v0, v1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 376
    return-void
.end method

.method public constructor greylist-max-o <init>(Landroid/content/Context;Landroid/net/nsd/INsdManager;)V
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Landroid/net/nsd/INsdManager;

    .line 827
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 393
    const/4 v0, 0x1

    iput v0, p0, Landroid/net/nsd/NsdManager;->mListenerKey:I

    .line 394
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/nsd/NsdManager;->mListenerMap:Landroid/util/SparseArray;

    .line 396
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/nsd/NsdManager;->mServiceMap:Landroid/util/SparseArray;

    .line 398
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/nsd/NsdManager;->mDiscoveryMap:Landroid/util/SparseArray;

    .line 400
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/nsd/NsdManager;->mExecutorMap:Landroid/util/SparseArray;

    .line 402
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/net/nsd/NsdManager;->mMapLock:Ljava/lang/Object;

    .line 404
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/nsd/NsdManager;->mPerNetworkDiscoveryMap:Landroid/util/ArrayMap;

    .line 408
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroid/net/nsd/NsdManager;->mOffloadEngines:Ljava/util/ArrayList;

    .line 828
    iput-object p1, p0, Landroid/net/nsd/NsdManager;->mContext:Landroid/content/Context;

    .line 831
    new-instance v0, Landroid/net/nsd/NsdManager$ServiceHandler;

    invoke-static {}, Landroid/net/ConnectivityThread;->getInstanceLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/net/nsd/NsdManager$ServiceHandler;-><init>(Landroid/net/nsd/NsdManager;Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/net/nsd/NsdManager;->mHandler:Landroid/net/nsd/NsdManager$ServiceHandler;

    .line 834
    :try_start_44
    new-instance v0, Landroid/net/nsd/NsdManager$NsdCallbackImpl;

    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mHandler:Landroid/net/nsd/NsdManager$ServiceHandler;

    invoke-direct {v0, v1}, Landroid/net/nsd/NsdManager$NsdCallbackImpl;-><init>(Landroid/os/Handler;)V

    const-wide/32 v1, 0x101c8dd4

    invoke-static {v1, v2}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v1

    .line 835
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 834
    invoke-interface {p2, v0, v1, v2}, Landroid/net/nsd/INsdManager;->connect(Landroid/net/connectivity/android/net/nsd/INsdManagerCallback;ZLjava/lang/String;)Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    move-result-object v0

    iput-object v0, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;
    :try_end_5c
    .catch Landroid/os/RemoteException; {:try_start_44 .. :try_end_5c} :catch_7b

    .line 838
    nop

    .line 844
    const-wide/32 v0, 0xe073e21

    invoke-static {v0, v1}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v0

    if-nez v0, :cond_7a

    .line 845
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-nez v0, :cond_7a

    .line 847
    :try_start_6c
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v0}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->startDaemon()V
    :try_end_71
    .catch Landroid/os/RemoteException; {:try_start_6c .. :try_end_71} :catch_72

    .line 851
    goto :goto_7a

    .line 848
    :catch_72
    move-exception v0

    .line 849
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Landroid/net/nsd/NsdManager;->TAG:Ljava/lang/String;

    const-string v2, "Failed to proactively start daemon"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 853
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_7a
    :goto_7a
    return-void

    .line 836
    :catch_7b
    move-exception v0

    .line 837
    .restart local v0    # "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Failed to connect to NsdService"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static greylist-max-o checkListener(Ljava/lang/Object;)V
    .registers 2
    .param p0, "listener"    # Ljava/lang/Object;

    .line 1874
    const-string v0, "listener cannot be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1875
    return-void
.end method

.method static greylist-max-o checkProtocol(I)V
    .registers 3
    .param p0, "protocolType"    # I

    .line 1878
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    .line 1881
    return-void

    .line 1879
    :cond_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported protocol"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static blacklist checkServiceInfoForRegistration(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 6
    .param p0, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;

    .line 2000
    const-string v0, "NsdServiceInfo cannot be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2002
    invoke-static {p0}, Landroid/net/nsd/NsdManager;->validateService(Landroid/net/nsd/NsdServiceInfo;)Landroid/net/nsd/NsdManager$ServiceValidationType;

    move-result-object v0

    .line 2003
    .local v0, "serviceValidation":Landroid/net/nsd/NsdManager$ServiceValidationType;
    invoke-static {p0}, Landroid/net/nsd/NsdManager;->validateHost(Landroid/net/nsd/NsdServiceInfo;)Landroid/net/nsd/NsdManager$HostValidationType;

    move-result-object v1

    .line 2004
    .local v1, "hostValidation":Landroid/net/nsd/NsdManager$HostValidationType;
    invoke-static {p0}, Landroid/net/nsd/NsdManager;->validatePublicKey(Landroid/net/nsd/NsdServiceInfo;)Landroid/net/nsd/NsdManager$PublicKeyValidationType;

    move-result-object v2

    .line 2006
    .local v2, "publicKeyValidation":Landroid/net/nsd/NsdManager$PublicKeyValidationType;
    sget-object v3, Landroid/net/nsd/NsdManager$ServiceValidationType;->NO_SERVICE:Landroid/net/nsd/NsdManager$ServiceValidationType;

    if-ne v0, v3, :cond_22

    sget-object v3, Landroid/net/nsd/NsdManager$HostValidationType;->DEFAULT_HOST:Landroid/net/nsd/NsdManager$HostValidationType;

    if-eq v1, v3, :cond_1a

    goto :goto_22

    .line 2008
    :cond_1a
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "Nothing to register"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 2010
    :cond_22
    :goto_22
    sget-object v3, Landroid/net/nsd/NsdManager$PublicKeyValidationType;->NO_KEY:Landroid/net/nsd/NsdManager$PublicKeyValidationType;

    if-ne v2, v3, :cond_43

    .line 2011
    sget-object v3, Landroid/net/nsd/NsdManager$ServiceValidationType;->HAS_SERVICE_ZERO_PORT:Landroid/net/nsd/NsdManager$ServiceValidationType;

    if-eq v0, v3, :cond_3b

    .line 2014
    sget-object v3, Landroid/net/nsd/NsdManager$ServiceValidationType;->NO_SERVICE:Landroid/net/nsd/NsdManager$ServiceValidationType;

    if-ne v0, v3, :cond_43

    sget-object v3, Landroid/net/nsd/NsdManager$HostValidationType;->CUSTOM_HOST_NO_ADDRESS:Landroid/net/nsd/NsdManager$HostValidationType;

    if-eq v1, v3, :cond_33

    goto :goto_43

    .line 2016
    :cond_33
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "The host addresses must be specified unless there is a service"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 2012
    :cond_3b
    new-instance v3, Ljava/lang/IllegalArgumentException;

    const-string v4, "The port is missing"

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 2020
    :cond_43
    :goto_43
    return-void
.end method

.method private static blacklist checkServiceInfoForResolution(Landroid/net/nsd/NsdServiceInfo;)V
    .registers 3
    .param p0, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;

    .line 1884
    const-string v0, "NsdServiceInfo cannot be null"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1885
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_22

    .line 1888
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    .line 1891
    return-void

    .line 1889
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Service type cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1886
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Service name cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist createOffloadEngineProxy(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/nsd/OffloadEngine;)Landroid/net/nsd/NsdManager$OffloadEngineProxy;
    .registers 8
    .param p1, "interfaceName"    # Ljava/lang/String;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "engine"    # Landroid/net/nsd/OffloadEngine;

    .line 572
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 573
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 574
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 575
    new-instance v0, Landroid/net/nsd/NsdManager$OffloadEngineProxy;

    const/4 v1, 0x0

    invoke-direct {v0, p2, p3, v1}, Landroid/net/nsd/NsdManager$OffloadEngineProxy;-><init>(Ljava/util/concurrent/Executor;Landroid/net/nsd/OffloadEngine;Landroid/net/nsd/NsdManager-IA;)V

    .line 576
    .local v0, "cbImpl":Landroid/net/nsd/NsdManager$OffloadEngineProxy;
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mOffloadEngines:Ljava/util/ArrayList;

    monitor-enter v1

    .line 577
    :try_start_12
    iget-object v2, p0, Landroid/net/nsd/NsdManager;->mOffloadEngines:Ljava/util/ArrayList;

    new-instance v3, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda3;

    invoke-direct {v3, p3}, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda3;-><init>(Landroid/net/nsd/OffloadEngine;)V

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains(Ljava/util/Collection;Ljava/util/function/Predicate;)Z

    move-result v2

    if-nez v2, :cond_26

    .line 580
    iget-object v2, p0, Landroid/net/nsd/NsdManager;->mOffloadEngines:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 581
    monitor-exit v1

    .line 582
    return-object v0

    .line 578
    :cond_26
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "This engine is already registered"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "cbImpl":Landroid/net/nsd/NsdManager$OffloadEngineProxy;
    .end local p0    # "this":Landroid/net/nsd/NsdManager;
    .end local p1    # "interfaceName":Ljava/lang/String;
    .end local p2    # "executor":Ljava/util/concurrent/Executor;
    .end local p3    # "engine":Landroid/net/nsd/OffloadEngine;
    throw v2

    .line 581
    .restart local v0    # "cbImpl":Landroid/net/nsd/NsdManager$OffloadEngineProxy;
    .restart local p0    # "this":Landroid/net/nsd/NsdManager;
    .restart local p1    # "interfaceName":Ljava/lang/String;
    .restart local p2    # "executor":Ljava/util/concurrent/Executor;
    .restart local p3    # "engine":Landroid/net/nsd/OffloadEngine;
    :catchall_2e
    move-exception v2

    monitor-exit v1
    :try_end_30
    .catchall {:try_start_12 .. :try_end_30} :catchall_2e

    throw v2
.end method

.method private blacklist getListenerKey(Ljava/lang/Object;Z)I
    .registers 8
    .param p1, "listener"    # Ljava/lang/Object;
    .param p2, "ignoreNotFound"    # Z

    .line 1342
    invoke-static {p1}, Landroid/net/nsd/NsdManager;->checkListener(Ljava/lang/Object;)V

    .line 1343
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1344
    :try_start_6
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I

    move-result v1

    .line 1345
    .local v1, "valueIndex":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_24

    .line 1346
    if-eqz p2, :cond_1c

    const-wide/32 v3, 0x1add2058

    invoke-static {v3, v4}, Landroid/app/compat/CompatChanges;->isChangeEnabled(J)Z

    move-result v3

    if-eqz v3, :cond_1c

    .line 1348
    monitor-exit v0

    return v2

    .line 1350
    :cond_1c
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "listener not registered"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/nsd/NsdManager;
    .end local p1    # "listener":Ljava/lang/Object;
    .end local p2    # "ignoreNotFound":Z
    throw v2

    .line 1352
    .restart local p0    # "this":Landroid/net/nsd/NsdManager;
    .restart local p1    # "listener":Ljava/lang/Object;
    .restart local p2    # "ignoreNotFound":Z
    :cond_24
    iget-object v2, p0, Landroid/net/nsd/NsdManager;->mListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    monitor-exit v0

    return v2

    .line 1353
    .end local v1    # "valueIndex":I
    :catchall_2c
    move-exception v1

    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_6 .. :try_end_2e} :catchall_2c

    throw v1
.end method

.method private static blacklist getNsdServiceInfoType(Landroid/net/nsd/DiscoveryRequest;)Ljava/lang/String;
    .registers 2
    .param p0, "r"    # Landroid/net/nsd/DiscoveryRequest;

    .line 1357
    if-nez p0, :cond_5

    const-string v0, "?"

    return-object v0

    .line 1358
    :cond_5
    invoke-virtual {p0}, Landroid/net/nsd/DiscoveryRequest;->getServiceType()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getTypeAndSubtypes(Ljava/lang/String;)Landroid/util/Pair;
    .registers 5
    .param p0, "typeWithSubtype"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1461
    const/4 v0, 0x0

    if-nez p0, :cond_4

    .line 1462
    return-object v0

    .line 1464
    :cond_4
    const-string v1, "^(?:(_[\\x20-\\x2b\\x2d\\x2f-\\x7e]{1,62})\\.)?(_[a-zA-Z0-9-_]{1,61}[a-zA-Z0-9]\\._(?:tcp|udp))\\.?((?:,_[\\x20-\\x2b\\x2d\\x2f-\\x7e]{1,62})*)$"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 1465
    .local v1, "matcher":Ljava/util/regex/Matcher;
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v2

    if-nez v2, :cond_15

    return-object v0

    .line 1467
    :cond_15
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_21

    return-object v0

    .line 1468
    :cond_21
    new-instance v0, Landroid/util/Pair;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0
.end method

.method private blacklist isOffloadEngineRegistered(Landroid/net/nsd/OffloadEngine;)Z
    .registers 5
    .param p1, "engine"    # Landroid/net/nsd/OffloadEngine;

    .line 561
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mOffloadEngines:Ljava/util/ArrayList;

    monitor-enter v0

    .line 562
    :try_start_3
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mOffloadEngines:Ljava/util/ArrayList;

    new-instance v2, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1}, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda1;-><init>(Landroid/net/nsd/OffloadEngine;)V

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->indexOf(Ljava/util/List;Ljava/util/function/Predicate;)I

    move-result v1

    .line 565
    .local v1, "index":I
    if-ltz v1, :cond_12

    const/4 v2, 0x1

    goto :goto_13

    :cond_12
    const/4 v2, 0x0

    :goto_13
    monitor-exit v0

    return v2

    .line 566
    .end local v1    # "index":I
    :catchall_15
    move-exception v1

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_15

    throw v1
.end method

.method private blacklist isSubtypeUpdateRequest(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$RegistrationListener;)Z
    .registers 14
    .param p1, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;
    .param p2, "listener"    # Landroid/net/nsd/NsdManager$RegistrationListener;

    .line 1422
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1423
    :try_start_3
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I

    move-result v1

    .line 1424
    .local v1, "valueIndex":I
    const/4 v2, -0x1

    const/4 v3, 0x0

    if-ne v1, v2, :cond_f

    .line 1425
    monitor-exit v0

    return v3

    .line 1427
    :cond_f
    iget-object v2, p0, Landroid/net/nsd/NsdManager;->mListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 1428
    .local v2, "key":I
    iget-object v4, p0, Landroid/net/nsd/NsdManager;->mServiceMap:Landroid/util/SparseArray;

    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/nsd/NsdServiceInfo;

    .line 1429
    .local v4, "existingService":Landroid/net/nsd/NsdServiceInfo;
    if-nez v4, :cond_21

    .line 1430
    monitor-exit v0

    return v3

    .line 1432
    :cond_21
    nop

    .line 1433
    invoke-virtual {v4}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v5

    .line 1432
    invoke-static {v5}, Landroid/net/nsd/NsdManager;->getTypeAndSubtypes(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v5

    .line 1434
    .local v5, "existingTypeSubtype":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    nop

    .line 1435
    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v6

    .line 1434
    invoke-static {v6}, Landroid/net/nsd/NsdManager;->getTypeAndSubtypes(Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v6

    .line 1436
    .local v6, "newTypeSubtype":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    if-eqz v5, :cond_6b

    if-nez v6, :cond_38

    goto :goto_6b

    .line 1439
    :cond_38
    iget-object v7, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    .line 1440
    .local v7, "existingHasNoSubtype":Z
    iget-object v8, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    .line 1441
    .local v8, "updatedHasNoSubtype":Z
    if-eqz v7, :cond_4e

    if-eqz v8, :cond_4e

    .line 1444
    monitor-exit v0

    return v3

    .line 1447
    :cond_4e
    invoke-virtual {v4}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_68

    iget-object v9, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v10, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 1448
    invoke-static {v9, v10}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_68

    const/4 v3, 0x1

    goto :goto_69

    :cond_68
    nop

    :goto_69
    monitor-exit v0

    .line 1447
    return v3

    .line 1437
    .end local v7    # "existingHasNoSubtype":Z
    .end local v8    # "updatedHasNoSubtype":Z
    :cond_6b
    :goto_6b
    monitor-exit v0

    return v3

    .line 1449
    .end local v1    # "valueIndex":I
    .end local v2    # "key":I
    .end local v4    # "existingService":Landroid/net/nsd/NsdServiceInfo;
    .end local v5    # "existingTypeSubtype":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    .end local v6    # "newTypeSubtype":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;"
    :catchall_6d
    move-exception v1

    monitor-exit v0
    :try_end_6f
    .catchall {:try_start_3 .. :try_end_6f} :catchall_6d

    throw v1
.end method

.method static synthetic blacklist lambda$createOffloadEngineProxy$1(Landroid/net/nsd/OffloadEngine;Landroid/net/nsd/NsdManager$OffloadEngineProxy;)Z
    .registers 3
    .param p0, "engine"    # Landroid/net/nsd/OffloadEngine;
    .param p1, "impl"    # Landroid/net/nsd/NsdManager$OffloadEngineProxy;

    .line 577
    invoke-static {p1}, Landroid/net/nsd/NsdManager$OffloadEngineProxy;->-$$Nest$fgetmEngine(Landroid/net/nsd/NsdManager$OffloadEngineProxy;)Landroid/net/nsd/OffloadEngine;

    move-result-object v0

    if-ne v0, p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static synthetic blacklist lambda$isOffloadEngineRegistered$0(Landroid/net/nsd/OffloadEngine;Landroid/net/nsd/NsdManager$OffloadEngineProxy;)Z
    .registers 3
    .param p0, "engine"    # Landroid/net/nsd/OffloadEngine;
    .param p1, "impl"    # Landroid/net/nsd/NsdManager$OffloadEngineProxy;

    .line 563
    invoke-static {p1}, Landroid/net/nsd/NsdManager$OffloadEngineProxy;->-$$Nest$fgetmEngine(Landroid/net/nsd/NsdManager$OffloadEngineProxy;)Landroid/net/nsd/OffloadEngine;

    move-result-object v0

    if-ne v0, p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method static synthetic blacklist lambda$unregisterOffloadEngine$2(Landroid/net/nsd/OffloadEngine;Landroid/net/nsd/NsdManager$OffloadEngineProxy;)Z
    .registers 3
    .param p0, "engine"    # Landroid/net/nsd/OffloadEngine;
    .param p1, "impl"    # Landroid/net/nsd/NsdManager$OffloadEngineProxy;

    .line 607
    invoke-static {p1}, Landroid/net/nsd/NsdManager$OffloadEngineProxy;->-$$Nest$fgetmEngine(Landroid/net/nsd/NsdManager$OffloadEngineProxy;)Landroid/net/nsd/OffloadEngine;

    move-result-object v0

    if-ne v0, p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method public static greylist-max-o nameOf(I)Ljava/lang/String;
    .registers 3
    .param p0, "event"    # I

    .line 380
    sget-object v0, Landroid/net/nsd/NsdManager;->EVENT_NAMES:Landroid/util/SparseArray;

    invoke-virtual {v0, p0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 381
    .local v0, "name":Ljava/lang/String;
    if-nez v0, :cond_f

    .line 382
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    .line 384
    :cond_f
    return-object v0
.end method

.method private greylist-max-o nextListenerKey()I
    .registers 3

    .line 1289
    iget v0, p0, Landroid/net/nsd/NsdManager;->mListenerKey:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Landroid/net/nsd/NsdManager;->mListenerKey:I

    .line 1290
    iget v0, p0, Landroid/net/nsd/NsdManager;->mListenerKey:I

    return v0
.end method

.method private blacklist putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/net/nsd/DiscoveryRequest;)I
    .registers 6
    .param p1, "listener"    # Ljava/lang/Object;
    .param p2, "e"    # Ljava/util/concurrent/Executor;
    .param p3, "discoveryRequest"    # Landroid/net/nsd/DiscoveryRequest;

    .line 1300
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1301
    :try_start_3
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mDiscoveryMap:Landroid/util/SparseArray;

    invoke-direct {p0, p1, p2, v1, p3}, Landroid/net/nsd/NsdManager;->putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/util/SparseArray;Ljava/lang/Object;)I

    move-result v1

    monitor-exit v0

    return v1

    .line 1302
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private blacklist putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdServiceInfo;)I
    .registers 6
    .param p1, "listener"    # Ljava/lang/Object;
    .param p2, "e"    # Ljava/util/concurrent/Executor;
    .param p3, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;

    .line 1294
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1295
    :try_start_3
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mServiceMap:Landroid/util/SparseArray;

    invoke-direct {p0, p1, p2, v1, p3}, Landroid/net/nsd/NsdManager;->putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/util/SparseArray;Ljava/lang/Object;)I

    move-result v1

    monitor-exit v0

    return v1

    .line 1296
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private blacklist putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/util/SparseArray;Ljava/lang/Object;)I
    .registers 9
    .param p1, "listener"    # Ljava/lang/Object;
    .param p2, "e"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/util/SparseArray<",
            "TT;>;TT;)I"
        }
    .end annotation

    .line 1307
    .local p3, "map":Landroid/util/SparseArray;, "Landroid/util/SparseArray<TT;>;"
    .local p4, "value":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1308
    :try_start_3
    invoke-static {p1}, Landroid/net/nsd/NsdManager;->checkListener(Ljava/lang/Object;)V

    .line 1310
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->indexOfValue(Ljava/lang/Object;)I

    move-result v1

    .line 1311
    .local v1, "valueIndex":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_22

    .line 1314
    invoke-direct {p0}, Landroid/net/nsd/NsdManager;->nextListenerKey()I

    move-result v2

    .line 1315
    .local v2, "key":I
    iget-object v3, p0, Landroid/net/nsd/NsdManager;->mListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1316
    invoke-virtual {p3, v2, p4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1317
    iget-object v3, p0, Landroid/net/nsd/NsdManager;->mExecutorMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1318
    monitor-exit v0

    return v2

    .line 1312
    .end local v2    # "key":I
    :cond_22
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "listener already in use"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/nsd/NsdManager;
    .end local p1    # "listener":Ljava/lang/Object;
    .end local p2    # "e":Ljava/util/concurrent/Executor;
    .end local p3    # "map":Landroid/util/SparseArray;, "Landroid/util/SparseArray<TT;>;"
    .end local p4    # "value":Ljava/lang/Object;, "TT;"
    throw v2

    .line 1319
    .end local v1    # "valueIndex":I
    .restart local p0    # "this":Landroid/net/nsd/NsdManager;
    .restart local p1    # "listener":Ljava/lang/Object;
    .restart local p2    # "e":Ljava/util/concurrent/Executor;
    .restart local p3    # "map":Landroid/util/SparseArray;, "Landroid/util/SparseArray<TT;>;"
    .restart local p4    # "value":Ljava/lang/Object;, "TT;"
    :catchall_2a
    move-exception v1

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2a

    throw v1
.end method

.method private greylist-max-o removeListener(I)V
    .registers 4
    .param p1, "key"    # I

    .line 1333
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1334
    :try_start_3
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mListenerMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1335
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mServiceMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1336
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mDiscoveryMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1337
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mExecutorMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1338
    monitor-exit v0

    .line 1339
    return-void

    .line 1338
    :catchall_19
    move-exception v1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_19

    throw v1
.end method

.method private blacklist updateRegisteredListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdServiceInfo;)I
    .registers 7
    .param p1, "listener"    # Ljava/lang/Object;
    .param p2, "e"    # Ljava/util/concurrent/Executor;
    .param p3, "s"    # Landroid/net/nsd/NsdServiceInfo;

    .line 1324
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mMapLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1325
    const/4 v1, 0x0

    :try_start_4
    invoke-direct {p0, p1, v1}, Landroid/net/nsd/NsdManager;->getListenerKey(Ljava/lang/Object;Z)I

    move-result v1

    .line 1326
    .local v1, "key":I
    iget-object v2, p0, Landroid/net/nsd/NsdManager;->mServiceMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1, p3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1327
    iget-object v2, p0, Landroid/net/nsd/NsdManager;->mExecutorMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1328
    monitor-exit v0

    .line 1329
    return v1

    .line 1328
    .end local v1    # "key":I
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_14

    throw v1
.end method

.method private static blacklist validateHost(Landroid/net/nsd/NsdServiceInfo;)Landroid/net/nsd/NsdManager$HostValidationType;
    .registers 4
    .param p0, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;

    .line 1937
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getHostname()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 1938
    .local v0, "hasHostname":Z
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getHostAddresses()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->isEmpty(Ljava/util/Collection;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 1939
    .local v1, "hasHostAddresses":Z
    if-nez v0, :cond_19

    .line 1944
    sget-object v2, Landroid/net/nsd/NsdManager$HostValidationType;->DEFAULT_HOST:Landroid/net/nsd/NsdManager$HostValidationType;

    return-object v2

    .line 1946
    :cond_19
    if-nez v1, :cond_1e

    .line 1947
    sget-object v2, Landroid/net/nsd/NsdManager$HostValidationType;->CUSTOM_HOST_NO_ADDRESS:Landroid/net/nsd/NsdManager$HostValidationType;

    return-object v2

    .line 1949
    :cond_1e
    sget-object v2, Landroid/net/nsd/NsdManager$HostValidationType;->CUSTOM_HOST:Landroid/net/nsd/NsdManager$HostValidationType;

    return-object v2
.end method

.method private static blacklist validatePublicKey(Landroid/net/nsd/NsdServiceInfo;)Landroid/net/nsd/NsdManager$PublicKeyValidationType;
    .registers 6
    .param p0, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;

    .line 1960
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getPublicKey()[B

    move-result-object v0

    .line 1961
    .local v0, "publicKey":[B
    if-nez v0, :cond_9

    .line 1962
    sget-object v1, Landroid/net/nsd/NsdManager$PublicKeyValidationType;->NO_KEY:Landroid/net/nsd/NsdManager$PublicKeyValidationType;

    return-object v1

    .line 1964
    :cond_9
    array-length v1, v0

    const/4 v2, 0x4

    if-lt v1, v2, :cond_35

    .line 1967
    const/4 v1, 0x2

    aget-byte v1, v0, v1

    .line 1968
    .local v1, "protocol":I
    const/4 v2, 0x3

    if-ne v1, v2, :cond_16

    .line 1969
    sget-object v2, Landroid/net/nsd/NsdManager$PublicKeyValidationType;->HAS_KEY:Landroid/net/nsd/NsdManager$PublicKeyValidationType;

    return-object v2

    .line 1971
    :cond_16
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "The public key\'s protocol ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ") is invalid. It should be DNSSEC_PROTOCOL (3)"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1965
    .end local v1    # "protocol":I
    :cond_35
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "The public key should be at least 4 bytes long"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private static blacklist validateService(Landroid/net/nsd/NsdServiceInfo;)Landroid/net/nsd/NsdManager$ServiceValidationType;
    .registers 5
    .param p0, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;

    .line 1915
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 1916
    .local v0, "hasServiceName":Z
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getServiceType()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 1917
    .local v1, "hasServiceType":Z
    if-nez v0, :cond_21

    if-nez v1, :cond_21

    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v2

    if-nez v2, :cond_21

    .line 1918
    sget-object v2, Landroid/net/nsd/NsdManager$ServiceValidationType;->NO_SERVICE:Landroid/net/nsd/NsdManager$ServiceValidationType;

    return-object v2

    .line 1920
    :cond_21
    if-eqz v0, :cond_3f

    if-eqz v1, :cond_3f

    .line 1923
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v2

    if-ltz v2, :cond_37

    .line 1926
    invoke-virtual {p0}, Landroid/net/nsd/NsdServiceInfo;->getPort()I

    move-result v2

    if-nez v2, :cond_34

    .line 1927
    sget-object v2, Landroid/net/nsd/NsdManager$ServiceValidationType;->HAS_SERVICE_ZERO_PORT:Landroid/net/nsd/NsdManager$ServiceValidationType;

    return-object v2

    .line 1929
    :cond_34
    sget-object v2, Landroid/net/nsd/NsdManager$ServiceValidationType;->HAS_SERVICE:Landroid/net/nsd/NsdManager$ServiceValidationType;

    return-object v2

    .line 1924
    :cond_37
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "Invalid port"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1921
    :cond_3f
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v3, "The service name or the service type is missing"

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
.end method


# virtual methods
.method public whitelist discoverServices(Landroid/net/nsd/DiscoveryRequest;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    .registers 6
    .param p1, "discoveryRequest"    # Landroid/net/nsd/DiscoveryRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "listener"    # Landroid/net/nsd/NsdManager$DiscoveryListener;

    .line 1638
    invoke-direct {p0, p3, p2, p1}, Landroid/net/nsd/NsdManager;->putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/net/nsd/DiscoveryRequest;)I

    move-result v0

    .line 1640
    .local v0, "key":I
    :try_start_4
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v1, v0, p1}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->discoverServices(ILandroid/net/nsd/DiscoveryRequest;)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_a

    .line 1643
    goto :goto_e

    .line 1641
    :catch_a
    move-exception v1

    .line 1642
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1644
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_e
    return-void
.end method

.method public whitelist discoverServices(Ljava/lang/String;ILandroid/net/Network;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    .registers 8
    .param p1, "serviceType"    # Ljava/lang/String;
    .param p2, "protocolType"    # I
    .param p3, "network"    # Landroid/net/Network;
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "listener"    # Landroid/net/nsd/NsdManager$DiscoveryListener;

    .line 1600
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 1603
    new-instance v0, Landroid/net/nsd/DiscoveryRequest$Builder;

    invoke-direct {v0, p2, p1}, Landroid/net/nsd/DiscoveryRequest$Builder;-><init>(ILjava/lang/String;)V

    .line 1604
    invoke-virtual {v0, p3}, Landroid/net/nsd/DiscoveryRequest$Builder;->setNetwork(Landroid/net/Network;)Landroid/net/nsd/DiscoveryRequest$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/nsd/DiscoveryRequest$Builder;->build()Landroid/net/nsd/DiscoveryRequest;

    move-result-object v0

    .line 1605
    .local v0, "request":Landroid/net/nsd/DiscoveryRequest;
    invoke-virtual {p0, v0, p4, p5}, Landroid/net/nsd/NsdManager;->discoverServices(Landroid/net/nsd/DiscoveryRequest;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;)V

    .line 1606
    return-void

    .line 1601
    .end local v0    # "request":Landroid/net/nsd/DiscoveryRequest;
    :cond_17
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Service type cannot be empty"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist discoverServices(Ljava/lang/String;ILandroid/net/NetworkRequest;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    .registers 16
    .param p1, "serviceType"    # Ljava/lang/String;
    .param p2, "protocolType"    # I
    .param p3, "networkRequest"    # Landroid/net/NetworkRequest;
    .param p4, "executor"    # Ljava/util/concurrent/Executor;
    .param p5, "listener"    # Landroid/net/nsd/NsdManager$DiscoveryListener;

    .line 1687
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_38

    .line 1690
    const-string v0, "NetworkRequest cannot be null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 1691
    new-instance v0, Landroid/net/nsd/DiscoveryRequest$Builder;

    invoke-direct {v0, p2, p1}, Landroid/net/nsd/DiscoveryRequest$Builder;-><init>(ILjava/lang/String;)V

    .line 1692
    invoke-virtual {v0}, Landroid/net/nsd/DiscoveryRequest$Builder;->build()Landroid/net/nsd/DiscoveryRequest;

    move-result-object v1

    .line 1694
    .local v1, "discoveryRequest":Landroid/net/nsd/DiscoveryRequest;
    invoke-direct {p0, p5, p4, v1}, Landroid/net/nsd/NsdManager;->putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/net/nsd/DiscoveryRequest;)I

    move-result v2

    .line 1696
    .local v2, "baseListenerKey":I
    new-instance v3, Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;

    const/4 v9, 0x0

    move-object v4, p0

    move-object v5, p1

    move v6, p2

    move-object v7, p4

    move-object v8, p5

    .end local p1    # "serviceType":Ljava/lang/String;
    .end local p2    # "protocolType":I
    .end local p4    # "executor":Ljava/util/concurrent/Executor;
    .end local p5    # "listener":Landroid/net/nsd/NsdManager$DiscoveryListener;
    .local v5, "serviceType":Ljava/lang/String;
    .local v6, "protocolType":I
    .local v7, "executor":Ljava/util/concurrent/Executor;
    .local v8, "listener":Landroid/net/nsd/NsdManager$DiscoveryListener;
    invoke-direct/range {v3 .. v9}, Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;-><init>(Landroid/net/nsd/NsdManager;Ljava/lang/String;ILjava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;Landroid/net/nsd/NsdManager-IA;)V

    .line 1699
    .local v3, "discoveryInfo":Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;
    iget-object p1, p0, Landroid/net/nsd/NsdManager;->mPerNetworkDiscoveryMap:Landroid/util/ArrayMap;

    monitor-enter p1

    .line 1700
    :try_start_26
    iget-object p2, p0, Landroid/net/nsd/NsdManager;->mPerNetworkDiscoveryMap:Landroid/util/ArrayMap;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    invoke-virtual {p2, p4, v3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1701
    invoke-virtual {v3, p3}, Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;->start(Landroid/net/NetworkRequest;)V

    .line 1702
    monitor-exit p1

    .line 1703
    return-void

    .line 1702
    :catchall_34
    move-exception v0

    move-object p2, v0

    monitor-exit p1
    :try_end_37
    .catchall {:try_start_26 .. :try_end_37} :catchall_34

    throw p2

    .line 1688
    .end local v1    # "discoveryRequest":Landroid/net/nsd/DiscoveryRequest;
    .end local v2    # "baseListenerKey":I
    .end local v3    # "discoveryInfo":Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;
    .end local v5    # "serviceType":Ljava/lang/String;
    .end local v6    # "protocolType":I
    .end local v7    # "executor":Ljava/util/concurrent/Executor;
    .end local v8    # "listener":Landroid/net/nsd/NsdManager$DiscoveryListener;
    .restart local p1    # "serviceType":Ljava/lang/String;
    .restart local p2    # "protocolType":I
    .restart local p4    # "executor":Ljava/util/concurrent/Executor;
    .restart local p5    # "listener":Landroid/net/nsd/NsdManager$DiscoveryListener;
    :cond_38
    move-object v5, p1

    move v6, p2

    .end local p1    # "serviceType":Ljava/lang/String;
    .end local p2    # "protocolType":I
    .restart local v5    # "serviceType":Ljava/lang/String;
    .restart local v6    # "protocolType":I
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Service type cannot be empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public whitelist discoverServices(Ljava/lang/String;ILandroid/net/nsd/NsdManager$DiscoveryListener;)V
    .registers 10
    .param p1, "serviceType"    # Ljava/lang/String;
    .param p2, "protocolType"    # I
    .param p3, "listener"    # Landroid/net/nsd/NsdManager$DiscoveryListener;

    .line 1566
    const/4 v3, 0x0

    move-object v0, v3

    check-cast v0, Landroid/net/Network;

    new-instance v4, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda0;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v5, p3

    .end local p1    # "serviceType":Ljava/lang/String;
    .end local p2    # "protocolType":I
    .end local p3    # "listener":Landroid/net/nsd/NsdManager$DiscoveryListener;
    .local v1, "serviceType":Ljava/lang/String;
    .local v2, "protocolType":I
    .local v5, "listener":Landroid/net/nsd/NsdManager$DiscoveryListener;
    invoke-virtual/range {v0 .. v5}, Landroid/net/nsd/NsdManager;->discoverServices(Ljava/lang/String;ILandroid/net/Network;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$DiscoveryListener;)V

    .line 1567
    return-void
.end method

.method public whitelist registerOffloadEngine(Ljava/lang/String;JJLjava/util/concurrent/Executor;Landroid/net/nsd/OffloadEngine;)V
    .registers 15
    .param p1, "ifaceName"    # Ljava/lang/String;
    .param p2, "offloadType"    # J
    .param p4, "offloadCapability"    # J
    .param p6, "executor"    # Ljava/util/concurrent/Executor;
    .param p7, "engine"    # Landroid/net/nsd/OffloadEngine;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 458
    invoke-direct {p0, p1, p6, p7}, Landroid/net/nsd/NsdManager;->createOffloadEngineProxy(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/nsd/OffloadEngine;)Landroid/net/nsd/NsdManager$OffloadEngineProxy;

    move-result-object v2

    .line 461
    .local v2, "cbImpl":Landroid/net/nsd/NsdManager$OffloadEngineProxy;
    :try_start_4
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_6} :catch_10

    move-object v1, p1

    move-wide v5, p2

    move-wide v3, p4

    .end local p1    # "ifaceName":Ljava/lang/String;
    .end local p2    # "offloadType":J
    .end local p4    # "offloadCapability":J
    .local v1, "ifaceName":Ljava/lang/String;
    .local v3, "offloadCapability":J
    .local v5, "offloadType":J
    :try_start_9
    invoke-interface/range {v0 .. v6}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->registerOffloadEngine(Ljava/lang/String;Landroid/net/connectivity/android/net/nsd/IOffloadEngine;JJ)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_c} :catch_d

    .line 464
    goto :goto_18

    .line 462
    :catch_d
    move-exception v0

    move-object p1, v0

    goto :goto_15

    .end local v1    # "ifaceName":Ljava/lang/String;
    .end local v3    # "offloadCapability":J
    .end local v5    # "offloadType":J
    .restart local p1    # "ifaceName":Ljava/lang/String;
    .restart local p2    # "offloadType":J
    .restart local p4    # "offloadCapability":J
    :catch_10
    move-exception v0

    move-object v1, p1

    move-wide v5, p2

    move-wide v3, p4

    move-object p1, v0

    .line 463
    .end local p2    # "offloadType":J
    .end local p4    # "offloadCapability":J
    .restart local v1    # "ifaceName":Ljava/lang/String;
    .restart local v3    # "offloadCapability":J
    .restart local v5    # "offloadType":J
    .local p1, "e":Landroid/os/RemoteException;
    :goto_15
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 465
    .end local p1    # "e":Landroid/os/RemoteException;
    :goto_18
    return-void
.end method

.method public blacklist registerOffloadSession(Ljava/lang/String;JJLjava/util/concurrent/Executor;Landroid/net/nsd/OffloadEngine;)Landroid/net/nsd/OffloadSession;
    .registers 15
    .param p1, "ifaceName"    # Ljava/lang/String;
    .param p2, "offloadType"    # J
    .param p4, "offloadCapability"    # J
    .param p6, "executor"    # Ljava/util/concurrent/Executor;
    .param p7, "engine"    # Landroid/net/nsd/OffloadEngine;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 496
    invoke-direct {p0, p1, p6, p7}, Landroid/net/nsd/NsdManager;->createOffloadEngineProxy(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/net/nsd/OffloadEngine;)Landroid/net/nsd/NsdManager$OffloadEngineProxy;

    move-result-object v2

    .line 503
    .local v2, "cbImpl":Landroid/net/nsd/NsdManager$OffloadEngineProxy;
    :try_start_4
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_6} :catch_10

    move-object v1, p1

    move-wide v5, p2

    move-wide v3, p4

    .end local p1    # "ifaceName":Ljava/lang/String;
    .end local p2    # "offloadType":J
    .end local p4    # "offloadCapability":J
    .local v1, "ifaceName":Ljava/lang/String;
    .local v3, "offloadCapability":J
    .local v5, "offloadType":J
    :try_start_9
    invoke-interface/range {v0 .. v6}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->registerOffloadEngine(Ljava/lang/String;Landroid/net/connectivity/android/net/nsd/IOffloadEngine;JJ)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_c} :catch_d

    .line 506
    goto :goto_18

    .line 504
    :catch_d
    move-exception v0

    move-object p1, v0

    goto :goto_15

    .end local v1    # "ifaceName":Ljava/lang/String;
    .end local v3    # "offloadCapability":J
    .end local v5    # "offloadType":J
    .restart local p1    # "ifaceName":Ljava/lang/String;
    .restart local p2    # "offloadType":J
    .restart local p4    # "offloadCapability":J
    :catch_10
    move-exception v0

    move-object v1, p1

    move-wide v5, p2

    move-wide v3, p4

    move-object p1, v0

    .line 505
    .end local p2    # "offloadType":J
    .end local p4    # "offloadCapability":J
    .restart local v1    # "ifaceName":Ljava/lang/String;
    .restart local v3    # "offloadCapability":J
    .restart local v5    # "offloadType":J
    .local p1, "e":Landroid/os/RemoteException;
    :goto_15
    invoke-virtual {p1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 508
    .end local p1    # "e":Landroid/os/RemoteException;
    :goto_18
    new-instance p1, Landroid/net/nsd/NsdManager$1;

    invoke-direct {p1, p0, p7, v1}, Landroid/net/nsd/NsdManager$1;-><init>(Landroid/net/nsd/NsdManager;Landroid/net/nsd/OffloadEngine;Ljava/lang/String;)V

    return-object p1
.end method

.method public whitelist registerService(Landroid/net/nsd/AdvertisingRequest;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$RegistrationListener;)V
    .registers 10
    .param p1, "advertisingRequest"    # Landroid/net/nsd/AdvertisingRequest;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "listener"    # Landroid/net/nsd/NsdManager$RegistrationListener;

    .line 1491
    invoke-virtual {p1}, Landroid/net/nsd/AdvertisingRequest;->getServiceInfo()Landroid/net/nsd/NsdServiceInfo;

    move-result-object v0

    .line 1492
    .local v0, "serviceInfo":Landroid/net/nsd/NsdServiceInfo;
    invoke-virtual {p1}, Landroid/net/nsd/AdvertisingRequest;->getProtocolType()I

    move-result v1

    .line 1493
    .local v1, "protocolType":I
    invoke-static {v0}, Landroid/net/nsd/NsdManager;->checkServiceInfoForRegistration(Landroid/net/nsd/NsdServiceInfo;)V

    .line 1494
    invoke-static {v1}, Landroid/net/nsd/NsdManager;->checkProtocol(I)V

    .line 1497
    invoke-virtual {p1}, Landroid/net/nsd/AdvertisingRequest;->getFlags()J

    move-result-wide v2

    const-wide/16 v4, 0x1

    and-long/2addr v2, v4

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_20

    .line 1499
    invoke-direct {p0, p3, p2, v0}, Landroid/net/nsd/NsdManager;->updateRegisteredListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdServiceInfo;)I

    move-result v2

    .local v2, "key":I
    goto :goto_24

    .line 1501
    .end local v2    # "key":I
    :cond_20
    invoke-direct {p0, p3, p2, v0}, Landroid/net/nsd/NsdManager;->putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdServiceInfo;)I

    move-result v2

    .line 1504
    .restart local v2    # "key":I
    :goto_24
    :try_start_24
    iget-object v3, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v3, v2, p1}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->registerService(ILandroid/net/nsd/AdvertisingRequest;)V
    :try_end_29
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_29} :catch_2a

    .line 1507
    goto :goto_2e

    .line 1505
    :catch_2a
    move-exception v3

    .line 1506
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1508
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_2e
    return-void
.end method

.method public whitelist registerService(Landroid/net/nsd/NsdServiceInfo;ILandroid/net/nsd/NsdManager$RegistrationListener;)V
    .registers 5
    .param p1, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;
    .param p2, "protocolType"    # I
    .param p3, "listener"    # Landroid/net/nsd/NsdManager$RegistrationListener;

    .line 1380
    new-instance v0, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, p1, p2, v0, p3}, Landroid/net/nsd/NsdManager;->registerService(Landroid/net/nsd/NsdServiceInfo;ILjava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$RegistrationListener;)V

    .line 1381
    return-void
.end method

.method public whitelist registerService(Landroid/net/nsd/NsdServiceInfo;ILjava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$RegistrationListener;)V
    .registers 8
    .param p1, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;
    .param p2, "protocolType"    # I
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "listener"    # Landroid/net/nsd/NsdManager$RegistrationListener;

    .line 1401
    invoke-static {p1}, Landroid/net/nsd/NsdManager;->checkServiceInfoForRegistration(Landroid/net/nsd/NsdServiceInfo;)V

    .line 1402
    invoke-static {p2}, Landroid/net/nsd/NsdManager;->checkProtocol(I)V

    .line 1403
    new-instance v0, Landroid/net/nsd/AdvertisingRequest$Builder;

    invoke-direct {v0, p1, p2}, Landroid/net/nsd/AdvertisingRequest$Builder;-><init>(Landroid/net/nsd/NsdServiceInfo;I)V

    .line 1411
    .local v0, "builder":Landroid/net/nsd/AdvertisingRequest$Builder;
    invoke-direct {p0, p1, p4}, Landroid/net/nsd/NsdManager;->isSubtypeUpdateRequest(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$RegistrationListener;)Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1412
    const-wide/16 v1, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/net/nsd/AdvertisingRequest$Builder;->setFlags(J)Landroid/net/nsd/AdvertisingRequest$Builder;

    .line 1414
    :cond_16
    invoke-virtual {v0}, Landroid/net/nsd/AdvertisingRequest$Builder;->build()Landroid/net/nsd/AdvertisingRequest;

    move-result-object v1

    invoke-virtual {p0, v1, p3, p4}, Landroid/net/nsd/NsdManager;->registerService(Landroid/net/nsd/AdvertisingRequest;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$RegistrationListener;)V

    .line 1415
    return-void
.end method

.method public whitelist registerServiceInfoCallback(Landroid/net/nsd/NsdServiceInfo;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$ServiceInfoCallback;)V
    .registers 6
    .param p1, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "listener"    # Landroid/net/nsd/NsdManager$ServiceInfoCallback;

    .line 1838
    invoke-static {p1}, Landroid/net/nsd/NsdManager;->checkServiceInfoForResolution(Landroid/net/nsd/NsdServiceInfo;)V

    .line 1839
    invoke-direct {p0, p3, p2, p1}, Landroid/net/nsd/NsdManager;->putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdServiceInfo;)I

    move-result v0

    .line 1841
    .local v0, "key":I
    :try_start_7
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v1, v0, p1}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->registerServiceInfoCallback(ILandroid/net/nsd/NsdServiceInfo;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d

    .line 1844
    goto :goto_11

    .line 1842
    :catch_d
    move-exception v1

    .line 1843
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1845
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_11
    return-void
.end method

.method public whitelist resolveService(Landroid/net/nsd/NsdServiceInfo;Landroid/net/nsd/NsdManager$ResolveListener;)V
    .registers 4
    .param p1, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;
    .param p2, "listener"    # Landroid/net/nsd/NsdManager$ResolveListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1760
    new-instance v0, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {p0, p1, v0, p2}, Landroid/net/nsd/NsdManager;->resolveService(Landroid/net/nsd/NsdServiceInfo;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$ResolveListener;)V

    .line 1761
    return-void
.end method

.method public whitelist resolveService(Landroid/net/nsd/NsdServiceInfo;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdManager$ResolveListener;)V
    .registers 6
    .param p1, "serviceInfo"    # Landroid/net/nsd/NsdServiceInfo;
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "listener"    # Landroid/net/nsd/NsdManager$ResolveListener;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1780
    invoke-static {p1}, Landroid/net/nsd/NsdManager;->checkServiceInfoForResolution(Landroid/net/nsd/NsdServiceInfo;)V

    .line 1781
    invoke-direct {p0, p3, p2, p1}, Landroid/net/nsd/NsdManager;->putListener(Ljava/lang/Object;Ljava/util/concurrent/Executor;Landroid/net/nsd/NsdServiceInfo;)I

    move-result v0

    .line 1783
    .local v0, "key":I
    :try_start_7
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v1, v0, p1}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->resolveService(ILandroid/net/nsd/NsdServiceInfo;)V
    :try_end_c
    .catch Landroid/os/RemoteException; {:try_start_7 .. :try_end_c} :catch_d

    .line 1786
    goto :goto_11

    .line 1784
    :catch_d
    move-exception v1

    .line 1785
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1787
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_11
    return-void
.end method

.method public whitelist stopServiceDiscovery(Landroid/net/nsd/NsdManager$DiscoveryListener;)V
    .registers 6
    .param p1, "listener"    # Landroid/net/nsd/NsdManager$DiscoveryListener;

    .line 1726
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/net/nsd/NsdManager;->getListenerKey(Ljava/lang/Object;Z)I

    move-result v0

    .line 1727
    .local v0, "id":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    return-void

    .line 1729
    :cond_9
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mPerNetworkDiscoveryMap:Landroid/util/ArrayMap;

    monitor-enter v1

    .line 1730
    :try_start_c
    iget-object v2, p0, Landroid/net/nsd/NsdManager;->mPerNetworkDiscoveryMap:Landroid/util/ArrayMap;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;

    .line 1731
    .local v2, "info":Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;
    if-eqz v2, :cond_1f

    .line 1732
    invoke-virtual {v2}, Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;->requestStop()V

    .line 1733
    monitor-exit v1

    return-void

    .line 1735
    .end local v2    # "info":Landroid/net/nsd/NsdManager$PerNetworkDiscoveryTracker;
    :cond_1f
    monitor-exit v1
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_2b

    .line 1737
    :try_start_20
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v1, v0}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->stopDiscovery(I)V
    :try_end_25
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_25} :catch_26

    .line 1740
    goto :goto_2a

    .line 1738
    :catch_26
    move-exception v1

    .line 1739
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1741
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_2a
    return-void

    .line 1735
    :catchall_2b
    move-exception v2

    :try_start_2c
    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_2b

    throw v2
.end method

.method public whitelist stopServiceResolution(Landroid/net/nsd/NsdManager$ResolveListener;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/nsd/NsdManager$ResolveListener;

    .line 1807
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/net/nsd/NsdManager;->getListenerKey(Ljava/lang/Object;Z)I

    move-result v0

    .line 1808
    .local v0, "id":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    return-void

    .line 1810
    :cond_9
    :try_start_9
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v1, v0}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->stopResolution(I)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_f

    .line 1813
    goto :goto_13

    .line 1811
    :catch_f
    move-exception v1

    .line 1812
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1814
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_13
    return-void
.end method

.method public whitelist unregisterOffloadEngine(Landroid/net/nsd/OffloadEngine;)V
    .registers 6
    .param p1, "engine"    # Landroid/net/nsd/OffloadEngine;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 603
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 605
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mOffloadEngines:Ljava/util/ArrayList;

    monitor-enter v0

    .line 606
    :try_start_6
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mOffloadEngines:Ljava/util/ArrayList;

    new-instance v2, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda2;

    invoke-direct {v2, p1}, Landroid/net/nsd/NsdManager$$ExternalSyntheticLambda2;-><init>(Landroid/net/nsd/OffloadEngine;)V

    invoke-static {v1, v2}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->indexOf(Ljava/util/List;Ljava/util/function/Predicate;)I

    move-result v1

    .line 608
    .local v1, "index":I
    if-ltz v1, :cond_27

    .line 611
    iget-object v2, p0, Landroid/net/nsd/NsdManager;->mOffloadEngines:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/nsd/NsdManager$OffloadEngineProxy;

    .line 612
    .end local v1    # "index":I
    .local v2, "cbImpl":Landroid/net/nsd/NsdManager$OffloadEngineProxy;
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_6 .. :try_end_1c} :catchall_2f

    .line 615
    :try_start_1c
    iget-object v0, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v0, v2}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->unregisterOffloadEngine(Landroid/net/connectivity/android/net/nsd/IOffloadEngine;)V
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_21} :catch_22

    .line 618
    goto :goto_26

    .line 616
    :catch_22
    move-exception v0

    .line 617
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 619
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_26
    return-void

    .line 609
    .end local v2    # "cbImpl":Landroid/net/nsd/NsdManager$OffloadEngineProxy;
    .restart local v1    # "index":I
    :cond_27
    :try_start_27
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "This engine is not registered"

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/nsd/NsdManager;
    .end local p1    # "engine":Landroid/net/nsd/OffloadEngine;
    throw v2

    .line 612
    .end local v1    # "index":I
    .restart local p0    # "this":Landroid/net/nsd/NsdManager;
    .restart local p1    # "engine":Landroid/net/nsd/OffloadEngine;
    :catchall_2f
    move-exception v1

    monitor-exit v0
    :try_end_31
    .catchall {:try_start_27 .. :try_end_31} :catchall_2f

    throw v1
.end method

.method public whitelist unregisterService(Landroid/net/nsd/NsdManager$RegistrationListener;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/nsd/NsdManager$RegistrationListener;

    .line 1528
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/net/nsd/NsdManager;->getListenerKey(Ljava/lang/Object;Z)I

    move-result v0

    .line 1529
    .local v0, "id":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    return-void

    .line 1531
    :cond_9
    :try_start_9
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v1, v0}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->unregisterService(I)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_f

    .line 1534
    goto :goto_13

    .line 1532
    :catch_f
    move-exception v1

    .line 1533
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1535
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_13
    return-void
.end method

.method public whitelist unregisterServiceInfoCallback(Landroid/net/nsd/NsdManager$ServiceInfoCallback;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/nsd/NsdManager$ServiceInfoCallback;

    .line 1864
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Landroid/net/nsd/NsdManager;->getListenerKey(Ljava/lang/Object;Z)I

    move-result v0

    .line 1865
    .local v0, "id":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_9

    return-void

    .line 1867
    :cond_9
    :try_start_9
    iget-object v1, p0, Landroid/net/nsd/NsdManager;->mService:Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;

    invoke-interface {v1, v0}, Landroid/net/connectivity/android/net/nsd/INsdServiceConnector;->unregisterServiceInfoCallback(I)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_f

    .line 1870
    goto :goto_13

    .line 1868
    :catch_f
    move-exception v1

    .line 1869
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {v1}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    .line 1871
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_13
    return-void
.end method
