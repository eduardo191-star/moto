.class public Landroid/os/profiling/ProfilingService;
.super Landroid/os/IProfilingService$Stub;
.source "ProfilingService.java"


# static fields
.field public static final QUEUED_RESULT_MAX_RETAINED_DURATION_MS:I = 0x240c8400

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mCalendar:Landroid/icu/util/Calendar;

.field private final mClearTemporaryDirectoryBootDelayMs:I

.field private mClearTemporaryDirectoryFrequencyMs:I

.field private final mContext:Landroid/content/Context;

.field private mDateFormat:Landroid/icu/text/SimpleDateFormat;

.field private mHandler:Landroid/os/Handler;

.field private final mHandlerThread:Landroid/os/HandlerThread;

.field private mKeepUnredactedTrace:Z

.field private mLastClearTemporaryDirectoryTimeMs:J

.field private final mLock:Ljava/lang/Object;

.field private mMaxResultRedeliveryCount:I

.field private mPerfettoDestroyTimeoutMs:I

.field private mProfilingRecheckDelayMs:I

.field public mQueuedTracingResults:Landroid/util/SparseArray;

.field public mRateLimiter:Landroid/os/profiling/RateLimiter;

.field private mRedactionCheckFrequencyMs:I

.field private mRedactionMaxRuntimeAllottedMs:I

.field public mResultCallbacks:Landroid/util/SparseArray;

.field public mTracingSessions:Landroid/util/ArrayMap;


# direct methods
.method static bridge synthetic -$$Nest$fgetmClearTemporaryDirectoryFrequencyMs(Landroid/os/profiling/ProfilingService;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/os/profiling/ProfilingService;->mClearTemporaryDirectoryFrequencyMs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Landroid/os/profiling/ProfilingService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/os/profiling/ProfilingService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmMaxResultRedeliveryCount(Landroid/os/profiling/ProfilingService;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/os/profiling/ProfilingService;->mMaxResultRedeliveryCount:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPerfettoDestroyTimeoutMs(Landroid/os/profiling/ProfilingService;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/os/profiling/ProfilingService;->mPerfettoDestroyTimeoutMs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmProfilingRecheckDelayMs(Landroid/os/profiling/ProfilingService;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/os/profiling/ProfilingService;->mProfilingRecheckDelayMs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRedactionCheckFrequencyMs(Landroid/os/profiling/ProfilingService;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/os/profiling/ProfilingService;->mRedactionCheckFrequencyMs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRedactionMaxRuntimeAllottedMs(Landroid/os/profiling/ProfilingService;)I
    .registers 1

    .line 0
    iget p0, p0, Landroid/os/profiling/ProfilingService;->mRedactionMaxRuntimeAllottedMs:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmClearTemporaryDirectoryFrequencyMs(Landroid/os/profiling/ProfilingService;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/os/profiling/ProfilingService;->mClearTemporaryDirectoryFrequencyMs:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmKeepUnredactedTrace(Landroid/os/profiling/ProfilingService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Landroid/os/profiling/ProfilingService;->mKeepUnredactedTrace:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmMaxResultRedeliveryCount(Landroid/os/profiling/ProfilingService;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/os/profiling/ProfilingService;->mMaxResultRedeliveryCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmPerfettoDestroyTimeoutMs(Landroid/os/profiling/ProfilingService;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/os/profiling/ProfilingService;->mPerfettoDestroyTimeoutMs:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmProfilingRecheckDelayMs(Landroid/os/profiling/ProfilingService;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/os/profiling/ProfilingService;->mProfilingRecheckDelayMs:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRedactionCheckFrequencyMs(Landroid/os/profiling/ProfilingService;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/os/profiling/ProfilingService;->mRedactionCheckFrequencyMs:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRedactionMaxRuntimeAllottedMs(Landroid/os/profiling/ProfilingService;I)V
    .registers 2

    .line 0
    iput p1, p0, Landroid/os/profiling/ProfilingService;->mRedactionMaxRuntimeAllottedMs:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckProfilingCompleteRescheduleIfNeeded(Landroid/os/profiling/ProfilingService;Landroid/os/profiling/TracingSession;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->checkProfilingCompleteRescheduleIfNeeded(Landroid/os/profiling/TracingSession;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcheckRedactionStatus(Landroid/os/profiling/ProfilingService;Landroid/os/profiling/TracingSession;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->checkRedactionStatus(Landroid/os/profiling/TracingSession;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetHandler(Landroid/os/profiling/ProfilingService;)Landroid/os/Handler;
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getHandler()Landroid/os/Handler;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgetRateLimiter(Landroid/os/profiling/ProfilingService;)Landroid/os/profiling/RateLimiter;
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getRateLimiter()Landroid/os/profiling/RateLimiter;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mmaybeCleanupTemporaryDirectory(Landroid/os/profiling/ProfilingService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->maybeCleanupTemporaryDirectory()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopAllProfilingForUid(Landroid/os/profiling/ProfilingService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->stopAllProfilingForUid(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 61
    const-class v0, Landroid/os/profiling/ProfilingService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/os/profiling/ProfilingService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 8

    .line 140
    invoke-direct {p0}, Landroid/os/IProfilingService$Stub;-><init>()V

    .line 98
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/os/profiling/ProfilingService;->mLock:Ljava/lang/Object;

    .line 99
    new-instance v1, Landroid/os/HandlerThread;

    const-string v2, "ProfilingService"

    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Landroid/os/profiling/ProfilingService;->mHandlerThread:Landroid/os/HandlerThread;

    const/4 v2, 0x0

    .line 101
    iput-object v2, p0, Landroid/os/profiling/ProfilingService;->mRateLimiter:Landroid/os/profiling/RateLimiter;

    const-wide/16 v3, 0x0

    .line 108
    iput-wide v3, p0, Landroid/os/profiling/ProfilingService;->mLastClearTemporaryDirectoryTimeMs:J

    .line 118
    iput-object v2, p0, Landroid/os/profiling/ProfilingService;->mCalendar:Landroid/icu/util/Calendar;

    .line 119
    iput-object v2, p0, Landroid/os/profiling/ProfilingService;->mDateFormat:Landroid/icu/text/SimpleDateFormat;

    .line 122
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    .line 127
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    iput-object v2, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    .line 132
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    const/4 v2, 0x0

    .line 136
    iput-boolean v2, p0, Landroid/os/profiling/ProfilingService;->mKeepUnredactedTrace:Z

    .line 141
    iput-object p1, p0, Landroid/os/profiling/ProfilingService;->mContext:Landroid/content/Context;

    .line 143
    const-string v3, "perfetto_destroy_timeout_ms"

    const/16 v4, 0x2710

    invoke-static {v3, v4}, Landroid/os/profiling/DeviceConfigHelper;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Landroid/os/profiling/ProfilingService;->mPerfettoDestroyTimeoutMs:I

    .line 147
    const-string v3, "max_result_redelivery_count"

    const/4 v4, 0x3

    invoke-static {v3, v4}, Landroid/os/profiling/DeviceConfigHelper;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Landroid/os/profiling/ProfilingService;->mMaxResultRedeliveryCount:I

    .line 151
    const-string v3, "profiling_recheck_delay_ms"

    const/16 v4, 0x1388

    invoke-static {v3, v4}, Landroid/os/profiling/DeviceConfigHelper;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Landroid/os/profiling/ProfilingService;->mProfilingRecheckDelayMs:I

    .line 155
    const-string v3, "clear_temporary_directory_frequency_ms"

    const v4, 0x5265c00

    invoke-static {v3, v4}, Landroid/os/profiling/DeviceConfigHelper;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Landroid/os/profiling/ProfilingService;->mClearTemporaryDirectoryFrequencyMs:I

    .line 159
    const-string v3, "clear_temporary_directory_boot_delay_ms"

    const v4, 0x493e0

    invoke-static {v3, v4}, Landroid/os/profiling/DeviceConfigHelper;->getInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Landroid/os/profiling/ProfilingService;->mClearTemporaryDirectoryBootDelayMs:I

    .line 163
    const-string v4, "redaction_check_frequency_ms"

    const/16 v5, 0x7d0

    invoke-static {v4, v5}, Landroid/os/profiling/DeviceConfigHelper;->getInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Landroid/os/profiling/ProfilingService;->mRedactionCheckFrequencyMs:I

    .line 167
    const-string v4, "redaction_max_runtime_allotted_ms"

    const/16 v5, 0x4e20

    invoke-static {v4, v5}, Landroid/os/profiling/DeviceConfigHelper;->getInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Landroid/os/profiling/ProfilingService;->mRedactionMaxRuntimeAllottedMs:I

    .line 172
    invoke-virtual {v1}, Landroid/os/HandlerThread;->start()V

    .line 176
    monitor-enter v0

    .line 177
    :try_start_83
    const-string v1, "delete_unredacted_trace.disabled"

    invoke-static {v1, v2}, Landroid/os/profiling/DeviceConfigHelper;->getTestBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Landroid/os/profiling/ProfilingService;->mKeepUnredactedTrace:Z

    .line 179
    monitor-exit v0
    :try_end_8c
    .catchall {:try_start_83 .. :try_end_8c} :catchall_b6

    .line 181
    const-string v0, "profiling_testing"

    .line 182
    invoke-virtual {p1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    new-instance v2, Landroid/os/profiling/ProfilingService$1;

    invoke-direct {v2, p0}, Landroid/os/profiling/ProfilingService$1;-><init>(Landroid/os/profiling/ProfilingService;)V

    .line 181
    invoke-static {v0, v1, v2}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 194
    const-string v0, "profiling"

    .line 195
    invoke-virtual {p1}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p1

    new-instance v1, Landroid/os/profiling/ProfilingService$2;

    invoke-direct {v1, p0}, Landroid/os/profiling/ProfilingService$2;-><init>(Landroid/os/profiling/ProfilingService;)V

    .line 194
    invoke-static {v0, p1, v1}, Landroid/provider/DeviceConfig;->addOnPropertiesChangedListener(Ljava/lang/String;Ljava/util/concurrent/Executor;Landroid/provider/DeviceConfig$OnPropertiesChangedListener;)V

    .line 236
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getHandler()Landroid/os/Handler;

    move-result-object p1

    new-instance v0, Landroid/os/profiling/ProfilingService$3;

    invoke-direct {v0, p0}, Landroid/os/profiling/ProfilingService$3;-><init>(Landroid/os/profiling/ProfilingService;)V

    int-to-long v1, v3

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_b6
    move-exception p0

    .line 179
    :try_start_b7
    monitor-exit v0
    :try_end_b8
    .catchall {:try_start_b7 .. :try_end_b8} :catchall_b6

    throw p0
.end method

.method private checkProfilingCompleteRescheduleIfNeeded(Landroid/os/profiling/TracingSession;)V
    .registers 8

    .line 799
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getMaxProfilingTimeAllowedMs()I

    move-result v0

    int-to-long v0, v0

    .line 800
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProfilingStartTimeMs()J

    move-result-wide v4

    sub-long/2addr v2, v4

    sub-long/2addr v0, v2

    .line 802
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getActiveTrace()Ljava/lang/Process;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Process;->isAlive()Z

    move-result v2

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_32

    cmp-long v2, v0, v3

    if-ltz v2, :cond_32

    .line 805
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProcessResultRunnable()Ljava/lang/Runnable;

    move-result-object p1

    iget p0, p0, Landroid/os/profiling/ProfilingService;->mProfilingRecheckDelayMs:I

    int-to-long v3, p0

    .line 806
    invoke-static {v3, v4, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    .line 805
    invoke-virtual {v2, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_4f

    .line 807
    :cond_32
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getActiveTrace()Ljava/lang/Process;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Process;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_48

    cmp-long v0, v0, v3

    if-gez v0, :cond_48

    .line 811
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getKey()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->stopProfiling(Ljava/lang/String;)V

    goto :goto_4f

    :cond_48
    const/4 v0, 0x0

    .line 814
    invoke-virtual {p1, v0}, Landroid/os/profiling/TracingSession;->setProcessResultRunnable(Ljava/lang/Runnable;)V

    .line 815
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->processResult(Landroid/os/profiling/TracingSession;)V

    :goto_4f
    return-void
.end method

.method private checkRedactionStatus(Landroid/os/profiling/TracingSession;)V
    .registers 10

    .line 1108
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getActiveRedaction()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->isAlive()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_12

    .line 1109
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->handleRedactionComplete(Landroid/os/profiling/TracingSession;)V

    .line 1110
    invoke-virtual {p1, v1}, Landroid/os/profiling/TracingSession;->setProcessResultRunnable(Ljava/lang/Runnable;)V

    return-void

    .line 1115
    :cond_12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getRedactionStartTimeMs()J

    move-result-wide v4

    sub-long/2addr v2, v4

    iget v0, p0, Landroid/os/profiling/ProfilingService;->mRedactionMaxRuntimeAllottedMs:I

    int-to-long v4, v0

    cmp-long v0, v2, v4

    if-lez v0, :cond_31

    .line 1119
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getActiveRedaction()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 1120
    invoke-virtual {p1, v1}, Landroid/os/profiling/TracingSession;->setProcessResultRunnable(Ljava/lang/Runnable;)V

    const/4 v0, 0x5

    .line 1121
    invoke-direct {p0, p1, v0, v1}, Landroid/os/profiling/ProfilingService;->processResultCallback(Landroid/os/profiling/TracingSession;ILjava/lang/String;)V

    return-void

    .line 1126
    :cond_31
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProcessResultRunnable()Ljava/lang/Runnable;

    move-result-object v1

    iget v2, p0, Landroid/os/profiling/ProfilingService;->mRedactionCheckFrequencyMs:I

    int-to-long v2, v2

    iget p0, p0, Landroid/os/profiling/ProfilingService;->mRedactionMaxRuntimeAllottedMs:I

    int-to-long v4, p0

    .line 1128
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getRedactionStartTimeMs()J

    move-result-wide p0

    sub-long/2addr v6, p0

    sub-long/2addr v4, v6

    .line 1127
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    .line 1126
    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private cleanupTracingSession(Landroid/os/profiling/TracingSession;)V
    .registers 4

    .line 1256
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 1257
    invoke-direct {p0, p1, v0}, Landroid/os/profiling/ProfilingService;->cleanupTracingSession(Landroid/os/profiling/TracingSession;Ljava/util/List;)V

    return-void
.end method

.method private cleanupTracingSession(Landroid/os/profiling/TracingSession;Ljava/util/List;)V
    .registers 7

    .line 1269
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProfilingType()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    const-string v3, "/data/misc/perfetto-traces/profiling/"

    if-ne v0, v1, :cond_2a

    .line 1272
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->maybeDeleteUnredactedTrace(Landroid/os/profiling/TracingSession;)V

    .line 1274
    :try_start_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getRedactedFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/nio/file/Path;->of(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    goto :goto_46

    .line 1281
    :cond_2a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/nio/file/Path;->of(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_46} :catch_46

    .line 1288
    :catch_46
    :goto_46
    sget-object v0, Landroid/os/profiling/TracingSession$TracingState;->DISCARDED:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {p1, v0}, Landroid/os/profiling/TracingSession;->setState(Landroid/os/profiling/TracingSession$TracingState;)V

    .line 1289
    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1291
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_5d

    .line 1292
    iget-object p0, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getUid()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    :cond_5d
    return-void
.end method

.method private deleteBadCopiedFile(Landroid/os/profiling/TracingSession;)V
    .registers 7

    .line 989
    iget-object p0, p0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getUid()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    const/4 v0, 0x0

    .line 990
    :goto_d
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_52

    .line 993
    :try_start_13
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProfilingType()I

    move-result v1

    const/4 v2, 0x4

    if-ne v1, v2, :cond_1f

    .line 994
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getRedactedFileName()Ljava/lang/String;

    move-result-object v1

    goto :goto_23

    :cond_1f
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object v1

    .line 995
    :goto_23
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/IProfilingResultCallback;

    .line 996
    invoke-interface {v2}, Landroid/os/IProfilingResultCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-interface {v3}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v3

    if-eqz v3, :cond_4f

    .line 997
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 998
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getAppFilePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/profiling/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 997
    invoke-interface {v2, v1}, Landroid/os/IProfilingResultCallback;->deleteFile(Ljava/lang/String;)V
    :try_end_4e
    .catch Landroid/os/RemoteException; {:try_start_13 .. :try_end_4e} :catch_4f

    return-void

    :catch_4f
    :cond_4f
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_52
    return-void
.end method

.method private finishReceiveFileDescriptor(Landroid/os/profiling/TracingSession;Landroid/os/ParcelFileDescriptor;Ljava/io/FileInputStream;Ljava/io/FileOutputStream;Z)V
    .registers 6

    if-eqz p3, :cond_5

    .line 661
    :try_start_2
    invoke-virtual {p3}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    if-eqz p2, :cond_a

    .line 668
    :try_start_7
    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_a} :catch_a

    :catch_a
    :cond_a
    if-eqz p4, :cond_f

    .line 675
    :try_start_c
    invoke-virtual {p4}, Ljava/io/FileOutputStream;->close()V
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_f} :catch_f

    :catch_f
    :cond_f
    if-eqz p1, :cond_14

    .line 682
    invoke-virtual {p0, p1, p5}, Landroid/os/profiling/ProfilingService;->finishProcessingResult(Landroid/os/profiling/TracingSession;Z)V

    :cond_14
    return-void
.end method

.method private static getFileSuffixForRequest(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1d

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1a

    const/4 v0, 0x3

    if-eq p0, v0, :cond_17

    const/4 v0, 0x4

    if-ne p0, v0, :cond_f

    .line 1353
    const-string p0, ".perfetto-trace-unredacted"

    return-object p0

    .line 1355
    :cond_f
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "Invalid profiling type"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 1351
    :cond_17
    const-string p0, ".perfetto-stack-sample"

    return-object p0

    .line 1349
    :cond_1a
    const-string p0, ".perfetto-heap-profile"

    return-object p0

    .line 1347
    :cond_1d
    const-string p0, ".perfetto-java-heap-dump"

    return-object p0
.end method

.method private getFormattedDate()Ljava/lang/String;
    .registers 4

    .line 1334
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mCalendar:Landroid/icu/util/Calendar;

    if-nez v0, :cond_10

    .line 1335
    const-string v0, "GMT"

    invoke-static {v0}, Landroid/icu/util/TimeZone;->getTimeZone(Ljava/lang/String;)Landroid/icu/util/TimeZone;

    move-result-object v0

    invoke-static {v0}, Landroid/icu/util/Calendar;->getInstance(Landroid/icu/util/TimeZone;)Landroid/icu/util/Calendar;

    move-result-object v0

    iput-object v0, p0, Landroid/os/profiling/ProfilingService;->mCalendar:Landroid/icu/util/Calendar;

    .line 1337
    :cond_10
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mDateFormat:Landroid/icu/text/SimpleDateFormat;

    if-nez v0, :cond_1f

    .line 1338
    new-instance v0, Landroid/icu/text/SimpleDateFormat;

    const-string v1, "yyyy-MM-dd-HH-mm-ss"

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Landroid/icu/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iput-object v0, p0, Landroid/os/profiling/ProfilingService;->mDateFormat:Landroid/icu/text/SimpleDateFormat;

    .line 1340
    :cond_1f
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mCalendar:Landroid/icu/util/Calendar;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/icu/util/Calendar;->setTimeInMillis(J)V

    .line 1341
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mDateFormat:Landroid/icu/text/SimpleDateFormat;

    iget-object p0, p0, Landroid/os/profiling/ProfilingService;->mCalendar:Landroid/icu/util/Calendar;

    invoke-virtual {p0}, Landroid/icu/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/icu/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private getHandler()Landroid/os/Handler;
    .registers 3

    .line 1315
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_11

    .line 1316
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/os/profiling/ProfilingService;->mHandler:Landroid/os/Handler;

    .line 1318
    :cond_11
    iget-object p0, p0, Landroid/os/profiling/ProfilingService;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private getRateLimiter()Landroid/os/profiling/RateLimiter;
    .registers 3

    .line 1322
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mRateLimiter:Landroid/os/profiling/RateLimiter;

    if-nez v0, :cond_10

    .line 1323
    new-instance v0, Landroid/os/profiling/RateLimiter;

    new-instance v1, Landroid/os/profiling/ProfilingService$7;

    invoke-direct {v1, p0}, Landroid/os/profiling/ProfilingService$7;-><init>(Landroid/os/profiling/ProfilingService;)V

    invoke-direct {v0, v1}, Landroid/os/profiling/RateLimiter;-><init>(Landroid/os/profiling/RateLimiter$HandlerCallback;)V

    iput-object v0, p0, Landroid/os/profiling/ProfilingService;->mRateLimiter:Landroid/os/profiling/RateLimiter;

    .line 1330
    :cond_10
    iget-object p0, p0, Landroid/os/profiling/ProfilingService;->mRateLimiter:Landroid/os/profiling/RateLimiter;

    return-object p0
.end method

.method private getTrackedFilenames()Ljava/util/List;
    .registers 8

    .line 318
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 321
    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_34

    move v1, v2

    .line 322
    :goto_f
    iget-object v3, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v3}, Landroid/util/ArrayMap;->size()I

    move-result v3

    if-ge v1, v3, :cond_34

    .line 323
    iget-object v3, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/profiling/TracingSession;

    .line 324
    invoke-virtual {v3}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_28

    .line 326
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 328
    :cond_28
    invoke-virtual {v3}, Landroid/os/profiling/TracingSession;->getRedactedFileName()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_31

    .line 330
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_31
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    .line 336
    :cond_34
    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-eqz v1, :cond_78

    move v1, v2

    .line 337
    :goto_3d
    iget-object v3, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v1, v3, :cond_78

    .line 338
    iget-object v3, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    .line 339
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_75

    move v4, v2

    .line 340
    :goto_54
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_75

    .line 341
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/profiling/TracingSession;

    .line 342
    invoke-virtual {v5}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_69

    .line 344
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 346
    :cond_69
    invoke-virtual {v5}, Landroid/os/profiling/TracingSession;->getRedactedFileName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_72

    .line 348
    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_72
    add-int/lit8 v4, v4, 0x1

    goto :goto_54

    :cond_75
    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    :cond_78
    return-object v0
.end method

.method private handleRedactionComplete(Landroid/os/profiling/TracingSession;)V
    .registers 6

    .line 1133
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getActiveRedaction()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->exitValue()I

    move-result v0

    if-eqz v0, :cond_13

    .line 1140
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->cleanupTracingSession(Landroid/os/profiling/TracingSession;)V

    const/4 v0, 0x5

    const/4 v1, 0x0

    .line 1141
    invoke-direct {p0, p1, v0, v1}, Landroid/os/profiling/ProfilingService;->processResultCallback(Landroid/os/profiling/TracingSession;ILjava/lang/String;)V

    return-void

    .line 1147
    :cond_13
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1148
    :try_start_16
    iget-boolean v1, p0, Landroid/os/profiling/ProfilingService;->mKeepUnredactedTrace:Z

    if-eqz v1, :cond_37

    .line 1149
    sget-object v1, Landroid/os/profiling/ProfilingService;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unredacted trace file retained at: /data/misc/perfetto-traces/profiling/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1150
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1149
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3a

    :catchall_35
    move-exception p0

    goto :goto_44

    .line 1153
    :cond_37
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->maybeDeleteUnredactedTrace(Landroid/os/profiling/TracingSession;)V

    .line 1155
    :goto_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_16 .. :try_end_3b} :catchall_35

    .line 1157
    sget-object v0, Landroid/os/profiling/TracingSession$TracingState;->REDACTED:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {p1, v0}, Landroid/os/profiling/TracingSession;->setState(Landroid/os/profiling/TracingSession$TracingState;)V

    .line 1159
    invoke-virtual {p0, p1}, Landroid/os/profiling/ProfilingService;->beginMoveFileToAppStorage(Landroid/os/profiling/TracingSession;)V

    return-void

    .line 1155
    :goto_44
    :try_start_44
    monitor-exit v0
    :try_end_45
    .catchall {:try_start_44 .. :try_end_45} :catchall_35

    throw p0
.end method

.method private static isValidFilenameChar(C)Z
    .registers 3

    .line 0
    const/16 v0, 0x61

    const/4 v1, 0x1

    if-lt p0, v0, :cond_a

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_a

    return v1

    :cond_a
    const/16 v0, 0x30

    if-lt p0, v0, :cond_13

    const/16 v0, 0x39

    if-gt p0, v0, :cond_13

    return v1

    :cond_13
    const/16 v0, 0x2d

    if-ne p0, v0, :cond_18

    return v1

    :cond_18
    const/4 p0, 0x0

    return p0
.end method

.method private maybeCleanupQueue()V
    .registers 10

    .line 1225
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1227
    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_d
    if-ltz v1, :cond_5f

    .line 1228
    iget-object v2, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_57

    .line 1229
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_57

    .line 1230
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v3, 0x0

    .line 1231
    :goto_23
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_48

    .line 1232
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/profiling/TracingSession;

    .line 1233
    invoke-virtual {v4}, Landroid/os/profiling/TracingSession;->getProfilingStartTimeMs()J

    move-result-wide v5

    const-wide/32 v7, 0x240c8400

    add-long/2addr v5, v7

    .line 1234
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    cmp-long v5, v5, v7

    if-gez v5, :cond_45

    .line 1235
    invoke-direct {p0, v4}, Landroid/os/profiling/ProfilingService;->cleanupTracingSession(Landroid/os/profiling/TracingSession;)V

    .line 1236
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_45
    add-int/lit8 v3, v3, 0x1

    goto :goto_23

    .line 1239
    :cond_48
    invoke-interface {v2, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    .line 1240
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5c

    .line 1241
    iget-object v2, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->removeAt(I)V

    goto :goto_5c

    .line 1244
    :cond_57
    iget-object v2, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->removeAt(I)V

    :cond_5c
    :goto_5c
    add-int/lit8 v1, v1, -0x1

    goto :goto_d

    :cond_5f
    return-void
.end method

.method private maybeCleanupResultsCallbacks()V
    .registers 8

    .line 497
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 502
    :goto_7
    iget-object v3, p0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-ge v2, v3, :cond_47

    .line 504
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 507
    iget-object v3, p0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-eqz v3, :cond_44

    .line 509
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_44

    move v4, v1

    .line 511
    :goto_23
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_41

    .line 512
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/IProfilingResultCallback;

    if-eqz v5, :cond_3b

    .line 514
    invoke-interface {v5}, Landroid/os/IProfilingResultCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v6

    invoke-interface {v6}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v6

    if-nez v6, :cond_3e

    .line 515
    :cond_3b
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3e
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    .line 520
    :cond_41
    invoke-interface {v3, v0}, Ljava/util/List;->removeAll(Ljava/util/Collection;)Z

    :cond_44
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_47
    return-void
.end method

.method private maybeCleanupTemporaryDirectory()V
    .registers 6

    .line 246
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 247
    :try_start_3
    iget-wide v1, p0, Landroid/os/profiling/ProfilingService;->mLastClearTemporaryDirectoryTimeMs:J

    iget v3, p0, Landroid/os/profiling/ProfilingService;->mClearTemporaryDirectoryFrequencyMs:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    .line 248
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v1, v1, v3

    if-gez v1, :cond_19

    .line 249
    const-string v1, "/data/misc/perfetto-traces/profiling/"

    invoke-virtual {p0, v1}, Landroid/os/profiling/ProfilingService;->cleanupTemporaryDirectoryLocked(Ljava/lang/String;)V

    goto :goto_19

    :catchall_17
    move-exception p0

    goto :goto_1b

    .line 251
    :cond_19
    :goto_19
    monitor-exit v0

    return-void

    :goto_1b
    monitor-exit v0
    :try_end_1c
    .catchall {:try_start_3 .. :try_end_1c} :catchall_17

    throw p0
.end method

.method private maybeDeleteUnredactedTrace(Landroid/os/profiling/TracingSession;)V
    .registers 4

    .line 1302
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1303
    :try_start_3
    iget-boolean p0, p0, Landroid/os/profiling/ProfilingService;->mKeepUnredactedTrace:Z

    if-eqz p0, :cond_b

    .line 1304
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_9

    return-void

    :catchall_9
    move-exception p0

    goto :goto_2c

    .line 1307
    :cond_b
    :try_start_b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/data/misc/perfetto-traces/profiling/"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    new-array p1, p1, [Ljava/lang/String;

    invoke-static {p0, p1}, Ljava/nio/file/Path;->of(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_2a} :catch_2a
    .catchall {:try_start_b .. :try_end_2a} :catchall_9

    .line 1311
    :catch_2a
    :try_start_2a
    monitor-exit v0

    return-void

    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_9

    throw p0
.end method

.method private processResult(Landroid/os/profiling/TracingSession;)V
    .registers 5

    .line 1048
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_1c

    .line 1050
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1051
    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getUid()I

    move-result v2

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1053
    :cond_1c
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1054
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1056
    sget-object v0, Landroid/os/profiling/TracingSession$TracingState;->PROFILING_FINISHED:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {p1, v0}, Landroid/os/profiling/TracingSession;->setState(Landroid/os/profiling/TracingSession$TracingState;)V

    .line 1058
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProfilingType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_38

    .line 1059
    invoke-virtual {p0, p1}, Landroid/os/profiling/ProfilingService;->handleTraceResult(Landroid/os/profiling/TracingSession;)V

    goto :goto_3b

    .line 1061
    :cond_38
    invoke-virtual {p0, p1}, Landroid/os/profiling/ProfilingService;->beginMoveFileToAppStorage(Landroid/os/profiling/TracingSession;)V

    :goto_3b
    return-void
.end method

.method private processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 22

    move-object v0, p0

    .line 701
    iget-object v0, v0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    move v1, p1

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_32

    .line 702
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_32

    :cond_13
    const/4 v1, 0x0

    .line 708
    :goto_14
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_32

    .line 710
    :try_start_1a
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Landroid/os/IProfilingResultCallback;

    move-object/from16 v4, p7

    move-wide v5, p2

    move-wide/from16 v7, p4

    move/from16 v9, p6

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-interface/range {v3 .. v11}, Landroid/os/IProfilingResultCallback;->sendResult(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)V
    :try_end_2f
    .catch Landroid/os/RemoteException; {:try_start_1a .. :try_end_2f} :catch_2f

    :catch_2f
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_32
    :goto_32
    return-void
.end method

.method private processResultCallback(Landroid/os/profiling/TracingSession;ILjava/lang/String;)V
    .registers 14

    .line 687
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getUid()I

    move-result v1

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getKeyMostSigBits()J

    move-result-wide v2

    .line 688
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getKeyLeastSigBits()J

    move-result-wide v4

    const-string v0, "/profiling/"

    .line 689
    invoke-virtual {p1, v0}, Landroid/os/profiling/TracingSession;->getDestinationFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 690
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getTag()Ljava/lang/String;

    move-result-object v8

    move-object v0, p0

    move v6, p2

    move-object v9, p3

    .line 687
    invoke-direct/range {v0 .. v9}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static removeInvalidFilenameChars(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1360
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1361
    const-string p0, ""

    return-object p0

    .line 1363
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    .line 1364
    :goto_13
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_2d

    .line 1365
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v2

    .line 1366
    invoke-static {v2}, Landroid/os/profiling/ProfilingService;->isValidFilenameChar(C)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 1367
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 1370
    :cond_2d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private requestFileForResult(Ljava/util/List;Landroid/os/profiling/TracingSession;)V
    .registers 12

    .line 1021
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2}, Landroid/os/profiling/TracingSession;->getAppFilePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/profiling/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1022
    invoke-virtual {p2}, Landroid/os/profiling/TracingSession;->getProfilingType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_21

    .line 1023
    invoke-virtual {p2}, Landroid/os/profiling/TracingSession;->getRedactedFileName()Ljava/lang/String;

    move-result-object v0

    goto :goto_25

    .line 1024
    :cond_21
    invoke-virtual {p2}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object v0

    :goto_25
    const/4 v1, 0x0

    move v8, v1

    .line 1025
    :goto_27
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v8, v1, :cond_54

    .line 1027
    :try_start_2d
    invoke-interface {p1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IProfilingResultCallback;

    .line 1028
    invoke-interface {v1}, Landroid/os/IProfilingResultCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-interface {v1}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-eqz v1, :cond_51

    .line 1030
    invoke-interface {p1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/IProfilingResultCallback;

    .line 1031
    invoke-virtual {p2}, Landroid/os/profiling/TracingSession;->getKeyMostSigBits()J

    move-result-wide v4

    invoke-virtual {p2}, Landroid/os/profiling/TracingSession;->getKeyLeastSigBits()J

    move-result-wide v6

    move-object v2, p0

    move-object v3, v0

    .line 1030
    invoke-interface/range {v1 .. v7}, Landroid/os/IProfilingResultCallback;->generateFile(Ljava/lang/String;Ljava/lang/String;JJ)V
    :try_end_50
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_50} :catch_51

    return-void

    :catch_51
    :cond_51
    add-int/lit8 v8, v8, 0x1

    goto :goto_27

    :cond_54
    return-void
.end method

.method private startProfiling(Landroid/os/profiling/TracingSession;)V
    .registers 11

    .line 728
    :try_start_0
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getPostProcessingScheduleDelayMs()I

    move-result v0

    .line 729
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getConfigBytes()[B

    move-result-object v1

    .line 730
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProfilingType()I

    move-result v2

    invoke-static {v2}, Landroid/os/profiling/ProfilingService;->getFileSuffixForRequest(I)Ljava/lang/String;

    move-result-object v2

    .line 734
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getTag()Ljava/lang/String;

    move-result-object v3
    :try_end_14
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_14} :catch_30

    const-string v4, ""

    if-nez v3, :cond_1a

    move-object v3, v4

    goto :goto_22

    .line 735
    :cond_1a
    :try_start_1a
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getTag()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/os/profiling/ProfilingService;->removeInvalidFilenameChars(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 736
    :goto_22
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    const/16 v6, 0x14

    if-le v5, v6, :cond_33

    const/4 v5, 0x0

    .line 737
    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3
    :try_end_2f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1a .. :try_end_2f} :catch_30

    goto :goto_33

    :catch_30
    move-exception v0

    goto/16 :goto_fd

    .line 748
    :cond_33
    :goto_33
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "profile"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 749
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const-string v7, "_"

    if-eqz v6, :cond_46

    goto :goto_55

    :cond_46
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_55
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 750
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getFormattedDate()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 754
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProfilingType()I

    move-result v4

    const/4 v5, 0x4

    if-ne v4, v5, :cond_81

    .line 755
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ".perfetto-trace"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/os/profiling/TracingSession;->setRedactedFileName(Ljava/lang/String;)V

    .line 758
    :cond_81
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/os/profiling/TracingSession;->setFileName(Ljava/lang/String;)V

    .line 761
    :try_start_93
    new-instance v2, Ljava/lang/ProcessBuilder;

    const-string v3, "/system/bin/perfetto"

    const-string v4, "-o"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "/data/misc/perfetto-traces/profiling/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 762
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "-c"

    const-string v8, "-"

    filled-new-array {v3, v4, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 763
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 764
    invoke-virtual {v2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/io/OutputStream;->write([B)V

    .line 765
    invoke-virtual {v2}, Ljava/lang/Process;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/OutputStream;->close()V

    .line 767
    invoke-virtual {p1, v2}, Landroid/os/profiling/TracingSession;->setActiveTrace(Ljava/lang/Process;)V

    .line 768
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Landroid/os/profiling/TracingSession;->setProfilingStartTimeMs(J)V

    .line 769
    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_de
    .catch Ljava/lang/Exception; {:try_start_93 .. :try_end_de} :catch_f8

    .line 777
    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->PROFILING_STARTED:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {p1, v1}, Landroid/os/profiling/TracingSession;->setState(Landroid/os/profiling/TracingSession$TracingState;)V

    .line 780
    new-instance v1, Landroid/os/profiling/ProfilingService$5;

    invoke-direct {v1, p0, p1}, Landroid/os/profiling/ProfilingService$5;-><init>(Landroid/os/profiling/ProfilingService;Landroid/os/profiling/TracingSession;)V

    invoke-virtual {p1, v1}, Landroid/os/profiling/TracingSession;->setProcessResultRunnable(Ljava/lang/Runnable;)V

    .line 787
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProcessResultRunnable()Ljava/lang/Runnable;

    move-result-object p1

    int-to-long v0, v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catch_f8
    const/4 v0, 0x0

    .line 773
    invoke-direct {p0, p1, v5, v0}, Landroid/os/profiling/ProfilingService;->processResultCallback(Landroid/os/profiling/TracingSession;ILjava/lang/String;)V

    return-void

    :goto_fd
    const/4 v1, 0x7

    .line 743
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    .line 742
    invoke-direct {p0, p1, v1, v0}, Landroid/os/profiling/ProfilingService;->processResultCallback(Landroid/os/profiling/TracingSession;ILjava/lang/String;)V

    return-void
.end method

.method private stopAllProfilingForUid(I)V
    .registers 5

    .line 821
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    :cond_9
    const/4 v0, 0x0

    .line 828
    :goto_a
    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 829
    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/profiling/TracingSession;

    .line 830
    invoke-virtual {v1}, Landroid/os/profiling/TracingSession;->getUid()I

    move-result v2

    if-ne v2, p1, :cond_23

    .line 831
    invoke-direct {p0, v1}, Landroid/os/profiling/ProfilingService;->stopProfiling(Landroid/os/profiling/TracingSession;)V

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_26
    return-void
.end method

.method private stopProfiling(Landroid/os/profiling/TracingSession;)V
    .registers 6

    if-eqz p1, :cond_4c

    .line 842
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getActiveTrace()Ljava/lang/Process;

    move-result-object v0

    if-nez v0, :cond_9

    goto :goto_4c

    .line 847
    :cond_9
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProcessResultRunnable()Ljava/lang/Runnable;

    move-result-object v0

    if-nez v0, :cond_10

    return-void

    .line 857
    :cond_10
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProcessResultRunnable()Ljava/lang/Runnable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 860
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getActiveTrace()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->destroyForcibly()Ljava/lang/Process;

    .line 862
    :try_start_22
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getActiveTrace()Ljava/lang/Process;

    move-result-object v0

    iget v1, p0, Landroid/os/profiling/ProfilingService;->mPerfettoDestroyTimeoutMs:I

    int-to-long v1, v1

    sget-object v3, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/Process;->waitFor(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0
    :try_end_2f
    .catch Ljava/lang/InterruptedException; {:try_start_22 .. :try_end_2f} :catch_45

    if-eqz v0, :cond_3d

    .line 872
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getHandler()Landroid/os/Handler;

    move-result-object p0

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProcessResultRunnable()Ljava/lang/Runnable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 865
    :cond_3d
    :try_start_3d
    new-instance p0, Ljava/lang/RuntimeException;

    const-string p1, "Stopping of running trace process timed out."

    invoke-direct {p0, p1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_45
    .catch Ljava/lang/InterruptedException; {:try_start_3d .. :try_end_45} :catch_45

    :catch_45
    move-exception p0

    .line 868
    new-instance p1, Ljava/lang/RuntimeException;

    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw p1

    :cond_4c
    :goto_4c
    return-void
.end method

.method private stopProfiling(Ljava/lang/String;)V
    .registers 3

    .line 837
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/profiling/TracingSession;

    .line 838
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->stopProfiling(Landroid/os/profiling/TracingSession;)V

    return-void
.end method


# virtual methods
.method public areAnyTracesRunning()Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 876
    :goto_2
    iget-object v2, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 877
    iget-object v2, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Landroid/os/profiling/ProfilingService;->isTraceRunning(Ljava/lang/String;)Z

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

.method public beginMoveFileToAppStorage(Landroid/os/profiling/TracingSession;)V
    .registers 4

    .line 943
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getState()Landroid/os/profiling/TracingSession$TracingState;

    move-result-object v0

    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->DISCARDED:Landroid/os/profiling/TracingSession$TracingState;

    if-ne v0, v1, :cond_15

    .line 950
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getKey()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 951
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->cleanupTracingSession(Landroid/os/profiling/TracingSession;)V

    return-void

    .line 955
    :cond_15
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_2d

    .line 956
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_2d

    .line 963
    :cond_2a
    invoke-direct {p0, v0, p1}, Landroid/os/profiling/ProfilingService;->requestFileForResult(Ljava/util/List;Landroid/os/profiling/TracingSession;)V

    :cond_2d
    :goto_2d
    return-void
.end method

.method public cleanupActiveTracingSessions()V
    .registers 6

    .line 892
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 896
    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_d
    if-ltz v1, :cond_3e

    .line 897
    iget-object v2, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 898
    iget-object v3, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v3, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/profiling/TracingSession;

    if-eqz v3, :cond_36

    .line 900
    invoke-virtual {v3}, Landroid/os/profiling/TracingSession;->getActiveTrace()Ljava/lang/Process;

    move-result-object v4

    if-nez v4, :cond_28

    goto :goto_36

    .line 903
    :cond_28
    invoke-virtual {v3}, Landroid/os/profiling/TracingSession;->getActiveTrace()Ljava/lang/Process;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Process;->isAlive()Z

    move-result v3

    if-nez v3, :cond_3b

    .line 907
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3b

    .line 902
    :cond_36
    :goto_36
    iget-object v2, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    :cond_3b
    :goto_3b
    add-int/lit8 v1, v1, -0x1

    goto :goto_d

    .line 912
    :cond_3e
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_57

    const/4 v1, 0x0

    .line 913
    :goto_45
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_57

    .line 914
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v2}, Landroid/os/profiling/ProfilingService;->stopProfiling(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    :cond_57
    return-void
.end method

.method public cleanupTemporaryDirectoryLocked(Ljava/lang/String;)V
    .registers 4

    .line 261
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getTrackedFilenames()Ljava/util/List;

    move-result-object v0

    .line 262
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v0, 0x0

    goto :goto_12

    :cond_c
    new-instance v1, Landroid/os/profiling/ProfilingService$4;

    invoke-direct {v1, p0, v0}, Landroid/os/profiling/ProfilingService$4;-><init>(Landroid/os/profiling/ProfilingService;Ljava/util/List;)V

    move-object v0, v1

    .line 271
    :goto_12
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 274
    :try_start_17
    invoke-virtual {v1, v0}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object p1
    :try_end_1b
    .catch Ljava/lang/SecurityException; {:try_start_17 .. :try_end_1b} :catch_34

    if-nez p1, :cond_1e

    return-void

    .line 294
    :cond_1e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/profiling/ProfilingService;->mLastClearTemporaryDirectoryTimeMs:J

    .line 296
    array-length p0, p1

    if-nez p0, :cond_28

    return-void

    :cond_28
    const/4 p0, 0x0

    .line 303
    :goto_29
    array-length v0, p1

    if-ge p0, v0, :cond_34

    .line 305
    :try_start_2c
    aget-object v0, p1, p0

    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_31
    .catch Ljava/lang/SecurityException; {:try_start_2c .. :try_end_31} :catch_31

    :catch_31
    add-int/lit8 p0, p0, 0x1

    goto :goto_29

    :catch_34
    :cond_34
    return-void
.end method

.method public finishProcessingResult(Landroid/os/profiling/TracingSession;Z)V
    .registers 4

    const/4 v0, 0x0

    if-eqz p2, :cond_b

    const/4 p2, 0x0

    .line 973
    invoke-direct {p0, p1, p2, v0}, Landroid/os/profiling/ProfilingService;->processResultCallback(Landroid/os/profiling/TracingSession;ILjava/lang/String;)V

    .line 974
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->cleanupTracingSession(Landroid/os/profiling/TracingSession;)V

    goto :goto_f

    :cond_b
    const/4 p2, 0x5

    .line 978
    invoke-direct {p0, p1, p2, v0}, Landroid/os/profiling/ProfilingService;->processResultCallback(Landroid/os/profiling/TracingSession;ILjava/lang/String;)V

    .line 982
    :goto_f
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->maybeCleanupTemporaryDirectory()V

    return-void
.end method

.method public generalListenerAdded()V
    .registers 2

    .line 530
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/os/profiling/ProfilingService;->handleQueuedResults(I)V

    return-void
.end method

.method public handleQueuedResults(I)V
    .registers 7

    .line 1168
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/List;

    if-eqz p1, :cond_6a

    .line 1169
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_6a

    .line 1178
    :cond_11
    invoke-static {p1}, Ljava/util/List;->copyOf(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    .line 1179
    :goto_16
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_66

    .line 1180
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/profiling/TracingSession;

    .line 1183
    invoke-virtual {v2}, Landroid/os/profiling/TracingSession;->getRetryCount()I

    move-result v3

    iget v4, p0, Landroid/os/profiling/ProfilingService;->mMaxResultRedeliveryCount:I

    if-lt v3, v4, :cond_2e

    .line 1184
    invoke-direct {p0, v2, p1}, Landroid/os/profiling/ProfilingService;->cleanupTracingSession(Landroid/os/profiling/TracingSession;Ljava/util/List;)V

    goto :goto_63

    .line 1187
    :cond_2e
    invoke-virtual {v2}, Landroid/os/profiling/TracingSession;->incrementRetryCount()V

    .line 1189
    sget-object v3, Landroid/os/profiling/ProfilingService$8;->$SwitchMap$android$os$profiling$TracingSession$TracingState:[I

    invoke-virtual {v2}, Landroid/os/profiling/TracingSession;->getState()Landroid/os/profiling/TracingSession$TracingState;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_6e

    goto :goto_63

    .line 1214
    :pswitch_41
    invoke-direct {p0, v2, p1}, Landroid/os/profiling/ProfilingService;->cleanupTracingSession(Landroid/os/profiling/TracingSession;Ljava/util/List;)V

    goto :goto_63

    :pswitch_45
    const/4 v3, 0x1

    .line 1209
    invoke-virtual {p0, v2, v3}, Landroid/os/profiling/ProfilingService;->finishProcessingResult(Landroid/os/profiling/TracingSession;Z)V

    goto :goto_63

    .line 1206
    :pswitch_4a
    invoke-virtual {p0, v2}, Landroid/os/profiling/ProfilingService;->beginMoveFileToAppStorage(Landroid/os/profiling/TracingSession;)V

    goto :goto_63

    .line 1198
    :pswitch_4e
    invoke-virtual {v2}, Landroid/os/profiling/TracingSession;->getProfilingType()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_59

    .line 1200
    invoke-virtual {p0, v2}, Landroid/os/profiling/ProfilingService;->handleTraceResult(Landroid/os/profiling/TracingSession;)V

    goto :goto_63

    .line 1202
    :cond_59
    invoke-virtual {p0, v2}, Landroid/os/profiling/ProfilingService;->beginMoveFileToAppStorage(Landroid/os/profiling/TracingSession;)V

    goto :goto_63

    .line 1194
    :pswitch_5d
    invoke-direct {p0, v2}, Landroid/os/profiling/ProfilingService;->stopProfiling(Landroid/os/profiling/TracingSession;)V

    .line 1195
    invoke-direct {p0, v2}, Landroid/os/profiling/ProfilingService;->cleanupTracingSession(Landroid/os/profiling/TracingSession;)V

    :goto_63
    add-int/lit8 v1, v1, 0x1

    goto :goto_16

    .line 1220
    :cond_66
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->maybeCleanupQueue()V

    return-void

    .line 1172
    :cond_6a
    :goto_6a
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->maybeCleanupQueue()V

    return-void

    :pswitch_data_6e
    .packed-switch 0x1
        :pswitch_5d
        :pswitch_5d
        :pswitch_4e
        :pswitch_4a
        :pswitch_45
        :pswitch_41
    .end packed-switch
.end method

.method public handleTraceResult(Landroid/os/profiling/TracingSession;)V
    .registers 9

    .line 1070
    const-string v0, "/data/misc/perfetto-traces/profiling/"

    const/4 v1, 0x0

    const/4 v2, 0x5

    :try_start_4
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1071
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getRedactedFileName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1072
    invoke-virtual {v3}, Ljava/io/File;->createNewFile()Z
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_1f} :catch_7d

    .line 1083
    :try_start_1f
    new-instance v3, Ljava/lang/ProcessBuilder;

    const-string v4, "/system/bin/trace_redactor"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1084
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1085
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getRedactedFileName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1086
    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getPackageName()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v4, v5, v0, v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 1087
    invoke-virtual {v3}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/profiling/TracingSession;->setActiveRedaction(Ljava/lang/Process;)V

    .line 1088
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Landroid/os/profiling/TracingSession;->setRedactionStartTimeMs(J)V
    :try_end_62
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_62} :catch_79

    .line 1094
    new-instance v0, Landroid/os/profiling/ProfilingService$6;

    invoke-direct {v0, p0, p1}, Landroid/os/profiling/ProfilingService$6;-><init>(Landroid/os/profiling/ProfilingService;Landroid/os/profiling/TracingSession;)V

    invoke-virtual {p1, v0}, Landroid/os/profiling/TracingSession;->setProcessResultRunnable(Ljava/lang/Runnable;)V

    .line 1102
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->getHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {p1}, Landroid/os/profiling/TracingSession;->getProcessResultRunnable()Ljava/lang/Runnable;

    move-result-object p1

    iget p0, p0, Landroid/os/profiling/ProfilingService;->mRedactionCheckFrequencyMs:I

    int-to-long v1, p0

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1091
    :catch_79
    invoke-direct {p0, p1, v2, v1}, Landroid/os/profiling/ProfilingService;->processResultCallback(Landroid/os/profiling/TracingSession;ILjava/lang/String;)V

    return-void

    .line 1075
    :catch_7d
    invoke-direct {p0, p1, v2, v1}, Landroid/os/profiling/ProfilingService;->processResultCallback(Landroid/os/profiling/TracingSession;ILjava/lang/String;)V

    return-void
.end method

.method public isTraceRunning(Ljava/lang/String;)Z
    .registers 3

    .line 920
    iget-object p0, p0, Landroid/os/profiling/ProfilingService;->mTracingSessions:Landroid/util/ArrayMap;

    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/profiling/TracingSession;

    const/4 p1, 0x0

    if-eqz p0, :cond_1e

    .line 921
    invoke-virtual {p0}, Landroid/os/profiling/TracingSession;->getActiveTrace()Ljava/lang/Process;

    move-result-object v0

    if-nez v0, :cond_12

    goto :goto_1e

    .line 925
    :cond_12
    invoke-virtual {p0}, Landroid/os/profiling/TracingSession;->getActiveTrace()Ljava/lang/Process;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Process;->isAlive()Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    :goto_1e
    return p1
.end method

.method public receiveFileDescriptor(Landroid/os/ParcelFileDescriptor;JJ)V
    .registers 13

    .line 554
    iget-object v0, p0, Landroid/os/profiling/ProfilingService;->mQueuedTracingResults:Landroid/util/SparseArray;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-nez v0, :cond_18

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p1

    .line 558
    invoke-direct/range {v1 .. v6}, Landroid/os/profiling/ProfilingService;->finishReceiveFileDescriptor(Landroid/os/profiling/TracingSession;Landroid/os/ParcelFileDescriptor;Ljava/io/FileInputStream;Ljava/io/FileOutputStream;Z)V

    return-void

    .line 566
    :cond_18
    new-instance v1, Ljava/util/UUID;

    invoke-direct {v1, p2, p3, p4, p5}, Ljava/util/UUID;-><init>(JJ)V

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x0

    .line 567
    :goto_22
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p4

    if-ge p3, p4, :cond_3c

    .line 568
    invoke-interface {v0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroid/os/profiling/TracingSession;

    .line 569
    invoke-virtual {p4}, Landroid/os/profiling/TracingSession;->getKey()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p5, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p5

    if-eqz p5, :cond_39

    goto :goto_3d

    :cond_39
    add-int/lit8 p3, p3, 0x1

    goto :goto_22

    :cond_3c
    const/4 p4, 0x0

    :goto_3d
    if-nez p4, :cond_49

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p4

    move-object v2, p1

    .line 577
    invoke-direct/range {v0 .. v5}, Landroid/os/profiling/ProfilingService;->finishReceiveFileDescriptor(Landroid/os/profiling/TracingSession;Landroid/os/ParcelFileDescriptor;Ljava/io/FileInputStream;Ljava/io/FileOutputStream;Z)V

    return-void

    .line 584
    :cond_49
    new-instance p2, Ljava/io/File;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "/data/misc/perfetto-traces/profiling/"

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 585
    invoke-virtual {p4}, Landroid/os/profiling/TracingSession;->getProfilingType()I

    move-result p5

    const/4 v0, 0x4

    if-ne p5, v0, :cond_61

    .line 586
    invoke-virtual {p4}, Landroid/os/profiling/TracingSession;->getRedactedFileName()Ljava/lang/String;

    move-result-object p5

    goto :goto_65

    :cond_61
    invoke-virtual {p4}, Landroid/os/profiling/TracingSession;->getFileName()Ljava/lang/String;

    move-result-object p5

    :goto_65
    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const/4 p3, 0x0

    const/4 p5, 0x0

    .line 591
    :try_start_71
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_d6

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v0
    :try_end_7b
    .catch Ljava/lang/SecurityException; {:try_start_71 .. :try_end_7b} :catch_e0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_83

    goto/16 :goto_d6

    .line 613
    :cond_83
    invoke-virtual {p4}, Landroid/os/profiling/TracingSession;->getState()Landroid/os/profiling/TracingSession$TracingState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/profiling/TracingSession$TracingState;->getValue()I

    move-result v0

    sget-object v1, Landroid/os/profiling/TracingSession$TracingState;->COPIED_FILE:Landroid/os/profiling/TracingSession$TracingState;

    invoke-virtual {v1}, Landroid/os/profiling/TracingSession$TracingState;->getValue()I

    move-result v2

    if-ge v0, v2, :cond_cc

    .line 616
    :try_start_93
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_98
    .catch Ljava/io/IOException; {:try_start_93 .. :try_end_98} :catch_c2

    if-eqz p1, :cond_a5

    .line 628
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object p3

    invoke-direct {p2, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/FileDescriptor;)V

    move-object v4, p2

    goto :goto_a6

    :cond_a5
    move-object v4, p5

    :goto_a6
    if-nez v4, :cond_b0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p4

    move-object v2, p1

    .line 632
    invoke-direct/range {v0 .. v5}, Landroid/os/profiling/ProfilingService;->finishReceiveFileDescriptor(Landroid/os/profiling/TracingSession;Landroid/os/ParcelFileDescriptor;Ljava/io/FileInputStream;Ljava/io/FileOutputStream;Z)V

    return-void

    .line 639
    :cond_b0
    :try_start_b0
    invoke-static {v3, v4}, Landroid/os/FileUtils;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 640
    invoke-virtual {p4, v1}, Landroid/os/profiling/TracingSession;->setState(Landroid/os/profiling/TracingSession$TracingState;)V
    :try_end_b6
    .catch Ljava/io/IOException; {:try_start_b0 .. :try_end_b6} :catch_b7

    goto :goto_ce

    .line 643
    :catch_b7
    invoke-direct {p0, p4}, Landroid/os/profiling/ProfilingService;->deleteBadCopiedFile(Landroid/os/profiling/TracingSession;)V

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p4

    move-object v2, p1

    .line 645
    invoke-direct/range {v0 .. v5}, Landroid/os/profiling/ProfilingService;->finishReceiveFileDescriptor(Landroid/os/profiling/TracingSession;Landroid/os/ParcelFileDescriptor;Ljava/io/FileInputStream;Ljava/io/FileOutputStream;Z)V

    return-void

    :catch_c2
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p4

    move-object v2, p1

    move-object v3, p3

    move-object v4, p5

    .line 620
    invoke-direct/range {v0 .. v5}, Landroid/os/profiling/ProfilingService;->finishReceiveFileDescriptor(Landroid/os/profiling/TracingSession;Landroid/os/ParcelFileDescriptor;Ljava/io/FileInputStream;Ljava/io/FileOutputStream;Z)V

    return-void

    :cond_cc
    move-object v3, p3

    move-object v4, p5

    :goto_ce
    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p4

    move-object v2, p1

    .line 651
    invoke-direct/range {v0 .. v5}, Landroid/os/profiling/ProfilingService;->finishReceiveFileDescriptor(Landroid/os/profiling/TracingSession;Landroid/os/ParcelFileDescriptor;Ljava/io/FileInputStream;Ljava/io/FileOutputStream;Z)V

    return-void

    :cond_d6
    :goto_d6
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p4

    move-object v2, p1

    move-object v3, p3

    move-object v4, p5

    .line 597
    :try_start_dc
    invoke-direct/range {v0 .. v5}, Landroid/os/profiling/ProfilingService;->finishReceiveFileDescriptor(Landroid/os/profiling/TracingSession;Landroid/os/ParcelFileDescriptor;Ljava/io/FileInputStream;Ljava/io/FileOutputStream;Z)V
    :try_end_df
    .catch Ljava/lang/SecurityException; {:try_start_dc .. :try_end_df} :catch_e0

    return-void

    :catch_e0
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p4

    move-object v2, p1

    move-object v3, p3

    move-object v4, p5

    .line 607
    invoke-direct/range {v0 .. v5}, Landroid/os/profiling/ProfilingService;->finishReceiveFileDescriptor(Landroid/os/profiling/TracingSession;Landroid/os/ParcelFileDescriptor;Ljava/io/FileInputStream;Ljava/io/FileOutputStream;Z)V

    return-void
.end method

.method public registerResultsCallback(ZLandroid/os/IProfilingResultCallback;)V
    .registers 6

    .line 465
    invoke-direct {p0}, Landroid/os/profiling/ProfilingService;->maybeCleanupResultsCallbacks()V

    .line 467
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 468
    iget-object v1, p0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_1b

    .line 470
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 471
    iget-object v2, p0, Landroid/os/profiling/ProfilingService;->mResultCallbacks:Landroid/util/SparseArray;

    invoke-virtual {v2, v0, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 473
    :cond_1b
    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 475
    new-instance v1, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;

    invoke-direct {v1, p0, v0}, Landroid/os/profiling/ProfilingService$ProfilingDeathRecipient;-><init>(Landroid/os/profiling/ProfilingService;I)V

    .line 477
    :try_start_23
    invoke-interface {p2}, Landroid/os/IProfilingResultCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p2

    const/4 v2, 0x0

    invoke-interface {p2, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_23 .. :try_end_2b} :catch_2b

    :catch_2b
    if-eqz p1, :cond_30

    .line 485
    invoke-virtual {p0, v0}, Landroid/os/profiling/ProfilingService;->handleQueuedResults(I)V

    :cond_30
    return-void
.end method

.method public requestCancel(JJ)V
    .registers 6

    .line 534
    new-instance v0, Ljava/util/UUID;

    invoke-direct {v0, p1, p2, p3, p4}, Ljava/util/UUID;-><init>(JJ)V

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    .line 535
    invoke-virtual {p0, p1}, Landroid/os/profiling/ProfilingService;->isTraceRunning(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_10

    return-void

    .line 543
    :cond_10
    invoke-direct {p0, p1}, Landroid/os/profiling/ProfilingService;->stopProfiling(Ljava/lang/String;)V

    return-void
.end method

.method public requestProfiling(ILandroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;)V
    .registers 33

    move-object/from16 v11, p0

    move/from16 v0, p1

    move-object/from16 v1, p9

    .line 364
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v15

    const/4 v2, 0x1

    if-eq v0, v2, :cond_27

    const/4 v2, 0x2

    if-eq v0, v2, :cond_27

    const/4 v2, 0x3

    if-eq v0, v2, :cond_27

    const/4 v2, 0x4

    if-eq v0, v2, :cond_27

    const/4 v8, 0x0

    .line 371
    const-string v10, "Invalid request profiling type"

    const/4 v7, 0x7

    move-object/from16 v1, p0

    move v2, v15

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-object/from16 v9, p4

    invoke-direct/range {v1 .. v10}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 377
    :cond_27
    invoke-virtual/range {p0 .. p0}, Landroid/os/profiling/ProfilingService;->cleanupActiveTracingSessions()V

    .line 381
    :try_start_2a
    invoke-virtual/range {p0 .. p0}, Landroid/os/profiling/ProfilingService;->areAnyTracesRunning()Z

    move-result v2

    if-eqz v2, :cond_43

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x3

    move-object/from16 v1, p0

    move v2, v15

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-object/from16 v9, p4

    .line 382
    invoke-direct/range {v1 .. v10}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_3f
    .catch Ljava/lang/RuntimeException; {:try_start_2a .. :try_end_3f} :catch_40

    return-void

    :catch_40
    move v5, v15

    goto/16 :goto_108

    :cond_43
    if-nez v1, :cond_57

    const/4 v8, 0x0

    .line 396
    const-string v10, "Couldn\'t determine package name"

    const/16 v7, 0x8

    move-object/from16 v1, p0

    move v2, v15

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-object/from16 v9, p4

    invoke-direct/range {v1 .. v10}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 401
    :cond_57
    iget-object v2, v11, Landroid/os/profiling/ProfilingService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, v15}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_66

    .line 402
    array-length v3, v2

    if-nez v3, :cond_69

    :cond_66
    move v5, v15

    goto/16 :goto_f6

    :cond_69
    const/4 v3, 0x0

    .line 411
    :goto_6a
    array-length v4, v2

    if-ge v3, v4, :cond_e4

    .line 412
    aget-object v4, v2, v3

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_de

    .line 427
    invoke-direct/range {p0 .. p0}, Landroid/os/profiling/ProfilingService;->getRateLimiter()Landroid/os/profiling/RateLimiter;

    move-result-object v2

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    move-object/from16 v4, p2

    invoke-virtual {v2, v3, v0, v4}, Landroid/os/profiling/RateLimiter;->isProfilingRequestAllowed(IILandroid/os/Bundle;)I

    move-result v2

    if-nez v2, :cond_ca

    .line 433
    :try_start_85
    new-instance v2, Landroid/os/profiling/TracingSession;
    :try_end_87
    .catch Ljava/lang/IllegalArgumentException; {:try_start_85 .. :try_end_87} :catch_b5
    .catch Ljava/lang/RuntimeException; {:try_start_85 .. :try_end_87} :catch_a2

    move-object v12, v2

    move/from16 v13, p1

    move-object/from16 v14, p2

    move v5, v15

    move-object/from16 v15, p3

    move/from16 v16, v5

    move-object/from16 v17, p9

    move-object/from16 v18, p4

    move-wide/from16 v19, p5

    move-wide/from16 v21, p7

    :try_start_99
    invoke-direct/range {v12 .. v22}, Landroid/os/profiling/TracingSession;-><init>(ILandroid/os/Bundle;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;JJ)V

    .line 435
    invoke-direct {v11, v2}, Landroid/os/profiling/ProfilingService;->startProfiling(Landroid/os/profiling/TracingSession;)V
    :try_end_9f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_99 .. :try_end_9f} :catch_a0
    .catch Ljava/lang/RuntimeException; {:try_start_99 .. :try_end_9f} :catch_a3

    goto :goto_dd

    :catch_a0
    move-exception v0

    goto :goto_b7

    :catch_a2
    move v5, v15

    :catch_a3
    const/4 v8, 0x0

    .line 450
    const-string v10, "Perfetto error"

    const/16 v7, 0x8

    move-object/from16 v1, p0

    move v2, v5

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-object/from16 v9, p4

    invoke-direct/range {v1 .. v10}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :catch_b5
    move-exception v0

    move v5, v15

    :goto_b7
    const/4 v8, 0x0

    .line 445
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v10

    const/4 v7, 0x7

    move-object/from16 v1, p0

    move v2, v5

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-object/from16 v9, p4

    .line 444
    invoke-direct/range {v1 .. v10}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_ca
    move v5, v15

    .line 458
    invoke-static {v2}, Landroid/os/profiling/RateLimiter;->statusToResult(I)I

    move-result v7

    const/4 v8, 0x0

    const/4 v10, 0x0

    move-object/from16 v1, p0

    move v2, v5

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-object/from16 v9, p4

    .line 457
    invoke-direct/range {v1 .. v10}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_dd
    return-void

    :cond_de
    move-object/from16 v4, p2

    move v5, v15

    add-int/lit8 v3, v3, 0x1

    goto :goto_6a

    :cond_e4
    move v5, v15

    const/4 v8, 0x0

    .line 420
    const-string v10, "Package name not associated with calling uid."

    const/4 v7, 0x7

    move-object/from16 v1, p0

    move v2, v5

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-object/from16 v9, p4

    invoke-direct/range {v1 .. v10}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :goto_f6
    const/4 v8, 0x0

    .line 405
    const-string v10, "Couldn\'t determine package name"

    const/16 v7, 0x8

    move-object/from16 v1, p0

    move v2, v5

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-object/from16 v9, p4

    invoke-direct/range {v1 .. v10}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :goto_108
    const/4 v8, 0x0

    .line 388
    const-string v10, "Error communicating with perfetto"

    const/16 v7, 0x8

    move-object/from16 v1, p0

    move v2, v5

    move-wide/from16 v3, p5

    move-wide/from16 v5, p7

    move-object/from16 v9, p4

    invoke-direct/range {v1 .. v10}, Landroid/os/profiling/ProfilingService;->processResultCallback(IJJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
