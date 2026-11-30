.class public Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;
.super Ljava/lang/Object;
.source "SatelliteCoarseUsageMetricsCollector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;,
        Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;,
        Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;
    }
.end annotation


# static fields
.field private static final MAX_NETSTATS_BUCKET_DURATION_MS:J

.field private static final SATELLITE_TEMPLATE:Landroid/net/NetworkTemplate;

.field private static final TAG:Ljava/lang/String; = "SatelliteCoarseUsageMetricsCollector"


# instance fields
.field private mCm:Landroid/net/ConnectivityManager;

.field private final mContext:Landroid/content/Context;

.field private final mDeps:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

.field private final mHandler:Landroid/os/Handler;

.field private final mNetworkCallback:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;

.field private mNsm:Landroid/app/usage/NetworkStatsManager;

.field private final mReportedUsage:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

.field private mSatelliteBaseline:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

.field mStartTime:J


# direct methods
.method public static synthetic $r8$lambda$EgHxnU5vUPPh3pNNyq8zfi8lUPs(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->lambda$startMonitoring$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmDeps(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mDeps:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmNsm(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/app/usage/NetworkStatsManager;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mNsm:Landroid/app/usage/NetworkStatsManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmReportedUsage(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mReportedUsage:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSatelliteBaseline(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mSatelliteBaseline:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmSatelliteBaseline(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;)V
    .registers 2

    .line 0
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mSatelliteBaseline:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateStartTimestamp(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->updateStartTimestamp()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetMAX_NETSTATS_BUCKET_DURATION_MS()J
    .registers 2

    .line 0
    sget-wide v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->MAX_NETSTATS_BUCKET_DURATION_MS:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetSATELLITE_TEMPLATE()Landroid/net/NetworkTemplate;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->SATELLITE_TEMPLATE:Landroid/net/NetworkTemplate;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .registers 1

    .line 0
    sget-object v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 65
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 66
    new-instance v0, Landroid/net/NetworkTemplate$Builder;

    invoke-direct {v0}, Landroid/net/NetworkTemplate$Builder;-><init>()V

    const/16 v1, 0xa

    .line 67
    invoke-virtual {v0, v1}, Landroid/net/NetworkTemplate$Builder;->setTransportType(I)Landroid/net/NetworkTemplate$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkTemplate$Builder;->build()Landroid/net/NetworkTemplate;

    move-result-object v0

    sput-object v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->SATELLITE_TEMPLATE:Landroid/net/NetworkTemplate;

    goto :goto_1b

    :cond_18
    const/4 v0, 0x0

    .line 69
    sput-object v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->SATELLITE_TEMPLATE:Landroid/net/NetworkTemplate;

    :goto_1b
    const-wide/32 v0, 0x6ddd00

    .line 76
    sput-wide v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->MAX_NETSTATS_BUCKET_DURATION_MS:J

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 101
    new-instance v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;-><init>()V

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;-><init>(Landroid/content/Context;Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;)V
    .registers 5

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;-><init>(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector-IA;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mNetworkCallback:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;

    .line 85
    iput-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mSatelliteBaseline:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    .line 88
    new-instance v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mReportedUsage:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    .line 111
    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mContext:Landroid/content/Context;

    .line 112
    iput-object p2, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mDeps:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

    .line 113
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;->getBackgroundThreadHandler()Landroid/os/Handler;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method private handleStartMonitoring()V
    .registers 5

    .line 307
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/ConnectivityManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mCm:Landroid/net/ConnectivityManager;

    .line 312
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/usage/NetworkStatsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/usage/NetworkStatsManager;

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mNsm:Landroid/app/usage/NetworkStatsManager;

    .line 314
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->updateStartTimestamp()V

    .line 315
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mDeps:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

    iget-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mNsm:Landroid/app/usage/NetworkStatsManager;

    iget-wide v2, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mStartTime:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;->getSummary(Landroid/app/usage/NetworkStatsManager;J)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mSatelliteBaseline:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    .line 317
    new-instance v0, Landroid/net/NetworkRequest$Builder;

    invoke-direct {v0}, Landroid/net/NetworkRequest$Builder;-><init>()V

    .line 318
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->clearCapabilities()Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0xc

    .line 319
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addCapability(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    const/16 v1, 0xa

    .line 320
    invoke-virtual {v0, v1}, Landroid/net/NetworkRequest$Builder;->addTransportType(I)Landroid/net/NetworkRequest$Builder;

    move-result-object v0

    .line 321
    invoke-virtual {v0}, Landroid/net/NetworkRequest$Builder;->build()Landroid/net/NetworkRequest;

    move-result-object v0

    .line 327
    iget-object v1, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mCm:Landroid/net/ConnectivityManager;

    iget-object v2, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mNetworkCallback:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$SatelliteNetworkCallback;

    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, p0}, Landroid/net/ConnectivityManager;->registerNetworkCallback(Landroid/net/NetworkRequest;Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    return-void
.end method

.method private synthetic lambda$startMonitoring$0()V
    .registers 1

    .line 302
    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->handleStartMonitoring()V

    return-void
.end method

.method private updateStartTimestamp()V
    .registers 5

    .line 292
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mDeps:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;->getCurrentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mDeps:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$Dependencies;->getMaxBucketDuration()J

    move-result-wide v2

    sub-long/2addr v0, v2

    iput-wide v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mStartTime:J

    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;)V
    .registers 4

    .line 332
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->TAG:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 333
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Reported usage "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mReportedUsage:Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$MyStatsEntry;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 335
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/com/android/internal/util/IndentingPrintWriter;

    .line 336
    invoke-virtual {p1}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    return-void
.end method

.method public startMonitoring()V
    .registers 3

    .line 299
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 302
    iget-object v0, p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector$$ExternalSyntheticLambda0;-><init>(Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 300
    :cond_11
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    sget-object v0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " is not supported below U"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
