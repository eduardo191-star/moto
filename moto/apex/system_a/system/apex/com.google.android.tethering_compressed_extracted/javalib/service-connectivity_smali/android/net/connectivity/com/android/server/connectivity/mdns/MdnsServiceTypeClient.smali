.class public Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;
.super Ljava/lang/Object;
.source "MdnsServiceTypeClient.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;,
        Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QuerySentResult;
    }
.end annotation


# static fields
.field private static final DBG:Z

.field static final EVENT_QUERY_RESULT:I = 0x2

.field static final EVENT_REMOVE_EXPIRED_SERVICES:I = 0x3

.field static final EVENT_START_QUERYTASK:I = 0x1

.field private static final TAG:Ljava/lang/String; = "MdnsServiceTypeClient"


# instance fields
.field private final cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

.field private final clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

.field private currentSessionId:J

.field private final dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

.field private final executor:Ljava/util/concurrent/ScheduledExecutorService;

.field private final featureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

.field private final handler:Landroid/os/Handler;

.field private lastSentTime:J

.field private final listeners:Landroid/util/ArrayMap;

.field private final mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

.field private final offloadCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

.field private final offloadInfo:Landroid/util/ArrayMap;

.field private final removeServiceAfterTtlExpires:Z

.field private final responseDecoder:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;

.field private final scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

.field private searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

.field private final serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

.field private final serviceExpiredCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;

.field private final serviceType:Ljava/lang/String;

.field private final serviceTypeLabels:[Ljava/lang/String;

.field private final sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

.field private final socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

.field private final socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;


# direct methods
.method public static synthetic $r8$lambda$tQZwoMLMpch0x1aIkPnJ7vQaNZ4(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)Z
    .registers 2

    .line 995
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/DnsUtils;->equalsIgnoreDnsCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetcacheKey(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetclock(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetcurrentSessionId(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->currentSessionId:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetdependencies(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetexecutor(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Ljava/util/concurrent/ScheduledExecutorService;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->executor:Ljava/util/concurrent/ScheduledExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfeatureFlags(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->featureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethandler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastSentTime(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->lastSentTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetlisteners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/util/ArrayMap;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmdnsQueryScheduler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetscheduler(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchOptions(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetserviceCache(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetserviceType(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceType:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsharedLog(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/net/module/util/SharedLog;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocketClient(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocketKey(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputlastSentTime(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->lastSentTime:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetAllDiscoverySubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Ljava/util/Set;
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getAllDiscoverySubtypes()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetExistingServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getExistingServices()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetMinRemainingTtl(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;J)J
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getMinRemainingTtl(J)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$mmakeResponsesForResolve(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->makeResponsesForResolve(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyRemovedServiceToListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->notifyRemovedServiceToListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetDelayedTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->setDelayedTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtryRemoveServiceAfterTtlExpires(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->tryRemoveServiceAfterTtlExpires()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smcalculateTimeToNextTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)J
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->calculateTimeToNextTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smneedSendDiscoveryQueries(Landroid/util/ArrayMap;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->needSendDiscoveryQueries(Landroid/util/ArrayMap;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 76
    sget-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;->DBG:Z

    sput-boolean v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->DBG:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Ljava/util/concurrent/ScheduledExecutorService;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;Z)V
    .registers 24

    .line 482
    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-direct {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;-><init>()V

    new-instance v8, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    invoke-direct {v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;-><init>()V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object/from16 v3, p3

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    move/from16 v12, p10

    invoke-direct/range {v0 .. v12}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;-><init>(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Ljava/util/concurrent/ScheduledExecutorService;Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;Z)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Ljava/util/concurrent/ScheduledExecutorService;Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;Z)V
    .registers 15

    .line 499
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$1;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceExpiredCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;

    .line 112
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    .line 119
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->offloadInfo:Landroid/util/ArrayMap;

    .line 121
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConfigs;->removeServiceAfterTtlExpires()Z

    move-result v0

    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->removeServiceAfterTtlExpires:Z

    const-wide/16 v0, 0x0

    .line 132
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->currentSessionId:J

    .line 500
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceType:Ljava/lang/String;

    .line 501
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketClient:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;

    .line 502
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->executor:Ljava/util/concurrent/ScheduledExecutorService;

    .line 503
    const-string p2, "\\."

    invoke-static {p1, p2}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceTypeLabels:[Ljava/lang/String;

    .line 504
    new-instance p3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;

    invoke-direct {p3, p4, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;[Ljava/lang/String;)V

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->responseDecoder:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;

    .line 505
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 506
    iput-object p5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 507
    iput-object p6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 508
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;

    invoke-direct {p2, p0, p7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTaskHandler;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/os/Looper;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    .line 509
    iput-object p8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    .line 510
    iput-object p9, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    const/4 p3, 0x0

    if-nez p12, :cond_51

    .line 511
    new-instance p4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    invoke-direct {p4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;-><init>()V

    goto :goto_52

    :cond_51
    move-object p4, p3

    :goto_52
    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    .line 512
    new-instance p4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    invoke-direct {p4, p1, p5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;-><init>(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    .line 513
    iput-object p10, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->featureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    .line 514
    invoke-virtual {p10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isAccurateDelayCallbackEnabled()Z

    move-result p1

    if-eqz p1, :cond_67

    .line 515
    invoke-virtual {p8, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;->createScheduler(Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    move-result-object p3

    :cond_67
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    .line 516
    iput-object p11, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->offloadCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    return-void
.end method

.method private static calculateTimeToNextTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)J
    .registers 5

    .line 1153
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->timeToRun:J

    sub-long/2addr v0, p1

    const-wide/16 p0, 0x0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    return-wide p0
.end method

.method private getAllDiscoverySubtypes()Ljava/util/Set;
    .registers 4

    .line 706
    invoke-static {}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->newSet()Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    .line 707
    :goto_5
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_21

    .line 708
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    .line 709
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getSubtypes()Ljava/util/List;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_21
    return-object v0
.end method

.method private getDiscoveryOffloadInfo()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;
    .registers 6

    .line 546
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    const/4 v1, 0x0

    .line 547
    :goto_6
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    const-string v3, ""

    if-ge v1, v2, :cond_37

    .line 548
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->mDiscoveryOffloadInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    .line 549
    iget-object v4, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_23

    goto :goto_34

    .line 554
    :cond_23
    iget-object v4, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->subtypes:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2f

    .line 555
    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_34

    .line 557
    :cond_2f
    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->subtypes:Ljava/util/List;

    invoke-interface {v0, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :goto_34
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 562
    :cond_37
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_4a

    .line 563
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceType:Ljava/lang/String;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-direct {v1, v3, p0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    return-object v1

    :cond_4a
    const/4 p0, 0x0

    return-object p0
.end method

.method private getExistingServices()Ljava/util/List;
    .registers 3

    .line 534
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->featureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->isQueryWithKnownAnswerEnabled()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 535
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Ljava/util/List;

    move-result-object p0

    return-object p0

    .line 536
    :cond_12
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    return-object p0
.end method

.method private getMinRemainingTtl(J)J
    .registers 12

    .line 1133
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide v0, 0x7fffffffffffffffL

    move-wide v2, v0

    :cond_13
    :goto_13
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const-wide/16 v5, 0x0

    if-eqz v4, :cond_3b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 1135
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->isComplete()Z

    move-result v7

    if-nez v7, :cond_28

    goto :goto_13

    .line 1139
    :cond_28
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getRemainingTTL(J)J

    move-result-wide v7

    cmp-long v4, v7, v5

    if-gtz v4, :cond_35

    return-wide v5

    :cond_35
    cmp-long v4, v7, v2

    if-gez v4, :cond_13

    move-wide v2, v7

    goto :goto_13

    :cond_3b
    cmp-long p0, v2, v0

    if-nez p0, :cond_40

    return-wide v5

    :cond_40
    return-wide v2
.end method

.method private makeResponsesForResolve(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;
    .registers 13

    .line 988
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 989
    :goto_7
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_6b

    .line 990
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    iget-object v3, v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getResolveInstanceName()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_20

    goto :goto_68

    .line 994
    :cond_20
    new-instance v4, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v4}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->any(Ljava/util/List;Ljava/util/function/Predicate;)Z

    move-result v4

    if-eqz v4, :cond_2c

    goto :goto_68

    .line 1002
    :cond_2c
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    invoke-virtual {v4, v3, v5, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getCachedService(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    move-result-object v4

    if-nez v4, :cond_65

    .line 1005
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceTypeLabels:[Ljava/lang/String;

    array-length v5, v5

    add-int/lit8 v5, v5, 0x1

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 1007
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1008
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceTypeLabels:[Ljava/lang/String;

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 1009
    new-instance v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    new-array v3, v1, [Ljava/lang/String;

    .line 1010
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, [Ljava/lang/String;

    .line 1011
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceIndex()I

    move-result v9

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getNetwork()Landroid/net/Network;

    move-result-object v10

    const-wide/16 v6, 0x0

    invoke-direct/range {v5 .. v10}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;-><init>(J[Ljava/lang/String;ILandroid/net/Network;)V

    move-object v4, v5

    .line 1013
    :cond_65
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_68
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_6b
    return-object v0
.end method

.method private static needSendDiscoveryQueries(Landroid/util/ArrayMap;)Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 1021
    :goto_2
    invoke-virtual {p0}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_1b

    .line 1022
    invoke-virtual {p0, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getResolveInstanceName()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_18

    const/4 p0, 0x1

    return p0

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1b
    return v0
.end method

.method private notifyRemovedServiceToListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;I)V
    .registers 10

    .line 863
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_8

    goto/16 :goto_93

    :cond_8
    const/4 v1, 0x0

    .line 868
    :goto_9
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_93

    .line 869
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    .line 870
    iget-object v3, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    .line 871
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getResolveInstanceName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    .line 872
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getSubtypes()Ljava/util/List;

    move-result-object v4

    .line 870
    invoke-static {p1, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->responseMatchesInstanceNameAndSubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Ljava/lang/String;Ljava/util/Collection;)Z

    move-result v3

    if-nez v3, :cond_2c

    goto :goto_8f

    .line 876
    :cond_2c
    invoke-virtual {v2, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->unsetServiceDiscovered(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_33

    goto :goto_8f

    .line 881
    :cond_33
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    .line 882
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceTypeLabels:[Ljava/lang/String;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 883
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 882
    invoke-static {p1, v3, v4, v5, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->buildMdnsServiceInfoFromResponse(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;[Ljava/lang/String;JLandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    move-result-object v3

    .line 885
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->isComplete()Z

    move-result v4

    if-eqz v4, :cond_6f

    .line 886
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->getServiceRemovedMessage(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ". onServiceRemoved: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 888
    invoke-interface {v2, v3, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;->onServiceRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V

    .line 890
    :cond_6f
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsConstants;->getServiceRemovedMessage(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ". onServiceNameRemoved: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 892
    invoke-interface {v2, v3, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;->onServiceNameRemoved(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;I)V

    :goto_8f
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_9

    :cond_93
    :goto_93
    return-void
.end method

.method private onGoodbyeReceived(Ljava/lang/String;)V
    .registers 4

    .line 972
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    .line 973
    invoke-virtual {v0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->removeService(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    move-result-object p1

    if-nez p1, :cond_b

    return-void

    :cond_b
    const/4 v0, 0x2

    .line 977
    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->notifyRemovedServiceToListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;I)V

    return-void
.end method

.method private onResponseModified(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V
    .registers 13

    .line 912
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v0

    .line 913
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getCachedService(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    move-result-object v1

    const/4 v2, 0x1

    if-nez v1, :cond_12

    move v4, v2

    goto :goto_13

    :cond_12
    move v4, v3

    :goto_13
    if-eqz v4, :cond_20

    if-eqz v0, :cond_1e

    .line 920
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    invoke-virtual {v1, v2, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->addOrUpdateService(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    :cond_1e
    move v2, v3

    goto :goto_33

    .line 923
    :cond_20
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->isComplete()Z

    move-result v1

    .line 924
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    invoke-virtual {v5, v6, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->addOrUpdateService(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    .line 925
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->isComplete()Z

    move-result v5

    if-nez v1, :cond_1e

    if-eqz v5, :cond_1e

    .line 928
    :goto_33
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    .line 931
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 932
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->isComplete()Z

    move-result v6

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    filled-new-array {v0, v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v4

    .line 928
    const-string v5, "Handling response from service: %s, newInCache: %b, serviceBecomesComplete: %b, responseIsComplete: %b"

    invoke-static {v5, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->i(Ljava/lang/String;)V

    .line 933
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceTypeLabels:[Ljava/lang/String;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 934
    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 933
    invoke-static {p1, v1, v4, v5, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->buildMdnsServiceInfoFromResponse(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;[Ljava/lang/String;JLandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    move-result-object v1

    move v4, v3

    .line 936
    :goto_61
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v5}, Landroid/util/ArrayMap;->size()I

    move-result v5

    if-ge v4, v5, :cond_10b

    .line 941
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    .line 942
    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    iget-object v5, v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getResolveInstanceName()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    .line 943
    invoke-virtual {v6, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    iget-object v6, v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getSubtypes()Ljava/util/List;

    move-result-object v6

    .line 941
    invoke-static {p1, v5, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->responseMatchesInstanceNameAndSubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Ljava/lang/String;Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_8d

    goto/16 :goto_107

    .line 946
    :cond_8d
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    .line 947
    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v6, v4}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    .line 948
    invoke-virtual {v6, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->setServiceDiscovered(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b9

    .line 950
    iget-object v8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "onServiceNameDiscovered: "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 951
    invoke-interface {v5, v1, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;->onServiceNameDiscovered(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    .line 954
    :cond_b9
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->isComplete()Z

    move-result v8

    if-eqz v8, :cond_107

    if-nez v7, :cond_db

    if-eqz v2, :cond_c4

    goto :goto_db

    .line 959
    :cond_c4
    iget-object v7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "onServiceUpdated: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 960
    invoke-interface {v5, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;->onServiceUpdated(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;)V

    goto :goto_f1

    .line 956
    :cond_db
    :goto_db
    iget-object v7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "onServiceFound: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 957
    invoke-interface {v5, v1, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;->onServiceFound(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    .line 963
    :goto_f1
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceHost()[Ljava/lang/String;

    move-result-object v5

    .line 962
    invoke-static {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->labelsToString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->updateDiscoveryOffloadHostname(Ljava/lang/String;)V

    .line 964
    iget-object v5, v6, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->mDiscoveryOffloadInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    iget-object v6, v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    invoke-direct {p0, v6, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->updateOffloadInfo(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;)V

    :cond_107
    :goto_107
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_61

    :cond_10b
    return-void
.end method

.method private removeScheduledTask()V
    .registers 5

    .line 730
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    .line 731
    invoke-interface {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;->removeDelayedMessage(I)V

    goto :goto_10

    .line 733
    :cond_9
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-virtual {v0, v2, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;->removeMessages(Landroid/os/Handler;I)V

    .line 735
    :goto_10
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Remove EVENT_START_QUERYTASK, current session: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->currentSessionId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 737
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->currentSessionId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->currentSessionId:J

    return-void
.end method

.method private scheduleInitialQuery(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Z)V
    .registers 22

    move-object/from16 v1, p0

    .line 657
    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->removeScheduledTask()V

    .line 659
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getQueryMode()I

    move-result v0

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne v0, v2, :cond_12

    if-eqz p2, :cond_12

    move/from16 v16, v3

    goto :goto_15

    :cond_12
    const/4 v0, 0x0

    move/from16 v16, v0

    :goto_15
    if-nez v16, :cond_1c

    .line 662
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->cancelScheduledRun()V

    .line 664
    :cond_1c
    new-instance v5, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;

    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getQueryMode()I

    move-result v0

    invoke-direct {v5, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;-><init>(I)V

    .line 665
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    .line 666
    iget-wide v8, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->lastSentTime:J

    const-wide/16 v10, 0x0

    cmp-long v0, v8, v10

    if-nez v0, :cond_35

    .line 667
    iput-wide v6, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->lastSentTime:J

    .line 669
    :cond_35
    invoke-direct {v1, v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getMinRemainingTtl(J)J

    move-result-wide v8

    if-eqz p2, :cond_84

    .line 671
    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    iget-wide v10, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->lastSentTime:J

    iget-wide v12, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->currentSessionId:J

    .line 678
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getQueryMode()I

    move-result v14

    .line 679
    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->numOfQueriesBeforeBackoff()I

    move-result v15

    move-wide/from16 v17, v8

    move-wide v8, v6

    move-wide/from16 v6, v17

    .line 672
    invoke-virtual/range {v4 .. v16}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->scheduleNextRun(Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;JJJJIIZ)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    move-result-object v0

    move-wide v6, v8

    .line 682
    invoke-static {v0, v6, v7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->calculateTimeToNextTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)J

    move-result-wide v4

    .line 683
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    iget-wide v6, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->sessionId:J

    .line 684
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v7

    filled-new-array {v6, v7}, [Ljava/lang/Object;

    move-result-object v6

    .line 683
    const-string v7, "Schedule a query. Next run: sessionId: %d, in %d ms"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 685
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    if-eqz v2, :cond_78

    .line 686
    invoke-direct {v1, v0, v4, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->setDelayedTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)V

    return-void

    .line 688
    :cond_78
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    .line 690
    invoke-virtual {v1, v3, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 688
    invoke-virtual {v2, v1, v0, v4, v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;->sendMessageDelayed(Landroid/os/Handler;Landroid/os/Message;J)V

    return-void

    .line 694
    :cond_84
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    invoke-direct {v1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->makeResponsesForResolve(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;

    move-result-object v3

    .line 695
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;

    iget-object v4, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    iget-wide v10, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->currentSessionId:J

    .line 696
    invoke-virtual/range {v4 .. v11}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->scheduleFirstRun(Landroid/net/connectivity/com/android/server/connectivity/mdns/QueryTaskConfig;JJJ)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    move-result-object v2

    .line 698
    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getAllDiscoverySubtypes()Ljava/util/Set;

    move-result-object v4

    iget-object v5, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-static {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->needSendDiscoveryQueries(Landroid/util/ArrayMap;)Z

    move-result v5

    .line 699
    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getExistingServices()Ljava/util/List;

    move-result-object v6

    invoke-virtual/range {p1 .. p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->onlyUseIpv6OnIpv6OnlyNetworks()Z

    move-result v7

    iget-object v8, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$QueryTask;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;Ljava/util/Collection;Ljava/util/Collection;ZLjava/util/Collection;ZLandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V

    .line 701
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->executor:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v1, v0}, Ljava/util/concurrent/ScheduledExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

.method private setDelayedTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)V
    .registers 13

    .line 540
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;->removeDelayedMessage(I)V

    .line 541
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x1

    move-object v6, p1

    move-wide v7, p2

    invoke-interface/range {v2 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;->sendDelayedMessage(IIILjava/lang/Object;J)Z

    return-void
.end method

.method private shouldRemoveServiceAfterTtlExpires()Z
    .registers 3

    .line 981
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->removeServiceAfterTtlExpires:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 984
    :cond_6
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    if-eqz p0, :cond_11

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->removeExpiredService()Z

    move-result p0

    if-eqz p0, :cond_11

    return v1

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method private shutDown()V
    .registers 3

    .line 523
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->unregisterServiceExpiredCallback(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)V

    .line 524
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    if-eqz v0, :cond_13

    .line 525
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->removeScheduledTask()V

    .line 526
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->cancelScheduledRun()V

    .line 528
    :cond_13
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    if-eqz p0, :cond_1a

    .line 529
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;->close()V

    :cond_1a
    return-void
.end method

.method private tryRemoveServiceAfterTtlExpires()V
    .registers 7

    .line 1030
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->shouldRemoveServiceAfterTtlExpires()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_4a

    .line 1032
    :cond_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Ljava/util/List;

    move-result-object v0

    .line 1033
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 1034
    :cond_14
    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4a

    .line 1035
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 1036
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->hasServiceRecord()Z

    move-result v2

    if-eqz v2, :cond_14

    .line 1037
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    move-result-object v2

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 1038
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->getRemainingTTL(J)J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-nez v2, :cond_14

    .line 1039
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    invoke-virtual {v2, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->removeService(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    const/4 v2, 0x3

    .line 1040
    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->notifyRemovedServiceToListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;I)V

    goto :goto_14

    :cond_4a
    :goto_4a
    return-void
.end method

.method private updateOffloadInfo(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;)V
    .registers 7

    .line 572
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->featureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    iget-boolean v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;->mIsSelectiveMdnsResponseOffloadEnabled:Z

    if-nez v0, :cond_7

    goto :goto_43

    .line 575
    :cond_7
    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_14

    .line 578
    :cond_10
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getDiscoveryOffloadInfo()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    move-result-object p2

    .line 581
    :goto_14
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->offloadInfo:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    .line 594
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->offloadInfo:Landroid/util/ArrayMap;

    const-wide/16 v2, 0xc

    if-nez p2, :cond_37

    .line 583
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_43

    .line 585
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->offloadCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 586
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    .line 587
    invoke-static {v0, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->createOffloadServiceInfoFromDiscoveryOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;J)Landroid/net/nsd/OffloadServiceInfo;

    move-result-object p2

    .line 585
    invoke-interface {p1, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;->onOffloadStop(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;)V

    return-void

    .line 594
    :cond_37
    invoke-virtual {v1, p1, p2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v0, :cond_44

    .line 595
    invoke-virtual {v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_43

    goto :goto_44

    :cond_43
    :goto_43
    return-void

    .line 596
    :cond_44
    :goto_44
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->offloadCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 597
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceName()Ljava/lang/String;

    move-result-object p0

    .line 598
    invoke-static {p2, v2, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->createOffloadServiceInfoFromDiscoveryOffload(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;J)Landroid/net/nsd/OffloadServiceInfo;

    move-result-object p2

    .line 596
    invoke-interface {p1, p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;->onOffloadStartOrUpdate(Ljava/lang/String;Landroid/net/nsd/OffloadServiceInfo;)V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 4

    .line 1174
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 1175
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ServiceTypeClient: Type{"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "} "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " with "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    .line 1176
    invoke-virtual {p0}, Landroid/util/ArrayMap;->size()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " listeners."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1175
    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method public getAllDiscoveryOffloadInfos()Ljava/util/Set;
    .registers 2

    .line 1164
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 1165
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    .line 1166
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->offloadInfo:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public getCacheKey()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;
    .registers 1

    .line 726
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    return-object p0
.end method

.method public getExecutor()Ljava/util/concurrent/ScheduledExecutorService;
    .registers 1

    .line 718
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->executor:Ljava/util/concurrent/ScheduledExecutorService;

    return-object p0
.end method

.method public notifySocketDestroyed()V
    .registers 4

    .line 898
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 899
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_23

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 901
    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->notifyRemovedServiceToListeners(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;I)V

    goto :goto_12

    .line 904
    :cond_23
    :goto_23
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_41

    .line 905
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    .line 906
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->mDiscoveryOffloadInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->updateOffloadInfo(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;)V

    goto :goto_23

    .line 908
    :cond_41
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->shutDown()V

    return-void
.end method

.method public declared-synchronized onFailedToParseMdnsResponse(II)V
    .registers 5

    monitor-enter p0

    .line 855
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    const/4 v0, 0x0

    .line 856
    :goto_7
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_1f

    .line 857
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;

    invoke-interface {v1, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;->onFailedToParseMdnsResponse(II)V
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_1d

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :catchall_1d
    move-exception p1

    goto :goto_21

    .line 859
    :cond_1f
    monitor-exit p0

    return-void

    :goto_21
    :try_start_21
    monitor-exit p0
    :try_end_22
    .catchall {:try_start_21 .. :try_end_22} :catchall_1d

    throw p1
.end method

.method public processProxyOffloadEngineResponse(Landroid/net/nsd/NsdServiceInfo;Z)V
    .registers 10

    .line 768
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 769
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v4

    .line 770
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->featureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-object v1, p1

    move v2, p2

    invoke-static/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->convertNsdServiceInfoToMdnsResponse(Landroid/net/nsd/NsdServiceInfo;ZLandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;JLandroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    move-result-object p1

    if-nez p1, :cond_18

    return-void

    .line 776
    :cond_18
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->isGoodbye()Z

    move-result p2

    if-eqz p2, :cond_26

    .line 777
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->onGoodbyeReceived(Ljava/lang/String;)V

    return-void

    .line 779
    :cond_26
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->onResponseModified(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    return-void
.end method

.method public declared-synchronized processResponse(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)V
    .registers 14

    monitor-enter p0

    .line 788
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 792
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Ljava/util/List;

    move-result-object v0

    .line 794
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 795
    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->makeResponsesForResolve(Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Ljava/util/List;

    move-result-object v1

    .line 796
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1c
    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 798
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v4

    .line 797
    invoke-static {v0, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->findMatchedResponse(Ljava/util/List;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    move-result-object v4

    if-nez v4, :cond_1c

    .line 799
    invoke-interface {v5, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :catchall_36
    move-exception v0

    move-object p1, v0

    goto/16 :goto_109

    .line 802
    :cond_3a
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->responseDecoder:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;

    .line 804
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getInterfaceIndex()I

    move-result v6

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;->getNetwork()Landroid/net/Network;

    move-result-object v7

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->featureFlags:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;

    move-object v4, p1

    .line 803
    invoke-virtual/range {v3 .. v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponseDecoder;->augmentResponses(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsPacket;Ljava/util/Collection;ILandroid/net/Network;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/util/Pair;

    move-result-object p1

    .line 806
    iget-object p2, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/util/Set;

    .line 807
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    .line 809
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    :cond_57
    :goto_57
    if-ge v2, v1, :cond_a1

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 810
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v4

    .line 811
    invoke-interface {p2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_79

    .line 812
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->isGoodbye()Z

    move-result v5

    if-eqz v5, :cond_75

    .line 813
    invoke-direct {p0, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->onGoodbyeReceived(Ljava/lang/String;)V

    goto :goto_57

    .line 815
    :cond_75
    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->onResponseModified(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    goto :goto_57

    .line 817
    :cond_79
    invoke-static {v0, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->findMatchedResponse(Ljava/util/List;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    move-result-object v5

    if-eqz v5, :cond_57

    .line 820
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    invoke-virtual {v5, v6, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->addOrUpdateService(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;)V

    .line 821
    sget-boolean v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->DBG:Z

    if-eqz v3, :cond_57

    .line 822
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Update the last receipt time for service:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->v(Ljava/lang/String;)V

    goto :goto_57

    .line 827
    :cond_a1
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    const/4 p2, 0x1

    if-eqz p1, :cond_ab

    .line 828
    invoke-interface {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;->hasDelayedMessage(I)Z

    move-result p1

    goto :goto_b3

    .line 829
    :cond_ab
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-virtual {p1, v0, p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;->hasMessages(Landroid/os/Handler;I)Z

    move-result p1

    :goto_b3
    if-eqz p1, :cond_107

    .line 831
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v1

    .line 832
    invoke-direct {p0, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->getMinRemainingTtl(J)J

    move-result-wide v3

    .line 833
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    iget-wide v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->lastSentTime:J

    iget-wide v7, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->currentSessionId:J

    const-wide/16 v9, 0x1

    add-long/2addr v7, v9

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    .line 836
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->numOfQueriesBeforeBackoff()I

    move-result v9

    .line 834
    invoke-virtual/range {v0 .. v9}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;->maybeRescheduleCurrentRun(JJJJI)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;

    move-result-object p1

    if-eqz p1, :cond_107

    .line 838
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->removeScheduledTask()V

    .line 839
    invoke-static {p1, v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->calculateTimeToNextTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)J

    move-result-wide v0

    .line 840
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->sharedLog:Landroid/net/connectivity/com/android/net/module/util/SharedLog;

    const-string v3, "Reschedule a query. Next run: sessionId: %d, in %d ms"

    iget-wide v4, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;->sessionId:J

    .line 841
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    .line 840
    invoke-static {v3, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/SharedLog;->log(Ljava/lang/String;)V

    .line 842
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/Scheduler;

    if-eqz v2, :cond_fc

    .line 843
    invoke-direct {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->setDelayedTask(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler$ScheduledQueryTaskArgs;J)V

    goto :goto_107

    .line 845
    :cond_fc
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->dependencies:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    .line 847
    invoke-virtual {v3, p2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 845
    invoke-virtual {v2, v3, p1, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$Dependencies;->sendMessageDelayed(Landroid/os/Handler;Landroid/os/Message;J)V
    :try_end_107
    .catchall {:try_start_1 .. :try_end_107} :catchall_36

    .line 852
    :cond_107
    :goto_107
    monitor-exit p0

    return-void

    :goto_109
    :try_start_109
    monitor-exit p0
    :try_end_10a
    .catchall {:try_start_109 .. :try_end_10a} :catchall_36

    throw p1
.end method

.method public startSendAndReceive(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;)V
    .registers 12

    .line 619
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 620
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->searchOptions:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;

    .line 622
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    .line 623
    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceType:Ljava/lang/String;

    invoke-direct {v1, p2, v0, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;Ljava/lang/String;)V

    .line 625
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v2, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v2, 0x0

    if-nez v0, :cond_78

    .line 627
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->getCachedServices(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Z)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2b
    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_78

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;

    .line 630
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getResolveInstanceName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;->getSubtypes()Ljava/util/List;

    move-result-object v6

    .line 629
    invoke-static {v3, v5, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->responseMatchesInstanceNameAndSubtypes(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;Ljava/lang/String;Ljava/util/Collection;)Z

    move-result v5

    if-nez v5, :cond_46

    goto :goto_2b

    .line 633
    :cond_46
    iget-object v5, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceTypeLabels:[Ljava/lang/String;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->clock:Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    .line 634
    invoke-virtual {v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;->elapsedRealtime()J

    move-result-wide v6

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->socketKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;

    .line 633
    invoke-static {v3, v5, v6, v7, v8}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils;->buildMdnsServiceInfoFromResponse(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;[Ljava/lang/String;JLandroid/net/connectivity/com/android/server/connectivity/mdns/SocketKey;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;

    move-result-object v5

    .line 635
    invoke-interface {p1, v5, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;->onServiceNameDiscovered(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    .line 636
    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;->getServiceInstanceName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->setServiceDiscovered(Ljava/lang/String;)Z

    .line 637
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->isComplete()Z

    move-result v6

    if-eqz v6, :cond_2b

    .line 638
    invoke-interface {p1, v5, v4}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;->onServiceFound(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceInfo;Z)V

    .line 640
    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsResponse;->getServiceRecord()Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceRecord;->getServiceHost()[Ljava/lang/String;

    move-result-object v2

    .line 639
    invoke-static {v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsRecord;->labelsToString([Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->updateDiscoveryOffloadHostname(Ljava/lang/String;)V

    move v2, v4

    goto :goto_2b

    .line 645
    :cond_78
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceCache:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->cacheKey:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->serviceExpiredCallback:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;

    invoke-virtual {p1, v0, v3}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache;->registerServiceExpiredCallback(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$CacheKey;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceCache$ServiceExpiredCallback;)V

    .line 646
    iget-object p1, v1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->mDiscoveryOffloadInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->updateOffloadInfo(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;)V

    .line 649
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->mdnsQueryScheduler:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsQueryScheduler;

    if-eqz p1, :cond_8f

    .line 650
    invoke-direct {p0, p2, v2}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->scheduleInitialQuery(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSearchOptions;Z)V

    :cond_8f
    return-void
.end method

.method public stopSendAndReceive(Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceBrowserListener;)Z
    .registers 3

    .line 748
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->handler:Landroid/os/Handler;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/HandlerUtils;->ensureRunningOnHandlerThread(Landroid/os/Handler;)V

    .line 749
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;

    if-nez p1, :cond_16

    .line 751
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result p0

    return p0

    .line 753
    :cond_16
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$ListenerInfo;->mDiscoveryOffloadInfo:Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;->serviceName:Ljava/lang/String;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->updateOffloadInfo(Ljava/lang/String;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient$DiscoveryOffloadInfo;)V

    .line 754
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 755
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->shutDown()V

    .line 757
    :cond_29
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsServiceTypeClient;->listeners:Landroid/util/ArrayMap;

    invoke-virtual {p0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result p0

    return p0
.end method
