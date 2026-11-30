.class public Landroid/os/PerformanceHintManager$Session;
.super Ljava/lang/Object;
.source "PerformanceHintManager.java"

# interfaces
.implements Ljava/io/Closeable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/PerformanceHintManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Session"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/os/PerformanceHintManager$Session$Hint;
    }
.end annotation


# static fields
.field public static final blacklist CPU_LOAD_DOWN:I = 0x1

.field public static final blacklist CPU_LOAD_RESET:I = 0x2

.field public static final blacklist CPU_LOAD_RESUME:I = 0x3

.field public static final blacklist CPU_LOAD_UP:I = 0x0

.field public static final blacklist GPU_LOAD_DOWN:I = 0x6

.field public static final blacklist GPU_LOAD_RESET:I = 0x7

.field public static final blacklist GPU_LOAD_UP:I = 0x5


# instance fields
.field private blacklist mNativeSessionPtr:J


# direct methods
.method public constructor blacklist <init>(J)V
    .registers 3
    .param p1, "nativeSessionPtr"    # J

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    iput-wide p1, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    .line 114
    return-void
.end method


# virtual methods
.method public whitelist test-api close()V
    .registers 5

    .line 240
    iget-wide v0, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_f

    .line 241
    iget-wide v0, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    invoke-static {v0, v1}, Landroid/os/PerformanceHintManager;->-$$Nest$smnativeCloseSession(J)V

    .line 242
    iput-wide v2, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    .line 244
    :cond_f
    return-void
.end method

.method protected whitelist test-api finalize()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 201
    :try_start_0
    invoke-virtual {p0}, Landroid/os/PerformanceHintManager$Session;->close()V
    :try_end_3
    .catchall {:try_start_0 .. :try_end_3} :catchall_8

    .line 203
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 204
    nop

    .line 205
    return-void

    .line 203
    :catchall_8
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 204
    throw v0
.end method

.method public blacklist getThreadIds()[I
    .registers 3

    .line 305
    iget-wide v0, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    invoke-static {v0, v1}, Landroid/os/PerformanceHintManager;->-$$Nest$smnativeGetThreadIds(J)[I

    move-result-object v0

    return-object v0
.end method

.method public whitelist reportActualWorkDuration(J)V
    .registers 5
    .param p1, "actualDurationNanos"    # J

    .line 229
    long-to-float v0, p1

    const-string/jumbo v1, "the actual duration should be positive."

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentPositive(FLjava/lang/String;)F

    .line 231
    iget-wide v0, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    invoke-static {v0, v1, p1, p2}, Landroid/os/PerformanceHintManager;->-$$Nest$smnativeReportActualWorkDuration(JJ)V

    .line 232
    return-void
.end method

.method public whitelist reportActualWorkDuration(Landroid/os/WorkDuration;)V
    .registers 13
    .param p1, "workDuration"    # Landroid/os/WorkDuration;

    .line 323
    iget-wide v0, p1, Landroid/os/WorkDuration;->mWorkPeriodStartTimestampNanos:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_54

    .line 327
    iget-wide v0, p1, Landroid/os/WorkDuration;->mActualTotalDurationNanos:J

    cmp-long v0, v0, v2

    if-lez v0, :cond_4b

    .line 331
    iget-wide v0, p1, Landroid/os/WorkDuration;->mActualCpuDurationNanos:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_42

    .line 335
    iget-wide v0, p1, Landroid/os/WorkDuration;->mActualGpuDurationNanos:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_39

    .line 339
    iget-wide v0, p1, Landroid/os/WorkDuration;->mActualCpuDurationNanos:J

    iget-wide v4, p1, Landroid/os/WorkDuration;->mActualGpuDurationNanos:J

    add-long/2addr v0, v4

    cmp-long v0, v0, v2

    if-lez v0, :cond_31

    .line 344
    iget-wide v1, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    iget-wide v3, p1, Landroid/os/WorkDuration;->mWorkPeriodStartTimestampNanos:J

    iget-wide v5, p1, Landroid/os/WorkDuration;->mActualTotalDurationNanos:J

    iget-wide v7, p1, Landroid/os/WorkDuration;->mActualCpuDurationNanos:J

    iget-wide v9, p1, Landroid/os/WorkDuration;->mActualGpuDurationNanos:J

    invoke-static/range {v1 .. v10}, Landroid/os/PerformanceHintManager;->-$$Nest$smnativeReportActualWorkDuration(JJJJJ)V

    .line 348
    return-void

    .line 340
    :cond_31
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "either the actual CPU duration or the actual GPU duration should be greaterthan zero."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 336
    :cond_39
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "the actual GPU duration should be greater than or equal to zero."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 332
    :cond_42
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "the actual CPU duration should be greater than or equal to zero."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 328
    :cond_4b
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "the actual total duration should be greater than zero."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 324
    :cond_54
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "the work period start timestamp should be greater than zero."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist sendHint(I)V
    .registers 4
    .param p1, "hint"    # I

    .line 255
    int-to-float v0, p1

    const-string/jumbo v1, "the hint ID should be at least zero."

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentNonNegative(FLjava/lang/String;)F

    .line 258
    :try_start_7
    iget-wide v0, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    invoke-static {v0, v1, p1}, Landroid/os/PerformanceHintManager;->-$$Nest$smnativeSendHint(JI)V
    :try_end_c
    .catchall {:try_start_7 .. :try_end_c} :catchall_11

    .line 260
    invoke-static {p0}, Ljava/lang/ref/Reference;->reachabilityFence(Ljava/lang/Object;)V

    .line 261
    nop

    .line 262
    return-void

    .line 260
    :catchall_11
    move-exception v0

    invoke-static {p0}, Ljava/lang/ref/Reference;->reachabilityFence(Ljava/lang/Object;)V

    .line 261
    throw v0
.end method

.method public whitelist setPreferPowerEfficiency(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .line 272
    iget-wide v0, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    invoke-static {v0, v1, p1}, Landroid/os/PerformanceHintManager;->-$$Nest$smnativeSetPreferPowerEfficiency(JZ)V

    .line 273
    return-void
.end method

.method public whitelist setThreads([I)V
    .registers 6
    .param p1, "tids"    # [I

    .line 288
    iget-wide v0, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-nez v0, :cond_9

    .line 289
    return-void

    .line 291
    :cond_9
    const-string/jumbo v0, "tids cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 292
    array-length v0, p1

    if-eqz v0, :cond_18

    .line 295
    iget-wide v0, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    invoke-static {v0, v1, p1}, Landroid/os/PerformanceHintManager;->-$$Nest$smnativeSetThreads(J[I)V

    .line 296
    return-void

    .line 293
    :cond_18
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Thread id list can\'t be empty."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist updateTargetWorkDuration(J)V
    .registers 5
    .param p1, "targetDurationNanos"    # J

    .line 213
    long-to-float v0, p1

    const-string/jumbo v1, "the hint target duration should be positive."

    invoke-static {v0, v1}, Lcom/android/internal/util/Preconditions;->checkArgumentPositive(FLjava/lang/String;)F

    .line 215
    iget-wide v0, p0, Landroid/os/PerformanceHintManager$Session;->mNativeSessionPtr:J

    invoke-static {v0, v1, p1, p2}, Landroid/os/PerformanceHintManager;->-$$Nest$smnativeUpdateTargetWorkDuration(JJ)V

    .line 216
    return-void
.end method
