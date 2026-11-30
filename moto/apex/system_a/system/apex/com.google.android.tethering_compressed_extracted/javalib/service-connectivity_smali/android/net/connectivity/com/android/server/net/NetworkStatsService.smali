.class public Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
.super Landroid/net/INetworkStatsService$Stub;
.source "NetworkStatsService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DefaultNetworkStatsSettings;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DropBoxNonMonotonicObserver;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;
    }
.end annotation


# static fields
.field public static final ACTION_NETWORK_STATS_POLL:Ljava/lang/String; = "com.android.server.action.NETWORK_STATS_POLL"

.field static final BROADCAST_NETWORK_STATS_UPDATED_DELAY_MS:I = 0x3e8

.field static final LOGD:Z

.field static final LOGV:Z

.field public static final STORE_TRANSPORT_TYPES:Ljava/lang/String; = "store_transport_types"

.field public static final TRAFFICSTATS_CLIENT_RATE_LIMIT_CACHE_ENABLED_FLAG:Ljava/lang/String; = "trafficstats_client_rate_limit_cache_enabled_flag"


# instance fields
.field private mActiveIface:Ljava/lang/String;

.field private final mActiveIfaces:Landroid/util/ArrayMap;

.field private mActiveUidCounterSet:Landroid/util/SparseIntArray;

.field private final mActiveUidIfaces:Landroid/util/ArrayMap;

.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mAlertObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;

.field private final mAllMobileIfacesSinceBoot:Ljava/util/Set;

.field private final mAllWifiIfacesSinceBoot:Ljava/util/Set;

.field private final mAppUidStatsMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private final mBroadcastNetworkStatsUpdatedRateLimitEnabled:Z

.field private final mClock:Ljava/time/Clock;

.field private final mContentObserver:Landroid/database/ContentObserver;

.field private final mContentResolver:Landroid/content/ContentResolver;

.field private final mContext:Landroid/content/Context;

.field private final mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private mDefaultNetworks:[Landroid/net/Network;

.field private final mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

.field private final mEventLogger:Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;

.field private mFastDataInputFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

.field private mFastDataInputSuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

.field private mGlobalAlertBytes:J

.field private final mHandler:Landroid/os/Handler;

.field private final mIfaceStatsMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private mImportLegacyAttemptsCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

.field private mImportLegacyFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

.field private mImportLegacySuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

.field private final mInterfaceMapHelper:Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;

.field private mLastNetworkStateSnapshots:[Landroid/net/NetworkStateSnapshot;

.field private mLastStatsSessionPoll:J

.field private mLatestNetworkStatsUpdatedBroadcastScheduledTime:J

.field private final mLocationPermissionChecker:Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;

.field private volatile mMobileIfaces:[Ljava/lang/String;

.field protected mNetd:Landroid/net/connectivity/android/net/INetd;

.field private final mNetworkStatsSubscriptionsMonitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

.field private final mNonMonotonicObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DropBoxNonMonotonicObserver;

.field private final mOpenSessionCallsLock:Ljava/lang/Object;

.field private final mOpenSessionCallsPerCaller:Ljava/util/HashMap;

.field private mPersistThreshold:J

.field private mPollReceiver:Landroid/content/BroadcastReceiver;

.field private mRemovedReceiver:Landroid/content/BroadcastReceiver;

.field private final mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

.field private mShutdownReceiver:Landroid/content/BroadcastReceiver;

.field private final mSkDestroyListener:Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

.field private final mStatsDir:Ljava/io/File;

.field private final mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

.field private final mStatsLock:Ljava/lang/Object;

.field private final mStatsMapA:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private final mStatsMapB:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private final mStatsObservers:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

.field private final mStatsProviderCbList:Ljava/util/concurrent/CopyOnWriteArrayList;

.field private final mStatsProviderSem:Ljava/util/concurrent/Semaphore;

.field private final mStoreTransportTypes:Z

.field private final mSupportEventLogger:Z

.field private volatile mSystemReady:Z

.field private final mTetherListener:Landroid/net/TetheringManager$TetheringEventCallback;

.field private final mTrafficStatsRateLimitCacheClientSideConfig:Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

.field private final mUidCounterSetMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

.field private mUidOperations:Landroid/net/NetworkStats;

.field private mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

.field private mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

.field private mUserReceiver:Landroid/content/BroadcastReceiver;

.field private final mWakeLock:Landroid/os/PowerManager$WakeLock;

.field private mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

.field private mXtStatsCached:Landroid/net/NetworkStatsCollection;


# direct methods
.method public static synthetic $r8$lambda$-4iTsIgeUglT1nfUSMNWL9aeVMc(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V
    .registers 2

    .line 2672
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->mProvider:Landroid/net/netstats/provider/INetworkStatsProvider;

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Landroid/net/netstats/provider/INetworkStatsProvider;->onRequestStatsUpdate(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$00OP0PDIMOPZ8FDeUWa7ZNEkWko(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)Ljava/lang/String;
    .registers 5

    .line 3223
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p1, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->rxBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p1, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->rxPackets:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p1, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->txBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p0, p1, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->txPackets:J

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$71pJBXWOGT7yKtmYv1X_Q94RtmE(Ljava/util/Map$Entry;Ljava/util/Map$Entry;)I
    .registers 2

    .line 3015
    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$74h_Rc4AynyB2SlNzaykb0s0tI8(Landroid/net/NetworkStats;ILandroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$getNetworkStatsFromProviders$17(Landroid/net/NetworkStats;ILandroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EQNC81KVXOI3VRkqzVD7ERcNrk4(Landroid/net/connectivity/com/android/net/module/util/Struct$S64;Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;)Ljava/lang/String;
    .registers 5

    .line 3202
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "cookie="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p0, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;->val:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " tag=0x"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;->tag:J

    .line 3203
    invoke-static {v1, v2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " uid="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;->uid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JPopi3v_rvclMMxqC3BC3Qu2rws(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/com/android/server/net/StatsMapKey;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$deleteStatsMapTagData$6(ILandroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/com/android/server/net/StatsMapKey;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MhMQpjFK4rlqQ0hEAcbjRnoeDww(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/net/module/util/Struct$S64;Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$deleteKernelTagData$7(ILandroid/net/connectivity/com/android/net/module/util/Struct$S64;Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;)V

    return-void
.end method

.method public static synthetic $r8$lambda$UUN-lldEilX2Gnno1eyoUswz4HU(Landroid/net/connectivity/android/util/IndentingPrintWriter;ZLandroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V
    .registers 5

    .line 3035
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->mTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " Xt:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3036
    invoke-virtual {p0}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    const/4 v0, 0x0

    .line 3037
    invoke-virtual {p2, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->getCachedStats(I)Landroid/net/NetworkStats;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/NetworkStats;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3038
    invoke-virtual {p0}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    if-eqz p1, :cond_52

    .line 3040
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->mTag:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " Uid:"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3041
    invoke-virtual {p0}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    const/4 p1, 0x1

    .line 3042
    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->getCachedStats(I)Landroid/net/NetworkStats;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/NetworkStats;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3043
    invoke-virtual {p0}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    :cond_52
    return-void
.end method

.method public static synthetic $r8$lambda$a9CxQ9qfrIPyUycXd6JHt4GhKLw(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$new$1(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fvfzqLV_SkgJsKRtOz3uMDsiJJ4(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$new$0(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gNF-4viersV0MvHjI0RdBWfu8rc(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$dumpIfaceStatsMapLocked$16(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$iL6dJzsd3eD__4vLf8D2dm7Bh9A(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$systemReady$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$kjOCdLyLMiqGeY4JMFh1-JoQPDc(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/connectivity/com/android/server/net/StatsMapKey;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)Ljava/lang/String;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$dumpStatsMapLocked$15(Landroid/net/connectivity/com/android/server/net/StatsMapKey;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lHXo3o-JQ5rowCtBuHZIndcR7ss(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$registerGlobalAlert$4(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ltNaAGjQd9GAR8gOVAATjcU59xY(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->lambda$systemReady$2(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nUa2MCKfnojGnDxl3--NzIZ5Jto(Landroid/net/connectivity/android/util/IndentingPrintWriter;Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    .registers 3

    if-eqz p2, :cond_9

    .line 3157
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->toBase64EncodedString(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_9
    return-void
.end method

.method public static synthetic $r8$lambda$tanF--fHBzBOVuCY7idU_zTfqi0(Ljava/lang/String;JJLandroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V
    .registers 8

    .line 2855
    iget-object p5, p5, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->mProvider:Landroid/net/netstats/provider/INetworkStatsProvider;

    move-wide v0, p1

    move-object p1, p0

    move-object p0, p5

    move-wide p4, p3

    move-wide p2, v0

    invoke-interface/range {p0 .. p5}, Landroid/net/netstats/provider/INetworkStatsProvider;->onSetWarningAndLimit(Ljava/lang/String;JJ)V

    return-void
.end method

.method public static synthetic $r8$lambda$uHxEMqOEQ8LJutu-NLA4atzZSr8(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/net/module/util/Struct$U8;)Ljava/lang/String;
    .registers 4

    .line 3213
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "uid="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p0, p0, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " set="

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-short p0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;->val:S

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmActiveIface(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Ljava/lang/String;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIface:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDefaultNetworks(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)[Landroid/net/Network;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDefaultNetworks:[Landroid/net/Network;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastNetworkStateSnapshots(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)[Landroid/net/NetworkStateSnapshot;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLastNetworkStateSnapshots:[Landroid/net/NetworkStateSnapshot;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmSettings(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStatsLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUidRecorder(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmUidTagRecorder(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWakeLock(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/os/PowerManager$WakeLock;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheckAccessLevel(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Ljava/lang/String;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->checkAccessLevel(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$menforceTemplatePermissions(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;Ljava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->enforceTemplatePermissions(Landroid/net/NetworkTemplate;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleNotifyNetworkStatus(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;[Landroid/net/Network;[Landroid/net/NetworkStateSnapshot;Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->handleNotifyNetworkStatus([Landroid/net/Network;[Landroid/net/NetworkStateSnapshot;Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$minternalGetHistoryForNetwork(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;IIIIJJ)Landroid/net/NetworkStatsHistory;
    .registers 10

    .line 0
    invoke-direct/range {p0 .. p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->internalGetHistoryForNetwork(Landroid/net/NetworkTemplate;IIIIJJ)Landroid/net/NetworkStatsHistory;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$minternalGetSummaryForNetwork(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/NetworkTemplate;IJJII)Landroid/net/NetworkStats;
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p8}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->internalGetSummaryForNetwork(Landroid/net/NetworkTemplate;IJJII)Landroid/net/NetworkStats;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mperformPoll(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->performPoll(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mregisterGlobalAlert(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->registerGlobalAlert()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveUidsLocked(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;[I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->removeUidsLocked([I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mremoveUserLocked(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/os/UserHandle;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->removeUserLocked(Landroid/os/UserHandle;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshutdownLocked(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->shutdownLocked()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smnativeGetIfaceStat(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->nativeGetIfaceStat(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smnativeGetTotalStat()Landroid/net/NetworkStats$Entry;
    .registers 1

    .line 0
    invoke-static {}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->nativeGetTotalStat()Landroid/net/NetworkStats$Entry;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smnativeGetUidStat(I)Landroid/net/NetworkStats$Entry;
    .registers 1

    .line 0
    invoke-static {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->nativeGetUidStat(I)Landroid/net/NetworkStats$Entry;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 229
    const-string v0, "service-connectivity"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    const/4 v0, 0x3

    .line 233
    const-string v1, "NetworkStats"

    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGD:Z

    const/4 v0, 0x2

    .line 234
    invoke-static {v1, v0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGV:Z

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/app/AlarmManager;Landroid/os/PowerManager$WakeLock;Ljava/time/Clock;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;)V
    .registers 15

    .line 654
    invoke-direct {p0}, Landroid/net/INetworkStatsService$Stub;-><init>()V

    .line 336
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAlertObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;

    const/4 v0, 0x0

    .line 341
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyAttemptsCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 342
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacySuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 343
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 344
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputSuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 345
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 395
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    .line 398
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    .line 402
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1}, Landroid/util/ArrayMap;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    const/4 v1, 0x0

    .line 410
    new-array v2, v1, [Ljava/lang/String;

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mMobileIfaces:[Ljava/lang/String;

    .line 413
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllMobileIfacesSinceBoot:Ljava/util/Set;

    .line 417
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllWifiIfacesSinceBoot:Ljava/util/Set;

    .line 421
    new-array v2, v1, [Landroid/net/Network;

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDefaultNetworks:[Landroid/net/Network;

    .line 425
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLastNetworkStateSnapshots:[Landroid/net/NetworkStateSnapshot;

    .line 429
    new-instance v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DropBoxNonMonotonicObserver;

    invoke-direct {v2, p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DropBoxNonMonotonicObserver;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/net/connectivity/com/android/server/net/NetworkStatsService-IA;)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mNonMonotonicObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DropBoxNonMonotonicObserver;

    .line 433
    new-instance v2, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v2}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderCbList:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 436
    new-instance v2, Ljava/util/concurrent/Semaphore;

    const/4 v3, 0x1

    invoke-direct {v2, v1, v3}, Ljava/util/concurrent/Semaphore;-><init>(IZ)V

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderSem:Ljava/util/concurrent/Semaphore;

    .line 455
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidCounterSet:Landroid/util/SparseIntArray;

    .line 464
    new-instance v1, Landroid/net/NetworkStats;

    const-wide/16 v2, 0x0

    const/16 v4, 0xa

    invoke-direct {v1, v2, v3, v4}, Landroid/net/NetworkStats;-><init>(JI)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidOperations:Landroid/net/NetworkStats;

    const-wide/32 v1, 0x200000

    .line 470
    iput-wide v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPersistThreshold:J

    const-wide/high16 v1, -0x8000000000000000L

    .line 488
    iput-wide v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLatestNetworkStatsUpdatedBroadcastScheduledTime:J

    .line 504
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mOpenSessionCallsLock:Ljava/lang/Object;

    .line 511
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mOpenSessionCallsPerCaller:Ljava/util/HashMap;

    .line 2228
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$2;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$2;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mTetherListener:Landroid/net/TetheringManager$TetheringEventCallback;

    .line 2237
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$3;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$3;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPollReceiver:Landroid/content/BroadcastReceiver;

    .line 2249
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$4;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$4;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mRemovedReceiver:Landroid/content/BroadcastReceiver;

    .line 2269
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$5;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$5;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUserReceiver:Landroid/content/BroadcastReceiver;

    .line 2289
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$6;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$6;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    iput-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mShutdownReceiver:Landroid/content/BroadcastReceiver;

    .line 655
    const-string v1, "missing Context"

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object v1, p1

    check-cast v1, Landroid/content/Context;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    .line 656
    const-string v1, "missing Netd"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p2, Landroid/net/connectivity/android/net/INetd;

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    .line 657
    const-string p2, "missing AlarmManager"

    invoke-static {p3, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p2, p3

    check-cast p2, Landroid/app/AlarmManager;

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAlarmManager:Landroid/app/AlarmManager;

    .line 658
    const-string p2, "missing Clock"

    invoke-static {p5, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p2, p5

    check-cast p2, Ljava/time/Clock;

    iput-object p5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mClock:Ljava/time/Clock;

    .line 659
    const-string p2, "missing NetworkStatsSettings"

    invoke-static {p6, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p6, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    iput-object p6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 660
    const-string p2, "missing WakeLock"

    invoke-static {p4, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p2, p4

    check-cast p2, Landroid/os/PowerManager$WakeLock;

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 661
    const-string p2, "missing factory"

    invoke-static {p7, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    .line 662
    const-string p2, "missing NetworkStatsObservers"

    invoke-static {p8, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p8, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsObservers:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    .line 663
    const-string p2, "missing Dependencies"

    invoke-static {p9, p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    iput-object p9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    .line 664
    invoke-virtual {p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getOrCreateStatsDir()Ljava/io/File;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    .line 665
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p3

    if-eqz p3, :cond_196

    .line 669
    invoke-virtual {p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->makeHandlerThread()Landroid/os/HandlerThread;

    move-result-object p2

    .line 670
    invoke-virtual {p2}, Landroid/os/HandlerThread;->start()V

    .line 671
    new-instance p3, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p3, p0, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsHandler;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Landroid/os/Looper;)V

    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    .line 672
    new-instance p2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda6;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    invoke-virtual {p9, p1, p2, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->makeSubscriptionsMonitor(Landroid/content/Context;Ljava/util/concurrent/Executor;Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mNetworkStatsSubscriptionsMonitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

    .line 674
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p4

    iput-object p4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContentResolver:Landroid/content/ContentResolver;

    .line 675
    invoke-virtual {p9, p3, p6, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->makeContentObserver(Landroid/os/Handler;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;)Landroid/database/ContentObserver;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContentObserver:Landroid/database/ContentObserver;

    .line 677
    invoke-virtual {p9, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->makeLocationPermissionChecker(Landroid/content/Context;)Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLocationPermissionChecker:Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;

    .line 678
    invoke-virtual {p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->makeBpfInterfaceMapHelper()Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mInterfaceMapHelper:Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;

    .line 679
    invoke-virtual {p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getUidCounterSetMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidCounterSetMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 680
    invoke-virtual {p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getCookieTagMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 681
    invoke-virtual {p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getStatsMapA()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsMapA:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 682
    invoke-virtual {p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getStatsMapB()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsMapB:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 683
    invoke-virtual {p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getAppUidStatsMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAppUidStatsMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 684
    invoke-virtual {p9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getIfaceStatsMap()Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mIfaceStatsMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    .line 686
    invoke-virtual {p9, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->supportEventLogger(Landroid/content/Context;)Z

    move-result p2

    iput-boolean p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSupportEventLogger:Z

    .line 687
    const-string p4, "store_transport_types"

    .line 688
    invoke-virtual {p9, p1, p4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p4

    iput-boolean p4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStoreTransportTypes:Z

    if-eqz p2, :cond_171

    .line 690
    new-instance p2, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;

    invoke-direct {p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;-><init>()V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mEventLogger:Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;

    goto :goto_173

    .line 692
    :cond_171
    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mEventLogger:Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;

    .line 696
    :goto_173
    invoke-virtual {p9, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getTrafficStatsRateLimitCacheClientSideConfig(Landroid/content/Context;)Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

    move-result-object p2

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mTrafficStatsRateLimitCacheClientSideConfig:Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

    .line 698
    invoke-virtual {p9, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->enabledBroadcastNetworkStatsUpdatedRateLimiting(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mBroadcastNetworkStatsUpdatedRateLimitEnabled:Z

    .line 700
    new-instance p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda7;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    invoke-virtual {p9, p1, p3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->makeSkDestroyListener(Ljava/util/function/Consumer;Landroid/os/Handler;)Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    move-result-object p1

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSkDestroyListener:Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    .line 708
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda1;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser$$ExternalSyntheticLambda1;-><init>(Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;)V

    invoke-virtual {p3, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 666
    :cond_196
    const-string p0, "Persist data directory does not exist: "

    invoke-static {p0, p2}, Lcom/android/server/thread/ThreadPersistentSettings$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method private bootstrapStatsLocked()V
    .registers 3

    .line 2561
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mClock:Ljava/time/Clock;

    invoke-virtual {v0}, Ljava/time/Clock;->millis()J

    move-result-wide v0

    .line 2564
    :try_start_6
    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->recordSnapshotLocked(J)V
    :try_end_9
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_9} :catch_a
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_9} :catch_1e

    return-void

    :catch_a
    move-exception p0

    .line 2566
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "problem reading network stats: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "NetworkStats"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :catch_1e
    return-void
.end method

.method private buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;
    .registers 21

    move-object/from16 v0, p2

    .line 1118
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    const-string v2, "dropbox"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/os/DropBoxManager;

    .line 1120
    new-instance v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    new-instance v3, Landroid/net/connectivity/com/android/internal/util/FileRotator;

    iget-wide v9, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;->rotateAgeMillis:J

    iget-wide v11, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;->deleteAgeMillis:J

    move-object v8, p1

    move-object/from16 v7, p4

    move-object v6, v3

    invoke-direct/range {v6 .. v12}, Landroid/net/connectivity/com/android/internal/util/FileRotator;-><init>(Ljava/io/File;Ljava/lang/String;JJ)V

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mNonMonotonicObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DropBoxNonMonotonicObserver;

    iget-wide v7, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;->bucketDuration:J

    iget-boolean v12, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStoreTransportTypes:Z

    move-object v6, p1

    move/from16 v9, p3

    move-object/from16 v13, p4

    move/from16 v10, p5

    move/from16 v11, p6

    invoke-direct/range {v2 .. v13}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;-><init>(Landroid/net/connectivity/com/android/internal/util/FileRotator;Landroid/net/NetworkStats$NonMonotonicObserver;Landroid/os/DropBoxManager;Ljava/lang/String;JZZZZLjava/io/File;)V

    return-object v2
.end method

.method private checkAccessLevel(Ljava/lang/String;)I
    .registers 4

    .line 1797
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    .line 1798
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1797
    invoke-static {p0, v0, v1, p1}, Landroid/net/connectivity/android/net/NetworkStatsAccess;->checkAccessLevel(Landroid/content/Context;IILjava/lang/String;)I

    move-result p0

    return p0
.end method

.method private compareImportedToLegacyStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;Z)Z
    .registers 9

    .line 1494
    const-string v0, "NetworkStats"

    const-string v1, "Unexpected comparison result for recorder "

    const/4 v2, 0x1

    if-nez p2, :cond_8

    return v2

    :cond_8
    const/4 v3, 0x0

    .line 1496
    :try_start_9
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getOrLoadCompleteLocked()Landroid/net/NetworkStatsCollection;

    move-result-object v4
    :try_end_d
    .catchall {:try_start_9 .. :try_end_d} :catchall_4c

    .line 1506
    :try_start_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->collection:Landroid/net/NetworkStatsCollection;

    invoke-virtual {p0, p1, v4, p3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->compareStats(Landroid/net/NetworkStatsCollection;Landroid/net/NetworkStatsCollection;Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_35

    .line 1509
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1510
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getCookie()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1509
    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_32
    .catchall {:try_start_d .. :try_end_32} :catchall_33

    return v3

    :catchall_33
    move-exception p0

    goto :goto_36

    :cond_35
    return v2

    .line 1514
    :goto_36
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to compare migrated stats with legacy stats for recorder "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1515
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getCookie()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1514
    invoke-static {v0, p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v3

    :catchall_4c
    move-exception p0

    .line 1498
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Failed to read stats with legacy method for recorder "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1499
    invoke-virtual {p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getCookie()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1498
    invoke-static {v0, p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v3
.end method

.method public static create(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/net/NetworkStatsService;
    .registers 12

    .line 633
    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/app/AlarmManager;

    .line 634
    const-string v0, "power"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    const/4 v1, 0x1

    .line 635
    const-string v2, "NetworkStats"

    .line 636
    invoke-virtual {v0, v1, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v5

    .line 638
    const-string v0, "netd"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IBinder;

    .line 637
    invoke-static {v1}, Landroid/net/connectivity/android/net/INetd$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetd;

    .line 639
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;

    .line 640
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/IBinder;

    invoke-static {v0}, Landroid/net/connectivity/android/net/INetd$Stub;->asInterface(Landroid/os/IBinder;)Landroid/net/connectivity/android/net/INetd;

    move-result-object v3

    .line 641
    invoke-static {}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getDefaultClock()Ljava/time/Clock;

    move-result-object v6

    new-instance v7, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DefaultNetworkStatsSettings;

    invoke-direct {v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$DefaultNetworkStatsSettings;-><init>()V

    new-instance v8, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    invoke-direct {v8, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;-><init>(Landroid/content/Context;)V

    new-instance v9, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    invoke-direct {v9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;-><init>()V

    new-instance v10, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-direct {v10}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;-><init>()V

    move-object v2, p0

    invoke-direct/range {v1 .. v10}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;-><init>(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/app/AlarmManager;Landroid/os/PowerManager$WakeLock;Ljava/time/Clock;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;)V

    return-object v1
.end method

.method private deleteKernelTagData(I)V
    .registers 5

    .line 2768
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda16;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;I)V

    invoke-interface {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V
    :try_end_a
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_a} :catch_b

    goto :goto_13

    :catch_b
    move-exception v0

    .line 2784
    const-string v1, "NetworkStats"

    const-string v2, "Failed to delete tag data from cookie tag map"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2787
    :goto_13
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsMapA:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->deleteStatsMapTagData(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;I)V

    .line 2788
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsMapB:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-direct {p0, v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->deleteStatsMapTagData(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;I)V

    .line 2791
    :try_start_1d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidCounterSetMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_27
    .catch Landroid/system/ErrnoException; {:try_start_1d .. :try_end_27} :catch_28

    goto :goto_2e

    :catch_28
    move-exception v0

    .line 2793
    const-string v1, "Failed to delete tag data from uid counter set map"

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->logErrorIfNotErrNoent(Landroid/system/ErrnoException;Ljava/lang/String;)V

    .line 2797
    :goto_2e
    :try_start_2e
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAppUidStatsMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v1, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_38
    .catch Landroid/system/ErrnoException; {:try_start_2e .. :try_end_38} :catch_39

    goto :goto_3f

    :catch_39
    move-exception p1

    .line 2799
    const-string v0, "Failed to delete tag data from app uid stats map"

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->logErrorIfNotErrNoent(Landroid/system/ErrnoException;Ljava/lang/String;)V

    :goto_3f
    return-void
.end method

.method private deleteStatsMapTagData(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;I)V
    .registers 4

    .line 2748
    :try_start_0
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, p2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda17;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;ILandroid/net/connectivity/com/android/net/module/util/IBpfMap;)V

    invoke-interface {p1, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V
    :try_end_8
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_8} :catch_9

    return-void

    :catch_9
    move-exception p0

    .line 2758
    const-string p1, "NetworkStats"

    const-string p2, "FAILED to delete tag data from stats map"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private dumpAppUidStatsMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 5

    .line 3218
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAppUidStatsMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez p0, :cond_5

    return-void

    .line 3221
    :cond_5
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda14;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda14;-><init>()V

    const-string v1, "mAppUidStatsMap"

    const-string v2, "uid rxBytes rxPackets txBytes txPackets"

    invoke-static {p0, p1, v1, v2, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method private dumpCookieTagMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 3198
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez p0, :cond_5

    return-void

    .line 3201
    :cond_5
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda13;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda13;-><init>()V

    const-string v1, "mCookieTagMap"

    invoke-static {p0, p1, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method private dumpIfaceStatsMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 5

    .line 3255
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mIfaceStatsMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda11;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    const-string p0, "mIfaceStatsMap"

    const-string v2, "ifaceIndex ifaceName rxBytes rxPackets txBytes txPackets"

    invoke-static {v0, p1, p0, v2, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method private static dumpInterfaces(Landroid/util/proto/ProtoOutputStream;JLandroid/util/ArrayMap;)V
    .registers 10

    const/4 v0, 0x0

    .line 3176
    :goto_1
    invoke-virtual {p3}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_2d

    .line 3177
    invoke-virtual {p0, p1, p2}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v1

    .line 3179
    invoke-virtual {p3, v0}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-wide v4, 0x10900000001L

    invoke-virtual {p0, v4, v5, v3}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 3180
    invoke-virtual {p3, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/connectivity/android/net/NetworkIdentitySet;

    const-wide v4, 0x10b00000002L

    invoke-virtual {v3, p0, v4, v5}, Landroid/net/connectivity/android/net/NetworkIdentitySet;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 3182
    invoke-virtual {p0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2d
    return-void
.end method

.method private dumpMapStatus(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 5

    .line 3187
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v1, "mCookieTagMap"

    const-string v2, "/sys/fs/bpf/netd_shared/map_netd_cookie_tag_map"

    invoke-static {v0, p1, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMapStatus(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    .line 3188
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidCounterSetMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v1, "mUidCounterSetMap"

    const-string v2, "/sys/fs/bpf/netd_shared/map_netd_uid_counterset_map"

    invoke-static {v0, p1, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMapStatus(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    .line 3189
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAppUidStatsMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v1, "mAppUidStatsMap"

    const-string v2, "/sys/fs/bpf/netd_shared/map_netd_app_uid_stats_map"

    invoke-static {v0, p1, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMapStatus(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    .line 3190
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsMapA:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v1, "mStatsMapA"

    const-string v2, "/sys/fs/bpf/netd_shared/map_netd_stats_map_A"

    invoke-static {v0, p1, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMapStatus(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    .line 3191
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsMapB:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v1, "mStatsMapB"

    const-string v2, "/sys/fs/bpf/netd_shared/map_netd_stats_map_B"

    invoke-static {v0, p1, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMapStatus(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    .line 3193
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mIfaceStatsMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v0, "mIfaceStatsMap"

    const-string v1, "/sys/fs/bpf/netd_shared/map_netd_iface_stats_map"

    invoke-static {p0, p1, v0, v1}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMapStatus(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private dumpProtoLocked(Ljava/io/FileDescriptor;)V
    .registers 5

    .line 3126
    new-instance v0, Landroid/util/proto/ProtoOutputStream;

    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    invoke-direct {v0, v1}, Landroid/util/proto/ProtoOutputStream;-><init>(Ljava/io/OutputStream;)V

    const-wide v1, 0x20b00000001L

    .line 3130
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-static {v0, v1, v2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpInterfaces(Landroid/util/proto/ProtoOutputStream;JLandroid/util/ArrayMap;)V

    const-wide v1, 0x20b00000002L

    .line 3132
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-static {v0, v1, v2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpInterfaces(Landroid/util/proto/ProtoOutputStream;JLandroid/util/ArrayMap;)V

    .line 3134
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    const-wide v1, 0x10b00000004L

    invoke-virtual {p1, v0, v1, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->dumpDebugLocked(Landroid/util/proto/ProtoOutputStream;J)V

    .line 3135
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    const-wide v1, 0x10b00000005L

    invoke-virtual {p1, v0, v1, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->dumpDebugLocked(Landroid/util/proto/ProtoOutputStream;J)V

    .line 3136
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    const-wide v1, 0x10b00000006L

    invoke-virtual {p0, v0, v1, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->dumpDebugLocked(Landroid/util/proto/ProtoOutputStream;J)V

    .line 3139
    invoke-virtual {v0}, Landroid/util/proto/ProtoOutputStream;->flush()V

    return-void
.end method

.method private dumpRawMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 3

    if-nez p1, :cond_8

    .line 3145
    const-string p0, "Map is null"

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 3148
    :cond_8
    invoke-interface {p1}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_14

    .line 3149
    const-string p0, ""

    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 3155
    :cond_14
    new-instance p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda12;

    invoke-direct {p0, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda12;-><init>(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    invoke-interface {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->forEach(Landroid/net/connectivity/com/android/net/module/util/IBpfMap$ThrowingBiConsumer;)V

    return-void
.end method

.method private dumpRawMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;[Ljava/lang/String;)V
    .registers 4

    .line 3164
    const-string v0, "--cookieTagMap"

    invoke-static {p2, v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_20

    .line 3166
    :try_start_8
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-direct {p0, p2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpRawMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    :try_end_d
    .catch Landroid/system/ErrnoException; {:try_start_8 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p0

    .line 3168
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Error dumping cookieTag map: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :cond_20
    return-void
.end method

.method private dumpStatsMapLocked(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/android/util/IndentingPrintWriter;Ljava/lang/String;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    .line 3237
    :cond_3
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda15;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    const-string p0, "ifaceIndex ifaceName tag_hex uid_int cnt_set rxBytes rxPackets txBytes txPackets"

    invoke-static {p1, p2, p3, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method private dumpUidCounterSetMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 4

    .line 3209
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidCounterSetMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    if-nez p0, :cond_5

    return-void

    .line 3212
    :cond_5
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda10;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda10;-><init>()V

    const-string v1, "mUidCounterSetMap"

    invoke-static {p0, p1, v1, v0}, Landroid/net/connectivity/com/android/net/module/util/BpfDump;->dumpMap(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Ljava/io/PrintWriter;Ljava/lang/String;Ljava/util/function/BiFunction;)V

    return-void
.end method

.method private enforceTemplatePermissions(Landroid/net/NetworkTemplate;Ljava/lang/String;)V
    .registers 10

    .line 1781
    invoke-virtual {p1}, Landroid/net/NetworkTemplate;->getWifiNetworkKeys()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {p1}, Landroid/net/NetworkTemplate;->getMatchRule()I

    move-result p1

    const/16 v0, 0xb

    if-eq p1, v0, :cond_28

    .line 1782
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLocationPermissionChecker:Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;

    .line 1785
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    move-object v2, p2

    .line 1783
    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;->checkCallersLocationPermission(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_23

    goto :goto_28

    .line 1789
    :cond_23
    const-string p0, "Access fine location is required when querying with wifi network keys, make sure the app has the necessarypermissions and the location toggle is on."

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/TestNetworkService$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :cond_28
    :goto_28
    return-void
.end method

.method private static findOrCreateNetworkIdentitySet(Landroid/util/ArrayMap;Ljava/lang/Object;)Landroid/net/connectivity/android/net/NetworkIdentitySet;
    .registers 3

    .line 2509
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/android/net/NetworkIdentitySet;

    if-nez v0, :cond_10

    .line 2511
    new-instance v0, Landroid/net/connectivity/android/net/NetworkIdentitySet;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/NetworkIdentitySet;-><init>()V

    .line 2512
    invoke-virtual {p0, p1, v0}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    return-object v0
.end method

.method private getAllIfacesSinceBoot(I)[Ljava/lang/String;
    .registers 5

    .line 1916
    const-string v0, "Invalid transport "

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_d

    .line 1919
    :try_start_8
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllWifiIfacesSinceBoot:Ljava/util/Set;

    goto :goto_11

    :catchall_b
    move-exception p0

    goto :goto_2e

    :cond_d
    if-nez p1, :cond_1c

    .line 1923
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllMobileIfacesSinceBoot:Ljava/util/Set;

    :goto_11
    const/4 p1, 0x0

    .line 1928
    new-array p1, p1, [Ljava/lang/String;

    invoke-interface {p0, p1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    monitor-exit v1

    return-object p0

    .line 1925
    :cond_1c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1929
    :goto_2e
    monitor-exit v1
    :try_end_2f
    .catchall {:try_start_8 .. :try_end_2f} :catchall_b

    throw p0
.end method

.method private static getDefaultClock()Ljava/time/Clock;
    .registers 5

    .line 534
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/BestClock;

    sget-object v1, Ljava/time/ZoneOffset;->UTC:Ljava/time/ZoneOffset;

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/time/Clock;

    const/4 v3, 0x0

    invoke-static {}, Landroid/os/SystemClock;->currentNetworkTimeClock()Ljava/time/Clock;

    move-result-object v4

    aput-object v4, v2, v3

    const/4 v3, 0x1

    .line 535
    invoke-static {}, Ljava/time/Clock;->systemUTC()Ljava/time/Clock;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/BestClock;-><init>(Ljava/time/ZoneId;[Ljava/time/Clock;)V

    return-object v0
.end method

.method private getIfaceStatsInternal(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;
    .registers 3

    .line 2146
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->nativeGetIfaceStat(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 2154
    :cond_a
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getProviderIfaceStats(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkStats$Entry;->add(Landroid/net/NetworkStats$Entry;)V

    return-object v0
.end method

.method private getNetworkStatsFromProviders(I)Landroid/net/NetworkStats;
    .registers 6

    .line 3384
    new-instance v0, Landroid/net/NetworkStats;

    const-wide/16 v1, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Landroid/net/NetworkStats;-><init>(JI)V

    .line 3385
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda0;

    invoke-direct {v1, v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda0;-><init>(Landroid/net/NetworkStats;I)V

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->invokeForAllStatsProviderCallbacks(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;)V

    return-object v0
.end method

.method private getNetworkStatsTethering(I)Landroid/net/NetworkStats;
    .registers 25

    const/4 v0, 0x0

    const/4 v1, 0x1

    move/from16 v2, p1

    if-eq v2, v1, :cond_10

    .line 3326
    new-instance v1, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-direct {v1, v2, v3, v0}, Landroid/net/NetworkStats;-><init>(JI)V

    return-object v1

    .line 3329
    :cond_10
    new-instance v2, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    invoke-direct {v2, v3, v4, v1}, Landroid/net/NetworkStats;-><init>(JI)V

    move-object/from16 v1, p0

    .line 3331
    :try_start_1b
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    invoke-interface {v1}, Landroid/net/connectivity/android/net/INetd;->tetherGetStats()[Landroid/net/connectivity/android/net/TetherStatsParcel;

    move-result-object v1

    .line 3332
    array-length v3, v1

    :goto_22
    if-ge v0, v3, :cond_62

    aget-object v4, v1, v0
    :try_end_26
    .catch Ljava/lang/IllegalStateException; {:try_start_1b .. :try_end_26} :catch_48
    .catch Landroid/os/ServiceSpecificException; {:try_start_1b .. :try_end_26} :catch_48

    .line 3334
    :try_start_26
    new-instance v5, Landroid/net/NetworkStats$Entry;

    iget-object v6, v4, Landroid/net/connectivity/android/net/TetherStatsParcel;->iface:Ljava/lang/String;

    iget-wide v13, v4, Landroid/net/connectivity/android/net/TetherStatsParcel;->rxBytes:J

    iget-wide v7, v4, Landroid/net/connectivity/android/net/TetherStatsParcel;->rxPackets:J

    iget-wide v9, v4, Landroid/net/connectivity/android/net/TetherStatsParcel;->txBytes:J

    iget-wide v11, v4, Landroid/net/connectivity/android/net/TetherStatsParcel;->txPackets:J

    const-wide/16 v21, 0x0

    move-wide v15, v7

    const/4 v7, -0x5

    const/4 v8, 0x0

    move-wide/from16 v17, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-wide/from16 v19, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v5 .. v22}, Landroid/net/NetworkStats$Entry;-><init>(Ljava/lang/String;IIIIIIJJJJJ)V

    invoke-virtual {v2, v5}, Landroid/net/NetworkStats;->combineValues(Landroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats;
    :try_end_45
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_26 .. :try_end_45} :catch_4a
    .catch Ljava/lang/IllegalStateException; {:try_start_26 .. :try_end_45} :catch_48
    .catch Landroid/os/ServiceSpecificException; {:try_start_26 .. :try_end_45} :catch_48

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    :catch_48
    move-exception v0

    goto :goto_63

    :catch_4a
    move-exception v0

    .line 3339
    :try_start_4b
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "invalid tethering stats "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_62
    .catch Ljava/lang/IllegalStateException; {:try_start_4b .. :try_end_62} :catch_48
    .catch Landroid/os/ServiceSpecificException; {:try_start_4b .. :try_end_62} :catch_48

    :cond_62
    return-object v2

    .line 3343
    :goto_63
    const-string v1, "NetworkStats"

    const-string v3, "problem reading network stats"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v2
.end method

.method private getNetworkStatsUidDetail([Ljava/lang/String;)Landroid/net/NetworkStats;
    .registers 7

    const/4 v0, -0x1

    .line 3294
    invoke-direct {p0, v0, p1, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->readNetworkStatsUidDetail(I[Ljava/lang/String;I)Landroid/net/NetworkStats;

    move-result-object v1

    const/4 v2, 0x1

    .line 3297
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getNetworkStatsTethering(I)Landroid/net/NetworkStats;

    move-result-object v3

    .line 3298
    invoke-virtual {v3, v0, p1, v0}, Landroid/net/NetworkStats;->filter(I[Ljava/lang/String;I)V

    .line 3299
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    invoke-virtual {v4, v1, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->apply464xlatAdjustments(Landroid/net/NetworkStats;Landroid/net/NetworkStats;)V

    .line 3300
    invoke-virtual {v1, v3}, Landroid/net/NetworkStats;->combineAllValues(Landroid/net/NetworkStats;)V

    .line 3303
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getNetworkStatsFromProviders(I)Landroid/net/NetworkStats;

    move-result-object v2

    .line 3304
    invoke-virtual {v2, v0, p1, v0}, Landroid/net/NetworkStats;->filter(I[Ljava/lang/String;I)V

    .line 3305
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    invoke-virtual {v3, v1, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->apply464xlatAdjustments(Landroid/net/NetworkStats;Landroid/net/NetworkStats;)V

    .line 3306
    invoke-virtual {v1, v2}, Landroid/net/NetworkStats;->combineAllValues(Landroid/net/NetworkStats;)V

    .line 3308
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidOperations:Landroid/net/NetworkStats;

    invoke-virtual {v1, p0}, Landroid/net/NetworkStats;->combineAllValues(Landroid/net/NetworkStats;)V

    .line 3309
    invoke-virtual {v1, v0, p1, v0}, Landroid/net/NetworkStats;->filter(I[Ljava/lang/String;I)V

    return-object v1
.end method

.method private getProviderIfaceStats(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;
    .registers 4

    const/4 v0, 0x0

    .line 2201
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getNetworkStatsFromProviders(I)Landroid/net/NetworkStats;

    move-result-object p0

    .line 2203
    sget-object v0, Landroid/net/NetworkStats;->IFACE_ALL:Ljava/lang/String;

    const/4 v1, 0x0

    if-ne p1, v0, :cond_c

    move-object v0, v1

    goto :goto_14

    .line 2206
    :cond_c
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 2207
    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 2209
    :goto_14
    invoke-virtual {p0, v1, v0}, Landroid/net/NetworkStats;->getTotal(Landroid/net/NetworkStats$Entry;Ljava/util/HashSet;)Landroid/net/NetworkStats$Entry;

    move-result-object p0

    return-object p0
.end method

.method private getRatTypeForStateSnapshot(Landroid/net/NetworkStateSnapshot;)I
    .registers 5

    .line 2498
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-nez v0, :cond_18

    .line 2499
    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v2, 0xa

    .line 2500
    invoke-virtual {v0, v2}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-nez v0, :cond_18

    return v1

    .line 2504
    :cond_18
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mNetworkStatsSubscriptionsMonitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

    invoke-virtual {p1}, Landroid/net/NetworkStateSnapshot;->getSubscriberId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->getRatTypeForSubscriberId(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private getStatsResultFromEntryOrNull(Landroid/net/NetworkStats$Entry;)Landroid/net/connectivity/android/net/netstats/StatsResult;
    .registers 11

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 2168
    :cond_4
    new-instance v0, Landroid/net/connectivity/android/net/netstats/StatsResult;

    iget-wide v1, p1, Landroid/net/NetworkStats$Entry;->rxBytes:J

    iget-wide v3, p1, Landroid/net/NetworkStats$Entry;->rxPackets:J

    iget-wide v5, p1, Landroid/net/NetworkStats$Entry;->txBytes:J

    iget-wide v7, p1, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-direct/range {v0 .. v8}, Landroid/net/connectivity/android/net/netstats/StatsResult;-><init>(JJJJ)V

    return-object v0
.end method

.method private static getSubIdForCellularOrSatellite(Landroid/net/NetworkStateSnapshot;)I
    .registers 3

    .line 2473
    invoke-virtual {p0}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-nez v0, :cond_1f

    .line 2477
    invoke-virtual {p0}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Landroid/net/NetworkCapabilities;->hasTransport(I)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_1f

    .line 2479
    :cond_18
    const-string p0, "Mobile state need capability TRANSPORT_CELLULAR or TRANSPORT_SATELLITE"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 2483
    :cond_1f
    :goto_1f
    invoke-virtual {p0}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/NetworkCapabilities;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object p0

    .line 2484
    instance-of v0, p0, Landroid/net/TelephonyNetworkSpecifier;

    if-eqz v0, :cond_32

    .line 2485
    check-cast p0, Landroid/net/TelephonyNetworkSpecifier;

    invoke-virtual {p0}, Landroid/net/TelephonyNetworkSpecifier;->getSubscriptionId()I

    move-result p0

    return p0

    .line 2487
    :cond_32
    const-string p0, "NetworkStats"

    const-string v0, "getSubIdForState invalid NetworkSpecifier"

    invoke-static {p0, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
.end method

.method private getTotalStatsInternal()Landroid/net/NetworkStats$Entry;
    .registers 3

    .line 2173
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->nativeGetTotalStat()Landroid/net/NetworkStats$Entry;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    return-object p0

    .line 2177
    :cond_a
    sget-object v1, Landroid/net/NetworkStats;->IFACE_ALL:Ljava/lang/String;

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getProviderIfaceStats(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/net/NetworkStats$Entry;->add(Landroid/net/NetworkStats$Entry;)V

    return-object v0
.end method

.method private handleNotifyNetworkStatus([Landroid/net/Network;[Landroid/net/NetworkStateSnapshot;Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    .registers 7

    .line 2315
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2316
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_14

    .line 2318
    :try_start_8
    iput-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIface:Ljava/lang/String;

    .line 2319
    invoke-direct {p0, p1, p2, p4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->handleNotifyNetworkStatusLocked([Landroid/net/Network;[Landroid/net/NetworkStateSnapshot;Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    :try_end_d
    .catchall {:try_start_8 .. :try_end_d} :catchall_16

    .line 2321
    :try_start_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2323
    monitor-exit v0

    return-void

    :catchall_14
    move-exception p0

    goto :goto_1d

    :catchall_16
    move-exception p1

    .line 2321
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2322
    throw p1

    .line 2323
    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_14

    throw p0
.end method

.method private handleNotifyNetworkStatusLocked([Landroid/net/Network;[Landroid/net/NetworkStateSnapshot;Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    .registers 16

    .line 2334
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSystemReady:Z

    if-nez v0, :cond_5

    return-void

    .line 2335
    :cond_5
    sget-boolean v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGV:Z

    if-eqz v0, :cond_10

    const-string v0, "NetworkStats"

    const-string v1, "handleNotifyNetworkStatusLocked()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_10
    const/4 v0, 0x1

    .line 2343
    invoke-direct {p0, v0, p3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->performPollLocked(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    .line 2346
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-virtual {p3}, Landroid/util/ArrayMap;->clear()V

    .line 2347
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-virtual {p3}, Landroid/util/ArrayMap;->clear()V

    .line 2349
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDefaultNetworks:[Landroid/net/Network;

    .line 2351
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLastNetworkStateSnapshots:[Landroid/net/NetworkStateSnapshot;

    .line 2353
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    invoke-interface {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getCombineSubtypeEnabled()Z

    move-result p1

    .line 2354
    new-instance p3, Landroid/util/ArraySet;

    invoke-direct {p3}, Landroid/util/ArraySet;-><init>()V

    .line 2355
    array-length v1, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_30
    if-ge v3, v1, :cond_17c

    aget-object v4, p2, v3

    .line 2357
    invoke-virtual {v4}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/NetworkCapabilities;->getTransportTypes()[I

    move-result-object v5

    invoke-static {v5}, Landroid/net/connectivity/com/android/net/module/util/NetworkCapabilitiesUtils;->getDisplayTransport([I)I

    move-result v5

    if-eqz v5, :cond_49

    const/16 v6, 0xa

    if-ne v6, v5, :cond_47

    goto :goto_49

    :cond_47
    move v6, v2

    goto :goto_4a

    :cond_49
    :goto_49
    move v6, v0

    :goto_4a
    if-ne v0, v5, :cond_4e

    move v5, v0

    goto :goto_4f

    :cond_4e
    move v5, v2

    .line 2362
    :goto_4f
    iget-object v7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDefaultNetworks:[Landroid/net/Network;

    .line 2363
    invoke-virtual {v4}, Landroid/net/NetworkStateSnapshot;->getNetwork()Landroid/net/Network;

    move-result-object v8

    .line 2362
    invoke-static {v7, v8}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->contains([Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz p1, :cond_5d

    const/4 v8, -0x1

    goto :goto_61

    .line 2365
    :cond_5d
    invoke-direct {p0, v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getRatTypeForStateSnapshot(Landroid/net/NetworkStateSnapshot;)I

    move-result v8

    .line 2366
    :goto_61
    iget-object v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-static {v9, v4, v7, v8}, Landroid/net/NetworkIdentity;->buildNetworkIdentity(Landroid/content/Context;Landroid/net/NetworkStateSnapshot;ZI)Landroid/net/NetworkIdentity;

    move-result-object v7

    .line 2371
    invoke-virtual {v4}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v8

    .line 2372
    invoke-virtual {v8}, Landroid/net/NetworkCapabilities;->getTransportInfo()Landroid/net/TransportInfo;

    move-result-object v8

    .line 2373
    instance-of v9, v8, Landroid/net/wifi/WifiInfo;

    if-eqz v9, :cond_7d

    .line 2374
    check-cast v8, Landroid/net/wifi/WifiInfo;

    .line 2375
    invoke-virtual {v8}, Landroid/net/wifi/WifiInfo;->getNetworkKey()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_7d

    goto/16 :goto_178

    .line 2379
    :cond_7d
    invoke-virtual {v4}, Landroid/net/NetworkStateSnapshot;->getLinkProperties()Landroid/net/LinkProperties;

    move-result-object v8

    invoke-virtual {v8}, Landroid/net/LinkProperties;->getInterfaceName()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_12b

    .line 2381
    invoke-static {v8}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->nativeRegisterIface(Ljava/lang/String;)V

    .line 2382
    iget-object v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-static {v9, v8}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->findOrCreateNetworkIdentitySet(Landroid/util/ArrayMap;Ljava/lang/Object;)Landroid/net/connectivity/android/net/NetworkIdentitySet;

    move-result-object v9

    invoke-virtual {v9, v7}, Landroid/net/connectivity/android/net/NetworkIdentitySet;->add(Ljava/lang/Object;)Z

    .line 2383
    iget-object v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-static {v9, v8}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->findOrCreateNetworkIdentitySet(Landroid/util/ArrayMap;Ljava/lang/Object;)Landroid/net/connectivity/android/net/NetworkIdentitySet;

    move-result-object v9

    invoke-virtual {v9, v7}, Landroid/net/connectivity/android/net/NetworkIdentitySet;->add(Ljava/lang/Object;)Z

    .line 2390
    invoke-virtual {v4}, Landroid/net/NetworkStateSnapshot;->getNetworkCapabilities()Landroid/net/NetworkCapabilities;

    move-result-object v9

    const/4 v10, 0x4

    invoke-virtual {v9, v10}, Landroid/net/NetworkCapabilities;->hasCapability(I)Z

    move-result v9

    if-eqz v9, :cond_11a

    .line 2391
    invoke-virtual {v7}, Landroid/net/NetworkIdentity;->isMetered()Z

    move-result v9

    if-nez v9, :cond_11a

    .line 2394
    new-instance v9, Landroid/net/NetworkIdentity$Builder;

    invoke-direct {v9}, Landroid/net/NetworkIdentity$Builder;-><init>()V

    .line 2395
    invoke-virtual {v7}, Landroid/net/NetworkIdentity;->getType()I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/net/NetworkIdentity$Builder;->setType(I)Landroid/net/NetworkIdentity$Builder;

    move-result-object v9

    .line 2396
    invoke-virtual {v7}, Landroid/net/NetworkIdentity;->getRatType()I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/net/NetworkIdentity$Builder;->setRatType(I)Landroid/net/NetworkIdentity$Builder;

    move-result-object v9

    .line 2397
    invoke-virtual {v7}, Landroid/net/NetworkIdentity;->getSubscriberId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/net/NetworkIdentity$Builder;->setSubscriberId(Ljava/lang/String;)Landroid/net/NetworkIdentity$Builder;

    move-result-object v9

    .line 2398
    invoke-virtual {v7}, Landroid/net/NetworkIdentity;->getWifiNetworkKey()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/net/NetworkIdentity$Builder;->setWifiNetworkKey(Ljava/lang/String;)Landroid/net/NetworkIdentity$Builder;

    move-result-object v9

    .line 2399
    invoke-virtual {v7}, Landroid/net/NetworkIdentity;->isRoaming()Z

    move-result v10

    invoke-virtual {v9, v10}, Landroid/net/NetworkIdentity$Builder;->setRoaming(Z)Landroid/net/NetworkIdentity$Builder;

    move-result-object v9

    invoke-virtual {v9, v0}, Landroid/net/NetworkIdentity$Builder;->setMetered(Z)Landroid/net/NetworkIdentity$Builder;

    move-result-object v9

    .line 2400
    invoke-virtual {v9, v0}, Landroid/net/NetworkIdentity$Builder;->setDefaultNetwork(Z)Landroid/net/NetworkIdentity$Builder;

    move-result-object v9

    .line 2401
    invoke-virtual {v7}, Landroid/net/NetworkIdentity;->getOemManaged()I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/net/NetworkIdentity$Builder;->setOemManaged(I)Landroid/net/NetworkIdentity$Builder;

    move-result-object v9

    .line 2402
    invoke-virtual {v7}, Landroid/net/NetworkIdentity;->getSubId()I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/net/NetworkIdentity$Builder;->setSubId(I)Landroid/net/NetworkIdentity$Builder;

    move-result-object v9

    invoke-virtual {v9}, Landroid/net/NetworkIdentity$Builder;->build()Landroid/net/NetworkIdentity;

    move-result-object v9

    .line 2403
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "vt_data0"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getSubIdForCellularOrSatellite(Landroid/net/NetworkStateSnapshot;)I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 2404
    iget-object v11, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-static {v11, v10}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->findOrCreateNetworkIdentitySet(Landroid/util/ArrayMap;Ljava/lang/Object;)Landroid/net/connectivity/android/net/NetworkIdentitySet;

    move-result-object v11

    invoke-virtual {v11, v9}, Landroid/net/connectivity/android/net/NetworkIdentitySet;->add(Ljava/lang/Object;)Z

    .line 2405
    iget-object v11, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-static {v11, v10}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->findOrCreateNetworkIdentitySet(Landroid/util/ArrayMap;Ljava/lang/Object;)Landroid/net/connectivity/android/net/NetworkIdentitySet;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/net/connectivity/android/net/NetworkIdentitySet;->add(Ljava/lang/Object;)Z

    :cond_11a
    if-eqz v6, :cond_124

    .line 2409
    invoke-virtual {p3, v8}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 2412
    iget-object v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllMobileIfacesSinceBoot:Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_124
    if-eqz v5, :cond_12b

    .line 2415
    iget-object v9, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllWifiIfacesSinceBoot:Ljava/util/Set;

    invoke-interface {v9, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2449
    :cond_12b
    invoke-virtual {v4}, Landroid/net/NetworkStateSnapshot;->getLinkProperties()Landroid/net/LinkProperties;

    move-result-object v4

    invoke-virtual {v4}, Landroid/net/LinkProperties;->getAllInterfaceNames()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_137
    :goto_137
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_178

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 2451
    invoke-static {v8, v9}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_14a

    goto :goto_137

    :cond_14a
    if-eqz v9, :cond_137

    .line 2453
    invoke-static {v9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->nativeRegisterIface(Ljava/lang/String;)V

    .line 2454
    iget-object v10, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-static {v10, v9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->findOrCreateNetworkIdentitySet(Landroid/util/ArrayMap;Ljava/lang/Object;)Landroid/net/connectivity/android/net/NetworkIdentitySet;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/net/connectivity/android/net/NetworkIdentitySet;->add(Ljava/lang/Object;)Z

    .line 2455
    iget-object v10, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-static {v10, v9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->findOrCreateNetworkIdentitySet(Landroid/util/ArrayMap;Ljava/lang/Object;)Landroid/net/connectivity/android/net/NetworkIdentitySet;

    move-result-object v10

    invoke-virtual {v10, v7}, Landroid/net/connectivity/android/net/NetworkIdentitySet;->add(Ljava/lang/Object;)Z

    if-eqz v6, :cond_16b

    .line 2457
    invoke-virtual {p3, v9}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 2458
    iget-object v10, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllMobileIfacesSinceBoot:Ljava/util/Set;

    invoke-interface {v10, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_16b
    if-eqz v5, :cond_172

    .line 2461
    iget-object v10, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllWifiIfacesSinceBoot:Ljava/util/Set;

    invoke-interface {v10, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2464
    :cond_172
    iget-object v10, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    invoke-virtual {v10, v9, v8}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->noteStackedIface(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_137

    :cond_178
    :goto_178
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_30

    .line 2469
    :cond_17c
    new-array p1, v2, [Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/util/ArraySet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mMobileIfaces:[Ljava/lang/String;

    return-void
.end method

.method private internalGetHistoryForNetwork(Landroid/net/NetworkTemplate;IIIIJJ)Landroid/net/NetworkStatsHistory;
    .registers 24

    .line 1853
    invoke-direct/range {p0 .. p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->resolveSubscriptionPlan(Landroid/net/NetworkTemplate;I)Landroid/telephony/SubscriptionPlan;

    move-result-object v2

    .line 1854
    iget-object v13, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    monitor-enter v13

    .line 1855
    :try_start_7
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtStatsCached:Landroid/net/NetworkStatsCollection;

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v3, -0x1

    move-object v1, p1

    move/from16 v6, p3

    move/from16 v11, p4

    move/from16 v12, p5

    move-wide/from16 v7, p6

    move-wide/from16 v9, p8

    invoke-virtual/range {v0 .. v12}, Landroid/net/NetworkStatsCollection;->getHistory(Landroid/net/NetworkTemplate;Landroid/telephony/SubscriptionPlan;IIIIJJII)Landroid/net/NetworkStatsHistory;

    move-result-object p0

    monitor-exit v13

    return-object p0

    :catchall_1d
    move-exception v0

    move-object p0, v0

    .line 1857
    monitor-exit v13
    :try_end_20
    .catchall {:try_start_7 .. :try_end_20} :catchall_1d

    throw p0
.end method

.method private internalGetSummaryForNetwork(Landroid/net/NetworkTemplate;IJJII)Landroid/net/NetworkStats;
    .registers 32

    const-wide/high16 v6, -0x8000000000000000L

    const-wide v8, 0x7fffffffffffffffL

    const/4 v3, -0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v4, p7

    move/from16 v5, p8

    .line 1831
    invoke-direct/range {v0 .. v9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->internalGetHistoryForNetwork(Landroid/net/NetworkTemplate;IIIIJJ)Landroid/net/NetworkStatsHistory;

    move-result-object v10

    .line 1834
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mClock:Ljava/time/Clock;

    invoke-virtual {v0}, Ljava/time/Clock;->millis()J

    move-result-wide v15

    const/16 v17, 0x0

    move-wide/from16 v11, p3

    move-wide/from16 v13, p5

    .line 1835
    invoke-virtual/range {v10 .. v17}, Landroid/net/NetworkStatsHistory;->getValues(JJJLandroid/net/NetworkStatsHistory$Entry;)Landroid/net/NetworkStatsHistory$Entry;

    move-result-object v0

    .line 1837
    new-instance v1, Landroid/net/NetworkStats;

    sub-long v2, p5, p3

    const/4 v4, 0x1

    invoke-direct {v1, v2, v3, v4}, Landroid/net/NetworkStats;-><init>(JI)V

    .line 1838
    new-instance v5, Landroid/net/NetworkStats$Entry;

    sget-object v6, Landroid/net/NetworkStats;->IFACE_ALL:Ljava/lang/String;

    iget-wide v13, v0, Landroid/net/NetworkStatsHistory$Entry;->rxBytes:J

    iget-wide v2, v0, Landroid/net/NetworkStatsHistory$Entry;->rxPackets:J

    iget-wide v7, v0, Landroid/net/NetworkStatsHistory$Entry;->txBytes:J

    iget-wide v9, v0, Landroid/net/NetworkStatsHistory$Entry;->txPackets:J

    iget-wide v11, v0, Landroid/net/NetworkStatsHistory$Entry;->operations:J

    move-wide/from16 v17, v7

    const/4 v7, -0x1

    const/4 v8, -0x1

    move-wide/from16 v19, v9

    const/4 v9, 0x0

    const/4 v10, -0x1

    move-wide/from16 v21, v11

    const/4 v11, -0x1

    const/4 v12, -0x1

    move-wide v15, v2

    invoke-direct/range {v5 .. v22}, Landroid/net/NetworkStats$Entry;-><init>(Ljava/lang/String;IIIIIIJJJJJ)V

    invoke-virtual {v1, v5}, Landroid/net/NetworkStats;->insertEntry(Landroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats;

    return-object v1
.end method

.method private invokeForAllStatsProviderCallbacks(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;)V
    .registers 6

    .line 3396
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderCbList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;

    .line 3398
    :try_start_12
    invoke-interface {p1, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;->accept(Ljava/lang/Object;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_15} :catch_16

    goto :goto_6

    :catch_16
    move-exception v1

    .line 3400
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fail to broadcast to provider: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->mTag:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "NetworkStats"

    invoke-static {v2, v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_6

    :cond_2d
    return-void
.end method

.method private isRateLimitedForPoll(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;)Z
    .registers 10

    .line 1578
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 1580
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mOpenSessionCallsLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1581
    :try_start_7
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mOpenSessionCallsPerCaller:Ljava/util/HashMap;

    invoke-virtual {v3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;
    :try_end_f
    .catchall {:try_start_7 .. :try_end_f} :catchall_1c

    .line 1585
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mOpenSessionCallsPerCaller:Ljava/util/HashMap;

    const/4 v5, 0x1

    if-nez v3, :cond_1e

    .line 1583
    :try_start_14
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2d

    :catchall_1c
    move-exception p0

    goto :goto_44

    .line 1585
    :cond_1e
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3, v5}, Ljava/lang/Integer;->sum(II)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1588
    :goto_2d
    iget p1, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;->uid:I

    const/16 v3, 0x3e8

    const/4 v4, 0x0

    if-ne p1, v3, :cond_36

    .line 1589
    monitor-exit v2

    return v4

    .line 1594
    :cond_36
    iget-wide v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLastStatsSessionPoll:J

    .line 1595
    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLastStatsSessionPoll:J

    .line 1596
    monitor-exit v2

    sub-long/2addr v0, v6

    const-wide/16 p0, 0x3a98

    cmp-long p0, v0, p0

    if-gez p0, :cond_43

    return v5

    :cond_43
    return v4

    :goto_44
    monitor-exit v2
    :try_end_45
    .catchall {:try_start_14 .. :try_end_45} :catchall_1c

    throw p0
.end method

.method private synthetic lambda$deleteKernelTagData$7(ILandroid/net/connectivity/com/android/net/module/util/Struct$S64;Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;)V
    .registers 5

    if-eqz p3, :cond_23

    .line 2775
    iget p3, p3, Landroid/net/connectivity/com/android/net/module/util/bpf/CookieTagMapValue;->uid:I

    if-ne p3, p1, :cond_23

    .line 2777
    :try_start_6
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    invoke-interface {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_b
    .catch Landroid/system/ErrnoException; {:try_start_6 .. :try_end_b} :catch_c

    return-void

    :catch_c
    move-exception p1

    .line 2779
    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "Failed to delete data(cookie = "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->logErrorIfNotErrNoent(Landroid/system/ErrnoException;Ljava/lang/String;)V

    :cond_23
    return-void
.end method

.method private synthetic lambda$deleteStatsMapTagData$6(ILandroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/com/android/server/net/StatsMapKey;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)V
    .registers 5

    .line 2749
    iget p4, p3, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->uid:I

    if-ne p4, p1, :cond_21

    .line 2751
    :try_start_4
    invoke-interface {p2, p3}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_7
    .catch Landroid/system/ErrnoException; {:try_start_4 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception p1

    .line 2753
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "Failed to delete data(uid = "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, p3, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->uid:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, ")"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->logErrorIfNotErrNoent(Landroid/system/ErrnoException;Ljava/lang/String;)V

    :cond_21
    return-void
.end method

.method private synthetic lambda$dumpIfaceStatsMapLocked$16(Landroid/net/connectivity/com/android/net/module/util/Struct$S32;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)Ljava/lang/String;
    .registers 6

    .line 3258
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mInterfaceMapHelper:Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;

    iget v0, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->getIfNameByIndex(I)Ljava/lang/String;

    move-result-object p0

    .line 3259
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget p1, p1, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;->val:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_1a

    goto :goto_1c

    .line 3260
    :cond_1a
    const-string p0, "unknown"

    :goto_1c
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->rxBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->rxPackets:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->txBytes:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p0, p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->txPackets:J

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$dumpStatsMapLocked$15(Landroid/net/connectivity/com/android/server/net/StatsMapKey;Landroid/net/connectivity/com/android/server/net/StatsMapValue;)Ljava/lang/String;
    .registers 7

    .line 3240
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mInterfaceMapHelper:Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;

    iget v0, p1, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->ifaceIndex:I

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->getIfNameByIndex(I)Ljava/lang/String;

    move-result-object p0

    .line 3241
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p1, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->ifaceIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_1a

    goto :goto_1c

    .line 3242
    :cond_1a
    const-string p0, "unknown"

    :goto_1c
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " 0x"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->tag:J

    .line 3243
    invoke-static {v2, v3}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p0, p1, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->uid:I

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p0, p1, Landroid/net/connectivity/com/android/server/net/StatsMapKey;->counterSet:J

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p0, p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->rxBytes:J

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p0, p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->rxPackets:J

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p0, p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->txBytes:J

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide p0, p2, Landroid/net/connectivity/com/android/server/net/StatsMapValue;->txPackets:J

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static synthetic lambda$getNetworkStatsFromProviders$17(Landroid/net/NetworkStats;ILandroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V
    .registers 3

    .line 3385
    invoke-virtual {p2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->getCachedStats(I)Landroid/net/NetworkStats;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/NetworkStats;->combineAllValues(Landroid/net/NetworkStats;)V

    return-void
.end method

.method private synthetic lambda$new$0(Ljava/lang/Runnable;)V
    .registers 2

    .line 673
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$new$1(Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;)V
    .registers 5

    .line 701
    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->inetDiagMsg:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;

    iget-object p1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagMsg;->id:Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;

    .line 703
    :try_start_4
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mCookieTagMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;

    iget-wide v1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->cookie:J

    invoke-direct {v0, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/Struct$S64;-><init>(J)V

    invoke-interface {p0, v0}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_10
    .catch Landroid/system/ErrnoException; {:try_start_4 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception p0

    .line 705
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to delete CookieTagMap entry for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p1, Landroid/net/connectivity/com/android/net/module/util/netlink/StructInetDiagSockId;->cookie:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ": "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "NetworkStats"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$registerGlobalAlert$4(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;)V
    .registers 4

    .line 1559
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->mProvider:Landroid/net/netstats/provider/INetworkStatsProvider;

    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mGlobalAlertBytes:J

    invoke-interface {p1, v0, v1}, Landroid/net/netstats/provider/INetworkStatsProvider;->onSetAlert(J)V

    return-void
.end method

.method private synthetic lambda$systemReady$2(Ljava/lang/Runnable;)V
    .registers 2

    .line 1070
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private synthetic lambda$systemReady$3()V
    .registers 3

    .line 1109
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContentObserver:Landroid/database/ContentObserver;

    const-string v0, "netstats_combine_subtype_enabled"

    .line 1110
    invoke-static {v0}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    const/4 v1, 0x0

    .line 1109
    invoke-virtual {p0, v1, v0}, Landroid/database/ContentObserver;->onChange(ZLandroid/net/Uri;)V

    return-void
.end method

.method private logErrorIfNotErrNoent(Landroid/system/ErrnoException;Ljava/lang/String;)V
    .registers 4

    .line 2742
    iget p0, p1, Landroid/system/ErrnoException;->errno:I

    sget v0, Landroid/system/OsConstants;->ENOENT:I

    if-eq p0, v0, :cond_b

    const-string p0, "NetworkStats"

    invoke-static {p0, p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_b
    return-void
.end method

.method private makeRecordersLocked()V
    .registers 16

    .line 1128
    const-string v8, "NetworkStats"

    const/4 v9, 0x0

    const/4 v10, 0x1

    .line 1130
    :try_start_4
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    const-string v3, "fastdatainput.successes"

    invoke-virtual {v0, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->createPersistentCounter(Ljava/nio/file/Path;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/net/PersistentInt;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputSuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 1132
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    const-string v3, "fastdatainput.fallbacks"

    invoke-virtual {v0, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->createPersistentCounter(Ljava/nio/file/Path;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/net/PersistentInt;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;
    :try_end_24
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_24} :catch_26

    move v0, v10

    goto :goto_2d

    :catch_26
    move-exception v0

    .line 1135
    const-string v2, "Failed to create persistent counters, skip."

    invoke-static {v8, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v0, v9

    .line 1139
    :goto_2d
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getUseFastDataInputTargetAttempts()I

    move-result v2

    .line 1143
    :try_start_33
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputSuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v3
    :try_end_39
    .catch Ljava/io/IOException; {:try_start_33 .. :try_end_39} :catch_44

    .line 1146
    :try_start_39
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    invoke-virtual {v4}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v4
    :try_end_3f
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_3f} :catch_42

    move v12, v4

    :goto_40
    move v11, v3

    goto :goto_4e

    :catch_42
    move-exception v0

    goto :goto_46

    :catch_44
    move-exception v0

    move v3, v9

    .line 1148
    :goto_46
    const-string v4, "Failed to read counters, skip."

    invoke-static {v8, v4, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v0, v9

    move v12, v0

    goto :goto_40

    :goto_4e
    if-eqz v0, :cond_62

    add-int v0, v11, v12

    if-le v2, v0, :cond_56

    move v0, v10

    goto :goto_57

    :cond_56
    move v0, v9

    :goto_57
    if-ltz v2, :cond_5f

    if-nez v0, :cond_5d

    if-lez v11, :cond_5f

    :cond_5d
    move v2, v10

    goto :goto_60

    :cond_5f
    move v2, v9

    :goto_60
    move v7, v2

    goto :goto_64

    :cond_62
    move v7, v0

    move v0, v9

    .line 1165
    :goto_64
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getXtConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    move-result-object v3

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    xor-int/lit8 v6, v0, 0x1

    const-string v2, "xt"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    .line 1167
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getUidConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    move-result-object v3

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    xor-int/lit8 v6, v0, 0x1

    const-string v2, "uid"

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    .line 1169
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getUidTagConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    move-result-object v3

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    xor-int/lit8 v6, v0, 0x1

    const-string v2, "uid_tag"

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v2

    iput-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    if-nez v0, :cond_a1

    goto/16 :goto_142

    .line 1174
    :cond_a1
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-direct {v0, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)V

    new-instance v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-direct {v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)V

    new-instance v3, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-direct {v3, v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)V

    filled-new-array {v0, v2, v3}, [Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;

    move-result-object v0

    .line 1181
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 1182
    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getXtConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    move-result-object v3

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v2, "xt"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v13

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 1184
    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getUidConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    move-result-object v3

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    const-string v2, "uid"

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v14

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 1186
    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getUidTagConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    move-result-object v3

    iget-object v5, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    const-string v2, "uid_tag"

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v2

    filled-new-array {v13, v14, v2}, [Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v2

    move v3, v9

    :goto_ee
    const/4 v4, 0x3

    if-ge v3, v4, :cond_111

    .line 1191
    :try_start_f1
    aget-object v4, v0, v3

    iget-object v5, v4, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v5}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getOrLoadCompleteLocked()Landroid/net/NetworkStatsCollection;

    move-result-object v5

    iput-object v5, v4, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->collection:Landroid/net/NetworkStatsCollection;
    :try_end_fb
    .catchall {:try_start_f1 .. :try_end_fb} :catchall_10a

    .line 1197
    aget-object v4, v0, v3

    aget-object v5, v2, v3

    invoke-direct {p0, v4, v5, v9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->compareImportedToLegacyStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;Z)Z

    move-result v4

    if-nez v4, :cond_107

    :goto_105
    move v3, v9

    goto :goto_112

    :cond_107
    add-int/lit8 v3, v3, 0x1

    goto :goto_ee

    :catchall_10a
    move-exception v0

    .line 1193
    const-string v3, "Failed to load collection, skip."

    invoke-static {v8, v3, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_105

    :cond_111
    move v3, v10

    :goto_112
    if-eqz v3, :cond_11d

    .line 1206
    :try_start_114
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputSuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    add-int/2addr v11, v10

    invoke-virtual {v0, v11}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->set(I)V

    goto :goto_142

    :catch_11b
    move-exception v0

    goto :goto_131

    .line 1209
    :cond_11d
    aget-object v0, v2, v9

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    .line 1210
    aget-object v0, v2, v10

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    const/4 v0, 0x2

    .line 1211
    aget-object v0, v2, v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    .line 1212
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    add-int/2addr v12, v10

    invoke-virtual {v0, v12}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->set(I)V
    :try_end_130
    .catch Ljava/io/IOException; {:try_start_114 .. :try_end_130} :catch_11b

    goto :goto_142

    .line 1215
    :goto_131
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to update counters. success = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_142
    return-void
.end method

.method private maybeUpgradeLegacyStatsLocked()V
    .registers 23

    move-object/from16 v1, p0

    .line 1261
    const-string v8, "NetworkStats"

    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getStoreFilesInApexData()Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_222

    .line 1266
    :cond_e
    :try_start_e
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    const-string v3, "import.attempts"

    invoke-virtual {v0, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->createPersistentCounter(Ljava/nio/file/Path;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/net/PersistentInt;

    move-result-object v0

    iput-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyAttemptsCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 1268
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    const-string v3, "import.successes"

    invoke-virtual {v0, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->createPersistentCounter(Ljava/nio/file/Path;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/net/PersistentInt;

    move-result-object v0

    iput-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacySuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 1270
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    const-string v3, "import.fallbacks"

    invoke-virtual {v0, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->createPersistentCounter(Ljava/nio/file/Path;Ljava/lang/String;)Landroid/net/connectivity/com/android/server/net/PersistentInt;

    move-result-object v0

    iput-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;
    :try_end_3e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_3e} :catch_22a

    .line 1277
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getImportLegacyTargetAttempts()I

    move-result v9

    .line 1282
    :try_start_44
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyAttemptsCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v10

    .line 1285
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v0

    .line 1286
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->shouldRunComparison()Z

    move-result v11
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_54} :catch_223

    const/4 v12, 0x0

    const/4 v13, 0x1

    if-eqz v0, :cond_5e

    if-eqz v11, :cond_5e

    if-lt v10, v9, :cond_5e

    move v14, v13

    goto :goto_5f

    :cond_5e
    move v14, v12

    :goto_5f
    if-lt v10, v9, :cond_65

    if-nez v14, :cond_65

    goto/16 :goto_222

    :cond_65
    if-eqz v14, :cond_6d

    .line 1302
    const-string v0, "Starting import : only perform read"

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_86

    .line 1304
    :cond_6d
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Starting import : attempts "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1311
    :goto_86
    new-instance v15, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    const-wide/32 v18, 0x4d3f6400

    const-wide v20, 0x1cf7c5800L

    const-wide/32 v16, 0x36ee80

    invoke-direct/range {v15 .. v21}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;-><init>(JJJ)V

    .line 1314
    iget-object v5, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    const/4 v6, 0x1

    const/4 v7, 0x0

    const-string v2, "dev"

    const/4 v4, 0x0

    move-object v3, v15

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v0

    .line 1316
    new-instance v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;

    invoke-direct {v2, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)V

    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;

    iget-object v3, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-direct {v0, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)V

    new-instance v3, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;

    iget-object v4, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-direct {v3, v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)V

    new-instance v4, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;

    iget-object v5, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-direct {v4, v5}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)V

    filled-new-array {v2, v0, v3, v4}, [Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;

    move-result-object v15

    const/4 v0, 0x0

    const/4 v2, 0x4

    if-eqz v11, :cond_107

    .line 1324
    iget-object v3, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getLegacyStatsDir()Ljava/io/File;

    move-result-object v5

    .line 1329
    new-array v3, v2, [Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    aput-object v0, v3, v12

    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 1331
    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getXtConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    move-result-object v0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v4, v2

    const-string v2, "xt"

    move/from16 v16, v4

    const/4 v4, 0x0

    move-object v12, v3

    move-object v3, v0

    move-object v0, v12

    move/from16 v12, v16

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v2

    aput-object v2, v0, v13

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 1333
    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getUidConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    move-result-object v3

    const-string v2, "uid"

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v0, v3

    iget-object v2, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 1335
    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getUidTagConfig()Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;

    move-result-object v3

    const-string v2, "uid_tag"

    const/4 v4, 0x1

    invoke-direct/range {v1 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->buildRecorder(Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings$Config;ZLjava/io/File;ZZ)Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-result-object v2

    const/4 v3, 0x3

    aput-object v2, v0, v3

    goto :goto_108

    :cond_107
    move v12, v2

    :goto_108
    const/4 v2, 0x0

    :goto_109
    const-wide/high16 v3, -0x8000000000000000L

    .line 1345
    const-string v5, "dev"

    if-ge v2, v12, :cond_13e

    .line 1346
    :try_start_10f
    aget-object v6, v15, v2
    :try_end_111
    .catchall {:try_start_10f .. :try_end_111} :catchall_129

    .line 1350
    :try_start_111
    iget-object v7, v6, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-direct {v1, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->readPlatformCollectionForRecorder(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)Landroid/net/NetworkStatsCollection;

    move-result-object v7

    iput-object v7, v6, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->collection:Landroid/net/NetworkStatsCollection;
    :try_end_119
    .catchall {:try_start_111 .. :try_end_119} :catchall_130

    if-eqz v11, :cond_12d

    .line 1366
    :try_start_11b
    aget-object v7, v0, v2

    .line 1367
    invoke-direct {v1, v6, v7, v13}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->compareImportedToLegacyStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;Z)Z

    move-result v6

    if-nez v6, :cond_12d

    if-nez v14, :cond_12d

    .line 1370
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->tryIncrementLegacyFallbacksCounter()V

    goto :goto_12d

    :catchall_129
    move-exception v0

    move-wide v6, v3

    goto/16 :goto_1c7

    :cond_12d
    :goto_12d
    add-int/lit8 v2, v2, 0x1

    goto :goto_109

    :catchall_130
    move-exception v0

    if-eqz v14, :cond_13a

    .line 1353
    const-string v2, "Platform data read failed. "

    invoke-static {v8, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_222

    .line 1359
    :cond_13a
    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->tryIncrementLegacyFallbacksCounter()V

    .line 1361
    throw v0
    :try_end_13e
    .catchall {:try_start_11b .. :try_end_13e} :catchall_129

    :cond_13e
    if-eqz v14, :cond_142

    goto/16 :goto_222

    :cond_142
    move-wide v6, v3

    const/4 v0, 0x0

    :goto_144
    if-ge v0, v12, :cond_166

    .line 1380
    :try_start_146
    aget-object v2, v15, v0

    .line 1381
    iget-object v11, v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v11}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getCookie()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_155

    goto :goto_161

    .line 1382
    :cond_155
    iget-object v2, v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->collection:Landroid/net/NetworkStatsCollection;

    invoke-virtual {v2}, Landroid/net/NetworkStatsCollection;->getEndMillis()J

    move-result-wide v17

    cmp-long v2, v17, v6

    if-lez v2, :cond_161

    move-wide/from16 v6, v17

    :cond_161
    :goto_161
    add-int/lit8 v0, v0, 0x1

    goto :goto_144

    :catchall_164
    move-exception v0

    goto :goto_1c7

    .line 1393
    :cond_166
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Rewriting data with imported collections with cutoff "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1394
    invoke-static {v6, v7}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1393
    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_17f
    if-ge v0, v12, :cond_1a9

    .line 1395
    aget-object v2, v15, v0

    .line 1396
    iput-boolean v13, v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->imported:Z

    .line 1397
    iget-object v11, v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v11, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->removeDataBefore(J)V

    .line 1398
    iget-object v11, v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->collection:Landroid/net/NetworkStatsCollection;

    invoke-virtual {v11}, Landroid/net/NetworkStatsCollection;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1a6

    iget-object v11, v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    .line 1399
    invoke-virtual {v11}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getCookie()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_19f

    goto :goto_1a6

    .line 1400
    :cond_19f
    iget-object v11, v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    iget-object v2, v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->collection:Landroid/net/NetworkStatsCollection;

    invoke-virtual {v11, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->importCollectionLocked(Landroid/net/NetworkStatsCollection;)V
    :try_end_1a6
    .catchall {:try_start_146 .. :try_end_1a6} :catchall_164

    :cond_1a6
    :goto_1a6
    add-int/lit8 v0, v0, 0x1

    goto :goto_17f

    .line 1444
    :cond_1a9
    :try_start_1a9
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyAttemptsCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    invoke-virtual {v0, v9}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->set(I)V

    .line 1445
    const-string v0, "Successfully imported platform collections"

    invoke-static {v8, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1448
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacySuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v0

    .line 1449
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacySuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    add-int/2addr v0, v13

    invoke-virtual {v1, v0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->set(I)V
    :try_end_1bf
    .catch Ljava/io/IOException; {:try_start_1a9 .. :try_end_1bf} :catch_1c0

    return-void

    :catch_1c0
    move-exception v0

    .line 1451
    const-string v1, "Succeed but failed to update counters."

    invoke-static {v8, v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 1408
    :goto_1c7
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v11, "Platform data import failed. Remaining tries "

    invoke-direct {v2, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sub-int/2addr v9, v10

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1413
    :try_start_1d9
    iget-object v0, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyAttemptsCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    add-int/2addr v10, v13

    invoke-virtual {v0, v10}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->set(I)V
    :try_end_1df
    .catch Ljava/io/IOException; {:try_start_1d9 .. :try_end_1df} :catch_1e0

    goto :goto_1e6

    :catch_1e0
    move-exception v0

    .line 1415
    const-string v1, "Failed to update attempts counter."

    invoke-static {v8, v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_1e6
    cmp-long v0, v6, v3

    if-lez v0, :cond_222

    const/4 v0, 0x0

    :goto_1eb
    if-ge v0, v12, :cond_222

    .line 1421
    :try_start_1ed
    aget-object v1, v15, v0

    .line 1422
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getCookie()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1fc

    goto :goto_205

    .line 1423
    :cond_1fc
    iget-boolean v2, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->imported:Z

    if-eqz v2, :cond_205

    .line 1424
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v1, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->removeDataBefore(J)V
    :try_end_205
    .catchall {:try_start_1ed .. :try_end_205} :catchall_208

    :cond_205
    :goto_205
    add-int/lit8 v0, v0, 0x1

    goto :goto_1eb

    :catchall_208
    const/4 v0, 0x0

    :goto_209
    if-ge v0, v12, :cond_222

    .line 1432
    aget-object v1, v15, v0

    .line 1433
    iget-object v2, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getCookie()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21a

    goto :goto_21f

    .line 1434
    :cond_21a
    iget-object v1, v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$MigrationInfo;->recorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recoverAndDeleteData()V

    :goto_21f
    add-int/lit8 v0, v0, 0x1

    goto :goto_209

    :cond_222
    :goto_222
    return-void

    :catch_223
    move-exception v0

    .line 1288
    const-string v1, "Failed to read counters, skip."

    invoke-static {v8, v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_22a
    move-exception v0

    .line 1273
    const-string v1, "Failed to create persistent counters, skip."

    invoke-static {v8, v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private static native nativeGetIfaceStat(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;
.end method

.method private static native nativeGetTotalStat()Landroid/net/NetworkStats$Entry;
.end method

.method private static native nativeGetUidStat(I)Landroid/net/NetworkStats$Entry;
.end method

.method public static native nativeInitNetworkTracing()V
.end method

.method private static native nativeRegisterIface(Ljava/lang/String;)V
.end method

.method private openSessionInternal(ILjava/lang/String;)Landroid/net/INetworkStatsSession;
    .registers 7

    .line 1620
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->restrictFlagsForCaller(ILjava/lang/String;)I

    move-result p1

    and-int/lit8 v0, p1, 0x3

    if-eqz v0, :cond_1e

    .line 1623
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x4

    .line 1625
    :try_start_d
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {p0, v3, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->performPoll(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_19

    .line 1627
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_1e

    :catchall_19
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1628
    throw p0

    .line 1634
    :cond_1e
    :goto_1e
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;

    invoke-direct {v0, p0, p2, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$1;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;Ljava/lang/String;I)V

    return-object v0
.end method

.method private performPoll(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    .registers 5

    .line 2573
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2574
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->acquire()V
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_12

    .line 2577
    :try_start_8
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->performPollLocked(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    :try_end_b
    .catchall {:try_start_8 .. :try_end_b} :catchall_14

    .line 2579
    :try_start_b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2581
    monitor-exit v0

    return-void

    :catchall_12
    move-exception p0

    goto :goto_1b

    :catchall_14
    move-exception p1

    .line 2579
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 2580
    throw p1

    .line 2581
    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_b .. :try_end_1c} :catchall_12

    throw p0
.end method

.method private performPollFromProvidersLocked()V
    .registers 8

    .line 2668
    const-string v0, "provider.requestStatsUpdate"

    const-wide/32 v1, 0x200000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2669
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderCbList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    .line 2670
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderSem:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v3}, Ljava/util/concurrent/Semaphore;->drainPermits()I

    .line 2671
    new-instance v3, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda4;

    invoke-direct {v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda4;-><init>()V

    invoke-direct {p0, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->invokeForAllStatsProviderCallbacks(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;)V

    .line 2674
    :try_start_1b
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderSem:Ljava/util/concurrent/Semaphore;

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v5, 0x64

    invoke-virtual {v3, v0, v5, v6, v4}, Ljava/util/concurrent/Semaphore;->tryAcquire(IJLjava/util/concurrent/TimeUnit;)Z
    :try_end_24
    .catch Ljava/lang/InterruptedException; {:try_start_1b .. :try_end_24} :catch_25

    goto :goto_4f

    :catch_25
    move-exception v3

    .line 2679
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "requestStatsUpdate - providers responded "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderSem:Ljava/util/concurrent/Semaphore;

    .line 2680
    invoke-virtual {p0}, Ljava/util/concurrent/Semaphore;->availablePermits()I

    move-result p0

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, "/"

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " : "

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 2679
    const-string v0, "NetworkStats"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2683
    :goto_4f
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    return-void
.end method

.method private performPollLocked(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    .registers 11

    .line 2590
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSystemReady:Z

    if-nez v0, :cond_5

    return-void

    .line 2591
    :cond_5
    sget-boolean v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGV:Z

    const-string v1, "NetworkStats"

    if-eqz v0, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "performPollLocked(flags=0x"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2592
    :cond_25
    const-string v0, "performPollLocked"

    const-wide/32 v2, 0x200000

    invoke-static {v2, v3, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2594
    iget-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSupportEventLogger:Z

    if-eqz v0, :cond_36

    .line 2595
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mEventLogger:Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;

    invoke-virtual {v0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->logPollEvent(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    :cond_36
    and-int/lit8 p2, p1, 0x1

    const/4 v0, 0x0

    const/4 v4, 0x1

    if-eqz p2, :cond_3e

    move p2, v4

    goto :goto_3f

    :cond_3e
    move p2, v0

    :goto_3f
    and-int/lit8 v5, p1, 0x2

    if-eqz v5, :cond_45

    move v5, v4

    goto :goto_46

    :cond_45
    move v5, v0

    :goto_46
    and-int/lit16 p1, p1, 0x100

    if-eqz p1, :cond_4b

    move v0, v4

    .line 2602
    :cond_4b
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->performPollFromProvidersLocked()V

    .line 2605
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mClock:Ljava/time/Clock;

    invoke-virtual {p1}, Ljava/time/Clock;->millis()J

    move-result-wide v6

    .line 2608
    :try_start_54
    invoke-direct {p0, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->recordSnapshotLocked(J)V
    :try_end_57
    .catch Ljava/lang/IllegalStateException; {:try_start_54 .. :try_end_57} :catch_ca
    .catch Landroid/os/RemoteException; {:try_start_54 .. :try_end_57} :catch_c9

    .line 2618
    const-string p1, "[persisting]"

    invoke-static {v2, v3, p1}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    if-eqz v0, :cond_6e

    .line 2620
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {p1, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->forcePersistLocked(J)V

    .line 2621
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {p1, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->forcePersistLocked(J)V

    .line 2622
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {p1, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->forcePersistLocked(J)V

    goto :goto_81

    :cond_6e
    if-eqz p2, :cond_75

    .line 2625
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {p1, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->maybePersistLocked(J)V

    :cond_75
    if-eqz v5, :cond_81

    .line 2628
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {p1, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->maybePersistLocked(J)V

    .line 2629
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {p1, v6, v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->maybePersistLocked(J)V

    .line 2632
    :cond_81
    :goto_81
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    .line 2634
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    invoke-interface {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getSampleEnabled()Z

    move-result p1

    if-eqz p1, :cond_8f

    .line 2636
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->performSampleLocked()V

    .line 2644
    :cond_8f
    iget-boolean p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mBroadcastNetworkStatsUpdatedRateLimitEnabled:Z

    const/4 p2, 0x4

    if-nez p1, :cond_9e

    .line 2645
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    invoke-virtual {p0, p2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_c6

    .line 2646
    :cond_9e
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLatestNetworkStatsUpdatedBroadcastScheduledTime:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    cmp-long p1, v0, v4

    if-gez p1, :cond_c6

    .line 2647
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLatestNetworkStatsUpdatedBroadcastScheduledTime:J

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 2649
    invoke-interface {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getBroadcastNetworkStatsUpdateDelayMs()J

    move-result-wide v4

    add-long/2addr v0, v4

    .line 2650
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 2647
    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLatestNetworkStatsUpdatedBroadcastScheduledTime:J

    .line 2652
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p2

    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mLatestNetworkStatsUpdatedBroadcastScheduledTime:J

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    .line 2656
    :cond_c6
    :goto_c6
    invoke-static {v2, v3}, Landroid/os/Trace;->traceEnd(J)V

    :catch_c9
    return-void

    :catch_ca
    move-exception p0

    .line 2610
    const-string p1, "problem reading network stats"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private performSampleLocked()V
    .registers 23

    move-object/from16 v0, p0

    .line 2692
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mClock:Ljava/time/Clock;

    invoke-virtual {v1}, Ljava/time/Clock;->millis()J

    move-result-wide v1

    .line 2699
    new-instance v3, Landroid/net/NetworkTemplate$Builder;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/net/NetworkTemplate$Builder;-><init>(I)V

    invoke-virtual {v3, v4}, Landroid/net/NetworkTemplate$Builder;->setMeteredness(I)Landroid/net/NetworkTemplate$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/NetworkTemplate$Builder;->build()Landroid/net/NetworkTemplate;

    move-result-object v3

    .line 2700
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getTotalSinceBootLocked(Landroid/net/NetworkTemplate;)Landroid/net/NetworkStats$Entry;

    move-result-object v4

    .line 2701
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v5, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getTotalSinceBootLocked(Landroid/net/NetworkTemplate;)Landroid/net/NetworkStats$Entry;

    move-result-object v3

    .line 2703
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v5

    const v6, 0xc79c

    if-eqz v5, :cond_67

    .line 2704
    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2705
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    iget-wide v4, v4, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    iget-wide v4, v3, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2706
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    iget-wide v4, v3, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    iget-wide v4, v3, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    iget-wide v3, v3, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    .line 2707
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    filled-new-array/range {v9 .. v17}, [Ljava/lang/Object;

    move-result-object v3

    .line 2704
    invoke-static {v6, v3}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    goto :goto_ba

    .line 2711
    :cond_67
    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2712
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2713
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    iget-wide v7, v4, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    iget-wide v4, v4, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    iget-wide v4, v3, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2714
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    iget-wide v4, v3, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    iget-wide v4, v3, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    iget-wide v3, v3, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    .line 2715
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v21

    filled-new-array/range {v9 .. v21}, [Ljava/lang/Object;

    move-result-object v3

    .line 2711
    invoke-static {v6, v3}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 2719
    :goto_ba
    new-instance v3, Landroid/net/NetworkTemplate$Builder;

    const/4 v4, 0x4

    invoke-direct {v3, v4}, Landroid/net/NetworkTemplate$Builder;-><init>(I)V

    invoke-virtual {v3}, Landroid/net/NetworkTemplate$Builder;->build()Landroid/net/NetworkTemplate;

    move-result-object v3

    .line 2720
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v4, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getTotalSinceBootLocked(Landroid/net/NetworkTemplate;)Landroid/net/NetworkStats$Entry;

    move-result-object v4

    .line 2721
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v0, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getTotalSinceBootLocked(Landroid/net/NetworkTemplate;)Landroid/net/NetworkStats$Entry;

    move-result-object v0

    .line 2723
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result v3

    const v5, 0xc79d

    if-eqz v3, :cond_115

    .line 2724
    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2725
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget-wide v3, v4, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    iget-wide v3, v0, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2726
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    iget-wide v3, v0, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    iget-wide v3, v0, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    iget-wide v3, v0, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    .line 2727
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    filled-new-array/range {v8 .. v16}, [Ljava/lang/Object;

    move-result-object v0

    .line 2724
    invoke-static {v5, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    return-void

    .line 2731
    :cond_115
    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2732
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2733
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v12

    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    iget-wide v6, v4, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    iget-wide v3, v4, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v15

    iget-wide v3, v0, Landroid/net/NetworkStats$Entry;->rxBytes:J

    .line 2734
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    iget-wide v3, v0, Landroid/net/NetworkStats$Entry;->rxPackets:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v17

    iget-wide v3, v0, Landroid/net/NetworkStats$Entry;->txBytes:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v18

    iget-wide v3, v0, Landroid/net/NetworkStats$Entry;->txPackets:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    .line 2735
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v20

    filled-new-array/range {v8 .. v20}, [Ljava/lang/Object;

    move-result-object v0

    .line 2731
    invoke-static {v5, v0}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    return-void
.end method

.method private readNetworkStatsSummaryXt()Landroid/net/NetworkStats;
    .registers 2

    .line 3270
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->readNetworkStatsSummaryXt()Landroid/net/NetworkStats;

    move-result-object p0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception p0

    .line 3272
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw v0
.end method

.method private readNetworkStatsUidDetail(I[Ljava/lang/String;I)Landroid/net/NetworkStats;
    .registers 4

    .line 3278
    :try_start_0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->readNetworkStatsDetail(I[Ljava/lang/String;I)Landroid/net/NetworkStats;

    move-result-object p0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_6} :catch_7

    return-object p0

    :catch_7
    move-exception p0

    .line 3280
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/Throwable;)V

    throw p1
.end method

.method private readPlatformCollectionForRecorder(Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;)Landroid/net/NetworkStatsCollection;
    .registers 9

    .line 1525
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getCookie()Ljava/lang/String;

    move-result-object v0

    .line 1526
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Importing platform collection for prefix "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "NetworkStats"

    invoke-static {v2, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1527
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    .line 1528
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getBucketDuration()J

    move-result-wide v3

    invoke-virtual {p0, v0, v3, v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->readPlatformCollection(Ljava/lang/String;J)Landroid/net/NetworkStatsCollection;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Imported platform collection for prefix "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " must not be null"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1527
    invoke-static {p0, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-object p1, p0

    check-cast p1, Landroid/net/NetworkStatsCollection;

    .line 1531
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    .line 1532
    invoke-virtual {p0}, Landroid/net/NetworkStatsCollection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_82

    invoke-virtual {p0}, Landroid/net/NetworkStatsCollection;->getStartMillis()J

    move-result-wide v5

    cmp-long p1, v3, v5

    if-ltz p1, :cond_52

    goto :goto_82

    .line 1533
    :cond_52
    new-instance p1, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Platform collection for prefix "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " contains data that could not possibly come from the previous boot (start timestamp = "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1535
    invoke-virtual {p0}, Landroid/net/NetworkStatsCollection;->getStartMillis()J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1536
    invoke-static {v3, v4}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    .line 1535
    const-string v0, ", last booted at "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1536
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1539
    :cond_82
    :goto_82
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Successfully read platform collection spanning from "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1541
    invoke-virtual {p0}, Landroid/net/NetworkStatsCollection;->getStartMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " to "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1542
    invoke-virtual {p0}, Landroid/net/NetworkStatsCollection;->getEndMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1539
    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object p0
.end method

.method private recordSnapshotLocked(J)V
    .registers 13

    .line 2521
    const-string v0, "snapshotUid"

    const-wide/32 v1, 0x200000

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2522
    sget-object v0, Landroid/net/NetworkStats;->INTERFACES_ALL:[Ljava/lang/String;

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getNetworkStatsUidDetail([Ljava/lang/String;)Landroid/net/NetworkStats;

    move-result-object v5

    .line 2523
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2524
    const-string v0, "snapshotXt"

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2525
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->readNetworkStatsSummaryXt()Landroid/net/NetworkStats;

    move-result-object v4

    .line 2526
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2530
    const-string v0, "snapshotStatsProvider"

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    const/4 v0, 0x0

    .line 2531
    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getNetworkStatsFromProviders(I)Landroid/net/NetworkStats;

    move-result-object v0

    .line 2532
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2533
    invoke-virtual {v4, v0}, Landroid/net/NetworkStats;->combineAllValues(Landroid/net/NetworkStats;)V

    .line 2537
    const-string v0, "recordXt"

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2538
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-virtual {v0, v4, v3, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recordSnapshotLocked(Landroid/net/NetworkStats;Ljava/util/Map;J)V

    .line 2539
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2542
    const-string v0, "recordUid"

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2543
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-virtual {v0, v5, v3, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recordSnapshotLocked(Landroid/net/NetworkStats;Ljava/util/Map;J)V

    .line 2544
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2545
    const-string v0, "recordUidTag"

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 2546
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-virtual {v0, v5, v3, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->recordSnapshotLocked(Landroid/net/NetworkStats;Ljava/util/Map;J)V

    .line 2547
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 2551
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsObservers:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    new-instance v6, Landroid/util/ArrayMap;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-direct {v6, v0}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    new-instance v7, Landroid/util/ArrayMap;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-direct {v7, p0}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    move-wide v8, p1

    invoke-virtual/range {v3 .. v9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->updateStats(Landroid/net/NetworkStats;Landroid/net/NetworkStats;Landroid/util/ArrayMap;Landroid/util/ArrayMap;J)V

    return-void
.end method

.method private registerGlobalAlert()V
    .registers 4

    .line 1553
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mGlobalAlertBytes:J

    invoke-interface {v0, v1, v2}, Landroid/net/connectivity/android/net/INetd;->bandwidthSetGlobalAlert(J)V
    :try_end_7
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_7} :catch_8
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_7} :catch_1c
    .catch Landroid/os/ServiceSpecificException; {:try_start_0 .. :try_end_7} :catch_1c

    goto :goto_1c

    :catch_8
    move-exception v0

    .line 1555
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "problem registering for global alert: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStats"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1559
    :catch_1c
    :goto_1c
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda5;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->invokeForAllStatsProviderCallbacks(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;)V

    return-void
.end method

.method private varargs removeUidsLocked([I)V
    .registers 5

    .line 2808
    sget-boolean v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGV:Z

    if-eqz v0, :cond_1b

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeUidsLocked() for UIDs "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStats"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1b
    const/16 v0, 0x8

    .line 2811
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object v0

    const/4 v1, 0x3

    invoke-direct {p0, v1, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->performPollLocked(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    .line 2813
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->removeUidsLocked([I)V

    .line 2814
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->removeUidsLocked([I)V

    .line 2816
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->removeUidsLocked([I)V

    .line 2818
    array-length v0, p1

    const/4 v1, 0x0

    :goto_36
    if-ge v1, v0, :cond_40

    aget v2, p1, v1

    .line 2819
    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->deleteKernelTagData(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    :cond_40
    return-void
.end method

.method private removeUserLocked(Landroid/os/UserHandle;)V
    .registers 5

    .line 2829
    sget-boolean v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGV:Z

    if-eqz v0, :cond_17

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "removeUserLocked() for UserHandle="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStats"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2832
    :cond_17
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2833
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const v2, 0x400200

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v1

    .line 2836
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_47

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    .line 2837
    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {p1, v2}, Landroid/os/UserHandle;->getUid(I)I

    move-result v2

    .line 2838
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2d

    .line 2841
    :cond_47
    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/CollectionUtils;->toIntArray(Ljava/util/Collection;)[I

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->removeUidsLocked([I)V

    return-void
.end method

.method private resolveSubscriptionPlan(Landroid/net/NetworkTemplate;I)Landroid/telephony/SubscriptionPlan;
    .registers 7

    and-int/lit8 p2, p2, 0x4

    if-eqz p2, :cond_51

    .line 1808
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 1809
    invoke-interface {p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getAugmentEnabled()Z

    move-result p2

    if-eqz p2, :cond_51

    .line 1810
    sget-boolean p2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGD:Z

    const-string v0, "NetworkStats"

    if-eqz p2, :cond_23

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Resolving plan for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1811
    :cond_23
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 1813
    :try_start_27
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    const-class v3, Landroid/net/NetworkPolicyManager;

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/NetworkPolicyManager;

    .line 1814
    invoke-virtual {p0, p1}, Landroid/net/NetworkPolicyManager;->getSubscriptionPlan(Landroid/net/NetworkTemplate;)Landroid/telephony/SubscriptionPlan;

    move-result-object p0
    :try_end_35
    .catchall {:try_start_27 .. :try_end_35} :catchall_4c

    .line 1816
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    if-eqz p2, :cond_4b

    .line 1818
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Resolved to plan "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4b
    return-object p0

    :catchall_4c
    move-exception p0

    .line 1816
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1817
    throw p0

    :cond_51
    const/4 p0, 0x0

    return-object p0
.end method

.method private restrictFlagsForCaller(ILjava/lang/String;)I
    .registers 6

    .line 1603
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.MAINLINE_NETWORK_STACK"

    const-string v2, "android.permission.NETWORK_STACK"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->hasAnyPermissionOf(Landroid/content/Context;[Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    or-int/lit8 p1, p1, 0x1

    .line 1610
    :cond_12
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 1611
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;

    invoke-direct {v1, v0, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;-><init>(ILjava/lang/String;)V

    .line 1612
    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->isRateLimitedForPoll(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$OpenSessionKey;)Z

    move-result p0

    if-eqz p0, :cond_24

    and-int/lit8 p0, p1, -0x2

    return p0

    :cond_24
    return p1
.end method

.method private setKernelCounterSet(II)V
    .registers 8

    .line 1977
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidCounterSetMap:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v0, "NetworkStats"

    if-nez p0, :cond_c

    .line 1978
    const-string p0, "Fail to set UidCounterSet: Null bpf map"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1982
    :cond_c
    const-string v1, ") failed with errno: "

    if-nez p2, :cond_32

    .line 1984
    :try_start_10
    new-instance p2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {p2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    invoke-interface {p0, p2}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->deleteEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;)Z
    :try_end_18
    .catch Landroid/system/ErrnoException; {:try_start_10 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p0

    .line 1986
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "UidCounterSetMap.deleteEntry("

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1992
    :cond_32
    :try_start_32
    new-instance v2, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;

    invoke-direct {v2, p1}, Landroid/net/connectivity/com/android/net/module/util/Struct$S32;-><init>(I)V

    new-instance v3, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;

    int-to-short v4, p2

    invoke-direct {v3, v4}, Landroid/net/connectivity/com/android/net/module/util/Struct$U8;-><init>(S)V

    invoke-interface {p0, v2, v3}, Landroid/net/connectivity/com/android/net/module/util/IBpfMap;->updateEntry(Landroid/net/connectivity/com/android/net/module/util/Struct;Landroid/net/connectivity/com/android/net/module/util/Struct;)V
    :try_end_40
    .catch Landroid/system/ErrnoException; {:try_start_32 .. :try_end_40} :catch_41

    return-void

    :catch_41
    move-exception p0

    .line 1994
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "UidCounterSetMap.updateEntry("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private shutdownLocked()V
    .registers 4

    .line 1221
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/TetheringManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/TetheringManager;

    .line 1223
    :try_start_a
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mTetherListener:Landroid/net/TetheringManager$TetheringEventCallback;

    invoke-virtual {v0, v1}, Landroid/net/TetheringManager;->unregisterTetheringEventCallback(Landroid/net/TetheringManager$TetheringEventCallback;)V
    :try_end_f
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_f} :catch_10

    goto :goto_24

    :catch_10
    move-exception v0

    .line 1225
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "shutdownLocked: error when unregister tethering, ignored. e="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStats"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1227
    :goto_24
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPollReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1228
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mRemovedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1229
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUserReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1230
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mShutdownReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1232
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getCombineSubtypeEnabled()Z

    move-result v0

    if-nez v0, :cond_4d

    .line 1233
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mNetworkStatsSubscriptionsMonitor:Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsSubscriptionsMonitor;->stop()V

    .line 1236
    :cond_4d
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContentResolver:Landroid/content/ContentResolver;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContentObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 1238
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mClock:Ljava/time/Clock;

    invoke-virtual {v0}, Ljava/time/Clock;->millis()J

    move-result-wide v0

    .line 1241
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v2, v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->forcePersistLocked(J)V

    .line 1242
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v2, v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->forcePersistLocked(J)V

    .line 1243
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v2, v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->forcePersistLocked(J)V

    const/4 v0, 0x0

    .line 1245
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSystemReady:Z

    return-void
.end method

.method private updatePersistThresholdsLocked()V
    .registers 5

    .line 2219
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPersistThreshold:J

    invoke-interface {v1, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getXtPersistBytes(J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->setPersistThreshold(J)V

    .line 2220
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPersistThreshold:J

    invoke-interface {v1, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getUidPersistBytes(J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->setPersistThreshold(J)V

    .line 2221
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    iget-wide v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPersistThreshold:J

    invoke-interface {v1, v2, v3}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getUidTagPersistBytes(J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->setPersistThreshold(J)V

    .line 2222
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    iget-wide v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPersistThreshold:J

    invoke-interface {v0, v1, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getGlobalAlertBytes(J)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mGlobalAlertBytes:J

    return-void
.end method

.method private useClientSideCache(I)Z
    .registers 4

    .line 2130
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mTrafficStatsRateLimitCacheClientSideConfig:Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

    iget-boolean v0, v0, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;->isCacheEnabled:Z

    if-eqz v0, :cond_19

    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-nez v0, :cond_17

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    const-wide/32 v0, 0x46c5dfb

    .line 2131
    invoke-virtual {p0, v0, v1, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->isChangeEnabled(JI)Z

    move-result p0

    if-eqz p0, :cond_19

    :cond_17
    const/4 p0, 0x1

    return p0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public advisePersistThreshold(J)V
    .registers 10

    .line 2051
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    const-wide/32 v3, 0x20000

    const-wide/32 v5, 0x200000

    move-wide v1, p1

    .line 2053
    invoke-static/range {v1 .. v6}, Landroid/net/connectivity/com/android/net/module/util/NetworkStatsUtils;->constrain(JJJ)J

    move-result-wide p1

    iput-wide p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPersistThreshold:J

    .line 2055
    sget-boolean p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGV:Z

    if-eqz p1, :cond_33

    .line 2056
    const-string p1, "NetworkStats"

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "advisePersistThreshold() given "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, ", clamped to "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPersistThreshold:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2060
    :cond_33
    iget-wide p1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mGlobalAlertBytes:J

    .line 2063
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mClock:Ljava/time/Clock;

    invoke-virtual {v0}, Ljava/time/Clock;->millis()J

    move-result-wide v0

    .line 2064
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2065
    :try_start_3e
    iget-boolean v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSystemReady:Z

    if-nez v3, :cond_47

    monitor-exit v2

    return-void

    :catchall_44
    move-exception v0

    move-object p0, v0

    goto :goto_64

    .line 2067
    :cond_47
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->updatePersistThresholdsLocked()V

    .line 2069
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v3, v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->maybePersistLocked(J)V

    .line 2070
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v3, v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->maybePersistLocked(J)V

    .line 2071
    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v3, v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->maybePersistLocked(J)V

    .line 2072
    monitor-exit v2
    :try_end_5a
    .catchall {:try_start_3e .. :try_end_5a} :catchall_44

    .line 2074
    iget-wide v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mGlobalAlertBytes:J

    cmp-long p1, p1, v0

    if-eqz p1, :cond_63

    .line 2075
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->registerGlobalAlert()V

    :cond_63
    return-void

    .line 2072
    :goto_64
    :try_start_64
    monitor-exit v2
    :try_end_65
    .catchall {:try_start_64 .. :try_end_65} :catchall_44

    throw p0
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v1, p3

    .line 2861
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    const-string v4, "NetworkStats"

    invoke-static {v3, v4, v2}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->hasDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v3

    if-nez v3, :cond_12

    goto/16 :goto_440

    .line 2864
    :cond_12
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 2865
    array-length v4, v1

    const/4 v5, 0x0

    const-wide/32 v6, 0x5265c00

    move v8, v5

    :goto_1d
    if-ge v8, v4, :cond_39

    aget-object v9, v1, v8

    .line 2866
    invoke-virtual {v3, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 2868
    const-string v10, "--duration="

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_36

    const/16 v10, 0xb

    .line 2870
    :try_start_2e
    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_36
    .catch Ljava/lang/NumberFormatException; {:try_start_2e .. :try_end_36} :catch_36

    :catch_36
    :cond_36
    add-int/lit8 v8, v8, 0x1

    goto :goto_1d

    .line 2877
    :cond_39
    const-string v4, "--poll"

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4c

    const-string v4, "poll"

    invoke-virtual {v3, v4}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4a

    goto :goto_4c

    :cond_4a
    move v4, v5

    goto :goto_4d

    :cond_4c
    :goto_4c
    const/4 v4, 0x1

    .line 2878
    :goto_4d
    const-string v9, "--checkin"

    invoke-virtual {v3, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    .line 2879
    const-string v10, "--bpfRawMap"

    invoke-virtual {v3, v10}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    .line 2880
    const-string v11, "--full"

    invoke-virtual {v3, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_6c

    const-string v11, "full"

    invoke-virtual {v3, v11}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_6a

    goto :goto_6c

    :cond_6a
    move v11, v5

    goto :goto_6d

    :cond_6c
    :goto_6c
    const/4 v11, 0x1

    .line 2881
    :goto_6d
    const-string v12, "--uid"

    invoke-virtual {v3, v12}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_80

    const-string v12, "detail"

    invoke-virtual {v3, v12}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7e

    goto :goto_80

    :cond_7e
    move v12, v5

    goto :goto_81

    :cond_80
    :goto_80
    const/4 v12, 0x1

    .line 2882
    :goto_81
    const-string v13, "--tag"

    invoke-virtual {v3, v13}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_94

    const-string v13, "detail"

    invoke-virtual {v3, v13}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_92

    goto :goto_94

    :cond_92
    move v13, v5

    goto :goto_95

    :cond_94
    :goto_94
    const/4 v13, 0x1

    .line 2884
    :goto_95
    new-instance v14, Landroid/net/connectivity/android/util/IndentingPrintWriter;

    const-string v3, "  "

    invoke-direct {v14, v2, v3}, Landroid/net/connectivity/android/util/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 2886
    iget-object v15, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    monitor-enter v15

    .line 2887
    :try_start_9f
    array-length v3, v1

    if-lez v3, :cond_b7

    const-string v3, "--proto"

    const/16 v16, 0x1

    aget-object v8, v1, v5

    invoke-virtual {v3, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b9

    .line 2889
    invoke-direct/range {p0 .. p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpProtoLocked(Ljava/io/FileDescriptor;)V

    .line 2890
    monitor-exit v15

    goto/16 :goto_440

    :catchall_b4
    move-exception v0

    goto/16 :goto_444

    :cond_b7
    const/16 v16, 0x1

    :cond_b9
    if-eqz v4, :cond_cc

    .line 2895
    invoke-virtual {v0, v5}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object v1

    const/16 v2, 0x103

    .line 2894
    invoke-direct {v0, v2, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->performPollLocked(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V

    .line 2896
    const-string v0, "Forced poll"

    invoke-virtual {v14, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2897
    monitor-exit v15

    goto/16 :goto_440

    :cond_cc
    if-eqz v9, :cond_11d

    .line 2901
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long v6, v4, v6

    .line 2904
    const-string v1, "v1,"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-wide/16 v8, 0x3e8

    .line 2905
    div-long v10, v6, v8

    invoke-virtual {v14, v10, v11}, Ljava/io/PrintWriter;->print(J)V

    const/16 v1, 0x2c

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->print(C)V

    .line 2906
    div-long v8, v4, v8

    invoke-virtual {v14, v8, v9}, Ljava/io/PrintWriter;->print(J)V

    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2908
    const-string v1, "xt"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2909
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-wide/from16 v17, v6

    move-wide v5, v4

    move-wide/from16 v3, v17

    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->dumpCheckin(Ljava/io/PrintWriter;JJ)V

    if-eqz v12, :cond_10a

    .line 2912
    const-string v1, "uid"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2913
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-object/from16 v2, p2

    invoke-virtual/range {v1 .. v6}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->dumpCheckin(Ljava/io/PrintWriter;JJ)V

    :cond_10a
    if-eqz v13, :cond_11a

    .line 2916
    const-string v1, "tag"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2917
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    move-object/from16 v1, p2

    move-wide v2, v3

    move-wide v4, v5

    invoke-virtual/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->dumpCheckin(Ljava/io/PrintWriter;JJ)V

    .line 2919
    :cond_11a
    monitor-exit v15

    goto/16 :goto_440

    :cond_11d
    if-eqz v10, :cond_125

    .line 2923
    invoke-direct {v0, v14, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpRawMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;[Ljava/lang/String;)V

    .line 2924
    monitor-exit v15

    goto/16 :goto_440

    .line 2927
    :cond_125
    const-string v1, "Directory:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2928
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2929
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsDir:Ljava/io/File;

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 2930
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2932
    const-string v1, "Configs:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2933
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2934
    const-string v1, "netstats_combine_subtype_enabled"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    invoke-interface {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getCombineSubtypeEnabled()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2935
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2936
    const-string v1, "netstats_store_files_in_apexdata"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getStoreFilesInApexData()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2937
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2938
    const-string v1, "netstats_import_legacy_target_attempts"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getImportLegacyTargetAttempts()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2939
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2940
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getStoreFilesInApexData()Z

    move-result v1
    :try_end_179
    .catchall {:try_start_9f .. :try_end_179} :catchall_b4

    if-eqz v1, :cond_1b7

    .line 2942
    :try_start_17b
    const-string v1, "platform legacy stats import attempts count"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyAttemptsCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 2943
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 2942
    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2944
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2945
    const-string v1, "platform legacy stats import successes count"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacySuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 2946
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 2945
    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2947
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2948
    const-string v1, "platform legacy stats import fallbacks count"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    .line 2949
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 2948
    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2950
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V
    :try_end_1b1
    .catch Ljava/io/IOException; {:try_start_17b .. :try_end_1b1} :catch_1b2
    .catchall {:try_start_17b .. :try_end_1b1} :catchall_b4

    goto :goto_1b7

    .line 2952
    :catch_1b2
    :try_start_1b2
    const-string v1, "(failed to dump platform legacy stats import counters)"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2955
    :cond_1b7
    :goto_1b7
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enable_network_stats_event_logger: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSupportEventLogger:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2956
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "store_transport_types: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStoreTransportTypes:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2957
    const-string v1, "netstats_fastdatainput_target_attempts"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    .line 2958
    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->getUseFastDataInputTargetAttempts()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 2957
    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2959
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V
    :try_end_1f5
    .catchall {:try_start_1b2 .. :try_end_1f5} :catchall_b4

    .line 2961
    :try_start_1f5
    const-string v1, "FastDataInput successes"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputSuccessesCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2962
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2963
    const-string v1, "FastDataInput fallbacks"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mFastDataInputFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2964
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V
    :try_end_219
    .catch Ljava/io/IOException; {:try_start_1f5 .. :try_end_219} :catch_21a
    .catchall {:try_start_1f5 .. :try_end_219} :catchall_b4

    goto :goto_21f

    .line 2966
    :catch_21a
    :try_start_21a
    const-string v1, "(failed to dump FastDataInput counters)"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2968
    :goto_21f
    const-string v1, "trafficstats.client.cache.config"

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mTrafficStatsRateLimitCacheClientSideConfig:Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

    invoke-virtual {v14, v1, v2}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2970
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2972
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2974
    const-string v1, "Active interfaces:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2975
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    move v1, v5

    .line 2976
    :goto_235
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_259

    .line 2977
    const-string v2, "iface"

    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2978
    const-string v2, "ident"

    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIfaces:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2979
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_235

    .line 2981
    :cond_259
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2983
    const-string v1, "Active UID interfaces:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2984
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    move v1, v5

    .line 2985
    :goto_265
    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_289

    .line 2986
    const-string v2, "iface"

    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2987
    const-string v2, "ident"

    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidIfaces:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v14, v2, v3}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->print(Ljava/lang/String;Ljava/lang/Object;)Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2988
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_265

    .line 2990
    :cond_289
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2992
    const-string v1, "All wifi interfaces:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 2993
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 2994
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllWifiIfacesSinceBoot:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_29a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2bb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 2995
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_29a

    .line 2997
    :cond_2bb
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 2998
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3000
    const-string v1, "All mobile interfaces:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3001
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3002
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAllMobileIfacesSinceBoot:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2cf
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 3003
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    goto :goto_2cf

    .line 3005
    :cond_2f0
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3006
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3010
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mOpenSessionCallsLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_2f9
    .catchall {:try_start_21a .. :try_end_2f9} :catchall_b4

    .line 3011
    :try_start_2f9
    new-instance v2, Ljava/util/HashMap;

    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mOpenSessionCallsPerCaller:Ljava/util/HashMap;

    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 3012
    monitor-exit v1
    :try_end_301
    .catchall {:try_start_2f9 .. :try_end_301} :catchall_441

    .line 3013
    :try_start_301
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 3014
    new-instance v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda2;

    invoke-direct {v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 3016
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v3, v2, -0x14

    .line 3017
    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 3018
    const-string v4, "Top openSession callers:"

    invoke-virtual {v14, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3019
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    add-int/lit8 v2, v2, -0x1

    :goto_326
    if-lt v2, v3, :cond_344

    .line 3021
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 3022
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v14, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    const-string v5, "="

    invoke-virtual {v14, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v14, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, -0x1

    goto :goto_326

    .line 3025
    :cond_344
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3026
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3028
    iget-boolean v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSupportEventLogger:Z

    if-eqz v1, :cond_353

    .line 3029
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mEventLogger:Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;

    invoke-virtual {v1, v14}, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 3032
    :cond_353
    const-string v1, "Stats Providers:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3033
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3034
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda3;

    invoke-direct {v1, v14, v12}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda3;-><init>(Landroid/net/connectivity/android/util/IndentingPrintWriter;Z)V

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->invokeForAllStatsProviderCallbacks(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;)V

    .line 3046
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3047
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3049
    const-string v1, "Stats Observers:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3050
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3051
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsObservers:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    invoke-virtual {v1, v14}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 3052
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3053
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3055
    const-string v1, "Dev stats:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3056
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3057
    const-string v1, "Pending bytes: "

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    if-eqz v11, :cond_391

    .line 3059
    const-string v1, "Complete history:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_396

    .line 3061
    :cond_391
    const-string v1, "History since boot:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3063
    :goto_396
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3065
    const-string v1, "Xt stats:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3066
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3067
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v1, v14, v11}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->dumpLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;Z)V

    .line 3068
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    if-eqz v12, :cond_3bb

    .line 3071
    const-string v1, "UID stats:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3072
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3073
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v1, v14, v11}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->dumpLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;Z)V

    .line 3074
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    :cond_3bb
    if-eqz v13, :cond_3cd

    .line 3078
    const-string v1, "UID tag stats:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3079
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3080
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidTagRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v1, v14, v11}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->dumpLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;Z)V

    .line 3081
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3084
    :cond_3cd
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3085
    const-string v1, "InterfaceMapHelper:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3086
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3087
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mInterfaceMapHelper:Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;

    invoke-virtual {v1, v14}, Landroid/net/connectivity/com/android/server/net/BpfInterfaceMapHelper;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 3088
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3090
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3091
    const-string v1, "BPF map status:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3092
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3093
    invoke-direct {v0, v14}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpMapStatus(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 3094
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3095
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3100
    const-string v1, "BPF map content:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3101
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3102
    invoke-direct {v0, v14}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpCookieTagMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 3103
    invoke-direct {v0, v14}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpUidCounterSetMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 3104
    invoke-direct {v0, v14}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpAppUidStatsMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 3105
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsMapA:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v2, "mStatsMapA"

    invoke-direct {v0, v1, v14, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpStatsMapLocked(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/android/util/IndentingPrintWriter;Ljava/lang/String;)V

    .line 3106
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsMapB:Landroid/net/connectivity/com/android/net/module/util/IBpfMap;

    const-string v2, "mStatsMapB"

    invoke-direct {v0, v1, v14, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpStatsMapLocked(Landroid/net/connectivity/com/android/net/module/util/IBpfMap;Landroid/net/connectivity/android/util/IndentingPrintWriter;Ljava/lang/String;)V

    .line 3107
    invoke-direct {v0, v14}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->dumpIfaceStatsMapLocked(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 3108
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3110
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3111
    const-string v1, "SkDestroyListener logs:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3112
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3113
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSkDestroyListener:Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;

    invoke-virtual {v1, v14}, Landroid/net/connectivity/com/android/net/module/util/SkDestroyListener;->dump(Ljava/io/PrintWriter;)V

    .line 3114
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3116
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->println()V

    .line 3117
    const-string v1, "NetworkStatsFactory logs:"

    invoke-virtual {v14, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3118
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->increaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3119
    iget-object v0, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    invoke-virtual {v0, v14}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V

    .line 3120
    invoke-virtual {v14}, Landroid/net/connectivity/android/util/IndentingPrintWriter;->decreaseIndent()Landroid/net/connectivity/android/util/IndentingPrintWriter;

    .line 3121
    monitor-exit v15
    :try_end_440
    .catchall {:try_start_301 .. :try_end_440} :catchall_b4

    :goto_440
    return-void

    :catchall_441
    move-exception v0

    .line 3012
    :try_start_442
    monitor-exit v1
    :try_end_443
    .catchall {:try_start_442 .. :try_end_443} :catchall_441

    :try_start_443
    throw v0

    .line 3121
    :goto_444
    monitor-exit v15
    :try_end_445
    .catchall {:try_start_443 .. :try_end_445} :catchall_b4

    throw v0
.end method

.method public forceUpdate()V
    .registers 5

    .line 2038
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    .line 2040
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x1

    .line 2043
    :try_start_a
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {p0, v3, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->performPoll(ILandroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    :try_end_12
    .catchall {:try_start_a .. :try_end_12} :catchall_16

    .line 2045
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_16
    move-exception p0

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2046
    throw p0
.end method

.method public getDataLayerSnapshotForUid(I)Landroid/net/NetworkStats;
    .registers 7

    .line 1881
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/4 v1, 0x0

    if-eq v0, p1, :cond_18

    .line 1882
    const-string p0, "NetworkStats"

    const-string p1, "Snapshots only available for calling UID"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1883
    new-instance p0, Landroid/net/NetworkStats;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-direct {p0, v2, v3, v1}, Landroid/net/NetworkStats;-><init>(JI)V

    return-object p0

    .line 1891
    :cond_18
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 1894
    :try_start_1c
    sget-object v0, Landroid/net/NetworkStats;->INTERFACES_ALL:[Ljava/lang/String;

    const/4 v4, -0x1

    invoke-direct {p0, p1, v0, v4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->readNetworkStatsUidDetail(I[Ljava/lang/String;I)Landroid/net/NetworkStats;

    move-result-object p1
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_4e

    .line 1896
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1900
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidOperations:Landroid/net/NetworkStats;

    invoke-virtual {p1, p0}, Landroid/net/NetworkStats;->spliceOperationsFrom(Landroid/net/NetworkStats;)V

    .line 1902
    new-instance p0, Landroid/net/NetworkStats;

    .line 1903
    invoke-virtual {p1}, Landroid/net/NetworkStats;->getElapsedRealtime()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/net/NetworkStats;->size()I

    move-result v0

    invoke-direct {p0, v2, v3, v0}, Landroid/net/NetworkStats;-><init>(JI)V

    const/4 v0, 0x0

    .line 1906
    :goto_39
    invoke-virtual {p1}, Landroid/net/NetworkStats;->size()I

    move-result v2

    if-ge v1, v2, :cond_4d

    .line 1907
    invoke-virtual {p1, v1, v0}, Landroid/net/NetworkStats;->getValues(ILandroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats$Entry;

    move-result-object v0

    .line 1908
    sget-object v2, Landroid/net/NetworkStats;->IFACE_ALL:Ljava/lang/String;

    iput-object v2, v0, Landroid/net/NetworkStats$Entry;->iface:Ljava/lang/String;

    .line 1909
    invoke-virtual {p0, v0}, Landroid/net/NetworkStats;->combineValues(Landroid/net/NetworkStats$Entry;)Landroid/net/NetworkStats;

    add-int/lit8 v1, v1, 0x1

    goto :goto_39

    :cond_4d
    return-object p0

    :catchall_4e
    move-exception p0

    .line 1896
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 1897
    throw p0
.end method

.method public getIfaceStats(Ljava/lang/String;)Landroid/net/connectivity/android/net/netstats/StatsResult;
    .registers 2

    .line 2161
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2162
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getIfaceStatsInternal(Ljava/lang/String;)Landroid/net/NetworkStats$Entry;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getStatsResultFromEntryOrNull(Landroid/net/NetworkStats$Entry;)Landroid/net/connectivity/android/net/netstats/StatsResult;

    move-result-object p0

    return-object p0
.end method

.method public getMobileIfaces()[Ljava/lang/String;
    .registers 1

    .line 1951
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mMobileIfaces:[Ljava/lang/String;

    invoke-virtual {p0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    return-object p0
.end method

.method public getRateLimitCacheConfig()Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;
    .registers 3

    .line 2190
    new-instance v0, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;

    invoke-direct {v0}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;-><init>()V

    .line 2192
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-direct {p0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->useClientSideCache(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;->setIsCacheEnabled(Z)Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mTrafficStatsRateLimitCacheClientSideConfig:Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

    iget v1, v1, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;->expiryDurationMs:I

    .line 2193
    invoke-virtual {v0, v1}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;->setExpiryDurationMs(I)Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mTrafficStatsRateLimitCacheClientSideConfig:Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

    iget p0, p0, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;->maxEntries:I

    .line 2195
    invoke-virtual {v0, p0}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;->setMaxEntries(I)Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;

    move-result-object p0

    .line 2196
    invoke-virtual {p0}, Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig$Builder;->build()Landroid/net/connectivity/android/net/netstats/TrafficStatsRateLimitCacheConfig;

    move-result-object p0

    return-object p0
.end method

.method public getTotalStats()Landroid/net/connectivity/android/net/netstats/StatsResult;
    .registers 2

    .line 2184
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getTotalStatsInternal()Landroid/net/NetworkStats$Entry;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getStatsResultFromEntryOrNull(Landroid/net/NetworkStats$Entry;)Landroid/net/connectivity/android/net/netstats/StatsResult;

    move-result-object p0

    return-object p0
.end method

.method public getUidStats(I)Landroid/net/connectivity/android/net/netstats/StatsResult;
    .registers 4

    .line 2137
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-eq v0, v1, :cond_c

    if-eq v0, p1, :cond_c

    const/4 p0, 0x0

    return-object p0

    .line 2141
    :cond_c
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->nativeGetUidStat(I)Landroid/net/NetworkStats$Entry;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getStatsResultFromEntryOrNull(Landroid/net/NetworkStats$Entry;)Landroid/net/connectivity/android/net/netstats/StatsResult;

    move-result-object p0

    return-object p0
.end method

.method public getUidStatsForTransport(I)Landroid/net/NetworkStats;
    .registers 4

    .line 1934
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    .line 1936
    :try_start_5
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getAllIfacesSinceBoot(I)[Ljava/lang/String;

    move-result-object p1

    .line 1937
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->getNetworkStatsUidDetail([Ljava/lang/String;)Landroid/net/NetworkStats;

    move-result-object p0

    .line 1942
    invoke-virtual {p0}, Landroid/net/NetworkStats;->withoutInterfaces()Landroid/net/NetworkStats;

    move-result-object p0
    :try_end_11
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_11} :catch_12

    return-object p0

    :catch_12
    move-exception p0

    .line 1944
    const-string p1, "NetworkStats"

    const-string v0, "Error compiling UID stats"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1945
    new-instance p0, Landroid/net/NetworkStats;

    const-wide/16 v0, 0x0

    const/4 p1, 0x0

    invoke-direct {p0, v0, v1, p1}, Landroid/net/NetworkStats;-><init>(JI)V

    return-object p0
.end method

.method public handleOnCollapsedRatTypeChanged()V
    .registers 5

    .line 2305
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 2306
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x6

    .line 2307
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 2306
    invoke-virtual {v0, v1, v2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 2307
    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getPollDelay()J

    move-result-wide v2

    .line 2306
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public incrementOperationCount(III)V
    .registers 21

    move-object/from16 v0, p0

    move/from16 v2, p1

    move/from16 v1, p3

    .line 1956
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    if-eq v3, v2, :cond_15

    .line 1957
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    const-string v4, "android.permission.UPDATE_DEVICE_STATS"

    const-string v5, "NetworkStats"

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    :cond_15
    if-ltz v1, :cond_61

    if-eqz p2, :cond_5b

    .line 1967
    iget-object v3, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    monitor-enter v3

    .line 1968
    :try_start_1c
    iget-object v4, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidCounterSet:Landroid/util/SparseIntArray;

    const/4 v5, 0x0

    invoke-virtual {v4, v2, v5}, Landroid/util/SparseIntArray;->get(II)I

    move-result v4

    .line 1969
    iget-object v5, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidOperations:Landroid/net/NetworkStats;

    iget-object v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIface:Ljava/lang/String;
    :try_end_27
    .catchall {:try_start_1c .. :try_end_27} :catchall_56

    int-to-long v13, v1

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    const-wide/16 v10, 0x0

    move-wide v14, v13

    const-wide/16 v12, 0x0

    move-object/from16 v16, v3

    move-object v1, v5

    move/from16 v3, p1

    move/from16 v5, p2

    :try_start_38
    invoke-virtual/range {v1 .. v15}, Landroid/net/NetworkStats;->combineValues(Ljava/lang/String;IIIJJJJJ)Landroid/net/NetworkStats;

    move v3, v4

    .line 1971
    iget-object v1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUidOperations:Landroid/net/NetworkStats;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveIface:Ljava/lang/String;

    const-wide/16 v9, 0x0

    const-wide/16 v11, 0x0

    const/4 v4, 0x0

    const-wide/16 v5, 0x0

    const-wide/16 v7, 0x0

    move-object v2, v1

    move-object v1, v0

    move-object v0, v2

    move/from16 v2, p1

    move-wide v13, v14

    invoke-virtual/range {v0 .. v14}, Landroid/net/NetworkStats;->combineValues(Ljava/lang/String;IIIJJJJJ)Landroid/net/NetworkStats;

    .line 1973
    monitor-exit v16

    return-void

    :catchall_54
    move-exception v0

    goto :goto_59

    :catchall_56
    move-exception v0

    move-object/from16 v16, v3

    :goto_59
    monitor-exit v16
    :try_end_5a
    .catchall {:try_start_38 .. :try_end_5a} :catchall_54

    throw v0

    .line 1964
    :cond_5b
    const-string v0, "operation count must have specific tag"

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1961
    :cond_61
    const-string v0, "operation count can only be incremented"

    invoke-static {v0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;
    .registers 2

    .line 3524
    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSupportEventLogger:Z

    if-eqz p0, :cond_a

    .line 3525
    new-instance p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;-><init>(I)V

    return-object p0

    :cond_a
    const/4 p0, 0x0

    return-object p0
.end method

.method public noteUidForeground(IZ)V
    .registers 6

    .line 2001
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    .line 2002
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2004
    :try_start_8
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidCounterSet:Landroid/util/SparseIntArray;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    if-eq v1, p2, :cond_1c

    .line 2006
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mActiveUidCounterSet:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p1, p2}, Landroid/util/SparseIntArray;->put(II)V

    .line 2007
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->setKernelCounterSet(II)V

    goto :goto_1c

    :catchall_1a
    move-exception p0

    goto :goto_1e

    .line 2009
    :cond_1c
    :goto_1c
    monitor-exit v0

    return-void

    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_8 .. :try_end_1f} :catchall_1a

    throw p0
.end method

.method public notifyNetworkStatus([Landroid/net/Network;[Landroid/net/NetworkStateSnapshot;Ljava/lang/String;[Landroid/net/UnderlyingNetworkInfo;)V
    .registers 8

    .line 2020
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    .line 2022
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    const/4 v2, 0x3

    .line 2025
    :try_start_a
    invoke-virtual {p0, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeCreatePollEvent(I)Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;

    move-result-object v2

    .line 2024
    invoke-direct {p0, p1, p2, p3, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->handleNotifyNetworkStatus([Landroid/net/Network;[Landroid/net/NetworkStateSnapshot;Ljava/lang/String;Landroid/net/connectivity/com/android/server/net/NetworkStatsEventLogger$PollEvent;)V
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_1a

    .line 2027
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2033
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsFactory:Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;

    invoke-virtual {p0, p4}, Landroid/net/connectivity/com/android/server/net/NetworkStatsFactory;->updateUnderlyingNetworkInfos([Landroid/net/UnderlyingNetworkInfo;)V

    return-void

    :catchall_1a
    move-exception p0

    .line 2027
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2028
    throw p0
.end method

.method public openSession()Landroid/net/INetworkStatsSession;
    .registers 3

    const/4 v0, 0x4

    const/4 v1, 0x0

    .line 1564
    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->openSessionInternal(ILjava/lang/String;)Landroid/net/INetworkStatsSession;

    move-result-object p0

    return-object p0
.end method

.method public openSessionForUsageStats(ILjava/lang/String;)Landroid/net/INetworkStatsSession;
    .registers 5

    .line 1570
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1571
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    .line 1572
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 1571
    invoke-static {v0, v1, p2}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforcePackageNameMatchesUid(Landroid/content/Context;ILjava/lang/String;)V

    .line 1573
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->openSessionInternal(ILjava/lang/String;)Landroid/net/INetworkStatsSession;

    move-result-object p0

    return-object p0
.end method

.method public registerNetworkStatsProvider(Ljava/lang/String;Landroid/net/netstats/provider/INetworkStatsProvider;)Landroid/net/netstats/provider/INetworkStatsProviderCallback;
    .registers 13

    .line 3362
    const-string v1, "NetworkStats"

    const-string v0, "registerNetworkStatsProvider from "

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    const-string v3, "android.permission.NETWORK_STATS_PROVIDER"

    const-string v4, "android.permission.MAINLINE_NETWORK_STACK"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceAnyPermissionOf(Landroid/content/Context;[Ljava/lang/String;)V

    .line 3364
    const-string v2, "provider is null"

    invoke-static {p2, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3365
    const-string v2, "tag is null"

    invoke-static {p1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 3366
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    const-class v3, Landroid/net/NetworkPolicyManager;

    .line 3367
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/net/NetworkPolicyManager;

    .line 3369
    :try_start_26
    new-instance v3, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;

    iget-object v6, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderSem:Ljava/util/concurrent/Semaphore;

    iget-object v7, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAlertObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;

    iget-object v8, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderCbList:Ljava/util/concurrent/CopyOnWriteArrayList;

    move-object v4, p1

    move-object v5, p2

    invoke-direct/range {v3 .. v9}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;-><init>(Ljava/lang/String;Landroid/net/netstats/provider/INetworkStatsProvider;Ljava/util/concurrent/Semaphore;Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;Ljava/util/concurrent/CopyOnWriteArrayList;Landroid/net/NetworkPolicyManager;)V

    .line 3372
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsProviderCbList:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p0, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 3373
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, v3, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsProviderCallbackImpl;->mTag:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " uid/pid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3374
    invoke-static {}, Landroid/net/INetworkStatsService$Stub;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/net/INetworkStatsService$Stub;->getCallingPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 3373
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_61
    .catch Landroid/os/RemoteException; {:try_start_26 .. :try_end_61} :catch_62

    return-object v3

    :catch_62
    move-exception v0

    move-object p0, v0

    .line 3377
    const-string p1, "registerNetworkStatsProvider failed"

    invoke-static {v1, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public registerUsageCallback(Ljava/lang/String;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;)Landroid/net/DataUsageRequest;
    .registers 15

    .line 2082
    const-string v0, "calling package is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2083
    const-string v0, "DataUsageRequest is null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2084
    iget-object v0, p2, Landroid/net/DataUsageRequest;->template:Landroid/net/NetworkTemplate;

    const-string v1, "NetworkTemplate is null"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2085
    const-string v0, "callback is null"

    invoke-static {p3, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2087
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v5

    .line 2088
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    .line 2089
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-static {v0, v6, p1}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforcePackageNameMatchesUid(Landroid/content/Context;ILjava/lang/String;)V

    .line 2090
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->checkAccessLevel(Ljava/lang/String;)I

    move-result v8

    .line 2092
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v9

    .line 2094
    :try_start_2b
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsObservers:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    move-object v7, p1

    move-object v3, p2

    move-object v4, p3

    invoke-virtual/range {v1 .. v8}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->register(Landroid/content/Context;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)Landroid/net/DataUsageRequest;

    move-result-object p1
    :try_end_36
    .catchall {:try_start_2b .. :try_end_36} :catchall_49

    .line 2097
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2101
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    const/4 p2, 0x7

    .line 2102
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    const/4 p3, 0x1

    .line 2101
    invoke-virtual {p0, p3, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-object p1

    :catchall_49
    move-exception v0

    move-object p0, v0

    .line 2097
    invoke-static {v9, v10}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2098
    throw p0
.end method

.method public setStatsProviderWarningAndLimitAsync(Ljava/lang/String;JJ)V
    .registers 14

    .line 2850
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/net/connectivity/com/android/net/module/util/PermissionUtils;->enforceNetworkStackPermission(Landroid/content/Context;)V

    .line 2851
    sget-boolean v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->LOGV:Z

    if-eqz v0, :cond_2f

    .line 2852
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setStatsProviderWarningAndLimitAsync("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "NetworkStats"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2855
    :cond_2f
    new-instance v2, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda1;

    move-object v3, p1

    move-wide v4, p2

    move-wide v6, p4

    invoke-direct/range {v2 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;JJ)V

    invoke-direct {p0, v2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->invokeForAllStatsProviderCallbacks(Landroid/net/connectivity/com/android/server/net/NetworkStatsService$ThrowingConsumer;)V

    return-void
.end method

.method shouldRunComparison()Z
    .registers 4

    .line 1466
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1470
    :try_start_8
    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;->get()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0a0005

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v2, 0x1

    if-eq v0, v2, :cond_19

    goto :goto_1e

    .line 1472
    :cond_19
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    goto :goto_1e

    .line 1475
    :cond_1c
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_1e
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_8 .. :try_end_1e} :catch_1e

    :catch_1e
    :goto_1e
    if-eqz v1, :cond_25

    .line 1481
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    goto :goto_2b

    :cond_25
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mDeps:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$Dependencies;->isDebuggable()Z

    move-result p0

    :goto_2b
    return p0
.end method

.method public systemReady()V
    .registers 12

    .line 1049
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x1

    .line 1050
    :try_start_4
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSystemReady:Z

    .line 1052
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->makeRecordersLocked()V

    .line 1054
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->updatePersistThresholdsLocked()V

    .line 1057
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->maybeUpgradeLegacyStatsLocked()V

    .line 1061
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtRecorder:Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsRecorder;->getOrLoadCompleteLocked()Landroid/net/NetworkStatsCollection;

    move-result-object v0

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mXtStatsCached:Landroid/net/NetworkStatsCollection;

    .line 1064
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->bootstrapStatsLocked()V

    .line 1065
    monitor-exit v1
    :try_end_1b
    .catchall {:try_start_4 .. :try_end_1b} :catchall_bb

    .line 1068
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    const-class v1, Landroid/net/TetheringManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/TetheringManager;

    .line 1069
    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda8;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mTetherListener:Landroid/net/TetheringManager$TetheringEventCallback;

    invoke-virtual {v0, v1, v2}, Landroid/net/TetheringManager;->registerTetheringEventCallback(Ljava/util/concurrent/Executor;Landroid/net/TetheringManager$TetheringEventCallback;)V

    .line 1073
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "com.android.server.action.NETWORK_STATS_POLL"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1074
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mPollReceiver:Landroid/content/BroadcastReceiver;

    const-string v3, "android.permission.READ_NETWORK_USAGE_HISTORY"

    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v0, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 1077
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.UID_REMOVED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1078
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mRemovedReceiver:Landroid/content/BroadcastReceiver;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 1081
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.USER_REMOVED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1082
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mUserReceiver:Landroid/content/BroadcastReceiver;

    iget-object v3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v2, v0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 1085
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.ACTION_SHUTDOWN"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1086
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mShutdownReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1089
    :try_start_70
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mNetd:Landroid/net/connectivity/android/net/INetd;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAlertObserver:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$AlertObserver;

    invoke-interface {v0, v1}, Landroid/net/connectivity/android/net/INetd;->registerUnsolicitedEventListener(Landroid/net/connectivity/android/net/INetdUnsolicitedEventListener;)V
    :try_end_77
    .catch Landroid/os/RemoteException; {:try_start_70 .. :try_end_77} :catch_78
    .catch Landroid/os/ServiceSpecificException; {:try_start_70 .. :try_end_77} :catch_78

    goto :goto_80

    :catch_78
    move-exception v0

    .line 1091
    const-string v1, "NetworkStats"

    const-string v2, "Error registering event listener :"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1095
    :goto_80
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.android.server.action.NETWORK_STATS_POLL"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v2, 0x4000000

    const/4 v3, 0x0

    .line 1096
    invoke-static {v0, v3, v1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v10

    .line 1099
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    .line 1100
    iget-object v4, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mSettings:Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;

    .line 1101
    invoke-interface {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$NetworkStatsSettings;->getPollInterval()J

    move-result-wide v8

    const/4 v5, 0x3

    .line 1100
    invoke-virtual/range {v4 .. v10}, Landroid/app/AlarmManager;->setInexactRepeating(IJJLandroid/app/PendingIntent;)V

    .line 1103
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContentResolver:Landroid/content/ContentResolver;

    const-string v1, "netstats_combine_subtype_enabled"

    .line 1104
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mContentObserver:Landroid/database/ContentObserver;

    .line 1103
    invoke-virtual {v0, v1, v3, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 1109
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService$$ExternalSyntheticLambda9;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsService;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1112
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->registerGlobalAlert()V

    return-void

    :catchall_bb
    move-exception v0

    move-object p0, v0

    .line 1065
    :try_start_bd
    monitor-exit v1
    :try_end_be
    .catchall {:try_start_bd .. :try_end_be} :catchall_bb

    throw p0
.end method

.method tryIncrementLegacyFallbacksCounter()V
    .registers 3

    .line 1457
    :try_start_0
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->get()I

    move-result v0

    .line 1458
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mImportLegacyFallbacksCounter:Landroid/net/connectivity/com/android/server/net/PersistentInt;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/net/PersistentInt;->set(I)V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_d} :catch_e

    return-void

    :catch_e
    move-exception p0

    .line 1460
    const-string v0, "NetworkStats"

    const-string v1, "Failed to update fallback counter."

    invoke-static {v0, v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public unregisterUsageRequest(Landroid/net/DataUsageRequest;)V
    .registers 5

    .line 2109
    const-string v0, "DataUsageRequest is null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 2111
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 2112
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 2114
    :try_start_d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsService;->mStatsObservers:Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;

    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->unregister(Landroid/net/DataUsageRequest;I)V
    :try_end_12
    .catchall {:try_start_d .. :try_end_12} :catchall_16

    .line 2116
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return-void

    :catchall_16
    move-exception p0

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2117
    throw p0
.end method
