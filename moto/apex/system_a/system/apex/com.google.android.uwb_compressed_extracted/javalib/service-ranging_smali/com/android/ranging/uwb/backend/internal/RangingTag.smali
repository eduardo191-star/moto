.class public Lcom/android/ranging/uwb/backend/internal/RangingTag;
.super Lcom/android/ranging/uwb/backend/internal/RangingDevice;
.source "RangingTag.java"


# direct methods
.method public static synthetic $r8$lambda$UHOBN9U1AqoebufbBvAR63CLL-8(Lcom/android/ranging/uwb/backend/internal/RangingTag;Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/ranging/uwb/backend/internal/RangingTag;->lambda$startRanging$0(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    return-void
.end method

.method public static synthetic $r8$lambda$V3IIXiyKt6Il-B9Jr0h6fQjEzzE(Lcom/android/ranging/uwb/backend/internal/RangingTag;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/ranging/uwb/backend/internal/RangingTag;->lambda$startRanging$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$kpWZlZ873Fg-5du5jeU6oLwlzRE(Lcom/android/ranging/uwb/backend/internal/RangingTag;Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingTag;->lambda$startRanging$1(Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V

    return-void
.end method

.method constructor <init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V
    .registers 5

    .line 43
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;-><init>(Landroid/uwb/UwbManager;Ljava/util/concurrent/ExecutorService;Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)V

    return-void
.end method

.method private synthetic lambda$startRanging$0(Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V
    .registers 5

    .line 104
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mChipId:Ljava/lang/String;

    .line 111
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbManager:Landroid/uwb/UwbManager;

    if-eqz v0, :cond_16

    .line 106
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mSystemCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 108
    invoke-virtual {p0, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->convertCallback(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)Landroid/uwb/RangingSession$Callback;

    move-result-object p2

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mChipId:Ljava/lang/String;

    .line 105
    invoke-virtual {v1, p1, v0, p2, p0}, Landroid/uwb/UwbManager;->openRangingSession(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;Ljava/lang/String;)Landroid/os/CancellationSignal;

    return-void

    .line 112
    :cond_16
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mSystemCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 114
    invoke-virtual {p0, p2}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->convertCallback(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)Landroid/uwb/RangingSession$Callback;

    move-result-object p0

    .line 111
    invoke-virtual {v1, p1, v0, p0}, Landroid/uwb/UwbManager;->openRangingSession(Landroid/os/PersistableBundle;Ljava/util/concurrent/Executor;Landroid/uwb/RangingSession$Callback;)Landroid/os/CancellationSignal;

    return-void
.end method

.method private synthetic lambda$startRanging$1(Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V
    .registers 2

    .line 137
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    .line 138
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;->toBundle()Landroid/os/PersistableBundle;

    move-result-object p1

    .line 137
    invoke-virtual {p0, p1}, Landroid/uwb/RangingSession;->updateRangingRoundsDtTag(Landroid/os/PersistableBundle;)V

    return-void
.end method

.method private synthetic lambda$startRanging$2()V
    .registers 2

    .line 146
    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingSession:Landroid/uwb/RangingSession;

    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    invoke-virtual {p0, v0}, Landroid/uwb/RangingSession;->start(Landroid/os/PersistableBundle;)V

    return-void
.end method


# virtual methods
.method protected getOpenSessionParams()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;
    .registers 4

    .line 48
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v0

    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mUwbFeatureFlags:Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    const/4 v2, 0x2

    .line 50
    invoke-static {v2, v0, v1, p0}, Lcom/android/ranging/uwb/backend/internal/ConfigurationManager;->createOpenSessionParams(ILcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/RangingParameters;Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;)Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    .line 55
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->toBuilder()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;

    move-result-object p0

    .line 57
    invoke-virtual {p0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams$Builder;->build()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object p0

    return-object p0
.end method

.method protected hashSessionId(Lcom/android/ranging/uwb/backend/internal/RangingParameters;)I
    .registers 2

    .line 63
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object p1

    iget-object p0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    invoke-static {p1, p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->calculateHashedSessionId(Lcom/android/ranging/uwb/backend/internal/UwbAddress;Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;)I

    move-result p0

    return p0
.end method

.method public setComplexChannel(Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;)V
    .registers 2

    .line 77
    iput-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;

    return-void
.end method

.method public declared-synchronized startRanging(Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)I
    .registers 8

    monitor-enter p0

    .line 86
    :try_start_1
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mComplexChannel:Lcom/android/ranging/uwb/backend/internal/UwbComplexChannel;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5c

    const/4 v1, 0x2

    if-nez v0, :cond_8

    .line 87
    monitor-exit p0

    return v1

    .line 89
    :cond_8
    :try_start_8
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->isAlive()Z

    move-result v0
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_5c

    if-eqz v0, :cond_11

    .line 90
    monitor-exit p0

    const/4 p0, 0x3

    return p0

    .line 93
    :cond_11
    :try_start_11
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->getLocalAddress()Lcom/android/ranging/uwb/backend/internal/UwbAddress;

    move-result-object v0
    :try_end_15
    .catchall {:try_start_11 .. :try_end_15} :catchall_5c

    if-nez v0, :cond_19

    .line 94
    monitor-exit p0

    return v1

    .line 97
    :cond_19
    :try_start_19
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/RangingParameters;->getUwbRangeDataNtfConfig()Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    move-result-object v0

    iput-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mLastNtfConfig:Lcom/android/ranging/uwb/backend/internal/UwbRangeDataNtfConfig;

    .line 98
    invoke-virtual {p0}, Lcom/android/ranging/uwb/backend/internal/RangingTag;->getOpenSessionParams()Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;

    move-result-object v0

    .line 99
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->printStartRangingParameters(Landroid/os/PersistableBundle;)V

    .line 101
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v2, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda0;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingTag;Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;Lcom/android/ranging/uwb/backend/internal/RangingSessionCallback;)V

    const-string p1, "Open session"

    .line 102
    invoke-virtual {v1, v2, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p1

    .line 119
    iget-object v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-virtual {v1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->getResult()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    const/4 v2, 0x0

    if-eqz p1, :cond_b6

    if-eqz v1, :cond_b6

    .line 120
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_4d

    goto :goto_b6

    .line 124
    :cond_4d
    iget-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingParameters:Lcom/android/ranging/uwb/backend/internal/RangingParameters;

    check-cast p1, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;

    .line 125
    invoke-virtual {p1}, Lcom/android/ranging/uwb/backend/internal/DtTagParameters;->getRangingRoundIndexes()[B

    move-result-object p1

    const/4 v1, 0x1

    if-eqz p1, :cond_5e

    .line 126
    array-length v3, p1

    if-nez v3, :cond_62

    goto :goto_5e

    :catchall_5c
    move-exception p1

    goto :goto_b8

    .line 127
    :cond_5e
    :goto_5e
    new-array p1, v1, [B

    aput-byte v2, p1, v2

    .line 129
    :cond_62
    new-instance v3, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    invoke-direct {v3}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;-><init>()V

    .line 131
    invoke-virtual {v0}, Lcom/android/x/ranging/com/google/uwb/support/fira/FiraOpenSessionParams;->getSessionId()I

    move-result v0

    int-to-long v4, v0

    invoke-virtual {v3, v4, v5}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setSessionId(J)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object v0

    array-length v3, p1

    .line 132
    invoke-virtual {v0, v3}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setNoOfRangingRounds(I)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object v0

    .line 133
    invoke-virtual {v0, p1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->setRangingRoundIndexes([B)Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;

    move-result-object p1

    .line 134
    invoke-virtual {p1}, Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate$Builder;->build()Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;

    move-result-object p1

    .line 135
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v3, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, p1}, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda1;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingTag;Lcom/android/x/ranging/com/google/uwb/support/dltdoa/DlTDoARangingRoundsUpdate;)V

    const-string p1, "Update ranging rounds for DT Tag"

    .line 136
    invoke-virtual {v0, v3, p1}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_93

    .line 141
    const-string p1, "UwbBackend"

    const-string v0, "Failed to update ranging rounds for DT Tag."

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    :cond_93
    iget-object p1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    new-instance v0, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/ranging/uwb/backend/internal/RangingTag$$ExternalSyntheticLambda2;-><init>(Lcom/android/ranging/uwb/backend/internal/RangingTag;)V

    const-string v3, "Start ranging"

    .line 145
    invoke-virtual {p1, v0, v3}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->execOperation(Ljava/lang/Runnable;Ljava/lang/String;)Z

    move-result p1

    .line 148
    iget-object v0, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mOpAsyncCallbackRunner:Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;

    invoke-virtual {v0}, Lcom/android/ranging/uwb/backend/internal/OpAsyncCallbackRunner;->getResult()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    if-eqz p1, :cond_b4

    if-eqz v0, :cond_b4

    .line 149
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_b4

    .line 150
    iput-boolean v1, p0, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->mRangingReportedAllowed:Z
    :try_end_b4
    .catchall {:try_start_19 .. :try_end_b4} :catchall_5c

    .line 152
    :cond_b4
    monitor-exit p0

    return v2

    .line 121
    :cond_b6
    :goto_b6
    monitor-exit p0

    return v2

    :goto_b8
    :try_start_b8
    monitor-exit p0
    :try_end_b9
    .catchall {:try_start_b8 .. :try_end_b9} :catchall_5c

    throw p1
.end method

.method public declared-synchronized stopRanging()I
    .registers 2

    monitor-enter p0

    .line 157
    :try_start_1
    invoke-super {p0}, Lcom/android/ranging/uwb/backend/internal/RangingDevice;->stopRanging()I

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_7

    .line 158
    monitor-exit p0

    return v0

    :catchall_7
    move-exception v0

    :try_start_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_8 .. :try_end_9} :catchall_7

    throw v0
.end method
