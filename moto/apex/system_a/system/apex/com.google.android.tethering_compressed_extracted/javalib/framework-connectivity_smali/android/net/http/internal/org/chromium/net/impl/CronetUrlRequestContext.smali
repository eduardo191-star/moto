.class public Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
.super Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBase;
.source "CronetUrlRequestContext.java"


# annotations
.annotation runtime Landroid/net/http/internal/org/jni_zero/JNINamespace;
    value = "cronet"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;,
        Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;
    }
.end annotation


# static fields
.field public static final blacklist ALWAYS_ENABLE_BROTLI_FLAG_NAME:Ljava/lang/String; = "Cronet_always_enable_brotli"

.field static final blacklist LOG_TAG:Ljava/lang/String;

.field public static final blacklist OVERRIDE_NETWORK_THREAD_PRIORITY_FLAG_NAME:Ljava/lang/String; = "Cronet_override_network_thread_priority"

.field private static final blacklist sInUseStoragePaths:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final blacklist mActiveRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private blacklist mDownstreamThroughputKbps:I

.field private blacklist mEffectiveConnectionType:I

.field private final blacklist mFinishedListenerLock:Ljava/lang/Object;

.field private final blacklist mFinishedListenerMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;",
            "Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mHttpRttMs:I

.field private final blacklist mInUseStoragePath:Ljava/lang/String;

.field private final blacklist mInitCompleted:Landroid/os/ConditionVariable;

.field private blacklist mIsLogging:Z

.field private blacklist mIsStoppingNetLog:Z

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mLogId:J

.field private final blacklist mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

.field private blacklist mNetworkHandle:J

.field private final blacklist mNetworkQualityEstimatorEnabled:Z

.field private final blacklist mNetworkQualityLock:Ljava/lang/Object;

.field private blacklist mNetworkThread:Ljava/lang/Thread;

.field private blacklist mProxyCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRttListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/ObserverList<",
            "Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mRunningRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final blacklist mStopNetLogCompleted:Landroid/os/ConditionVariable;

.field private final blacklist mThroughputListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/net/http/internal/org/chromium/base/ObserverList<",
            "Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mTransportRttMs:I

.field private blacklist mUrlRequestContextAdapter:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmLock(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmUrlRequestContextAdapter(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;)J
    .registers 3

    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    return-wide v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 64
    const-class v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    .line 166
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->sInUseStoragePaths:Ljava/util/HashSet;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;J)V
    .registers 23
    .param p1, "builder"    # Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .param p2, "startUptimeMillis"    # J

    .line 252
    move-object/from16 v1, p0

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBase;-><init>()V

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    .line 69
    new-instance v0, Landroid/os/ConditionVariable;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mInitCompleted:Landroid/os/ConditionVariable;

    .line 75
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRunningRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 86
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0, v2}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mActiveRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 106
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    .line 113
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mFinishedListenerLock:Ljava/lang/Object;

    .line 119
    iput v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mEffectiveConnectionType:I

    .line 126
    const/4 v0, -0x1

    iput v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mHttpRttMs:I

    .line 133
    iput v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mTransportRttMs:I

    .line 140
    iput v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mDownstreamThroughputKbps:I

    .line 143
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;-><init>()V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRttListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    .line 148
    new-instance v0, Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-direct {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;-><init>()V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mThroughputListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    .line 154
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mFinishedListenerMap:Ljava/util/Map;

    .line 162
    new-instance v0, Landroid/os/ConditionVariable;

    invoke-direct {v0}, Landroid/os/ConditionVariable;-><init>()V

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mStopNetLogCompleted:Landroid/os/ConditionVariable;

    .line 180
    const-wide/16 v2, -0x1

    iput-wide v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkHandle:J

    .line 253
    const-string v0, "CronetUrlRequestContext#CronetUrlRequestContext"

    .line 254
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v2

    .line 255
    .local v2, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_5f
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRttListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->disableThreadAsserts()V

    .line 256
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mThroughputListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->disableThreadAsserts()V

    .line 257
    invoke-virtual/range {p1 .. p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->networkQualityEstimatorEnabled()Z

    move-result v0

    iput-boolean v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    .line 258
    nop

    .line 259
    invoke-virtual/range {p1 .. p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getContext()Landroid/content/Context;

    move-result-object v0
    :try_end_74
    .catchall {:try_start_5f .. :try_end_74} :catchall_14d

    move-object/from16 v3, p1

    :try_start_76
    invoke-static {v0, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->ensureInitialized(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;)Z

    move-result v0

    move v4, v0

    .line 260
    .local v4, "triggeredInitialization":Z
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->httpCacheMode()I

    move-result v0

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v0, v5, :cond_a3

    .line 261
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->storagePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mInUseStoragePath:Ljava/lang/String;

    .line 262
    sget-object v5, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->sInUseStoragePaths:Ljava/util/HashSet;

    monitor-enter v5
    :try_end_8c
    .catchall {:try_start_76 .. :try_end_8c} :catchall_14b

    .line 263
    :try_start_8c
    sget-object v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->sInUseStoragePaths:Ljava/util/HashSet;

    iget-object v7, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mInUseStoragePath:Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_98

    .line 266
    monitor-exit v5

    goto :goto_a5

    .line 264
    :cond_98
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v6, "Disk cache storage path already in use"

    invoke-direct {v0, v6}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v4    # "triggeredInitialization":Z
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "startUptimeMillis":J
    throw v0

    .line 266
    .restart local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v4    # "triggeredInitialization":Z
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "startUptimeMillis":J
    :catchall_a0
    move-exception v0

    monitor-exit v5
    :try_end_a2
    .catchall {:try_start_8c .. :try_end_a2} :catchall_a0

    .end local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "startUptimeMillis":J
    :try_start_a2
    throw v0

    .line 268
    .restart local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "startUptimeMillis":J
    :cond_a3
    iput-object v6, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mInUseStoragePath:Ljava/lang/String;

    .line 271
    :goto_a5
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getProxyOptions()Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;

    move-result-object v0

    if-eqz v0, :cond_b5

    .line 272
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getProxyOptions()Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;->createProxyCallbackList()Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mProxyCallbacks:Ljava/util/List;

    .line 274
    :cond_b5
    iget-object v5, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v5
    :try_end_b8
    .catchall {:try_start_a2 .. :try_end_b8} :catchall_14b

    .line 275
    :try_start_b8
    const-string v0, "CronetUrlRequestContext#CronetUrlRequestContext creating adapter"

    .line 276
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0
    :try_end_be
    .catchall {:try_start_b8 .. :try_end_be} :catchall_148

    move-object v7, v0

    .line 279
    .local v7, "adapterTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    nop

    .line 280
    :try_start_c0
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v0

    .line 282
    invoke-static {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->createNativeUrlRequestContextConfig(Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;)J

    move-result-wide v8

    .line 281
    invoke-interface {v0, v8, v9}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->createRequestContextAdapter(J)J

    move-result-wide v8

    iput-wide v8, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J
    :try_end_ce
    .catchall {:try_start_c0 .. :try_end_ce} :catchall_13b

    .line 283
    if-eqz v7, :cond_d3

    :try_start_d0
    invoke-virtual {v7}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 284
    .end local v7    # "adapterTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_d3
    iget-wide v7, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    const-wide/16 v9, 0x0

    cmp-long v0, v7, v9

    if-eqz v0, :cond_133

    .line 287
    monitor-exit v5
    :try_end_dc
    .catchall {:try_start_d0 .. :try_end_dc} :catchall_148

    .line 288
    :try_start_dc
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->getCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    move-result-object v0

    move-object v12, v0

    .line 289
    .local v12, "cronetSource":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v12}, Landroid/net/http/internal/org/chromium/net/impl/CronetLoggerFactory;->createLogger(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    move-result-object v0

    iput-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    .line 290
    iget-object v0, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;->generateId()J

    move-result-wide v7

    iput-wide v7, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLogId:J

    .line 291
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->toLoggerInfo()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;

    move-result-object v10
    :try_end_f7
    .catchall {:try_start_dc .. :try_end_f7} :catchall_14b

    .line 293
    .local v10, "builderLoggerInfo":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;
    :try_start_f7
    iget-object v7, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    .line 294
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->getLogId()J

    move-result-wide v8

    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->buildCronetVersion()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    move-result-object v11

    .line 293
    invoke-virtual/range {v7 .. v12}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;->logCronetEngineCreation(JLandroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)V
    :try_end_104
    .catch Ljava/lang/RuntimeException; {:try_start_f7 .. :try_end_104} :catch_105
    .catchall {:try_start_f7 .. :try_end_104} :catchall_14b

    .line 298
    goto :goto_10d

    .line 295
    :catch_105
    move-exception v0

    .line 297
    .local v0, "e":Ljava/lang/RuntimeException;
    :try_start_106
    sget-object v5, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    const-string v7, "Error while trying to log CronetEngine creation: "

    invoke-static {v5, v7, v0}, Landroid/net/http/internal/org/chromium/base/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 301
    .end local v0    # "e":Ljava/lang/RuntimeException;
    :goto_10d
    if-eqz v4, :cond_11e

    .line 302
    new-instance v13, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;

    iget-object v14, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    .line 304
    invoke-virtual {v10}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;->getCronetInitializationRef()J

    move-result-wide v15

    move-wide/from16 v17, p2

    invoke-direct/range {v13 .. v18}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;JJ)V

    move-object v6, v13

    goto :goto_11f

    .line 306
    :cond_11e
    nop

    :goto_11f
    nop

    .line 309
    .local v6, "cronetInitializedInfoLogger":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$1;

    invoke-direct {v0, v1, v6}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$1;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;)V

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetLibraryLoader;->postToInitThread(Ljava/lang/Runnable;)V

    .line 356
    if-eqz v6, :cond_12d

    .line 357
    invoke-virtual {v6}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;->onUserThreadDone()V
    :try_end_12d
    .catchall {:try_start_106 .. :try_end_12d} :catchall_14b

    .line 359
    .end local v4    # "triggeredInitialization":Z
    .end local v6    # "cronetInitializedInfoLogger":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$CronetInitializedInfoLogger;
    .end local v10    # "builderLoggerInfo":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetEngineBuilderInfo;
    .end local v12    # "cronetSource":Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;
    :cond_12d
    if-eqz v2, :cond_132

    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 360
    .end local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_132
    return-void

    .line 285
    .restart local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v4    # "triggeredInitialization":Z
    :cond_133
    :try_start_133
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v6, "Context Adapter creation failed."

    invoke-direct {v0, v6}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .end local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v4    # "triggeredInitialization":Z
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "startUptimeMillis":J
    throw v0
    :try_end_13b
    .catchall {:try_start_133 .. :try_end_13b} :catchall_148

    .line 275
    .restart local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v4    # "triggeredInitialization":Z
    .restart local v7    # "adapterTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "startUptimeMillis":J
    :catchall_13b
    move-exception v0

    move-object v6, v0

    if-eqz v7, :cond_147

    :try_start_13f
    invoke-virtual {v7}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_142
    .catchall {:try_start_13f .. :try_end_142} :catchall_143

    goto :goto_147

    :catchall_143
    move-exception v0

    :try_start_144
    invoke-virtual {v6, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local v4    # "triggeredInitialization":Z
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "startUptimeMillis":J
    :cond_147
    :goto_147
    throw v6

    .line 287
    .end local v7    # "adapterTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local v4    # "triggeredInitialization":Z
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "startUptimeMillis":J
    :catchall_148
    move-exception v0

    monitor-exit v5
    :try_end_14a
    .catchall {:try_start_144 .. :try_end_14a} :catchall_148

    .end local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .end local p2    # "startUptimeMillis":J
    :try_start_14a
    throw v0
    :try_end_14b
    .catchall {:try_start_14a .. :try_end_14b} :catchall_14b

    .line 253
    .end local v4    # "triggeredInitialization":Z
    .restart local v2    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "builder":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;
    .restart local p2    # "startUptimeMillis":J
    :catchall_14b
    move-exception v0

    goto :goto_150

    :catchall_14d
    move-exception v0

    move-object/from16 v3, p1

    :goto_150
    move-object v4, v0

    if-eqz v2, :cond_15b

    :try_start_153
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_156
    .catchall {:try_start_153 .. :try_end_156} :catchall_157

    goto :goto_15b

    :catchall_157
    move-exception v0

    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_15b
    :goto_15b
    throw v4
.end method

.method private blacklist buildCronetVersion()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;
    .registers 3

    .line 566
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;

    invoke-static {}, Landroid/net/http/internal/org/chromium/net/ApiVersion;->getCronetVersion()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetVersion;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private blacklist checkHaveAdapter()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalStateException;
        }
    .end annotation

    .line 948
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->haveRequestContextAdapter()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 951
    return-void

    .line 949
    :cond_7
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Engine is shut down."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist convertConnectionTypeToApiValue(I)I
    .registers 4
    .param p0, "type"    # I

    .line 959
    packed-switch p0, :pswitch_data_28

    .line 973
    new-instance v0, Ljava/lang/RuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Internal Error: Illegal EffectiveConnectionType value "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 969
    :pswitch_1c
    const/4 v0, 0x5

    return v0

    .line 967
    :pswitch_1e
    const/4 v0, 0x4

    return v0

    .line 965
    :pswitch_20
    const/4 v0, 0x3

    return v0

    .line 963
    :pswitch_22
    const/4 v0, 0x2

    return v0

    .line 961
    :pswitch_24
    const/4 v0, 0x1

    return v0

    .line 971
    :pswitch_26
    const/4 v0, 0x0

    return v0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
    .end packed-switch
.end method

.method public static blacklist createNativeUrlRequestContextConfig(Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;)J
    .registers 11
    .param p0, "builder"    # Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;

    .line 365
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v0

    .line 367
    invoke-static {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->createRequestContextConfigOptions(Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->toByteArray()[B

    move-result-object v1

    .line 366
    invoke-interface {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->createRequestContextConfig([B)J

    move-result-wide v3

    .line 368
    .local v3, "urlRequestContextConfig":J
    const-wide/16 v0, 0x0

    cmp-long v0, v3, v0

    if-eqz v0, :cond_61

    .line 371
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->quicHints()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$QuicHint;

    .line 372
    .local v1, "quicHint":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$QuicHint;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v2

    iget-object v5, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$QuicHint;->mHost:Ljava/lang/String;

    iget v6, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$QuicHint;->mPort:I

    iget v7, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$QuicHint;->mAlternatePort:I

    .line 373
    invoke-interface/range {v2 .. v7}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->addQuicHint(JLjava/lang/String;II)V

    .line 378
    .end local v1    # "quicHint":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$QuicHint;
    goto :goto_1e

    .line 379
    :cond_38
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->publicKeyPins()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_60

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$Pkp;

    .line 380
    .local v1, "pkp":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$Pkp;
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v2

    iget-object v5, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$Pkp;->mHost:Ljava/lang/String;

    iget-object v6, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$Pkp;->mHashes:[[B

    iget-boolean v7, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$Pkp;->mIncludeSubdomains:Z

    iget-object v8, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$Pkp;->mExpirationDate:Ljava/util/Date;

    .line 386
    invoke-virtual {v8}, Ljava/util/Date;->getTime()J

    move-result-wide v8

    .line 381
    invoke-interface/range {v2 .. v9}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->addPkp(JLjava/lang/String;[[BZJ)V

    .line 387
    .end local v1    # "pkp":Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl$Pkp;
    goto :goto_40

    .line 388
    :cond_60
    return-wide v3

    .line 369
    :cond_61
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Experimental options parsing failed."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static blacklist createRequestContextConfigOptions(Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;
    .registers 9
    .param p0, "engineBuilder"    # Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;

    .line 404
    invoke-static {}, Landroid/net/http/internal/org/chromium/base/ContextUtils;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 405
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/NativeCronetEngineBuilderImpl;->getCronetSource()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;

    move-result-object v1

    .line 403
    invoke-static {v0, v1}, Landroid/net/http/internal/org/chromium/net/impl/HttpFlagsForImpl;->getHttpFlags(Landroid/content/Context;Landroid/net/http/internal/org/chromium/net/impl/CronetLogger$CronetSource;)Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;

    move-result-object v0

    .line 406
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags;->flags()Ljava/util/Map;

    move-result-object v0

    .line 407
    .local v0, "flags":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;>;"
    const-string v1, "Cronet_override_network_thread_priority"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;

    .line 408
    .local v1, "networkThreadPriorityFlagValue":Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;
    const-string v2, "Cronet_always_enable_brotli"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;

    .line 410
    .local v2, "alwaysEnableBrotliFlagValue":Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;
    const/4 v3, 0x0

    if-eqz v2, :cond_28

    .line 411
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;->getBoolValue()Z

    move-result v4

    goto :goto_29

    .line 412
    :cond_28
    move v4, v3

    :goto_29
    nop

    .line 414
    .local v4, "alwaysEnableBrotli":Z
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;->newBuilder()Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    .line 415
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->quicEnabled()Z

    move-result v6

    invoke-virtual {v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setQuicEnabled(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    .line 416
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->http2Enabled()Z

    move-result v6

    invoke-virtual {v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setHttp2Enabled(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    if-nez v4, :cond_49

    .line 417
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->brotliEnabled()Z

    move-result v6

    if-eqz v6, :cond_47

    goto :goto_49

    :cond_47
    move v6, v3

    goto :goto_4a

    :cond_49
    :goto_49
    const/4 v6, 0x1

    :goto_4a
    invoke-virtual {v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setBrotliEnabled(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    .line 418
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->cacheDisabled()Z

    move-result v6

    invoke-virtual {v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setDisableCache(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    .line 419
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->httpCacheMode()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setHttpCacheMode(I)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    .line 420
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->httpCacheMaxSize()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setHttpCacheMaxSize(J)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    .line 421
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->mockCertVerifier()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setMockCertVerifier(J)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    .line 423
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->networkQualityEstimatorEnabled()Z

    move-result v6

    .line 422
    invoke-virtual {v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setEnableNetworkQualityEstimator(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    .line 425
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->publicKeyPinningBypassForLocalTrustAnchorsEnabled()Z

    move-result v6

    .line 424
    invoke-virtual {v5, v6}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setBypassPublicKeyPinningForLocalTrustAnchors(Z)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v5

    .line 427
    if-eqz v1, :cond_86

    .line 428
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/httpflags/ResolvedFlags$Value;->getIntValue()J

    move-result-wide v6

    long-to-int v3, v6

    goto :goto_87

    .line 429
    :cond_86
    nop

    .line 426
    :goto_87
    invoke-virtual {v5, v3}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setNetworkThreadPriority(I)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    move-result-object v3

    .line 430
    .local v3, "resultBuilder":Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getProxyOptions()Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;

    move-result-object v5

    if-eqz v5, :cond_9d

    .line 431
    nop

    .line 432
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getProxyOptions()Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;

    move-result-object v5

    invoke-virtual {v5}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyOptions;->createProxyOptionsProto()Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;

    move-result-object v5

    .line 431
    invoke-virtual {v3, v5}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setProxyOptions(Landroid/net/http/internal/org/chromium/net/impl/proto/ProxyOptions;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    .line 435
    :cond_9d
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getUserAgent()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_aa

    .line 436
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getUserAgent()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setUserAgent(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    .line 439
    :cond_aa
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->storagePath()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_b7

    .line 440
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->storagePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setStoragePath(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    .line 443
    :cond_b7
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getDefaultQuicUserAgentId()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_c4

    .line 444
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->getDefaultQuicUserAgentId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setQuicDefaultUserAgentId(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    .line 447
    :cond_c4
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->experimentalOptions()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_d1

    .line 448
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBuilderImpl;->experimentalOptions()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->setExperimentalOptions(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;

    .line 451
    :cond_d1
    invoke-virtual {v3}, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions$Builder;->build()Landroid/net/http/internal/com/google/protobuf/GeneratedMessageLite;

    move-result-object v5

    check-cast v5, Landroid/net/http/internal/org/chromium/net/impl/proto/RequestContextConfigOptions;

    return-object v5
.end method

.method private blacklist haveRequestContextAdapter()Z
    .registers 5

    .line 955
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private blacklist initNetworkThread()V
    .registers 2

    .line 981
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iput-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkThread:Ljava/lang/Thread;

    .line 982
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mInitCompleted:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 983
    return-void
.end method

.method static synthetic blacklist lambda$onBeforeTunnelRequest$0(Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;)V
    .registers 2
    .param p0, "callback"    # Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;
    .param p1, "request"    # Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;

    .line 674
    invoke-virtual {p0, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->onBeforeTunnelRequest(Landroid/net/http/internal/org/chromium/net/Proxy$HttpConnectCallback$Request;)V

    .line 675
    return-void
.end method

.method static synthetic blacklist lambda$onTunnelHeadersReceived$1(Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;Ljava/util/ArrayList;I)V
    .registers 8
    .param p0, "callback"    # Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;
    .param p1, "proxyCallback"    # Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;
    .param p2, "headersList"    # Ljava/util/ArrayList;
    .param p3, "statusCode"    # I

    .line 696
    nop

    .line 697
    const/4 v0, 0x0

    .line 703
    .local v0, "success":Z
    nop

    .line 705
    const/4 v1, 0x0

    const/16 v2, -0xbc

    :try_start_6
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    .line 704
    invoke-virtual {p1, v3, p3}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->onTunnelHeadersReceived(Ljava/util/List;I)Z

    move-result v3
    :try_end_e
    .catchall {:try_start_6 .. :try_end_e} :catchall_1d

    .line 711
    .end local v0    # "success":Z
    .local v3, "success":Z
    nop

    .line 712
    if-eqz v3, :cond_12

    .line 713
    goto :goto_13

    .line 715
    :cond_12
    move v1, v2

    .line 711
    :goto_13
    :try_start_13
    invoke-virtual {p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;->run(I)V
    :try_end_16
    .catchall {:try_start_13 .. :try_end_16} :catchall_27

    .line 716
    nop

    .line 717
    .end local v3    # "success":Z
    if-eqz p0, :cond_1c

    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;->close()V

    .line 718
    :cond_1c
    return-void

    .line 711
    .restart local v0    # "success":Z
    :catchall_1d
    move-exception v3

    .line 712
    if-eqz v0, :cond_21

    .line 713
    goto :goto_22

    .line 715
    :cond_21
    move v1, v2

    .line 711
    :goto_22
    :try_start_22
    invoke-virtual {p0, v1}, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;->run(I)V

    .line 716
    nop

    .end local p0    # "callback":Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;
    .end local p1    # "proxyCallback":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;
    .end local p2    # "headersList":Ljava/util/ArrayList;
    .end local p3    # "statusCode":I
    throw v3
    :try_end_27
    .catchall {:try_start_22 .. :try_end_27} :catchall_27

    .line 696
    .end local v0    # "success":Z
    .restart local p0    # "callback":Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;
    .restart local p1    # "proxyCallback":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;
    .restart local p2    # "headersList":Ljava/util/ArrayList;
    .restart local p3    # "statusCode":I
    :catchall_27
    move-exception v0

    if-eqz p0, :cond_32

    :try_start_2a
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_2e

    goto :goto_32

    :catchall_2e
    move-exception v1

    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_32
    :goto_32
    throw v0
.end method

.method static synthetic blacklist lambda$postObservationTaskToExecutor$3(Ljava/lang/String;Ljava/lang/Runnable;Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;)V
    .registers 7
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "inflightCallbackCount"    # Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;

    .line 1091
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CronetUrlRequestContext#postObservationTaskToExecutor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " running callback"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1092
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1097
    .local v0, "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_1d
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_20} :catch_2a
    .catchall {:try_start_1d .. :try_end_20} :catchall_28

    .line 1101
    if-eqz p2, :cond_35

    .line 1102
    :goto_22
    :try_start_22
    invoke-virtual {p2}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->decrement()V
    :try_end_25
    .catchall {:try_start_22 .. :try_end_25} :catchall_26

    goto :goto_35

    .line 1091
    :catchall_26
    move-exception v1

    goto :goto_42

    .line 1101
    :catchall_28
    move-exception v1

    goto :goto_3b

    .line 1098
    :catch_2a
    move-exception v1

    .line 1099
    .local v1, "e":Ljava/lang/Exception;
    :try_start_2b
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Exception thrown from observation task"

    invoke-static {v2, v3, v1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_32
    .catchall {:try_start_2b .. :try_end_32} :catchall_28

    .line 1101
    .end local v1    # "e":Ljava/lang/Exception;
    if-eqz p2, :cond_35

    .line 1102
    goto :goto_22

    .line 1104
    :cond_35
    :goto_35
    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1105
    .end local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_3a
    return-void

    .line 1101
    .restart local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :goto_3b
    if-eqz p2, :cond_40

    .line 1102
    :try_start_3d
    invoke-virtual {p2}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->decrement()V

    .line 1103
    :cond_40
    nop

    .end local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "name":Ljava/lang/String;
    .end local p1    # "task":Ljava/lang/Runnable;
    .end local p2    # "inflightCallbackCount":Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;
    throw v1
    :try_end_42
    .catchall {:try_start_3d .. :try_end_42} :catchall_26

    .line 1091
    .restart local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "name":Ljava/lang/String;
    .restart local p1    # "task":Ljava/lang/Runnable;
    .restart local p2    # "inflightCallbackCount":Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;
    :goto_42
    if-eqz v0, :cond_4c

    :try_start_44
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_47
    .catchall {:try_start_44 .. :try_end_47} :catchall_48

    goto :goto_4c

    :catchall_48
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4c
    :goto_4c
    throw v1
.end method

.method static synthetic blacklist lambda$postTaskToExecutor$2(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "task"    # Ljava/lang/Runnable;

    .line 1072
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CronetUrlRequestContext#postTaskToExecutor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " running callback"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1073
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1077
    .local v0, "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_1d
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_20
    .catchall {:try_start_1d .. :try_end_20} :catchall_26

    .line 1078
    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1079
    .end local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_25
    return-void

    .line 1072
    .restart local v0    # "callbackTraceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_26
    move-exception v1

    if-eqz v0, :cond_31

    :try_start_29
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_2d

    goto :goto_31

    :catchall_2d
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    :goto_31
    throw v1
.end method

.method private blacklist onBeforeTunnelRequest(ILandroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;)V
    .registers 8
    .param p1, "chainId"    # I
    .param p2, "request"    # Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;

    .line 668
    nop

    .line 669
    const-string v0, "CronetUrlRequestContext#onBeforeTunnelRequest"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 670
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mProxyCallbacks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;

    .line 671
    .local v1, "callback":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;
    nop

    .line 672
    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    new-instance v3, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, p2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda1;-><init>(Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;Landroid/net/http/internal/org/chromium/net/impl/ProxyCallbackRequestImpl;)V

    const-string v4, "onBeforeTunnelRequest"

    .line 671
    invoke-static {v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->postTaskToExecutor(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;Ljava/lang/String;)V
    :try_end_1e
    .catchall {:try_start_7 .. :try_end_1e} :catchall_24

    .line 677
    .end local v1    # "callback":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;
    if-eqz v0, :cond_23

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 678
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_23
    return-void

    .line 668
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_24
    move-exception v1

    if-eqz v0, :cond_2f

    :try_start_27
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_2a
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    goto :goto_2f

    :catchall_2b
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2f
    :goto_2f
    throw v1
.end method

.method private blacklist onEffectiveConnectionTypeChanged(I)V
    .registers 4
    .param p1, "effectiveConnectionType"    # I

    .line 988
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 991
    :try_start_3
    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mEffectiveConnectionType:I

    .line 992
    monitor-exit v0

    .line 993
    return-void

    .line 992
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method private blacklist onRTTOrThroughputEstimatesComputed(III)V
    .registers 6
    .param p1, "httpRttMs"    # I
    .param p2, "transportRttMs"    # I
    .param p3, "downstreamThroughputKbps"    # I

    .line 999
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1000
    :try_start_3
    iput p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mHttpRttMs:I

    .line 1001
    iput p2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mTransportRttMs:I

    .line 1002
    iput p3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mDownstreamThroughputKbps:I

    .line 1003
    monitor-exit v0

    .line 1004
    return-void

    .line 1003
    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method private blacklist onRttObservation(IJI)V
    .registers 15
    .param p1, "rttMs"    # I
    .param p2, "whenMs"    # J
    .param p4, "source"    # I

    .line 1009
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1011
    :try_start_3
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRttListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;

    move-object v5, v2

    .line 1012
    .local v5, "listener":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;
    new-instance v3, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$2;
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_31

    move-object v4, p0

    move v6, p1

    move-wide v7, p2

    move v9, p4

    .end local p1    # "rttMs":I
    .end local p2    # "whenMs":J
    .end local p4    # "source":I
    .local v6, "rttMs":I
    .local v7, "whenMs":J
    .local v9, "source":I
    :try_start_1c
    invoke-direct/range {v3 .. v9}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$2;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;IJI)V

    .line 1019
    .local v3, "task":Ljava/lang/Runnable;
    invoke-virtual {v5}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p1

    const-string p2, "onRttObservation"

    invoke-static {p1, v3, p2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->postObservationTaskToExecutor(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1020
    .end local v3    # "task":Ljava/lang/Runnable;
    .end local v5    # "listener":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;
    move p1, v6

    move-wide p2, v7

    move p4, v9

    goto :goto_9

    .line 1021
    .end local v6    # "rttMs":I
    .end local v7    # "whenMs":J
    .end local v9    # "source":I
    .restart local p1    # "rttMs":I
    .restart local p2    # "whenMs":J
    .restart local p4    # "source":I
    :cond_2c
    move v6, p1

    move-wide v7, p2

    move v9, p4

    .end local p1    # "rttMs":I
    .end local p2    # "whenMs":J
    .end local p4    # "source":I
    .restart local v6    # "rttMs":I
    .restart local v7    # "whenMs":J
    .restart local v9    # "source":I
    monitor-exit v1

    .line 1022
    return-void

    .line 1021
    .end local v6    # "rttMs":I
    .end local v7    # "whenMs":J
    .end local v9    # "source":I
    .restart local p1    # "rttMs":I
    .restart local p2    # "whenMs":J
    .restart local p4    # "source":I
    :catchall_31
    move-exception v0

    move v6, p1

    move-wide v7, p2

    move v9, p4

    move-object p1, v0

    .end local p1    # "rttMs":I
    .end local p2    # "whenMs":J
    .end local p4    # "source":I
    .restart local v6    # "rttMs":I
    .restart local v7    # "whenMs":J
    .restart local v9    # "source":I
    :goto_36
    monitor-exit v1
    :try_end_37
    .catchall {:try_start_1c .. :try_end_37} :catchall_38

    throw p1

    :catchall_38
    move-exception v0

    move-object p1, v0

    goto :goto_36
.end method

.method private blacklist onThroughputObservation(IJI)V
    .registers 15
    .param p1, "throughputKbps"    # I
    .param p2, "whenMs"    # J
    .param p4, "source"    # I

    .line 1028
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1030
    :try_start_3
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mThroughputListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/ObserverList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;

    move-object v5, v2

    .line 1031
    .local v5, "listener":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;
    new-instance v3, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$3;
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_32

    move-object v4, p0

    move v6, p1

    move-wide v7, p2

    move v9, p4

    .end local p1    # "throughputKbps":I
    .end local p2    # "whenMs":J
    .end local p4    # "source":I
    .local v6, "throughputKbps":I
    .local v7, "whenMs":J
    .local v9, "source":I
    :try_start_1c
    invoke-direct/range {v3 .. v9}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$3;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;IJI)V

    .line 1038
    .local v3, "task":Ljava/lang/Runnable;
    nop

    .line 1039
    invoke-virtual {v5}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object p1

    const-string p2, "onThroughputObservation"

    .line 1038
    invoke-static {p1, v3, p2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->postObservationTaskToExecutor(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1040
    .end local v3    # "task":Ljava/lang/Runnable;
    .end local v5    # "listener":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;
    move p1, v6

    move-wide p2, v7

    move p4, v9

    goto :goto_9

    .line 1041
    .end local v6    # "throughputKbps":I
    .end local v7    # "whenMs":J
    .end local v9    # "source":I
    .restart local p1    # "throughputKbps":I
    .restart local p2    # "whenMs":J
    .restart local p4    # "source":I
    :cond_2d
    move v6, p1

    move-wide v7, p2

    move v9, p4

    .end local p1    # "throughputKbps":I
    .end local p2    # "whenMs":J
    .end local p4    # "source":I
    .restart local v6    # "throughputKbps":I
    .restart local v7    # "whenMs":J
    .restart local v9    # "source":I
    monitor-exit v1

    .line 1042
    return-void

    .line 1041
    .end local v6    # "throughputKbps":I
    .end local v7    # "whenMs":J
    .end local v9    # "source":I
    .restart local p1    # "throughputKbps":I
    .restart local p2    # "whenMs":J
    .restart local p4    # "source":I
    :catchall_32
    move-exception v0

    move v6, p1

    move-wide v7, p2

    move v9, p4

    move-object p1, v0

    .end local p1    # "throughputKbps":I
    .end local p2    # "whenMs":J
    .end local p4    # "source":I
    .restart local v6    # "throughputKbps":I
    .restart local v7    # "whenMs":J
    .restart local v9    # "source":I
    :goto_37
    monitor-exit v1
    :try_end_38
    .catchall {:try_start_1c .. :try_end_38} :catchall_39

    throw p1

    :catchall_39
    move-exception v0

    move-object p1, v0

    goto :goto_37
.end method

.method private blacklist onTunnelHeadersReceived(I[Ljava/lang/String;ILandroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;)V
    .registers 11
    .param p1, "chainId"    # I
    .param p2, "headers"    # [Ljava/lang/String;
    .param p3, "statusCode"    # I
    .param p4, "callback"    # Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;

    .line 686
    nop

    .line 687
    const-string v0, "CronetUrlRequestContext#onTunnelHeadersReceived"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 688
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_7
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 689
    .local v1, "headersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_d
    array-length v3, p2

    if-ge v2, v3, :cond_21

    .line 690
    new-instance v3, Landroid/util/Pair;

    aget-object v4, p2, v2

    add-int/lit8 v5, v2, 0x1

    aget-object v5, p2, v5

    invoke-direct {v3, v4, v5}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 689
    add-int/lit8 v2, v2, 0x2

    goto :goto_d

    .line 692
    .end local v2    # "i":I
    :cond_21
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mProxyCallbacks:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;

    .line 693
    .local v2, "proxyCallback":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;
    nop

    .line 694
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v3

    new-instance v4, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;

    invoke-direct {v4, p4, v2, v1, p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda2;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CompletionOnceCallback;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;Ljava/util/ArrayList;I)V

    const-string v5, "onTunnelHeadersReceived"

    .line 693
    invoke-static {v3, v4, v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->postTaskToExecutor(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;Ljava/lang/String;)V
    :try_end_38
    .catchall {:try_start_7 .. :try_end_38} :catchall_3e

    .line 720
    .end local v1    # "headersList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/util/Pair<Ljava/lang/String;Ljava/lang/String;>;>;"
    .end local v2    # "proxyCallback":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeProxyCallback;
    if-eqz v0, :cond_3d

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 721
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_3d
    return-void

    .line 686
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_3e
    move-exception v1

    if-eqz v0, :cond_49

    :try_start_41
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_44
    .catchall {:try_start_41 .. :try_end_44} :catchall_45

    goto :goto_49

    :catchall_45
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_49
    :goto_49
    throw v1
.end method

.method private static blacklist postObservationTaskToExecutor(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;Ljava/lang/String;)V
    .registers 8
    .param p0, "executor"    # Ljava/util/concurrent/Executor;
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "inflightCallbackCount"    # Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;
    .param p3, "name"    # Ljava/lang/String;

    .line 1084
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CronetUrlRequestContext#postObservationTaskToExecutor "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1085
    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 1087
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    if-eqz p2, :cond_1c

    :try_start_19
    invoke-virtual {p2}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->increment()V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_25

    .line 1089
    :cond_1c
    :try_start_1c
    new-instance v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda0;

    invoke-direct {v1, p3, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;Ljava/lang/Runnable;Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;)V

    invoke-interface {p0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_24
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1c .. :try_end_24} :catch_27
    .catchall {:try_start_1c .. :try_end_24} :catchall_25

    .line 1112
    goto :goto_34

    .line 1084
    :catchall_25
    move-exception v1

    goto :goto_3a

    .line 1106
    :catch_27
    move-exception v1

    .line 1107
    .local v1, "failException":Ljava/util/concurrent/RejectedExecutionException;
    if-eqz p2, :cond_2d

    :try_start_2a
    invoke-virtual {p2}, Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;->decrement()V

    .line 1108
    :cond_2d
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->LOG_TAG:Ljava/lang/String;

    const-string v3, "Exception posting task to executor"

    invoke-static {v2, v3, v1}, Landroid/net/http/internal/org/chromium/base/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_34
    .catchall {:try_start_2a .. :try_end_34} :catchall_25

    .line 1113
    .end local v1    # "failException":Ljava/util/concurrent/RejectedExecutionException;
    :goto_34
    if-eqz v0, :cond_39

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 1114
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_39
    return-void

    .line 1084
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :goto_3a
    if-eqz v0, :cond_44

    :try_start_3c
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_3f
    .catchall {:try_start_3c .. :try_end_3f} :catchall_40

    goto :goto_44

    :catchall_40
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_44
    :goto_44
    throw v1
.end method

.method private static blacklist postObservationTaskToExecutor(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 4
    .param p0, "executor"    # Ljava/util/concurrent/Executor;
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "name"    # Ljava/lang/String;

    .line 1118
    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->postObservationTaskToExecutor(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;Ljava/lang/String;)V

    .line 1119
    return-void
.end method

.method private static blacklist postTaskToExecutor(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;Ljava/lang/String;)V
    .registers 4
    .param p0, "executor"    # Ljava/util/concurrent/Executor;
    .param p1, "task"    # Ljava/lang/Runnable;
    .param p2, "name"    # Ljava/lang/String;

    .line 1070
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 1080
    return-void
.end method


# virtual methods
.method public blacklist addRequestFinishedListener(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V
    .registers 5
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;

    .line 877
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mFinishedListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 878
    :try_start_3
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mFinishedListenerMap:Ljava/util/Map;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    invoke-direct {v2, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;-><init>(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 880
    monitor-exit v0

    .line 881
    return-void

    .line 880
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method public blacklist addRttListener(Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;)V
    .registers 8
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;

    .line 803
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    if-eqz v0, :cond_33

    .line 806
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 807
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRttListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 808
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_30

    .line 809
    :try_start_12
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 810
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    .line 811
    const/4 v5, 0x1

    invoke-interface {v2, v3, v4, v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->provideRTTObservations(JZ)V

    .line 812
    monitor-exit v1

    goto :goto_24

    :catchall_21
    move-exception v2

    monitor-exit v1
    :try_end_23
    .catchall {:try_start_12 .. :try_end_23} :catchall_21

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "listener":Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;
    :try_start_23
    throw v2

    .line 814
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "listener":Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;
    :cond_24
    :goto_24
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRttListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;

    invoke-direct {v2, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;)V

    invoke-virtual {v1, v2}, Landroid/net/http/internal/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    .line 816
    monitor-exit v0

    .line 817
    return-void

    .line 816
    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_23 .. :try_end_32} :catchall_30

    throw v1

    .line 804
    :cond_33
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Network quality estimator must be enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist addThroughputListener(Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;)V
    .registers 8
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;

    .line 840
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    if-eqz v0, :cond_33

    .line 843
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 844
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mThroughputListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 845
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_12
    .catchall {:try_start_7 .. :try_end_12} :catchall_30

    .line 846
    :try_start_12
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 847
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    .line 848
    const/4 v5, 0x1

    invoke-interface {v2, v3, v4, v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->provideThroughputObservations(JZ)V

    .line 849
    monitor-exit v1

    goto :goto_24

    :catchall_21
    move-exception v2

    monitor-exit v1
    :try_end_23
    .catchall {:try_start_12 .. :try_end_23} :catchall_21

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "listener":Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;
    :try_start_23
    throw v2

    .line 851
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "listener":Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;
    :cond_24
    :goto_24
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mThroughputListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;

    invoke-direct {v2, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;)V

    invoke-virtual {v1, v2}, Landroid/net/http/internal/org/chromium/base/ObserverList;->addObserver(Ljava/lang/Object;)Z

    .line 853
    monitor-exit v0

    .line 854
    return-void

    .line 853
    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_23 .. :try_end_32} :catchall_30

    throw v1

    .line 841
    :cond_33
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Network quality estimator must be enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist bindToNetwork(J)V
    .registers 3
    .param p1, "networkHandle"    # J

    .line 778
    iput-wide p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkHandle:J

    .line 779
    return-void
.end method

.method public blacklist configureNetworkQualityEstimatorForTesting(ZZZ)V
    .registers 12
    .param p1, "useLocalHostRequests"    # Z
    .param p2, "useSmallerResponses"    # Z
    .param p3, "disableOfflineCheck"    # Z

    .line 787
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    if-eqz v0, :cond_22

    .line 790
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 791
    :try_start_7
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 792
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J
    :try_end_10
    .catchall {:try_start_7 .. :try_end_10} :catchall_18

    .line 793
    move v5, p1

    move v6, p2

    move v7, p3

    .end local p1    # "useLocalHostRequests":Z
    .end local p2    # "useSmallerResponses":Z
    .end local p3    # "disableOfflineCheck":Z
    .local v5, "useLocalHostRequests":Z
    .local v6, "useSmallerResponses":Z
    .local v7, "disableOfflineCheck":Z
    :try_start_13
    invoke-interface/range {v2 .. v7}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->configureNetworkQualityEstimatorForTesting(JZZZ)V

    .line 798
    monitor-exit v1

    .line 799
    return-void

    .line 798
    .end local v5    # "useLocalHostRequests":Z
    .end local v6    # "useSmallerResponses":Z
    .end local v7    # "disableOfflineCheck":Z
    .restart local p1    # "useLocalHostRequests":Z
    .restart local p2    # "useSmallerResponses":Z
    .restart local p3    # "disableOfflineCheck":Z
    :catchall_18
    move-exception v0

    move v5, p1

    move v6, p2

    move v7, p3

    move-object p1, v0

    .end local p1    # "useLocalHostRequests":Z
    .end local p2    # "useSmallerResponses":Z
    .end local p3    # "disableOfflineCheck":Z
    .restart local v5    # "useLocalHostRequests":Z
    .restart local v6    # "useSmallerResponses":Z
    .restart local v7    # "disableOfflineCheck":Z
    :goto_1d
    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_13 .. :try_end_1e} :catchall_1f

    throw p1

    :catchall_1f
    move-exception v0

    move-object p1, v0

    goto :goto_1d

    .line 788
    .end local v5    # "useLocalHostRequests":Z
    .end local v6    # "useSmallerResponses":Z
    .end local v7    # "disableOfflineCheck":Z
    .restart local p1    # "useLocalHostRequests":Z
    .restart local p2    # "useSmallerResponses":Z
    .restart local p3    # "disableOfflineCheck":Z
    :cond_22
    move v5, p1

    move v6, p2

    .end local p1    # "useLocalHostRequests":Z
    .end local p2    # "useSmallerResponses":Z
    .restart local v5    # "useLocalHostRequests":Z
    .restart local v6    # "useSmallerResponses":Z
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Network quality estimator must be enabled"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method protected blacklist createBidirectionalStream(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;Ljava/lang/String;Ljava/util/List;IZLjava/util/Collection;ZIZIJ)Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream;
    .registers 32
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "httpMethod"    # Ljava/lang/String;
    .param p6, "priority"    # I
    .param p7, "delayRequestHeadersUntilFirstFlush"    # Z
    .param p9, "trafficStatsTagSet"    # Z
    .param p10, "trafficStatsTag"    # I
    .param p11, "trafficStatsUidSet"    # Z
    .param p12, "trafficStatsUid"    # I
    .param p13, "networkHandle"    # J
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;",
            "Ljava/util/concurrent/Executor;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;IZ",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;ZIZIJ)",
            "Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream;"
        }
    .end annotation

    .line 532
    .local p5, "requestHeaders":Ljava/util/List;, "Ljava/util/List<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    .local p8, "requestAnnotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    move-object/from16 v1, p0

    const-wide/16 v2, -0x1

    cmp-long v0, p13, v2

    if-nez v0, :cond_c

    .line 533
    iget-wide v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkHandle:J

    move-wide v14, v2

    .end local p13    # "networkHandle":J
    .local v2, "networkHandle":J
    goto :goto_e

    .line 532
    .end local v2    # "networkHandle":J
    .restart local p13    # "networkHandle":J
    :cond_c
    move-wide/from16 v14, p13

    .line 535
    .end local p13    # "networkHandle":J
    .local v14, "networkHandle":J
    :goto_e
    iget-object v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 536
    :try_start_11
    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 537
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_35

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v3, p6

    move/from16 v8, p7

    move-object/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v16, v2

    move-object/from16 v2, p1

    :try_start_30
    invoke-direct/range {v0 .. v15}, Landroid/net/http/internal/org/chromium/net/impl/CronetBidirectionalStream;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;Ljava/lang/String;ILandroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;Ljava/lang/String;Ljava/util/List;ZLjava/util/Collection;ZIZIJ)V

    monitor-exit v16

    return-object v0

    .line 552
    :catchall_35
    move-exception v0

    move-object/from16 v16, v2

    :goto_38
    monitor-exit v16
    :try_end_39
    .catchall {:try_start_30 .. :try_end_39} :catchall_3a

    throw v0

    :catchall_3a
    move-exception v0

    goto :goto_38
.end method

.method public blacklist createRequest(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;Ljava/util/concurrent/Executor;ILjava/util/Collection;ZZZZIZILandroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;IJLjava/lang/String;Ljava/util/ArrayList;Landroid/net/http/internal/org/chromium/net/UploadDataProvider;Ljava/util/concurrent/Executor;[BLjava/nio/ByteBuffer;Ljava/lang/String;)Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest;
    .registers 50
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;
    .param p4, "priority"    # I
    .param p6, "disableCache"    # Z
    .param p7, "disableConnectionMigration"    # Z
    .param p8, "allowDirectExecutor"    # Z
    .param p9, "trafficStatsTagSet"    # Z
    .param p10, "trafficStatsTag"    # I
    .param p11, "trafficStatsUidSet"    # Z
    .param p12, "trafficStatsUid"    # I
    .param p13, "requestFinishedListener"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;
    .param p14, "idempotency"    # I
    .param p15, "networkHandle"    # J
    .param p17, "method"    # Ljava/lang/String;
    .param p19, "uploadDataProvider"    # Landroid/net/http/internal/org/chromium/net/UploadDataProvider;
    .param p20, "uploadDataProviderExecutor"    # Ljava/util/concurrent/Executor;
    .param p21, "sharedDictionaryHash"    # [B
    .param p22, "sharedDictionary"    # Ljava/nio/ByteBuffer;
    .param p23, "sharedDictionaryId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroid/net/http/internal/org/chromium/net/UrlRequest$Callback;",
            "Ljava/util/concurrent/Executor;",
            "I",
            "Ljava/util/Collection<",
            "Ljava/lang/Object;",
            ">;ZZZZIZI",
            "Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;",
            "IJ",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;",
            "Landroid/net/http/internal/org/chromium/net/UploadDataProvider;",
            "Ljava/util/concurrent/Executor;",
            "[B",
            "Ljava/nio/ByteBuffer;",
            "Ljava/lang/String;",
            ")",
            "Landroid/net/http/internal/org/chromium/net/ExperimentalUrlRequest;"
        }
    .end annotation

    .line 485
    .local p5, "requestAnnotations":Ljava/util/Collection;, "Ljava/util/Collection<Ljava/lang/Object;>;"
    .local p18, "requestHeaders":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/util/Map$Entry<Ljava/lang/String;Ljava/lang/String;>;>;"
    move-object/from16 v1, p0

    const-wide/16 v2, -0x1

    cmp-long v0, p15, v2

    if-nez v0, :cond_d

    .line 486
    iget-wide v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkHandle:J

    move-wide/from16 v16, v2

    .end local p15    # "networkHandle":J
    .local v2, "networkHandle":J
    goto :goto_f

    .line 485
    .end local v2    # "networkHandle":J
    .restart local p15    # "networkHandle":J
    :cond_d
    move-wide/from16 v16, p15

    .line 488
    .end local p15    # "networkHandle":J
    .local v16, "networkHandle":J
    :goto_f
    iget-object v2, v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 489
    :try_start_12
    invoke-direct {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 490
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;
    :try_end_17
    .catchall {:try_start_12 .. :try_end_17} :catchall_48

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v3, p4

    move-object/from16 v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v13, p12

    move-object/from16 v14, p13

    move/from16 v15, p14

    move-object/from16 v18, p17

    move-object/from16 v19, p18

    move-object/from16 v20, p19

    move-object/from16 v21, p20

    move-object/from16 v22, p21

    move-object/from16 v23, p22

    move-object/from16 v24, p23

    move-object/from16 v25, v2

    move-object/from16 v2, p1

    :try_start_43
    invoke-direct/range {v0 .. v24}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequest;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;Ljava/lang/String;ILandroid/net/http/internal/org/chromium/net/UrlRequest$Callback;Ljava/util/concurrent/Executor;Ljava/util/Collection;ZZZZIZILandroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;IJLjava/lang/String;Ljava/util/ArrayList;Landroid/net/http/internal/org/chromium/net/UploadDataProvider;Ljava/util/concurrent/Executor;[BLjava/nio/ByteBuffer;Ljava/lang/String;)V

    monitor-exit v25

    return-object v0

    .line 514
    :catchall_48
    move-exception v0

    move-object/from16 v25, v2

    :goto_4b
    monitor-exit v25
    :try_end_4c
    .catchall {:try_start_43 .. :try_end_4c} :catchall_4d

    throw v0

    :catchall_4d
    move-exception v0

    goto :goto_4b
.end method

.method public blacklist createURLStreamHandlerFactory()Ljava/net/URLStreamHandlerFactory;
    .registers 2

    .line 909
    new-instance v0, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetURLStreamHandlerFactory;

    invoke-direct {v0, p0}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetURLStreamHandlerFactory;-><init>(Landroid/net/http/internal/org/chromium/net/ExperimentalCronetEngine;)V

    return-object v0
.end method

.method public blacklist flushWritePropertiesForTesting()V
    .registers 5

    .line 655
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 656
    :try_start_3
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v1

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    .line 657
    invoke-interface {v1, v2, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->flushWritePropertiesForTesting(J)V

    .line 658
    monitor-exit v0

    .line 659
    return-void

    .line 658
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_e

    throw v1
.end method

.method public blacklist getActiveRequestCount()I
    .registers 2

    .line 562
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mActiveRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    return v0
.end method

.method blacklist getCronetLogger()Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;
    .registers 2

    .line 195
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLogger:Landroid/net/http/internal/org/chromium/net/impl/CronetLogger;

    return-object v0
.end method

.method public blacklist getDownstreamThroughputKbps()I
    .registers 4

    .line 766
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    if-eqz v0, :cond_15

    .line 769
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 770
    :try_start_7
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mDownstreamThroughputKbps:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_f

    .line 771
    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mDownstreamThroughputKbps:I

    goto :goto_10

    .line 772
    :cond_f
    nop

    :goto_10
    monitor-exit v0

    .line 770
    return v2

    .line 773
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_12

    throw v1

    .line 767
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Network quality estimator must be enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getEffectiveConnectionType()I
    .registers 3

    .line 732
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    if-eqz v0, :cond_12

    .line 735
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 736
    :try_start_7
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mEffectiveConnectionType:I

    invoke-static {v1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->convertConnectionTypeToApiValue(I)I

    move-result v1

    monitor-exit v0

    return v1

    .line 737
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_f

    throw v1

    .line 733
    :cond_12
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Network quality estimator must be enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getGlobalMetricsDeltas()[B
    .registers 2

    .line 727
    const/4 v0, 0x0

    new-array v0, v0, [B

    return-object v0
.end method

.method public blacklist getHttpRttMs()I
    .registers 4

    .line 742
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    if-eqz v0, :cond_15

    .line 745
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 746
    :try_start_7
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mHttpRttMs:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_f

    .line 747
    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mHttpRttMs:I

    goto :goto_10

    .line 748
    :cond_f
    nop

    :goto_10
    monitor-exit v0

    .line 746
    return v2

    .line 749
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_12

    throw v1

    .line 743
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Network quality estimator must be enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist getLogId()J
    .registers 3

    .line 191
    iget-wide v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLogId:J

    return-wide v0
.end method

.method public blacklist getTransportRttMs()I
    .registers 4

    .line 754
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    if-eqz v0, :cond_15

    .line 757
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 758
    :try_start_7
    iget v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mTransportRttMs:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_f

    .line 759
    iget v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mTransportRttMs:I

    goto :goto_10

    .line 760
    :cond_f
    nop

    :goto_10
    monitor-exit v0

    .line 758
    return v2

    .line 761
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_7 .. :try_end_14} :catchall_12

    throw v1

    .line 755
    :cond_15
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Network quality estimator must be enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist getUrlRequestContextAdapter()J
    .registers 4

    .line 940
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 941
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 942
    iget-wide v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    monitor-exit v0

    return-wide v1

    .line 943
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public blacklist getVersionString()Ljava/lang/String;
    .registers 3

    .line 557
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Cronet/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/ImplVersion;->getCronetVersionWithLastChange()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist isNetworkThread(Ljava/lang/Thread;)Z
    .registers 3
    .param p1, "thread"    # Ljava/lang/Thread;

    .line 1122
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkThread:Ljava/lang/Thread;

    if-ne p1, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method public bridge synthetic blacklist newBidirectionalStreamBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Builder;
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000,
            0x1000
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 60
    invoke-virtual {p0, p1, p2, p3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->newBidirectionalStreamBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream$Builder;

    move-result-object p1

    return-object p1
.end method

.method public blacklist newBidirectionalStreamBuilder(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;)Landroid/net/http/internal/org/chromium/net/ExperimentalBidirectionalStream$Builder;
    .registers 5
    .param p1, "url"    # Ljava/lang/String;
    .param p2, "callback"    # Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;
    .param p3, "executor"    # Ljava/util/concurrent/Executor;

    .line 457
    new-instance v0, Landroid/net/http/internal/org/chromium/net/impl/BidirectionalStreamBuilderImpl;

    invoke-direct {v0, p1, p2, p3, p0}, Landroid/net/http/internal/org/chromium/net/impl/BidirectionalStreamBuilderImpl;-><init>(Ljava/lang/String;Landroid/net/http/internal/org/chromium/net/BidirectionalStream$Callback;Ljava/util/concurrent/Executor;Landroid/net/http/internal/org/chromium/net/impl/CronetEngineBase;)V

    return-object v0
.end method

.method blacklist onRequestDestroyed()V
    .registers 2

    .line 927
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRunningRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 928
    return-void
.end method

.method blacklist onRequestFinished()V
    .registers 2

    .line 935
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mActiveRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 936
    return-void
.end method

.method blacklist onRequestStarted()V
    .registers 2

    .line 917
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mActiveRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 918
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRunningRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 919
    return-void
.end method

.method public blacklist openConnection(Ljava/net/URL;)Ljava/net/URLConnection;
    .registers 3
    .param p1, "url"    # Ljava/net/URL;

    .line 892
    sget-object v0, Ljava/net/Proxy;->NO_PROXY:Ljava/net/Proxy;

    invoke-virtual {p0, p1, v0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->openConnection(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/URLConnection;

    move-result-object v0

    return-object v0
.end method

.method public blacklist openConnection(Ljava/net/URL;Ljava/net/Proxy;)Ljava/net/URLConnection;
    .registers 7
    .param p1, "url"    # Ljava/net/URL;
    .param p2, "proxy"    # Ljava/net/Proxy;

    .line 897
    invoke-virtual {p2}, Ljava/net/Proxy;->type()Ljava/net/Proxy$Type;

    move-result-object v0

    sget-object v1, Ljava/net/Proxy$Type;->DIRECT:Ljava/net/Proxy$Type;

    if-ne v0, v1, :cond_3c

    .line 900
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v0

    .line 901
    .local v0, "protocol":Ljava/lang/String;
    const-string v1, "http"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    const-string v1, "https"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    goto :goto_36

    .line 904
    :cond_1d
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unexpected protocol:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 902
    :cond_36
    :goto_36
    new-instance v1, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;

    invoke-direct {v1, p1, p0}, Landroid/net/http/internal/org/chromium/net/urlconnection/CronetHttpURLConnection;-><init>(Ljava/net/URL;Landroid/net/http/internal/org/chromium/net/CronetEngine;)V

    return-object v1

    .line 898
    .end local v0    # "protocol":Ljava/lang/String;
    :cond_3c
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public blacklist removeRequestFinishedListener(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;)V
    .registers 4
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo$Listener;

    .line 885
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mFinishedListenerLock:Ljava/lang/Object;

    monitor-enter v0

    .line 886
    :try_start_3
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mFinishedListenerMap:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 887
    monitor-exit v0

    .line 888
    return-void

    .line 887
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public blacklist removeRttListener(Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;)V
    .registers 8
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;

    .line 821
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    if-eqz v0, :cond_36

    .line 824
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 825
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRttListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;

    invoke-direct {v2, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityRttListenerWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;)V

    invoke-virtual {v1, v2}, Landroid/net/http/internal/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 827
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRttListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 828
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_33

    .line 829
    :try_start_1f
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 830
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    .line 831
    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->provideRTTObservations(JZ)V

    .line 832
    monitor-exit v1

    goto :goto_31

    :catchall_2e
    move-exception v2

    monitor-exit v1
    :try_end_30
    .catchall {:try_start_1f .. :try_end_30} :catchall_2e

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "listener":Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;
    :try_start_30
    throw v2

    .line 835
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "listener":Landroid/net/http/internal/org/chromium/net/NetworkQualityRttListener;
    :cond_31
    :goto_31
    monitor-exit v0

    .line 836
    return-void

    .line 835
    :catchall_33
    move-exception v1

    monitor-exit v0
    :try_end_35
    .catchall {:try_start_30 .. :try_end_35} :catchall_33

    throw v1

    .line 822
    :cond_36
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Network quality estimator must be enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist removeThroughputListener(Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;)V
    .registers 8
    .param p1, "listener"    # Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;

    .line 858
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityEstimatorEnabled:Z

    if-eqz v0, :cond_36

    .line 861
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkQualityLock:Ljava/lang/Object;

    monitor-enter v0

    .line 862
    :try_start_7
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mThroughputListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    new-instance v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;

    invoke-direct {v2, p1}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$NetworkQualityThroughputListenerWrapper;-><init>(Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;)V

    invoke-virtual {v1, v2}, Landroid/net/http/internal/org/chromium/base/ObserverList;->removeObserver(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 864
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mThroughputListenerList:Landroid/net/http/internal/org/chromium/base/ObserverList;

    invoke-virtual {v1}, Landroid/net/http/internal/org/chromium/base/ObserverList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_31

    .line 865
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_33

    .line 866
    :try_start_1f
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 867
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    .line 868
    const/4 v5, 0x0

    invoke-interface {v2, v3, v4, v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->provideThroughputObservations(JZ)V

    .line 869
    monitor-exit v1

    goto :goto_31

    :catchall_2e
    move-exception v2

    monitor-exit v1
    :try_end_30
    .catchall {:try_start_1f .. :try_end_30} :catchall_2e

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "listener":Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;
    :try_start_30
    throw v2

    .line 872
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "listener":Landroid/net/http/internal/org/chromium/net/NetworkQualityThroughputListener;
    :cond_31
    :goto_31
    monitor-exit v0

    .line 873
    return-void

    .line 872
    :catchall_33
    move-exception v1

    monitor-exit v0
    :try_end_35
    .catchall {:try_start_30 .. :try_end_35} :catchall_33

    throw v1

    .line 859
    :cond_36
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Network quality estimator must be enabled"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist reportRequestFinished(Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;)V
    .registers 10
    .param p1, "requestInfo"    # Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;
    .param p2, "inflightCallbackCount"    # Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;
    .param p3, "extraRequestFinishedInfoListener"    # Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    .line 1048
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1049
    .local v0, "currentListeners":Ljava/util/List;, "Ljava/util/List<Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;>;"
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mFinishedListenerLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1050
    :try_start_8
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mFinishedListenerMap:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1051
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_38

    .line 1052
    if-eqz p3, :cond_17

    .line 1053
    invoke-interface {v0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1056
    :cond_17
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;

    .line 1057
    .local v2, "listener":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;
    new-instance v3, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$4;

    invoke-direct {v3, p0, v2, p1}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$4;-><init>(Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;Landroid/net/http/internal/org/chromium/net/RequestFinishedInfo;)V

    .line 1064
    .local v3, "task":Ljava/lang/Runnable;
    nop

    .line 1065
    invoke-virtual {v2}, Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;->getExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    const-string v5, "reportRequestFinished"

    .line 1064
    invoke-static {v4, v3, p2, v5}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->postObservationTaskToExecutor(Ljava/util/concurrent/Executor;Ljava/lang/Runnable;Landroid/net/http/internal/org/chromium/net/impl/RefCountDelegate;Ljava/lang/String;)V

    .line 1066
    .end local v2    # "listener":Landroid/net/http/internal/org/chromium/net/impl/VersionSafeCallbacks$RequestFinishedInfoListener;
    .end local v3    # "task":Ljava/lang/Runnable;
    goto :goto_1b

    .line 1067
    :cond_37
    return-void

    .line 1051
    :catchall_38
    move-exception v2

    :try_start_39
    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_39 .. :try_end_3a} :catchall_38

    throw v2
.end method

.method public blacklist shutdown()V
    .registers 6

    .line 571
    const-string v0, "CronetUrlRequestContext#shutdown"

    invoke-static {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->scoped(Ljava/lang/String;)Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;

    move-result-object v0

    .line 572
    .local v0, "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :try_start_6
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mInUseStoragePath:Ljava/lang/String;

    if-eqz v1, :cond_19

    .line 573
    sget-object v1, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->sInUseStoragePaths:Ljava/util/HashSet;

    monitor-enter v1
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_72

    .line 574
    :try_start_d
    sget-object v2, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->sInUseStoragePaths:Ljava/util/HashSet;

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mInUseStoragePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 575
    monitor-exit v1

    goto :goto_19

    :catchall_16
    move-exception v2

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_d .. :try_end_18} :catchall_16

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    :try_start_18
    throw v2

    .line 577
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    :cond_19
    :goto_19
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_72

    .line 578
    :try_start_1c
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 579
    iget-object v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mRunningRequestCount:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    if-nez v2, :cond_67

    .line 584
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    iget-object v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mNetworkThread:Ljava/lang/Thread;

    if-eq v2, v3, :cond_5f

    .line 587
    monitor-exit v1
    :try_end_30
    .catchall {:try_start_1c .. :try_end_30} :catchall_6f

    .line 590
    :try_start_30
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mInitCompleted:Landroid/os/ConditionVariable;

    invoke-virtual {v1}, Landroid/os/ConditionVariable;->block()V

    .line 593
    invoke-virtual {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->stopNetLog()V

    .line 595
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_3b
    .catchall {:try_start_30 .. :try_end_3b} :catchall_72

    .line 597
    :try_start_3b
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->haveRequestContextAdapter()Z

    move-result v2

    if-nez v2, :cond_48

    .line 598
    monitor-exit v1
    :try_end_42
    .catchall {:try_start_3b .. :try_end_42} :catchall_5c

    .line 603
    if-eqz v0, :cond_47

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 598
    :cond_47
    return-void

    .line 600
    :cond_48
    :try_start_48
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    invoke-interface {v2, v3, v4}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->destroy(J)V

    .line 601
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    .line 602
    monitor-exit v1
    :try_end_56
    .catchall {:try_start_48 .. :try_end_56} :catchall_5c

    .line 603
    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V

    .line 604
    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :cond_5b
    return-void

    .line 602
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    :catchall_5c
    move-exception v2

    :try_start_5d
    monitor-exit v1
    :try_end_5e
    .catchall {:try_start_5d .. :try_end_5e} :catchall_5c

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    :try_start_5e
    throw v2
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_72

    .line 585
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    :cond_5f
    :try_start_5f
    new-instance v2, Ljava/lang/IllegalThreadStateException;

    const-string v3, "Cannot shutdown from network thread."

    invoke-direct {v2, v3}, Ljava/lang/IllegalThreadStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    throw v2

    .line 580
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    :cond_67
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Cannot shutdown with running requests."

    invoke-direct {v2, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    throw v2

    .line 587
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    :catchall_6f
    move-exception v2

    monitor-exit v1
    :try_end_71
    .catchall {:try_start_5f .. :try_end_71} :catchall_6f

    .end local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    :try_start_71
    throw v2
    :try_end_72
    .catchall {:try_start_71 .. :try_end_72} :catchall_72

    .line 571
    .restart local v0    # "traceEvent":Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    :catchall_72
    move-exception v1

    if-eqz v0, :cond_7d

    :try_start_75
    invoke-virtual {v0}, Landroid/net/http/internal/org/chromium/base/metrics/ScopedSysTraceEvent;->close()V
    :try_end_78
    .catchall {:try_start_75 .. :try_end_78} :catchall_79

    goto :goto_7d

    :catchall_79
    move-exception v2

    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7d
    :goto_7d
    throw v1
.end method

.method public blacklist startNetLogToDisk(Ljava/lang/String;ZI)V
    .registers 12
    .param p1, "dirPath"    # Ljava/lang/String;
    .param p2, "logAll"    # Z
    .param p3, "maxSize"    # I

    .line 624
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 625
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 626
    iget-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mIsLogging:Z
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_22

    if-eqz v0, :cond_11

    .line 627
    :try_start_a
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_c

    return-void

    .line 633
    :catchall_c
    move-exception v0

    move-object v5, p1

    move v6, p2

    move v7, p3

    goto :goto_26

    .line 629
    :cond_11
    :try_start_11
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v2

    iget-wide v3, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_22

    .line 630
    move-object v5, p1

    move v6, p2

    move v7, p3

    .end local p1    # "dirPath":Ljava/lang/String;
    .end local p2    # "logAll":Z
    .end local p3    # "maxSize":I
    .local v5, "dirPath":Ljava/lang/String;
    .local v6, "logAll":Z
    .local v7, "maxSize":I
    :try_start_1a
    invoke-interface/range {v2 .. v7}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->startNetLogToDisk(JLjava/lang/String;ZI)V

    .line 632
    const/4 p1, 0x1

    iput-boolean p1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mIsLogging:Z

    .line 633
    monitor-exit v1

    .line 634
    return-void

    .line 633
    .end local v5    # "dirPath":Ljava/lang/String;
    .end local v6    # "logAll":Z
    .end local v7    # "maxSize":I
    .restart local p1    # "dirPath":Ljava/lang/String;
    .restart local p2    # "logAll":Z
    .restart local p3    # "maxSize":I
    :catchall_22
    move-exception v0

    move-object v5, p1

    move v6, p2

    move v7, p3

    .end local p1    # "dirPath":Ljava/lang/String;
    .end local p2    # "logAll":Z
    .end local p3    # "maxSize":I
    .restart local v5    # "dirPath":Ljava/lang/String;
    .restart local v6    # "logAll":Z
    .restart local v7    # "maxSize":I
    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_1a .. :try_end_27} :catchall_28

    throw v0

    :catchall_28
    move-exception v0

    goto :goto_26
.end method

.method public blacklist startNetLogToFile(Ljava/lang/String;Z)V
    .registers 7
    .param p1, "fileName"    # Ljava/lang/String;
    .param p2, "logAll"    # Z

    .line 608
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 609
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 610
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mIsLogging:Z

    if-eqz v1, :cond_c

    .line 611
    monitor-exit v0

    return-void

    .line 613
    :cond_c
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v1

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    .line 614
    invoke-interface {v1, v2, v3, p1, p2}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->startNetLogToFile(JLjava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 618
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mIsLogging:Z

    .line 619
    monitor-exit v0

    .line 620
    return-void

    .line 616
    :cond_1d
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "Unable to start NetLog"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .end local p1    # "fileName":Ljava/lang/String;
    .end local p2    # "logAll":Z
    throw v1

    .line 619
    .restart local p0    # "this":Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;
    .restart local p1    # "fileName":Ljava/lang/String;
    .restart local p2    # "logAll":Z
    :catchall_25
    move-exception v1

    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_25

    throw v1
.end method

.method public blacklist stopNetLog()V
    .registers 5

    .line 638
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 639
    :try_start_3
    invoke-direct {p0}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->checkHaveAdapter()V

    .line 640
    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mIsLogging:Z

    if-eqz v1, :cond_33

    iget-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mIsStoppingNetLog:Z

    if-eqz v1, :cond_f

    goto :goto_33

    .line 643
    :cond_f
    invoke-static {}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContextJni;->get()Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;

    move-result-object v1

    iget-wide v2, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mUrlRequestContextAdapter:J

    invoke-interface {v1, v2, v3}, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext$Natives;->stopNetLog(J)V

    .line 644
    const/4 v1, 0x1

    iput-boolean v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mIsStoppingNetLog:Z

    .line 645
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_35

    .line 646
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mStopNetLogCompleted:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->block()V

    .line 647
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mStopNetLogCompleted:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->close()V

    .line 648
    iget-object v1, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 649
    const/4 v0, 0x0

    :try_start_2a
    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mIsStoppingNetLog:Z

    .line 650
    iput-boolean v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mIsLogging:Z

    .line 651
    monitor-exit v1

    .line 652
    return-void

    .line 651
    :catchall_30
    move-exception v0

    monitor-exit v1
    :try_end_32
    .catchall {:try_start_2a .. :try_end_32} :catchall_30

    throw v0

    .line 641
    :cond_33
    :goto_33
    :try_start_33
    monitor-exit v0

    return-void

    .line 645
    :catchall_35
    move-exception v1

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_33 .. :try_end_37} :catchall_35

    throw v1
.end method

.method public blacklist stopNetLogCompleted()V
    .registers 2

    .line 663
    iget-object v0, p0, Landroid/net/http/internal/org/chromium/net/impl/CronetUrlRequestContext;->mStopNetLogCompleted:Landroid/os/ConditionVariable;

    invoke-virtual {v0}, Landroid/os/ConditionVariable;->open()V

    .line 664
    return-void
.end method
