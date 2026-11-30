.class public Lcom/android/internal/protolog/PerfettoProtoLogImpl;
.super Ljava/lang/Object;
.source "PerfettoProtoLogImpl.java"

# interfaces
.implements Lcom/android/internal/protolog/common/IProtoLog;


# static fields
.field private static final blacklist LOG_TAG:Ljava/lang/String; = "ProtoLog"

.field private static final blacklist STACK_SIZE_TO_PROTO_LOG_ENTRY_CALL:I = 0xc


# instance fields
.field private final blacklist mBackgroundLoggingService:Ljava/util/concurrent/ExecutorService;

.field private final blacklist mCacheUpdater:Ljava/lang/Runnable;

.field private final blacklist mDataSource:Lcom/android/internal/protolog/ProtoLogDataSource;

.field private final blacklist mDefaultLogLevelCounts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/internal/protolog/common/LogLevel;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mLogGroups:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lcom/android/internal/protolog/common/IProtoLogGroup;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mLogLevelCounts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Lcom/android/internal/protolog/common/IProtoLogGroup;",
            "Ljava/util/Map<",
            "Lcom/android/internal/protolog/common/LogLevel;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mTracingInstances:Ljava/util/concurrent/atomic/AtomicInteger;

.field private final blacklist mViewerConfigInputStreamProvider:Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;

.field private final blacklist mViewerConfigReader:Lcom/android/internal/protolog/ProtoLogViewerConfigReader;


# direct methods
.method public static synthetic blacklist $r8$lambda$1smzddWwx2Lg235ZYvsOQerPYGE(Lcom/android/internal/protolog/PerfettoProtoLogImpl;Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->onTracingInstanceStop(Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$QZV8PLDMgVTfgSjo-VqpZyP7eik(Lcom/android/internal/protolog/PerfettoProtoLogImpl;Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;[Ljava/lang/Object;IJJLandroid/tracing/perfetto/TracingContext;)V
    .registers 10

    invoke-direct/range {p0 .. p9}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->lambda$doLogToProto$5(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;[Ljava/lang/Object;IJJLandroid/tracing/perfetto/TracingContext;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$m-WRM1WOEMtchs7r-i82mlS0t-o(Lcom/android/internal/protolog/PerfettoProtoLogImpl;)V
    .registers 1

    invoke-direct {p0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->dumpTransitionTraceConfig()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$q2BoAKCWvObZvCi7whO_-Qyf3YU(Lcom/android/internal/protolog/PerfettoProtoLogImpl;Lcom/android/internal/protolog/common/LogLevel;Lcom/android/internal/protolog/common/IProtoLogGroup;JI[Ljava/lang/Object;J)V
    .registers 9

    invoke-direct/range {p0 .. p8}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->lambda$log$1(Lcom/android/internal/protolog/common/LogLevel;Lcom/android/internal/protolog/common/IProtoLogGroup;JI[Ljava/lang/Object;J)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$uxXXG2Em964vhh5tTfVmBlwvfK8(Lcom/android/internal/protolog/PerfettoProtoLogImpl;Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->onTracingInstanceStart(Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;)V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;Lcom/android/internal/protolog/ProtoLogViewerConfigReader;Ljava/util/TreeMap;Ljava/lang/Runnable;)V
    .registers 9
    .param p1, "viewerConfigInputStreamProvider"    # Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;
    .param p2, "viewerConfigReader"    # Lcom/android/internal/protolog/ProtoLogViewerConfigReader;
    .param p4, "cacheUpdater"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;",
            "Lcom/android/internal/protolog/ProtoLogViewerConfigReader;",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lcom/android/internal/protolog/common/IProtoLogGroup;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 132
    .local p3, "logGroups":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Lcom/android/internal/protolog/common/IProtoLogGroup;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mTracingInstances:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 89
    new-instance v0, Lcom/android/internal/protolog/ProtoLogDataSource;

    new-instance v1, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/protolog/PerfettoProtoLogImpl;)V

    new-instance v2, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/protolog/PerfettoProtoLogImpl;)V

    new-instance v3, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/protolog/PerfettoProtoLogImpl;)V

    invoke-direct {v0, v1, v2, v3}, Lcom/android/internal/protolog/ProtoLogDataSource;-><init>(Ljava/util/function/Consumer;Ljava/lang/Runnable;Ljava/util/function/Consumer;)V

    iput-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDataSource:Lcom/android/internal/protolog/ProtoLogDataSource;

    .line 99
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDefaultLogLevelCounts:Ljava/util/Map;

    .line 100
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogLevelCounts:Ljava/util/Map;

    .line 102
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mBackgroundLoggingService:Ljava/util/concurrent/ExecutorService;

    .line 133
    sget-object v0, Landroid/tracing/perfetto/InitArguments;->DEFAULTS:Landroid/tracing/perfetto/InitArguments;

    invoke-static {v0}, Landroid/tracing/perfetto/Producer;->init(Landroid/tracing/perfetto/InitArguments;)V

    .line 134
    new-instance v0, Landroid/tracing/perfetto/DataSourceParams$Builder;

    invoke-direct {v0}, Landroid/tracing/perfetto/DataSourceParams$Builder;-><init>()V

    .line 136
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/tracing/perfetto/DataSourceParams$Builder;->setBufferExhaustedPolicy(I)Landroid/tracing/perfetto/DataSourceParams$Builder;

    move-result-object v0

    .line 139
    invoke-virtual {v0}, Landroid/tracing/perfetto/DataSourceParams$Builder;->build()Landroid/tracing/perfetto/DataSourceParams;

    move-result-object v0

    .line 140
    .local v0, "params":Landroid/tracing/perfetto/DataSourceParams;
    iget-object v1, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDataSource:Lcom/android/internal/protolog/ProtoLogDataSource;

    invoke-virtual {v1, v0}, Lcom/android/internal/protolog/ProtoLogDataSource;->register(Landroid/tracing/perfetto/DataSourceParams;)V

    .line 141
    iput-object p1, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mViewerConfigInputStreamProvider:Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;

    .line 142
    iput-object p2, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mViewerConfigReader:Lcom/android/internal/protolog/ProtoLogViewerConfigReader;

    .line 143
    iput-object p3, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogGroups:Ljava/util/TreeMap;

    .line 144
    iput-object p4, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mCacheUpdater:Ljava/lang/Runnable;

    .line 145
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;Ljava/util/TreeMap;Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "viewerConfigInputStreamProvider"    # Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;
    .param p3, "cacheUpdater"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lcom/android/internal/protolog/common/IProtoLogGroup;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 121
    .local p2, "logGroups":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Lcom/android/internal/protolog/common/IProtoLogGroup;>;"
    new-instance v0, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;

    invoke-direct {v0, p1}, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;-><init>(Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;)V

    invoke-direct {p0, p1, v0, p2, p3}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;-><init>(Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;Lcom/android/internal/protolog/ProtoLogViewerConfigReader;Ljava/util/TreeMap;Ljava/lang/Runnable;)V

    .line 124
    return-void
.end method

.method public constructor blacklist <init>(Ljava/lang/String;Ljava/util/TreeMap;Ljava/lang/Runnable;)V
    .registers 5
    .param p1, "viewerConfigFilePath"    # Ljava/lang/String;
    .param p3, "cacheUpdater"    # Ljava/lang/Runnable;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/TreeMap<",
            "Ljava/lang/String;",
            "Lcom/android/internal/protolog/common/IProtoLogGroup;",
            ">;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    .line 106
    .local p2, "logGroups":Ljava/util/TreeMap;, "Ljava/util/TreeMap<Ljava/lang/String;Lcom/android/internal/protolog/common/IProtoLogGroup;>;"
    new-instance v0, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p2, p3}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;-><init>(Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;Ljava/util/TreeMap;Ljava/lang/Runnable;)V

    .line 114
    return-void
.end method

.method private blacklist collectStackTrace()Ljava/lang/String;
    .registers 7

    .line 433
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 434
    .local v0, "stackTrace":[Ljava/lang/StackTraceElement;
    new-instance v1, Ljava/io/StringWriter;

    invoke-direct {v1}, Ljava/io/StringWriter;-><init>()V

    .line 435
    .local v1, "sw":Ljava/io/StringWriter;
    new-instance v2, Ljava/io/PrintWriter;

    invoke-direct {v2, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 436
    .local v2, "pw":Ljava/io/PrintWriter;
    const/16 v3, 0xc

    .local v3, "i":I
    :goto_14
    :try_start_14
    array-length v4, v0

    if-ge v3, v4, :cond_32

    .line 437
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\tat "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, v0, v3

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_2f
    .catchall {:try_start_14 .. :try_end_2f} :catchall_3a

    .line 436
    add-int/lit8 v3, v3, 0x1

    goto :goto_14

    .line 439
    .end local v3    # "i":I
    :cond_32
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V

    .line 441
    .end local v2    # "pw":Ljava/io/PrintWriter;
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2

    .line 435
    .restart local v2    # "pw":Ljava/io/PrintWriter;
    :catchall_3a
    move-exception v3

    :try_start_3b
    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V
    :try_end_3e
    .catchall {:try_start_3b .. :try_end_3e} :catchall_3f

    goto :goto_43

    :catchall_3f
    move-exception v4

    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_43
    throw v3
.end method

.method private blacklist doLogToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;JLjava/lang/String;[Ljava/lang/Object;)V
    .registers 13
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p3, "messageHash"    # J
    .param p5, "messageString"    # Ljava/lang/String;
    .param p6, "args"    # [Ljava/lang/Object;

    .line 271
    const/4 v0, 0x0

    .line 272
    .local v0, "message":Ljava/lang/String;
    if-nez p5, :cond_9

    .line 273
    iget-object v1, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mViewerConfigReader:Lcom/android/internal/protolog/ProtoLogViewerConfigReader;

    invoke-virtual {v1, p3, p4}, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->getViewerString(J)Ljava/lang/String;

    move-result-object p5

    .line 275
    :cond_9
    if-eqz p5, :cond_1d

    .line 276
    if-eqz p6, :cond_1c

    .line 278
    :try_start_d
    invoke-static {p5, p6}, Landroid/text/TextUtils;->formatSimple(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_11} :catch_13

    move-object v0, v1

    .line 281
    :goto_12
    goto :goto_1d

    .line 279
    :catch_13
    move-exception v1

    .line 280
    .local v1, "ex":Ljava/lang/Exception;
    const-string v2, "ProtoLog"

    const-string v3, "Invalid ProtoLog format string."

    invoke-static {v2, v3, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v1    # "ex":Ljava/lang/Exception;
    goto :goto_12

    .line 283
    :cond_1c
    move-object v0, p5

    .line 286
    :cond_1d
    :goto_1d
    if-nez v0, :cond_53

    .line 287
    new-instance v1, Ljava/lang/StringBuilder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UNKNOWN MESSAGE ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ")"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 288
    .local v1, "builder":Ljava/lang/StringBuilder;
    array-length v2, p6

    const/4 v3, 0x0

    :goto_3f
    if-ge v3, v2, :cond_4f

    aget-object v4, p6, v3

    .line 289
    .local v4, "o":Ljava/lang/Object;
    const-string v5, " "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 288
    .end local v4    # "o":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    goto :goto_3f

    .line 291
    :cond_4f
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 293
    .end local v1    # "builder":Ljava/lang/StringBuilder;
    :cond_53
    invoke-virtual {p0, p1, p2, v0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->passToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/String;)V

    .line 294
    return-void
.end method

.method private blacklist doLogToProto(Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/String;JI[Ljava/lang/Object;J)V
    .registers 22
    .param p1, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p2, "groupName"    # Ljava/lang/String;
    .param p3, "messageHash"    # J
    .param p5, "paramsMask"    # I
    .param p6, "args"    # [Ljava/lang/Object;
    .param p7, "tsNanos"    # J

    .line 339
    move-object v10, p0

    iget-object v11, v10, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDataSource:Lcom/android/internal/protolog/ProtoLogDataSource;

    new-instance v12, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda7;

    move-object v0, v12

    move-object v1, p0

    move-object v2, p2

    move-object v3, p1

    move-object/from16 v4, p6

    move/from16 v5, p5

    move-wide/from16 v6, p7

    move-wide/from16 v8, p3

    invoke-direct/range {v0 .. v9}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/internal/protolog/PerfettoProtoLogImpl;Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;[Ljava/lang/Object;IJJ)V

    invoke-virtual {v11, v12}, Lcom/android/internal/protolog/ProtoLogDataSource;->trace(Landroid/tracing/perfetto/TraceFunction;)V

    .line 428
    return-void
.end method

.method private blacklist dumpTransitionTraceConfig()V
    .registers 4

    .line 169
    iget-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mViewerConfigInputStreamProvider:Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;

    invoke-interface {v0}, Lcom/android/internal/protolog/ViewerConfigInputStreamProvider;->getInputStream()Landroid/util/proto/ProtoInputStream;

    move-result-object v0

    .line 171
    .local v0, "pis":Landroid/util/proto/ProtoInputStream;
    if-nez v0, :cond_10

    .line 172
    const-string v1, "ProtoLog"

    const-string v2, "Failed to get viewer input stream."

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    return-void

    .line 176
    :cond_10
    iget-object v1, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDataSource:Lcom/android/internal/protolog/ProtoLogDataSource;

    new-instance v2, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda6;-><init>(Landroid/util/proto/ProtoInputStream;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/protolog/ProtoLogDataSource;->trace(Landroid/tracing/perfetto/TraceFunction;)V

    .line 198
    return-void
.end method

.method private blacklist getLogFromLevel(Lcom/android/internal/protolog/common/IProtoLogGroup;)Lcom/android/internal/protolog/common/LogLevel;
    .registers 8
    .param p1, "group"    # Lcom/android/internal/protolog/common/IProtoLogGroup;

    .line 530
    iget-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogLevelCounts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    .line 538
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 530
    if-eqz v0, :cond_2e

    .line 531
    invoke-static {}, Lcom/android/internal/protolog/common/LogLevel;->values()[Lcom/android/internal/protolog/common/LogLevel;

    move-result-object v0

    array-length v3, v0

    :goto_12
    if-ge v1, v3, :cond_49

    aget-object v4, v0, v1

    .line 532
    .local v4, "logLevel":Lcom/android/internal/protolog/common/LogLevel;
    iget-object v5, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogLevelCounts:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5, v4, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-lez v5, :cond_2b

    .line 533
    return-object v4

    .line 531
    .end local v4    # "logLevel":Lcom/android/internal/protolog/common/LogLevel;
    :cond_2b
    add-int/lit8 v1, v1, 0x1

    goto :goto_12

    .line 537
    :cond_2e
    invoke-static {}, Lcom/android/internal/protolog/common/LogLevel;->values()[Lcom/android/internal/protolog/common/LogLevel;

    move-result-object v0

    array-length v3, v0

    :goto_33
    if-ge v1, v3, :cond_49

    aget-object v4, v0, v1

    .line 538
    .restart local v4    # "logLevel":Lcom/android/internal/protolog/common/LogLevel;
    iget-object v5, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDefaultLogLevelCounts:Ljava/util/Map;

    invoke-interface {v5, v4, v2}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-lez v5, :cond_46

    .line 539
    return-object v4

    .line 537
    .end local v4    # "logLevel":Lcom/android/internal/protolog/common/LogLevel;
    :cond_46
    add-int/lit8 v1, v1, 0x1

    goto :goto_33

    .line 544
    :cond_49
    sget-object v0, Lcom/android/internal/protolog/common/LogLevel;->WTF:Lcom/android/internal/protolog/common/LogLevel;

    return-object v0
.end method

.method private blacklist internStacktraceString(Landroid/tracing/perfetto/TracingContext;Ljava/lang/String;)I
    .registers 10
    .param p2, "stacktrace"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/tracing/perfetto/TracingContext<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$Instance;",
            "Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;",
            "Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 449
    .local p1, "ctx":Landroid/tracing/perfetto/TracingContext;, "Landroid/tracing/perfetto/TracingContext<Lcom/android/internal/protolog/ProtoLogDataSource$Instance;Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;>;"
    invoke-virtual {p1}, Landroid/tracing/perfetto/TracingContext;->getIncrementalState()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;

    .line 450
    .local v0, "incrementalState":Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;
    iget-object v3, v0, Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;->stacktraceInterningMap:Ljava/util/Map;

    const-wide v4, 0x20b00000025L

    move-object v1, p0

    move-object v2, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->internString(Landroid/tracing/perfetto/TracingContext;Ljava/util/Map;JLjava/lang/String;)I

    move-result v1

    return v1
.end method

.method private blacklist internString(Landroid/tracing/perfetto/TracingContext;Ljava/util/Map;JLjava/lang/String;)I
    .registers 16
    .param p3, "fieldId"    # J
    .param p5, "string"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/tracing/perfetto/TracingContext<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$Instance;",
            "Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;",
            "Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;J",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 471
    .local p1, "ctx":Landroid/tracing/perfetto/TracingContext;, "Landroid/tracing/perfetto/TracingContext<Lcom/android/internal/protolog/ProtoLogDataSource$Instance;Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;>;"
    .local p2, "internMap":Ljava/util/Map;, "Ljava/util/Map<Ljava/lang/String;Ljava/lang/Integer;>;"
    invoke-virtual {p1}, Landroid/tracing/perfetto/TracingContext;->getIncrementalState()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;

    .line 473
    .local v0, "incrementalState":Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;
    iget-boolean v1, v0, Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;->clearReported:Z

    const/4 v2, 0x1

    if-nez v1, :cond_19

    .line 474
    invoke-virtual {p1}, Landroid/tracing/perfetto/TracingContext;->newTracePacket()Landroid/util/proto/ProtoOutputStream;

    move-result-object v1

    .line 475
    .local v1, "os":Landroid/util/proto/ProtoOutputStream;
    const-wide v3, 0x10d0000000dL

    invoke-virtual {v1, v3, v4, v2}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 476
    iput-boolean v2, v0, Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;->clearReported:Z

    .line 479
    .end local v1    # "os":Landroid/util/proto/ProtoOutputStream;
    :cond_19
    invoke-interface {p2, p5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_56

    .line 480
    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v1

    add-int/2addr v1, v2

    .line 481
    .local v1, "internedIndex":I
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p2, p5, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 483
    invoke-virtual {p1}, Landroid/tracing/perfetto/TracingContext;->newTracePacket()Landroid/util/proto/ProtoOutputStream;

    move-result-object v2

    .line 484
    .local v2, "os":Landroid/util/proto/ProtoOutputStream;
    const-wide v3, 0x10b0000000cL

    invoke-virtual {v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v3

    .line 485
    .local v3, "token":J
    invoke-virtual {v2, p3, p4}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v5

    .line 486
    .local v5, "innerToken":J
    const-wide v7, 0x10400000001L

    invoke-virtual {v2, v7, v8, v1}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 487
    const-wide v7, 0x10c00000002L

    invoke-virtual {p5}, Ljava/lang/String;->getBytes()[B

    move-result-object v9

    invoke-virtual {v2, v7, v8, v9}, Landroid/util/proto/ProtoOutputStream;->write(J[B)V

    .line 488
    invoke-virtual {v2, v5, v6}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 489
    invoke-virtual {v2, v3, v4}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 492
    .end local v1    # "internedIndex":I
    .end local v2    # "os":Landroid/util/proto/ProtoOutputStream;
    .end local v3    # "token":J
    .end local v5    # "innerToken":J
    :cond_56
    invoke-interface {p2, p5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method private blacklist internStringArg(Landroid/tracing/perfetto/TracingContext;Ljava/lang/String;)I
    .registers 10
    .param p2, "string"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/tracing/perfetto/TracingContext<",
            "Lcom/android/internal/protolog/ProtoLogDataSource$Instance;",
            "Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;",
            "Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 459
    .local p1, "ctx":Landroid/tracing/perfetto/TracingContext;, "Landroid/tracing/perfetto/TracingContext<Lcom/android/internal/protolog/ProtoLogDataSource$Instance;Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;>;"
    invoke-virtual {p1}, Landroid/tracing/perfetto/TracingContext;->getIncrementalState()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;

    .line 460
    .local v0, "incrementalState":Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;
    iget-object v3, v0, Lcom/android/internal/protolog/ProtoLogDataSource$IncrementalState;->argumentInterningMap:Ljava/util/Map;

    const-wide v4, 0x20b00000024L

    move-object v1, p0

    move-object v2, p1

    move-object v6, p2

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->internString(Landroid/tracing/perfetto/TracingContext;Ljava/util/Map;JLjava/lang/String;)I

    move-result v1

    return v1
.end method

.method static synthetic blacklist lambda$doLogToProto$3(Landroid/util/proto/ProtoOutputStream;Ljava/lang/Double;)V
    .registers 6
    .param p0, "os"    # Landroid/util/proto/ProtoOutputStream;
    .param p1, "it"    # Ljava/lang/Double;

    .line 411
    const-wide v0, 0x20100000004L

    invoke-virtual {p1}, Ljava/lang/Double;->doubleValue()D

    move-result-wide v2

    invoke-virtual {p0, v0, v1, v2, v3}, Landroid/util/proto/ProtoOutputStream;->write(JD)V

    return-void
.end method

.method static synthetic blacklist lambda$doLogToProto$4(Landroid/util/proto/ProtoOutputStream;Ljava/lang/Boolean;)V
    .registers 5
    .param p0, "os"    # Landroid/util/proto/ProtoOutputStream;
    .param p1, "it"    # Ljava/lang/Boolean;

    .line 414
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const-wide v1, 0x20500000005L

    invoke-virtual {p0, v1, v2, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    return-void
.end method

.method private synthetic blacklist lambda$doLogToProto$5(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;[Ljava/lang/Object;IJJLandroid/tracing/perfetto/TracingContext;)V
    .registers 33
    .param p1, "groupName"    # Ljava/lang/String;
    .param p2, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p3, "args"    # [Ljava/lang/Object;
    .param p4, "paramsMask"    # I
    .param p5, "tsNanos"    # J
    .param p7, "messageHash"    # J
    .param p9, "ctx"    # Landroid/tracing/perfetto/TracingContext;

    .line 340
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p9

    invoke-virtual/range {p9 .. p9}, Landroid/tracing/perfetto/TracingContext;->getCustomTlsState()Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;

    .line 341
    .local v6, "tlsState":Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;
    invoke-virtual {v6, v2}, Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;->getLogFromLevel(Ljava/lang/String;)Lcom/android/internal/protolog/common/LogLevel;

    move-result-object v7

    .line 343
    .local v7, "logFrom":Lcom/android/internal/protolog/common/LogLevel;
    invoke-virtual/range {p2 .. p2}, Lcom/android/internal/protolog/common/LogLevel;->ordinal()I

    move-result v0

    invoke-virtual {v7}, Lcom/android/internal/protolog/common/LogLevel;->ordinal()I

    move-result v8

    if-ge v0, v8, :cond_20

    .line 344
    return-void

    .line 347
    :cond_20
    const/4 v0, 0x0

    if-eqz v3, :cond_3d

    .line 351
    const/4 v8, 0x0

    .line 352
    .local v8, "argIndex":I
    array-length v9, v3

    move v10, v0

    :goto_26
    if-ge v10, v9, :cond_3d

    aget-object v11, v3, v10

    .line 353
    .local v11, "o":Ljava/lang/Object;
    invoke-static {v4, v8}, Lcom/android/internal/protolog/common/LogDataType;->bitmaskToLogDataType(II)I

    move-result v12

    .line 354
    .local v12, "type":I
    if-nez v12, :cond_37

    .line 355
    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v5, v13}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->internStringArg(Landroid/tracing/perfetto/TracingContext;Ljava/lang/String;)I

    .line 357
    :cond_37
    nop

    .end local v11    # "o":Ljava/lang/Object;
    .end local v12    # "type":I
    add-int/lit8 v8, v8, 0x1

    .line 352
    add-int/lit8 v10, v10, 0x1

    goto :goto_26

    .line 361
    .end local v8    # "argIndex":I
    :cond_3d
    const/4 v8, 0x0

    .line 362
    .local v8, "internedStacktrace":I
    invoke-virtual {v6, v2}, Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;->getShouldCollectStacktrace(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4c

    .line 366
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->collectStackTrace()Ljava/lang/String;

    move-result-object v9

    .line 367
    .local v9, "stacktrace":Ljava/lang/String;
    invoke-direct {v1, v5, v9}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->internStacktraceString(Landroid/tracing/perfetto/TracingContext;Ljava/lang/String;)I

    move-result v8

    .line 370
    .end local v9    # "stacktrace":Ljava/lang/String;
    :cond_4c
    invoke-virtual/range {p9 .. p9}, Landroid/tracing/perfetto/TracingContext;->newTracePacket()Landroid/util/proto/ProtoOutputStream;

    move-result-object v9

    .line 371
    .local v9, "os":Landroid/util/proto/ProtoOutputStream;
    const-wide v10, 0x10400000008L

    move-wide/from16 v12, p5

    invoke-virtual {v9, v10, v11, v12, v13}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 372
    const-wide v10, 0x10b00000068L

    invoke-virtual {v9, v10, v11}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v10

    .line 373
    .local v10, "token":J
    const-wide v14, 0x10600000001L

    move-wide/from16 v12, p7

    invoke-virtual {v9, v14, v15, v12, v13}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 375
    const/4 v14, 0x0

    .line 377
    .local v14, "needsIncrementalState":Z
    if-eqz v3, :cond_190

    .line 379
    const/4 v15, 0x0

    .line 380
    .local v15, "argIndex":I
    new-instance v16, Landroid/util/LongArray;

    invoke-direct/range {v16 .. v16}, Landroid/util/LongArray;-><init>()V

    move-object/from16 v17, v16

    .line 381
    .local v17, "longParams":Landroid/util/LongArray;
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v18, v16

    .line 382
    .local v18, "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    new-instance v16, Ljava/util/ArrayList;

    invoke-direct/range {v16 .. v16}, Ljava/util/ArrayList;-><init>()V

    move-object/from16 v19, v16

    .line 383
    .local v19, "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    move-object/from16 v16, v7

    .end local v7    # "logFrom":Lcom/android/internal/protolog/common/LogLevel;
    .local v16, "logFrom":Lcom/android/internal/protolog/common/LogLevel;
    array-length v7, v3

    move v12, v15

    move v15, v14

    move v14, v0

    .end local v14    # "needsIncrementalState":Z
    .local v12, "argIndex":I
    .local v15, "needsIncrementalState":Z
    :goto_8c
    if-ge v14, v7, :cond_160

    aget-object v13, v3, v14

    .line 384
    .local v13, "o":Ljava/lang/Object;
    invoke-static {v4, v12}, Lcom/android/internal/protolog/common/LogDataType;->bitmaskToLogDataType(II)I

    move-result v20

    .line 386
    .local v20, "type":I
    packed-switch v20, :pswitch_data_1b4

    move/from16 v21, v7

    move-object/from16 v7, v17

    move-object/from16 v4, v18

    move-object/from16 v3, v19

    move-wide/from16 v18, v10

    .end local v10    # "token":J
    .end local v17    # "longParams":Landroid/util/LongArray;
    .end local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .local v3, "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .local v4, "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .local v7, "longParams":Landroid/util/LongArray;
    .local v18, "token":J
    goto/16 :goto_14a

    .line 399
    .end local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .end local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .end local v7    # "longParams":Landroid/util/LongArray;
    .restart local v10    # "token":J
    .restart local v17    # "longParams":Landroid/util/LongArray;
    .local v18, "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    :pswitch_a3
    :try_start_a3
    move-object v0, v13

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0
    :try_end_ae
    .catch Ljava/lang/ClassCastException; {:try_start_a3 .. :try_end_ae} :catch_c8

    move-object/from16 v3, v19

    .end local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    :try_start_b0
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_b3
    .catch Ljava/lang/ClassCastException; {:try_start_b0 .. :try_end_b3} :catch_bd

    move/from16 v21, v7

    move-object/from16 v7, v17

    move-object/from16 v4, v18

    move-wide/from16 v18, v10

    goto/16 :goto_14a

    .line 402
    :catch_bd
    move-exception v0

    move/from16 v21, v7

    move-object/from16 v7, v17

    move-object/from16 v4, v18

    move-wide/from16 v18, v10

    goto/16 :goto_142

    .end local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    :catch_c8
    move-exception v0

    move-object/from16 v3, v19

    move/from16 v21, v7

    move-object/from16 v7, v17

    move-object/from16 v4, v18

    move-wide/from16 v18, v10

    .end local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    goto/16 :goto_142

    .line 396
    .end local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    :pswitch_d5
    move-object/from16 v3, v19

    .end local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    :try_start_d7
    move-object v0, v13

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v21

    invoke-static/range {v21 .. v22}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0
    :try_end_e2
    .catch Ljava/lang/ClassCastException; {:try_start_d7 .. :try_end_e2} :catch_f7

    move-object/from16 v4, v18

    .end local v18    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    :try_start_e4
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_e7
    .catch Ljava/lang/ClassCastException; {:try_start_e4 .. :try_end_e7} :catch_ef

    .line 397
    move/from16 v21, v7

    move-wide/from16 v18, v10

    move-object/from16 v7, v17

    goto/16 :goto_14a

    .line 402
    :catch_ef
    move-exception v0

    move/from16 v21, v7

    move-wide/from16 v18, v10

    move-object/from16 v7, v17

    goto :goto_142

    .end local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v18    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    :catch_f7
    move-exception v0

    move-object/from16 v4, v18

    move/from16 v21, v7

    move-wide/from16 v18, v10

    move-object/from16 v7, v17

    .end local v18    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    goto :goto_142

    .line 393
    .end local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .end local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v18    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    :pswitch_101
    move-object/from16 v4, v18

    move-object/from16 v3, v19

    .end local v18    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .end local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    :try_start_105
    move-object v0, v13

    check-cast v0, Ljava/lang/Number;
    :try_end_108
    .catch Ljava/lang/ClassCastException; {:try_start_105 .. :try_end_108} :catch_11c

    move-wide/from16 v18, v10

    .end local v10    # "token":J
    .local v18, "token":J
    :try_start_10a
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v10
    :try_end_10e
    .catch Ljava/lang/ClassCastException; {:try_start_10a .. :try_end_10e} :catch_116

    move/from16 v21, v7

    move-object/from16 v7, v17

    .end local v17    # "longParams":Landroid/util/LongArray;
    .restart local v7    # "longParams":Landroid/util/LongArray;
    :try_start_112
    invoke-virtual {v7, v10, v11}, Landroid/util/LongArray;->add(J)V

    .line 394
    goto :goto_14a

    .line 402
    .end local v7    # "longParams":Landroid/util/LongArray;
    .restart local v17    # "longParams":Landroid/util/LongArray;
    :catch_116
    move-exception v0

    move/from16 v21, v7

    move-object/from16 v7, v17

    .end local v17    # "longParams":Landroid/util/LongArray;
    .restart local v7    # "longParams":Landroid/util/LongArray;
    goto :goto_142

    .end local v7    # "longParams":Landroid/util/LongArray;
    .end local v18    # "token":J
    .restart local v10    # "token":J
    .restart local v17    # "longParams":Landroid/util/LongArray;
    :catch_11c
    move-exception v0

    move/from16 v21, v7

    move-wide/from16 v18, v10

    move-object/from16 v7, v17

    .end local v10    # "token":J
    .end local v17    # "longParams":Landroid/util/LongArray;
    .restart local v7    # "longParams":Landroid/util/LongArray;
    .restart local v18    # "token":J
    goto :goto_142

    .line 388
    .end local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .end local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .end local v7    # "longParams":Landroid/util/LongArray;
    .restart local v10    # "token":J
    .restart local v17    # "longParams":Landroid/util/LongArray;
    .local v18, "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    :pswitch_124
    move/from16 v21, v7

    move-object/from16 v7, v17

    move-object/from16 v4, v18

    move-object/from16 v3, v19

    move-wide/from16 v18, v10

    .end local v10    # "token":J
    .end local v17    # "longParams":Landroid/util/LongArray;
    .end local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v7    # "longParams":Landroid/util/LongArray;
    .local v18, "token":J
    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v5, v0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->internStringArg(Landroid/tracing/perfetto/TracingContext;Ljava/lang/String;)I

    move-result v0

    .line 389
    .local v0, "internedStringId":I
    const-wide v10, 0x20d00000002L

    invoke-virtual {v9, v10, v11, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V
    :try_end_13e
    .catch Ljava/lang/ClassCastException; {:try_start_112 .. :try_end_13e} :catch_141

    .line 390
    const/4 v10, 0x1

    .line 391
    .end local v15    # "needsIncrementalState":Z
    .local v10, "needsIncrementalState":Z
    move v15, v10

    goto :goto_14a

    .line 402
    .end local v0    # "internedStringId":I
    .end local v10    # "needsIncrementalState":Z
    .restart local v15    # "needsIncrementalState":Z
    :catch_141
    move-exception v0

    .line 403
    .local v0, "ex":Ljava/lang/ClassCastException;
    :goto_142
    const-string v10, "ProtoLog"

    const-string v11, "Invalid ProtoLog paramsMask"

    invoke-static {v10, v11, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_14b

    .line 404
    .end local v0    # "ex":Ljava/lang/ClassCastException;
    :goto_14a
    nop

    .line 405
    :goto_14b
    nop

    .end local v13    # "o":Ljava/lang/Object;
    .end local v20    # "type":I
    add-int/lit8 v12, v12, 0x1

    .line 383
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v17, v7

    move-wide/from16 v10, v18

    move/from16 v7, v21

    move-object/from16 v19, v3

    move-object/from16 v18, v4

    move-object/from16 v3, p3

    move/from16 v4, p4

    goto/16 :goto_8c

    .line 408
    .end local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .end local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .end local v7    # "longParams":Landroid/util/LongArray;
    .local v10, "token":J
    .restart local v17    # "longParams":Landroid/util/LongArray;
    .local v18, "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    :cond_160
    move-object/from16 v7, v17

    move-object/from16 v4, v18

    move-object/from16 v3, v19

    move-wide/from16 v18, v10

    .end local v10    # "token":J
    .end local v17    # "longParams":Landroid/util/LongArray;
    .end local v19    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .restart local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .restart local v7    # "longParams":Landroid/util/LongArray;
    .local v18, "token":J
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_169
    invoke-virtual {v7}, Landroid/util/LongArray;->size()I

    move-result v10

    if-ge v0, v10, :cond_17e

    .line 409
    const-wide v10, 0x21200000003L

    invoke-virtual {v7, v0}, Landroid/util/LongArray;->get(I)J

    move-result-wide v13

    invoke-virtual {v9, v10, v11, v13, v14}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 408
    add-int/lit8 v0, v0, 0x1

    goto :goto_169

    .line 411
    .end local v0    # "i":I
    :cond_17e
    new-instance v0, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda3;

    invoke-direct {v0, v9}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda3;-><init>(Landroid/util/proto/ProtoOutputStream;)V

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    .line 414
    new-instance v0, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda4;

    invoke-direct {v0, v9}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda4;-><init>(Landroid/util/proto/ProtoOutputStream;)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->forEach(Ljava/util/function/Consumer;)V

    move v14, v15

    goto :goto_194

    .line 377
    .end local v3    # "booleanParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Boolean;>;"
    .end local v4    # "doubleParams":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/Double;>;"
    .end local v12    # "argIndex":I
    .end local v15    # "needsIncrementalState":Z
    .end local v16    # "logFrom":Lcom/android/internal/protolog/common/LogLevel;
    .end local v18    # "token":J
    .local v7, "logFrom":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v10    # "token":J
    .restart local v14    # "needsIncrementalState":Z
    :cond_190
    move-object/from16 v16, v7

    move-wide/from16 v18, v10

    .line 417
    .end local v7    # "logFrom":Lcom/android/internal/protolog/common/LogLevel;
    .end local v10    # "token":J
    .restart local v16    # "logFrom":Lcom/android/internal/protolog/common/LogLevel;
    .restart local v18    # "token":J
    :goto_194
    invoke-virtual {v6, v2}, Lcom/android/internal/protolog/ProtoLogDataSource$TlsState;->getShouldCollectStacktrace(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a2

    .line 418
    const-wide v3, 0x10d00000006L

    invoke-virtual {v9, v3, v4, v8}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 421
    :cond_1a2
    move-wide/from16 v3, v18

    .end local v18    # "token":J
    .local v3, "token":J
    invoke-virtual {v9, v3, v4}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 423
    if-eqz v14, :cond_1b2

    .line 424
    const-wide v10, 0x10d0000000dL

    const/4 v0, 0x2

    invoke-virtual {v9, v10, v11, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 427
    :cond_1b2
    return-void

    nop

    :pswitch_data_1b4
    .packed-switch 0x0
        :pswitch_124
        :pswitch_101
        :pswitch_d5
        :pswitch_a3
    .end packed-switch
.end method

.method static synthetic blacklist lambda$dumpTransitionTraceConfig$2(Landroid/util/proto/ProtoInputStream;Landroid/tracing/perfetto/TracingContext;)V
    .registers 7
    .param p0, "pis"    # Landroid/util/proto/ProtoInputStream;
    .param p1, "ctx"    # Landroid/tracing/perfetto/TracingContext;

    .line 178
    :try_start_0
    invoke-virtual {p1}, Landroid/tracing/perfetto/TracingContext;->newTracePacket()Landroid/util/proto/ProtoOutputStream;

    move-result-object v0

    .line 180
    .local v0, "os":Landroid/util/proto/ProtoOutputStream;
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    const-wide v3, 0x10400000008L

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 182
    const-wide v1, 0x10b00000069L

    invoke-virtual {v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v1

    .line 183
    .local v1, "outProtologViewerConfigToken":J
    :cond_19
    :goto_19
    invoke-virtual {p0}, Landroid/util/proto/ProtoInputStream;->nextField()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_35

    .line 184
    invoke-virtual {p0}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2a

    .line 185
    invoke-static {p0, v0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->writeViewerConfigMessage(Landroid/util/proto/ProtoInputStream;Landroid/util/proto/ProtoOutputStream;)V

    .line 188
    :cond_2a
    invoke-virtual {p0}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v3

    const/4 v4, 0x2

    if-ne v3, v4, :cond_19

    .line 189
    invoke-static {p0, v0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->writeViewerConfigGroup(Landroid/util/proto/ProtoInputStream;Landroid/util/proto/ProtoOutputStream;)V

    goto :goto_19

    .line 193
    :cond_35
    invoke-virtual {v0, v1, v2}, Landroid/util/proto/ProtoOutputStream;->end(J)V
    :try_end_38
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_38} :catch_39

    .line 196
    .end local v0    # "os":Landroid/util/proto/ProtoOutputStream;
    .end local v1    # "outProtologViewerConfigToken":J
    goto :goto_41

    .line 194
    :catch_39
    move-exception v0

    .line 195
    .local v0, "e":Ljava/io/IOException;
    const-string v1, "ProtoLog"

    const-string v2, "Failed to read ProtoLog viewer config to dump on tracing end"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 197
    .end local v0    # "e":Ljava/io/IOException;
    :goto_41
    return-void
.end method

.method private synthetic blacklist lambda$log$1(Lcom/android/internal/protolog/common/LogLevel;Lcom/android/internal/protolog/common/IProtoLogGroup;JI[Ljava/lang/Object;J)V
    .registers 18
    .param p1, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p2, "group"    # Lcom/android/internal/protolog/common/IProtoLogGroup;
    .param p3, "messageHash"    # J
    .param p5, "paramsMask"    # I
    .param p6, "args"    # [Ljava/lang/Object;
    .param p7, "tsNanos"    # J

    .line 159
    invoke-interface {p2}, Lcom/android/internal/protolog/common/IProtoLogGroup;->name()Ljava/lang/String;

    move-result-object v2

    move-object v0, p0

    move-object v1, p1

    move-wide v3, p3

    move v5, p5

    move-object v6, p6

    move-wide/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->logToProto(Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/String;JI[Ljava/lang/Object;J)V

    return-void
.end method

.method static synthetic blacklist lambda$new$0(Ljava/lang/String;)Landroid/util/proto/ProtoInputStream;
    .registers 4
    .param p0, "viewerConfigFilePath"    # Ljava/lang/String;

    .line 108
    :try_start_0
    new-instance v0, Landroid/util/proto/ProtoInputStream;

    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Landroid/util/proto/ProtoInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_a
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_a} :catch_b

    return-object v0

    .line 109
    :catch_b
    move-exception v0

    .line 110
    .local v0, "e":Ljava/io/FileNotFoundException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to load viewer config file "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ProtoLog"

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    const/4 v1, 0x0

    return-object v1
.end method

.method static synthetic blacklist lambda$onShellCommand$6(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 2
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "msg"    # Ljava/lang/String;

    .line 593
    invoke-static {p0, p1}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->logAndPrintln(Ljava/io/PrintWriter;Ljava/lang/String;)V

    return-void
.end method

.method static blacklist logAndPrintln(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 3
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "msg"    # Ljava/lang/String;

    .line 678
    const-string v0, "ProtoLog"

    invoke-static {v0, p1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    if-eqz p0, :cond_d

    .line 680
    invoke-virtual {p0, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 681
    invoke-virtual {p0}, Ljava/io/PrintWriter;->flush()V

    .line 683
    :cond_d
    return-void
.end method

.method private blacklist logToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;JLjava/lang/String;[Ljava/lang/Object;)V
    .registers 10
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p3, "messageHash"    # J
    .param p5, "messageString"    # Ljava/lang/String;
    .param p6, "args"    # [Ljava/lang/Object;

    .line 261
    const-string v0, "logToLogcat"

    const-wide/16 v1, 0x20

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 263
    :try_start_7
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->doLogToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;JLjava/lang/String;[Ljava/lang/Object;)V
    :try_end_a
    .catchall {:try_start_7 .. :try_end_a} :catchall_f

    .line 265
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 266
    nop

    .line 267
    return-void

    .line 265
    :catchall_f
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 266
    throw v0
.end method

.method private blacklist logToProto(Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/String;JI[Ljava/lang/Object;J)V
    .registers 12
    .param p1, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p2, "groupName"    # Ljava/lang/String;
    .param p3, "messageHash"    # J
    .param p5, "paramsMask"    # I
    .param p6, "args"    # [Ljava/lang/Object;
    .param p7, "tsNanos"    # J

    .line 325
    invoke-virtual {p0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->isProtoEnabled()Z

    move-result v0

    if-nez v0, :cond_7

    .line 326
    return-void

    .line 329
    :cond_7
    const-string v0, "logToProto"

    const-wide/16 v1, 0x20

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 331
    :try_start_e
    invoke-direct/range {p0 .. p8}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->doLogToProto(Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/String;JI[Ljava/lang/Object;J)V
    :try_end_11
    .catchall {:try_start_e .. :try_end_11} :catchall_16

    .line 333
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 334
    nop

    .line 335
    return-void

    .line 333
    :catchall_16
    move-exception v0

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 334
    throw v0
.end method

.method private declared-synchronized blacklist onTracingInstanceStart(Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;)V
    .registers 11
    .param p1, "config"    # Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    monitor-enter p0

    .line 623
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mTracingInstances:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 625
    invoke-virtual {p1}, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;->getDefaultGroupConfig()Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;

    move-result-object v0

    iget-object v0, v0, Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;->logFrom:Lcom/android/internal/protolog/common/LogLevel;

    .line 626
    .local v0, "defaultLogFrom":Lcom/android/internal/protolog/common/LogLevel;
    iget-object v1, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDefaultLogLevelCounts:Ljava/util/Map;

    iget-object v2, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDefaultLogLevelCounts:Ljava/util/Map;

    .line 627
    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v0, v4}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 626
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 629
    invoke-virtual {p1}, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;->getGroupTagsWithOverriddenConfigs()Ljava/util/Set;

    move-result-object v1

    .line 631
    .local v1, "overriddenGroupTags":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_30
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_76

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 632
    .local v4, "overriddenGroupTag":Ljava/lang/String;
    iget-object v5, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogGroups:Ljava/util/TreeMap;

    invoke-virtual {v5, v4}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/protolog/common/IProtoLogGroup;

    .line 634
    .local v5, "group":Lcom/android/internal/protolog/common/IProtoLogGroup;
    iget-object v6, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogLevelCounts:Ljava/util/Map;

    new-instance v7, Landroid/util/ArrayMap;

    invoke-direct {v7}, Landroid/util/ArrayMap;-><init>()V

    invoke-interface {v6, v5, v7}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 635
    iget-object v6, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogLevelCounts:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    .line 637
    .local v6, "logLevelsCountsForGroup":Ljava/util/Map;, "Ljava/util/Map<Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/Integer;>;"
    invoke-virtual {p1, v4}, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;->getConfigFor(Ljava/lang/String;)Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;

    move-result-object v7

    iget-object v7, v7, Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;->logFrom:Lcom/android/internal/protolog/common/LogLevel;

    .line 638
    .local v7, "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    nop

    .line 639
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v7, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    .line 638
    invoke-interface {v6, v7, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 640
    nop

    .end local v4    # "overriddenGroupTag":Ljava/lang/String;
    .end local v5    # "group":Lcom/android/internal/protolog/common/IProtoLogGroup;
    .end local v6    # "logLevelsCountsForGroup":Ljava/util/Map;, "Ljava/util/Map<Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/Integer;>;"
    .end local v7    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    goto :goto_30

    .line 642
    .end local p0    # "this":Lcom/android/internal/protolog/PerfettoProtoLogImpl;
    :cond_76
    iget-object v2, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mCacheUpdater:Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_7b
    .catchall {:try_start_1 .. :try_end_7b} :catchall_7d

    .line 643
    monitor-exit p0

    return-void

    .line 622
    .end local v0    # "defaultLogFrom":Lcom/android/internal/protolog/common/LogLevel;
    .end local v1    # "overriddenGroupTags":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p1    # "config":Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    :catchall_7d
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private declared-synchronized blacklist onTracingInstanceStop(Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;)V
    .registers 10
    .param p1, "config"    # Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;

    monitor-enter p0

    .line 646
    :try_start_1
    iget-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mTracingInstances:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 648
    invoke-virtual {p1}, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;->getDefaultGroupConfig()Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;

    move-result-object v0

    iget-object v0, v0, Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;->logFrom:Lcom/android/internal/protolog/common/LogLevel;

    .line 649
    .local v0, "defaultLogFrom":Lcom/android/internal/protolog/common/LogLevel;
    iget-object v1, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDefaultLogLevelCounts:Ljava/util/Map;

    iget-object v2, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDefaultLogLevelCounts:Ljava/util/Map;

    .line 650
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 649
    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 651
    iget-object v1, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDefaultLogLevelCounts:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-gtz v1, :cond_36

    .line 652
    iget-object v1, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mDefaultLogLevelCounts:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 655
    .end local p0    # "this":Lcom/android/internal/protolog/PerfettoProtoLogImpl;
    :cond_36
    invoke-virtual {p1}, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;->getGroupTagsWithOverriddenConfigs()Ljava/util/Set;

    move-result-object v1

    .line 657
    .local v1, "overriddenGroupTags":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_99

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 658
    .local v3, "overriddenGroupTag":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogGroups:Ljava/util/TreeMap;

    invoke-virtual {v4, v3}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/internal/protolog/common/IProtoLogGroup;

    .line 660
    .local v4, "group":Lcom/android/internal/protolog/common/IProtoLogGroup;
    iget-object v5, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogLevelCounts:Ljava/util/Map;

    new-instance v6, Landroid/util/ArrayMap;

    invoke-direct {v6}, Landroid/util/ArrayMap;-><init>()V

    invoke-interface {v5, v4, v6}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 661
    iget-object v5, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogLevelCounts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    .line 663
    .local v5, "logLevelsCountsForGroup":Ljava/util/Map;, "Ljava/util/Map<Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/Integer;>;"
    invoke-virtual {p1, v3}, Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;->getConfigFor(Ljava/lang/String;)Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;

    move-result-object v6

    iget-object v6, v6, Lcom/android/internal/protolog/ProtoLogDataSource$GroupConfig;->logFrom:Lcom/android/internal/protolog/common/LogLevel;

    .line 664
    .local v6, "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    nop

    .line 665
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    .line 664
    invoke-interface {v5, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    invoke-interface {v5, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    if-gtz v7, :cond_8d

    .line 667
    invoke-interface {v5, v6}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 669
    :cond_8d
    invoke-interface {v5}, Ljava/util/Map;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_98

    .line 670
    iget-object v7, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogLevelCounts:Ljava/util/Map;

    invoke-interface {v7, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 672
    .end local v3    # "overriddenGroupTag":Ljava/lang/String;
    .end local v4    # "group":Lcom/android/internal/protolog/common/IProtoLogGroup;
    .end local v5    # "logLevelsCountsForGroup":Ljava/util/Map;, "Ljava/util/Map<Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/Integer;>;"
    .end local v6    # "logFromLevel":Lcom/android/internal/protolog/common/LogLevel;
    :cond_98
    goto :goto_3e

    .line 674
    :cond_99
    iget-object v2, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mCacheUpdater:Ljava/lang/Runnable;

    invoke-interface {v2}, Ljava/lang/Runnable;->run()V
    :try_end_9e
    .catchall {:try_start_1 .. :try_end_9e} :catchall_a0

    .line 675
    monitor-exit p0

    return-void

    .line 645
    .end local v0    # "defaultLogFrom":Lcom/android/internal/protolog/common/LogLevel;
    .end local v1    # "overriddenGroupTags":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/String;>;"
    .end local p1    # "config":Lcom/android/internal/protolog/ProtoLogDataSource$ProtoLogConfig;
    :catchall_a0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method private varargs blacklist setTextLogging(ZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I
    .registers 9
    .param p1, "value"    # Z
    .param p2, "logger"    # Lcom/android/internal/protolog/common/ILogger;
    .param p3, "groups"    # [Ljava/lang/String;

    .line 564
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    array-length v1, p3

    if-ge v0, v1, :cond_2e

    .line 565
    aget-object v1, p3, v0

    .line 566
    .local v1, "group":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mLogGroups:Ljava/util/TreeMap;

    invoke-virtual {v2, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/protolog/common/IProtoLogGroup;

    .line 567
    .local v2, "g":Lcom/android/internal/protolog/common/IProtoLogGroup;
    if-eqz v2, :cond_16

    .line 568
    invoke-interface {v2, p1}, Lcom/android/internal/protolog/common/IProtoLogGroup;->setLogToLogcat(Z)V

    .line 564
    .end local v1    # "group":Ljava/lang/String;
    .end local v2    # "g":Lcom/android/internal/protolog/common/IProtoLogGroup;
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 570
    .restart local v1    # "group":Ljava/lang/String;
    .restart local v2    # "g":Lcom/android/internal/protolog/common/IProtoLogGroup;
    :cond_16
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "No IProtoLogGroup named "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p2, v3}, Lcom/android/internal/protolog/common/ILogger;->log(Ljava/lang/String;)V

    .line 571
    const/4 v3, -0x1

    return v3

    .line 575
    .end local v0    # "i":I
    .end local v1    # "group":Ljava/lang/String;
    .end local v2    # "g":Lcom/android/internal/protolog/common/IProtoLogGroup;
    :cond_2e
    iget-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mCacheUpdater:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 576
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist unknownCommand(Ljava/io/PrintWriter;)I
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 615
    const-string v0, "Unknown command"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 616
    const-string v0, "Window manager logging options:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 617
    const-string v0, "  enable-text [group...]: Enable logcat logging for given groups"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 618
    const-string v0, "  disable-text [group...]: Disable logcat logging for given groups"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 619
    const/4 v0, -0x1

    return v0
.end method

.method private static blacklist writeViewerConfigGroup(Landroid/util/proto/ProtoInputStream;Landroid/util/proto/ProtoOutputStream;)V
    .registers 9
    .param p0, "pis"    # Landroid/util/proto/ProtoInputStream;
    .param p1, "os"    # Landroid/util/proto/ProtoOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 202
    const-wide v0, 0x20b00000002L

    invoke-virtual {p0, v0, v1}, Landroid/util/proto/ProtoInputStream;->start(J)J

    move-result-wide v2

    .line 203
    .local v2, "inGroupToken":J
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 205
    .local v0, "outGroupToken":J
    :goto_d
    invoke-virtual {p0}, Landroid/util/proto/ProtoInputStream;->nextField()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_5f

    .line 206
    invoke-virtual {p0}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v4

    packed-switch v4, :pswitch_data_66

    .line 220
    new-instance v4, Ljava/lang/RuntimeException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unexpected field id "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 221
    invoke-virtual {p0}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 216
    :pswitch_38
    const-wide v4, 0x10900000003L

    invoke-virtual {p0, v4, v5}, Landroid/util/proto/ProtoInputStream;->readString(J)Ljava/lang/String;

    move-result-object v6

    .line 217
    .local v6, "tag":Ljava/lang/String;
    invoke-virtual {p1, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 218
    goto :goto_d

    .line 212
    .end local v6    # "tag":Ljava/lang/String;
    :pswitch_45
    const-wide v4, 0x10900000002L

    invoke-virtual {p0, v4, v5}, Landroid/util/proto/ProtoInputStream;->readString(J)Ljava/lang/String;

    move-result-object v6

    .line 213
    .local v6, "name":Ljava/lang/String;
    invoke-virtual {p1, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 214
    goto :goto_d

    .line 208
    .end local v6    # "name":Ljava/lang/String;
    :pswitch_52
    const-wide v4, 0x10d00000001L

    invoke-virtual {p0, v4, v5}, Landroid/util/proto/ProtoInputStream;->readInt(J)I

    move-result v6

    .line 209
    .local v6, "id":I
    invoke-virtual {p1, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 210
    goto :goto_d

    .line 225
    .end local v6    # "id":I
    :cond_5f
    invoke-virtual {p0, v2, v3}, Landroid/util/proto/ProtoInputStream;->end(J)V

    .line 226
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 227
    return-void

    :pswitch_data_66
    .packed-switch 0x1
        :pswitch_52
        :pswitch_45
        :pswitch_38
    .end packed-switch
.end method

.method private static blacklist writeViewerConfigMessage(Landroid/util/proto/ProtoInputStream;Landroid/util/proto/ProtoOutputStream;)V
    .registers 10
    .param p0, "pis"    # Landroid/util/proto/ProtoInputStream;
    .param p1, "os"    # Landroid/util/proto/ProtoOutputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 231
    const-wide v0, 0x20b00000001L

    invoke-virtual {p0, v0, v1}, Landroid/util/proto/ProtoInputStream;->start(J)J

    move-result-wide v2

    .line 232
    .local v2, "inMessageToken":J
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v0

    .line 234
    .local v0, "outMessagesToken":J
    :goto_d
    invoke-virtual {p0}, Landroid/util/proto/ProtoInputStream;->nextField()I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_6d

    .line 235
    invoke-virtual {p0}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v4

    packed-switch v4, :pswitch_data_74

    .line 250
    new-instance v4, Ljava/lang/RuntimeException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Unexpected field id "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 251
    invoke-virtual {p0}, Landroid/util/proto/ProtoInputStream;->getFieldNumber()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v4

    .line 247
    :pswitch_38
    const-wide v4, 0x10d00000004L

    invoke-virtual {p0, v4, v5}, Landroid/util/proto/ProtoInputStream;->readInt(J)I

    move-result v6

    invoke-virtual {p1, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 248
    goto :goto_d

    .line 244
    :pswitch_45
    const-wide v4, 0x10e00000003L

    invoke-virtual {p0, v4, v5}, Landroid/util/proto/ProtoInputStream;->readInt(J)I

    move-result v6

    invoke-virtual {p1, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 245
    goto :goto_d

    .line 241
    :pswitch_52
    const-wide v4, 0x10900000002L

    invoke-virtual {p0, v4, v5}, Landroid/util/proto/ProtoInputStream;->readString(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v4, v5, v6}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 242
    goto :goto_d

    .line 237
    :pswitch_5f
    nop

    .line 238
    const-wide v4, 0x10600000001L

    invoke-virtual {p0, v4, v5}, Landroid/util/proto/ProtoInputStream;->readLong(J)J

    move-result-wide v6

    .line 237
    invoke-virtual {p1, v4, v5, v6, v7}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 239
    goto :goto_d

    .line 255
    :cond_6d
    invoke-virtual {p0, v2, v3}, Landroid/util/proto/ProtoInputStream;->end(J)V

    .line 256
    invoke-virtual {p1, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 257
    return-void

    :pswitch_data_74
    .packed-switch 0x1
        :pswitch_5f
        :pswitch_52
        :pswitch_45
        :pswitch_38
    .end packed-switch
.end method


# virtual methods
.method public blacklist isEnabled(Lcom/android/internal/protolog/common/IProtoLogGroup;Lcom/android/internal/protolog/common/LogLevel;)Z
    .registers 5
    .param p1, "group"    # Lcom/android/internal/protolog/common/IProtoLogGroup;
    .param p2, "level"    # Lcom/android/internal/protolog/common/LogLevel;

    .line 526
    invoke-interface {p1}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isLogToLogcat()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-direct {p0, p1}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->getLogFromLevel(Lcom/android/internal/protolog/common/IProtoLogGroup;)Lcom/android/internal/protolog/common/LogLevel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/protolog/common/LogLevel;->ordinal()I

    move-result v0

    invoke-virtual {p2}, Lcom/android/internal/protolog/common/LogLevel;->ordinal()I

    move-result v1

    if-gt v0, v1, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    return v0
.end method

.method public blacklist isProtoEnabled()Z
    .registers 2

    .line 499
    iget-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mTracingInstances:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public blacklist log(Lcom/android/internal/protolog/common/LogLevel;Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V
    .registers 24
    .param p1, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p2, "group"    # Lcom/android/internal/protolog/common/IProtoLogGroup;
    .param p3, "messageHash"    # J
    .param p5, "paramsMask"    # I
    .param p6, "messageString"    # Ljava/lang/String;
    .param p7, "args"    # [Ljava/lang/Object;

    .line 154
    const-string v0, "log"

    const-wide/16 v1, 0x20

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 156
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v13

    .line 158
    .local v13, "tsNanos":J
    move-object/from16 v15, p0

    :try_start_d
    iget-object v0, v15, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mBackgroundLoggingService:Ljava/util/concurrent/ExecutorService;

    new-instance v11, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda9;

    move-object v3, v11

    move-object/from16 v4, p0

    move-object/from16 v5, p1

    move-object/from16 v6, p2

    move-wide/from16 v7, p3

    move/from16 v9, p5

    move-object/from16 v10, p7

    move-object v1, v11

    move-wide v11, v13

    invoke-direct/range {v3 .. v12}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/protolog/PerfettoProtoLogImpl;Lcom/android/internal/protolog/common/LogLevel;Lcom/android/internal/protolog/common/IProtoLogGroup;JI[Ljava/lang/Object;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 160
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/protolog/common/IProtoLogGroup;->isLogToLogcat()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 161
    invoke-interface/range {p2 .. p2}, Lcom/android/internal/protolog/common/IProtoLogGroup;->getTag()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v3, p0

    move-object/from16 v5, p1

    move-wide/from16 v6, p3

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v3 .. v9}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->logToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;JLjava/lang/String;[Ljava/lang/Object;)V
    :try_end_3d
    .catchall {:try_start_d .. :try_end_3d} :catchall_44

    .line 164
    :cond_3d
    const-wide/16 v1, 0x20

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 165
    nop

    .line 166
    return-void

    .line 164
    :catchall_44
    move-exception v0

    const-wide/16 v1, 0x20

    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 165
    throw v0
.end method

.method public blacklist onShellCommand(Landroid/os/ShellCommand;)I
    .registers 12
    .param p1, "shell"    # Landroid/os/ShellCommand;

    .line 583
    invoke-virtual {p1}, Landroid/os/ShellCommand;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    .line 584
    .local v0, "pw":Ljava/io/PrintWriter;
    invoke-virtual {p1}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v1

    .line 585
    .local v1, "cmd":Ljava/lang/String;
    if-nez v1, :cond_f

    .line 586
    invoke-direct {p0, v0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->unknownCommand(Ljava/io/PrintWriter;)I

    move-result v2

    return v2

    .line 588
    :cond_f
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 590
    .local v2, "args":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Ljava/lang/String;>;"
    :goto_14
    invoke-virtual {p1}, Landroid/os/ShellCommand;->getNextArg()Ljava/lang/String;

    move-result-object v3

    move-object v4, v3

    .local v4, "arg":Ljava/lang/String;
    if-eqz v3, :cond_1f

    .line 591
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    .line 593
    :cond_1f
    new-instance v3, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl$$ExternalSyntheticLambda5;-><init>(Ljava/io/PrintWriter;)V

    .line 594
    .local v3, "logger":Lcom/android/internal/protolog/common/ILogger;
    const/4 v5, 0x0

    new-array v6, v5, [Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    .line 595
    .local v6, "groups":[Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v7

    const/4 v8, 0x1

    const/4 v9, -0x1

    sparse-switch v7, :sswitch_data_7e

    :cond_36
    goto :goto_5f

    :sswitch_37
    const-string v7, "start"

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36

    move v7, v5

    goto :goto_60

    :sswitch_41
    const-string v7, "stop"

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36

    move v7, v8

    goto :goto_60

    :sswitch_4b
    const-string v7, "disable-text"

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36

    const/4 v7, 0x3

    goto :goto_60

    :sswitch_55
    const-string v7, "enable-text"

    invoke-virtual {v1, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_36

    const/4 v7, 0x2

    goto :goto_60

    :goto_5f
    move v7, v9

    :goto_60
    packed-switch v7, :pswitch_data_90

    .line 609
    invoke-direct {p0, v0}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->unknownCommand(Ljava/io/PrintWriter;)I

    move-result v5

    return v5

    .line 606
    :pswitch_68
    invoke-direct {p0, v5, v3, v6}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->setTextLogging(ZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v5

    return v5

    .line 602
    :pswitch_6d
    iget-object v5, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mViewerConfigReader:Lcom/android/internal/protolog/ProtoLogViewerConfigReader;

    invoke-virtual {v5, v3}, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->loadViewerConfig(Lcom/android/internal/protolog/common/ILogger;)V

    .line 603
    invoke-direct {p0, v8, v3, v6}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->setTextLogging(ZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v5

    return v5

    .line 597
    :pswitch_77
    const-string v5, "Command not supported. Please start and stop ProtoLog tracing with Perfetto."

    invoke-virtual {v0, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 599
    return v9

    nop

    :sswitch_data_7e
    .sparse-switch
        -0x57eac4c9 -> :sswitch_55
        -0x3d842b0e -> :sswitch_4b
        0x360802 -> :sswitch_41
        0x68ac462 -> :sswitch_37
    .end sparse-switch

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_77
        :pswitch_77
        :pswitch_6d
        :pswitch_68
    .end packed-switch
.end method

.method public blacklist passToLogcat(Ljava/lang/String;Lcom/android/internal/protolog/common/LogLevel;Ljava/lang/String;)V
    .registers 6
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "level"    # Lcom/android/internal/protolog/common/LogLevel;
    .param p3, "message"    # Ljava/lang/String;

    .line 301
    sget-object v0, Lcom/android/internal/protolog/PerfettoProtoLogImpl$1;->$SwitchMap$com$android$internal$protolog$common$LogLevel:[I

    invoke-virtual {p2}, Lcom/android/internal/protolog/common/LogLevel;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_26

    goto :goto_24

    .line 318
    :pswitch_c
    invoke-static {p1, p3}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_24

    .line 315
    :pswitch_10
    invoke-static {p1, p3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    goto :goto_24

    .line 312
    :pswitch_14
    invoke-static {p1, p3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    goto :goto_24

    .line 309
    :pswitch_18
    invoke-static {p1, p3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 310
    goto :goto_24

    .line 306
    :pswitch_1c
    invoke-static {p1, p3}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 307
    goto :goto_24

    .line 303
    :pswitch_20
    invoke-static {p1, p3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    nop

    .line 321
    :goto_24
    return-void

    nop

    :pswitch_data_26
    .packed-switch 0x1
        :pswitch_20
        :pswitch_1c
        :pswitch_18
        :pswitch_14
        :pswitch_10
        :pswitch_c
    .end packed-switch
.end method

.method public blacklist startLoggingStackTrace([Ljava/lang/String;Lcom/android/internal/protolog/common/ILogger;)I
    .registers 4
    .param p1, "groups"    # [Ljava/lang/String;
    .param p2, "logger"    # Lcom/android/internal/protolog/common/ILogger;

    .line 552
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist startLoggingToLogcat([Ljava/lang/String;Lcom/android/internal/protolog/common/ILogger;)I
    .registers 4
    .param p1, "groups"    # [Ljava/lang/String;
    .param p2, "logger"    # Lcom/android/internal/protolog/common/ILogger;

    .line 509
    iget-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mViewerConfigReader:Lcom/android/internal/protolog/ProtoLogViewerConfigReader;

    invoke-virtual {v0, p2}, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->loadViewerConfig(Lcom/android/internal/protolog/common/ILogger;)V

    .line 510
    const/4 v0, 0x1

    invoke-direct {p0, v0, p2, p1}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->setTextLogging(ZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method

.method public blacklist stopLoggingStackTrace()I
    .registers 2

    .line 560
    const/4 v0, -0x1

    return v0
.end method

.method public blacklist stopLoggingToLogcat([Ljava/lang/String;Lcom/android/internal/protolog/common/ILogger;)I
    .registers 4
    .param p1, "groups"    # [Ljava/lang/String;
    .param p2, "logger"    # Lcom/android/internal/protolog/common/ILogger;

    .line 520
    iget-object v0, p0, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->mViewerConfigReader:Lcom/android/internal/protolog/ProtoLogViewerConfigReader;

    invoke-virtual {v0}, Lcom/android/internal/protolog/ProtoLogViewerConfigReader;->unloadViewerConfig()V

    .line 521
    const/4 v0, 0x0

    invoke-direct {p0, v0, p2, p1}, Lcom/android/internal/protolog/PerfettoProtoLogImpl;->setTextLogging(ZLcom/android/internal/protolog/common/ILogger;[Ljava/lang/String;)I

    move-result v0

    return v0
.end method
