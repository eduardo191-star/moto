.class public Landroid/os/profiling/RateLimiter;
.super Ljava/lang/Object;
.source "RateLimiter.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "RateLimiter"


# instance fields
.field private mCostHeapProfile:I

.field private mCostJavaHeapDump:I

.field private mCostStackSampling:I

.field private mCostSystemTrace:I

.field public mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mHandlerCallback:Landroid/os/profiling/RateLimiter$HandlerCallback;

.field private mLastPersistedTimestampMs:J

.field private final mLock:Ljava/lang/Object;

.field public final mPastRunsDay:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

.field public final mPastRunsHour:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

.field public final mPastRunsWeek:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

.field public mPersistFile:Ljava/io/File;

.field private mPersistRunnable:Ljava/lang/Runnable;

.field private mPersistScheduled:Z

.field public mPersistStoreDir:Ljava/io/File;

.field private mPersistToDiskFrequency:J

.field private mRateLimiterDisabled:Z


# direct methods
.method static bridge synthetic -$$Nest$fputmPersistScheduled(Landroid/os/profiling/RateLimiter;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Landroid/os/profiling/RateLimiter;->mPersistScheduled:Z

    return-void
.end method

.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Landroid/os/profiling/RateLimiter$HandlerCallback;)V
    .registers 11

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/os/profiling/RateLimiter;->mLock:Ljava/lang/Object;

    const/4 v1, 0x0

    .line 72
    iput-boolean v1, p0, Landroid/os/profiling/RateLimiter;->mRateLimiterDisabled:Z

    const/4 v2, 0x0

    .line 94
    iput-object v2, p0, Landroid/os/profiling/RateLimiter;->mPersistRunnable:Ljava/lang/Runnable;

    .line 95
    iput-boolean v1, p0, Landroid/os/profiling/RateLimiter;->mPersistScheduled:Z

    .line 110
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v2, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 126
    iput-object p1, p0, Landroid/os/profiling/RateLimiter;->mHandlerCallback:Landroid/os/profiling/RateLimiter$HandlerCallback;

    .line 128
    invoke-static {}, Landroid/os/profiling/DeviceConfigHelper;->getAllRateLimiterProperties()Landroid/provider/DeviceConfig$Properties;

    move-result-object p1

    .line 130
    new-instance v2, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    const-string v3, "max_cost_system_1_hour"

    const/4 v4, 0x2

    .line 131
    invoke-virtual {p1, v3, v4}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v5, "max_cost_process_1_hour"

    const/4 v6, 0x1

    .line 133
    invoke-virtual {p1, v5, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v5

    const-wide/32 v7, 0x36ee80

    invoke-direct {v2, v3, v5, v7, v8}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;-><init>(IIJ)V

    iput-object v2, p0, Landroid/os/profiling/RateLimiter;->mPastRunsHour:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    .line 136
    new-instance v2, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    const-string v3, "max_cost_system_24_hour"

    const/4 v5, 0x5

    .line 137
    invoke-virtual {p1, v3, v5}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v5, "max_cost_process_24_hour"

    .line 139
    invoke-virtual {p1, v5, v4}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-wide/32 v7, 0x5265c00

    invoke-direct {v2, v3, v4, v7, v8}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;-><init>(IIJ)V

    iput-object v2, p0, Landroid/os/profiling/RateLimiter;->mPastRunsDay:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    .line 142
    new-instance v2, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    const-string v3, "max_cost_system_7_day"

    const/16 v4, 0xf

    .line 143
    invoke-virtual {p1, v3, v4}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "max_cost_process_7_day"

    const/4 v5, 0x3

    .line 145
    invoke-virtual {p1, v4, v5}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-wide/32 v7, 0x240c8400

    invoke-direct {v2, v3, v4, v7, v8}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;-><init>(IIJ)V

    iput-object v2, p0, Landroid/os/profiling/RateLimiter;->mPastRunsWeek:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    .line 149
    const-string v2, "cost_java_heap_dump"

    invoke-virtual {p1, v2, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Landroid/os/profiling/RateLimiter;->mCostJavaHeapDump:I

    .line 151
    const-string v2, "cost_heap_profile"

    invoke-virtual {p1, v2, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Landroid/os/profiling/RateLimiter;->mCostHeapProfile:I

    .line 153
    const-string v2, "cost_stack_sampling"

    invoke-virtual {p1, v2, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Landroid/os/profiling/RateLimiter;->mCostStackSampling:I

    .line 155
    const-string v2, "cost_system_trace"

    invoke-virtual {p1, v2, v6}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Landroid/os/profiling/RateLimiter;->mCostSystemTrace:I

    .line 158
    const-string v2, "persist_to_disk_frequency_ms"

    const-wide/16 v3, 0x0

    invoke-virtual {p1, v2, v3, v4}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Landroid/os/profiling/RateLimiter;->mPersistToDiskFrequency:J

    .line 160
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Landroid/os/profiling/RateLimiter;->mLastPersistedTimestampMs:J

    .line 164
    monitor-enter v0

    .line 165
    :try_start_98
    const-string p1, "rate_limiter.disabled"

    invoke-static {p1, v1}, Landroid/os/profiling/DeviceConfigHelper;->getTestBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Landroid/os/profiling/RateLimiter;->mRateLimiterDisabled:Z

    .line 167
    monitor-exit v0
    :try_end_a1
    .catchall {:try_start_98 .. :try_end_a1} :catchall_a5

    .line 169
    invoke-virtual {p0}, Landroid/os/profiling/RateLimiter;->setupFromPersistedData()V

    return-void

    :catchall_a5
    move-exception p0

    .line 167
    :try_start_a6
    monitor-exit v0
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_a5

    throw p0
.end method

.method private static createDir(Ljava/io/File;)Z
    .registers 2

    .line 549
    invoke-virtual {p0}, Ljava/io/File;->mkdir()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 553
    :cond_8
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 554
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result p0

    return p0

    :cond_13
    const/4 p0, 0x0

    return p0
.end method

.method private getCostForProfiling(I)I
    .registers 3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_19

    const/4 v0, 0x2

    if-eq p1, v0, :cond_16

    const/4 v0, 0x3

    if-eq p1, v0, :cond_13

    const/4 v0, 0x4

    if-eq p1, v0, :cond_10

    const p0, 0x7fffffff

    return p0

    .line 214
    :cond_10
    iget p0, p0, Landroid/os/profiling/RateLimiter;->mCostSystemTrace:I

    return p0

    .line 212
    :cond_13
    iget p0, p0, Landroid/os/profiling/RateLimiter;->mCostStackSampling:I

    return p0

    .line 210
    :cond_16
    iget p0, p0, Landroid/os/profiling/RateLimiter;->mCostHeapProfile:I

    return p0

    .line 208
    :cond_19
    iget p0, p0, Landroid/os/profiling/RateLimiter;->mCostJavaHeapDump:I

    return p0
.end method

.method static statusToResult(I)I
    .registers 3

    .line 0
    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p0, v1, :cond_a

    if-eq p0, v0, :cond_9

    const/16 p0, 0x8

    return p0

    :cond_9
    return v1

    :cond_a
    return v0
.end method


# virtual methods
.method public handleBadFile()Z
    .registers 6

    .line 428
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 437
    :cond_6
    :try_start_6
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_9
    .catch Ljava/lang/SecurityException; {:try_start_6 .. :try_end_9} :catch_3a

    .line 446
    :try_start_9
    invoke-virtual {p0}, Landroid/os/profiling/RateLimiter;->setupPersistFiles()Z

    move-result v0

    if-nez v0, :cond_10

    return v1

    .line 451
    :cond_10
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z

    .line 452
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_1b
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_1b} :catch_3a
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_1b} :catch_3a

    if-nez v0, :cond_1e

    return v1

    .line 469
    :cond_1e
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 470
    iget-object v2, p0, Landroid/os/profiling/RateLimiter;->mPastRunsHour:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    const/4 v3, -0x1

    const v4, 0x7fffffff

    invoke-virtual {v2, v3, v4, v0, v1}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->add(IIJ)V

    .line 471
    iget-object v2, p0, Landroid/os/profiling/RateLimiter;->mPastRunsDay:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    invoke-virtual {v2, v3, v4, v0, v1}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->add(IIJ)V

    .line 472
    iget-object v2, p0, Landroid/os/profiling/RateLimiter;->mPastRunsWeek:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    invoke-virtual {v2, v3, v4, v0, v1}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->add(IIJ)V

    .line 475
    invoke-virtual {p0}, Landroid/os/profiling/RateLimiter;->maybePersistToDisk()V

    const/4 p0, 0x1

    return p0

    :catch_3a
    return v1
.end method

.method public isProfilingRequestAllowed(IILandroid/os/Bundle;)I
    .registers 8

    .line 174
    iget-object p3, p0, Landroid/os/profiling/RateLimiter;->mLock:Ljava/lang/Object;

    monitor-enter p3

    .line 175
    :try_start_3
    iget-boolean v0, p0, Landroid/os/profiling/RateLimiter;->mRateLimiterDisabled:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_13

    .line 177
    sget-object p0, Landroid/os/profiling/RateLimiter;->TAG:Ljava/lang/String;

    const-string p1, "Rate limiter disabled, request allowed."

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 178
    monitor-exit p3

    return v1

    :catchall_11
    move-exception p0

    goto :goto_5b

    .line 180
    :cond_13
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_25

    .line 182
    sget-object p0, Landroid/os/profiling/RateLimiter;->TAG:Ljava/lang/String;

    const-string p1, "Data loading in progress or failed, request denied."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    monitor-exit p3

    const/4 p0, 0x2

    return p0

    .line 185
    :cond_25
    invoke-direct {p0, p2}, Landroid/os/profiling/RateLimiter;->getCostForProfiling(I)I

    move-result p2

    .line 186
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 187
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsHour:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    invoke-virtual {v0, p1, p2, v2, v3}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->isProfilingAllowed(IIJ)I

    move-result v0

    if-nez v0, :cond_3b

    .line 189
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsDay:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    invoke-virtual {v0, p1, p2, v2, v3}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->isProfilingAllowed(IIJ)I

    move-result v0

    :cond_3b
    if-nez v0, :cond_43

    .line 192
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsWeek:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    invoke-virtual {v0, p1, p2, v2, v3}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->isProfilingAllowed(IIJ)I

    move-result v0

    :cond_43
    if-nez v0, :cond_59

    .line 195
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsHour:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    invoke-virtual {v0, p1, p2, v2, v3}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->add(IIJ)V

    .line 196
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsDay:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    invoke-virtual {v0, p1, p2, v2, v3}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->add(IIJ)V

    .line 197
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsWeek:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    invoke-virtual {v0, p1, p2, v2, v3}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->add(IIJ)V

    .line 198
    invoke-virtual {p0}, Landroid/os/profiling/RateLimiter;->maybePersistToDisk()V

    .line 199
    monitor-exit p3

    return v1

    .line 201
    :cond_59
    monitor-exit p3

    return v0

    .line 202
    :goto_5b
    monitor-exit p3
    :try_end_5c
    .catchall {:try_start_3 .. :try_end_5c} :catchall_11

    throw p0
.end method

.method maybePersistToDisk()V
    .registers 5

    .line 230
    iget-boolean v0, p0, Landroid/os/profiling/RateLimiter;->mPersistScheduled:Z

    if-eqz v0, :cond_5

    return-void

    .line 235
    :cond_5
    iget-wide v0, p0, Landroid/os/profiling/RateLimiter;->mPersistToDiskFrequency:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_3f

    .line 236
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Landroid/os/profiling/RateLimiter;->mLastPersistedTimestampMs:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Landroid/os/profiling/RateLimiter;->mPersistToDiskFrequency:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1b

    goto :goto_3f

    .line 243
    :cond_1b
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_26

    .line 244
    new-instance v0, Landroid/os/profiling/RateLimiter$1;

    invoke-direct {v0, p0}, Landroid/os/profiling/RateLimiter$1;-><init>(Landroid/os/profiling/RateLimiter;)V

    iput-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistRunnable:Ljava/lang/Runnable;

    :cond_26
    const/4 v0, 0x1

    .line 252
    iput-boolean v0, p0, Landroid/os/profiling/RateLimiter;->mPersistScheduled:Z

    .line 253
    iget-wide v0, p0, Landroid/os/profiling/RateLimiter;->mLastPersistedTimestampMs:J

    iget-wide v2, p0, Landroid/os/profiling/RateLimiter;->mPersistToDiskFrequency:J

    add-long/2addr v0, v2

    .line 254
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 255
    iget-object v2, p0, Landroid/os/profiling/RateLimiter;->mHandlerCallback:Landroid/os/profiling/RateLimiter$HandlerCallback;

    invoke-interface {v2}, Landroid/os/profiling/RateLimiter$HandlerCallback;->obtainHandler()Landroid/os/Handler;

    move-result-object v2

    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mPersistRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_42

    .line 240
    :cond_3f
    :goto_3f
    invoke-virtual {p0}, Landroid/os/profiling/RateLimiter;->persistToDisk()V

    :goto_42
    return-void
.end method

.method public maybeUpdateConfigs(Landroid/provider/DeviceConfig$Properties;)V
    .registers 6

    .line 496
    const-string v0, "persist_to_disk_frequency_ms"

    iget-wide v1, p0, Landroid/os/profiling/RateLimiter;->mPersistToDiskFrequency:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Landroid/os/profiling/RateLimiter;->mPersistToDiskFrequency:J

    .line 498
    const-string v0, "cost_java_heap_dump"

    iget v1, p0, Landroid/os/profiling/RateLimiter;->mCostJavaHeapDump:I

    invoke-virtual {p1, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/os/profiling/RateLimiter;->mCostJavaHeapDump:I

    .line 500
    const-string v0, "cost_heap_profile"

    iget v1, p0, Landroid/os/profiling/RateLimiter;->mCostHeapProfile:I

    invoke-virtual {p1, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/os/profiling/RateLimiter;->mCostHeapProfile:I

    .line 502
    const-string v0, "cost_stack_sampling"

    iget v1, p0, Landroid/os/profiling/RateLimiter;->mCostStackSampling:I

    invoke-virtual {p1, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/os/profiling/RateLimiter;->mCostStackSampling:I

    .line 504
    const-string v0, "cost_system_trace"

    iget v1, p0, Landroid/os/profiling/RateLimiter;->mCostSystemTrace:I

    invoke-virtual {p1, v0, v1}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Landroid/os/profiling/RateLimiter;->mCostSystemTrace:I

    .line 509
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsHour:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    .line 510
    const-string v1, "max_cost_system_1_hour"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "max_cost_process_1_hour"

    .line 511
    invoke-virtual {p1, v3, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 509
    invoke-virtual {v0, v1, v3}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->maybeUpdateMaxCosts(II)V

    .line 512
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsDay:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    const-string v1, "max_cost_system_24_hour"

    .line 513
    invoke-virtual {p1, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v3, "max_cost_process_24_hour"

    .line 514
    invoke-virtual {p1, v3, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 512
    invoke-virtual {v0, v1, v3}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->maybeUpdateMaxCosts(II)V

    .line 515
    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsWeek:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    const-string v0, "max_cost_system_7_day"

    .line 516
    invoke-virtual {p1, v0, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v1, "max_cost_process_7_day"

    .line 517
    invoke-virtual {p1, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 515
    invoke-virtual {p0, v0, p1}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->maybeUpdateMaxCosts(II)V

    return-void
.end method

.method public maybeUpdateRateLimiterDisabled(Landroid/provider/DeviceConfig$Properties;)V
    .registers 5

    .line 483
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 484
    :try_start_3
    const-string v1, "rate_limiter.disabled"

    iget-boolean v2, p0, Landroid/os/profiling/RateLimiter;->mRateLimiterDisabled:Z

    invoke-virtual {p1, v1, v2}, Landroid/provider/DeviceConfig$Properties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Landroid/os/profiling/RateLimiter;->mRateLimiterDisabled:Z

    .line 486
    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public persistToDisk()V
    .registers 3

    .line 267
    :try_start_0
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    if-nez v0, :cond_b

    .line 269
    invoke-virtual {p0}, Landroid/os/profiling/RateLimiter;->setupPersistFiles()Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 276
    :cond_b
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_18

    .line 278
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_4b

    .line 286
    :cond_18
    iget-object v0, p0, Landroid/os/profiling/RateLimiter;->mPastRunsWeek:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    invoke-virtual {v0}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->cleanUpOldRecords()V

    .line 290
    invoke-static {}, Landroid/os/RateLimiterRecordsWrapper;->newBuilder()Landroid/os/RateLimiterRecordsWrapper$Builder;

    move-result-object v0

    iget-object v1, p0, Landroid/os/profiling/RateLimiter;->mPastRunsWeek:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    .line 291
    invoke-virtual {v1}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->toProto()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/RateLimiterRecordsWrapper$Builder;->setRecords(Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;)Landroid/os/RateLimiterRecordsWrapper$Builder;

    move-result-object v0

    .line 292
    invoke-virtual {v0}, Lcom/google/protobuf/GeneratedMessageLite$Builder;->build()Lcom/google/protobuf/GeneratedMessageLite;

    move-result-object v0

    check-cast v0, Landroid/os/RateLimiterRecordsWrapper;

    .line 295
    invoke-virtual {v0}, Lcom/google/protobuf/AbstractMessageLite;->toByteArray()[B

    move-result-object v0

    .line 296
    new-instance v1, Landroid/util/AtomicFile;

    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    invoke-direct {v1, p0}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 299
    :try_start_3c
    invoke-virtual {v1}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    move-result-object p0
    :try_end_40
    .catch Ljava/io/IOException; {:try_start_3c .. :try_end_40} :catch_47

    .line 300
    :try_start_40
    invoke-virtual {p0, v0}, Ljava/io/FileOutputStream;->write([B)V

    .line 301
    invoke-virtual {v1, p0}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_46} :catch_48

    goto :goto_4b

    :catch_47
    const/4 p0, 0x0

    .line 304
    :catch_48
    invoke-virtual {v1, p0}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    :catch_4b
    :goto_4b
    return-void
.end method

.method public setupFromPersistedData()V
    .registers 12

    const/4 v0, 0x0

    .line 316
    :try_start_1
    invoke-virtual {p0}, Landroid/os/profiling/RateLimiter;->setupPersistFiles()Z

    move-result v1

    if-nez v1, :cond_d

    .line 320
    iget-object v1, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_c
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_c} :catch_d0

    return-void

    .line 332
    :cond_d
    :try_start_d
    iget-object v1, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1c

    .line 336
    iget-object v1, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V
    :try_end_1b
    .catch Ljava/lang/SecurityException; {:try_start_d .. :try_end_1b} :catch_ca

    return-void

    .line 347
    :cond_1c
    new-instance v1, Landroid/util/AtomicFile;

    iget-object v3, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    invoke-direct {v1, v3}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 350
    :try_start_23
    invoke-virtual {v1}, Landroid/util/AtomicFile;->readFully()[B

    move-result-object v1
    :try_end_27
    .catch Ljava/io/IOException; {:try_start_23 .. :try_end_27} :catch_b8

    .line 366
    array-length v3, v1

    if-nez v3, :cond_30

    .line 370
    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 377
    :cond_30
    :try_start_30
    invoke-static {v1}, Landroid/os/RateLimiterRecordsWrapper;->parseFrom([B)Landroid/os/RateLimiterRecordsWrapper;

    move-result-object v1
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_34} :catch_a6

    .line 394
    invoke-virtual {v1}, Landroid/os/RateLimiterRecordsWrapper;->getRecords()Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;

    move-result-object v1

    .line 395
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 396
    :goto_3c
    invoke-virtual {v1}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->getEntriesCount()I

    move-result v5

    if-ge v0, v5, :cond_a0

    .line 398
    invoke-virtual {v1, v0}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper;->getEntries(I)Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;

    move-result-object v5

    .line 400
    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getTimestamp()J

    move-result-wide v6

    iget-object v8, p0, Landroid/os/profiling/RateLimiter;->mPastRunsHour:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    iget-wide v9, v8, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTimeRangeMs:J

    sub-long v9, v3, v9

    cmp-long v6, v6, v9

    if-lez v6, :cond_63

    .line 401
    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getUid()I

    move-result v6

    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getCost()I

    move-result v7

    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getTimestamp()J

    move-result-wide v9

    invoke-virtual {v8, v6, v7, v9, v10}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->add(IIJ)V

    .line 403
    :cond_63
    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getTimestamp()J

    move-result-wide v6

    iget-object v8, p0, Landroid/os/profiling/RateLimiter;->mPastRunsDay:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    iget-wide v9, v8, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTimeRangeMs:J

    sub-long v9, v3, v9

    cmp-long v6, v6, v9

    if-lez v6, :cond_80

    .line 404
    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getUid()I

    move-result v6

    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getCost()I

    move-result v7

    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getTimestamp()J

    move-result-wide v9

    invoke-virtual {v8, v6, v7, v9, v10}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->add(IIJ)V

    .line 406
    :cond_80
    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getTimestamp()J

    move-result-wide v6

    iget-object v8, p0, Landroid/os/profiling/RateLimiter;->mPastRunsWeek:Landroid/os/profiling/RateLimiter$EntryGroupWrapper;

    iget-wide v9, v8, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->mTimeRangeMs:J

    sub-long v9, v3, v9

    cmp-long v6, v6, v9

    if-lez v6, :cond_9d

    .line 407
    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getUid()I

    move-result v6

    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getCost()I

    move-result v7

    invoke-virtual {v5}, Landroid/os/RateLimiterRecordsWrapper$EntryGroupWrapper$Entry;->getTimestamp()J

    move-result-wide v9

    invoke-virtual {v8, v6, v7, v9, v10}, Landroid/os/profiling/RateLimiter$EntryGroupWrapper;->add(IIJ)V

    :cond_9d
    add-int/lit8 v0, v0, 0x1

    goto :goto_3c

    .line 412
    :cond_a0
    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 381
    :catch_a6
    invoke-virtual {p0}, Landroid/os/profiling/RateLimiter;->handleBadFile()Z

    move-result v1

    if-eqz v1, :cond_b2

    .line 383
    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_b7

    .line 386
    :cond_b2
    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :goto_b7
    return-void

    .line 355
    :catch_b8
    invoke-virtual {p0}, Landroid/os/profiling/RateLimiter;->handleBadFile()Z

    move-result v1

    if-eqz v1, :cond_c4

    .line 357
    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    goto :goto_c9

    .line 360
    :cond_c4
    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :goto_c9
    return-void

    .line 342
    :catch_ca
    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void

    .line 326
    :catch_d0
    iget-object p0, p0, Landroid/os/profiling/RateLimiter;->mDataLoaded:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method public setupPersistFiles()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 538
    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v0

    .line 539
    new-instance v1, Ljava/io/File;

    const-string v2, "system"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 540
    new-instance v0, Ljava/io/File;

    const-string v2, "profiling_rate_limiter_store"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistStoreDir:Ljava/io/File;

    .line 541
    invoke-static {v0}, Landroid/os/profiling/RateLimiter;->createDir(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_27

    .line 542
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Landroid/os/profiling/RateLimiter;->mPersistStoreDir:Ljava/io/File;

    const-string v2, "profiling_rate_limiter_info"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Landroid/os/profiling/RateLimiter;->mPersistFile:Ljava/io/File;

    const/4 p0, 0x1

    return p0

    :cond_27
    const/4 p0, 0x0

    return p0
.end method
