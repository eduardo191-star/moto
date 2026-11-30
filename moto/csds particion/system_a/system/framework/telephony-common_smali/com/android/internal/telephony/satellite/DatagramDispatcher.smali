.class public Lcom/android/internal/telephony/satellite/DatagramDispatcher;
.super Landroid/os/Handler;
.source "DatagramDispatcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;,
        Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;
    }
.end annotation


# static fields
.field private static final blacklist TIMEOUT_DATAGRAM_DELAY_IN_DEMO_MODE:Ljava/lang/Long;

.field private static blacklist mNextDatagramId:Ljava/util/concurrent/atomic/AtomicLong;

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/DatagramDispatcher;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# instance fields
.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDemoTimeoutDuration:J

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIsAligned:Z

.field private blacklist mIsDemoMode:Z

.field private blacklist mLastSendRequestDatagramType:I

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mPersistentLogger:Landroid/telephony/PersistentLogger;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mSendSatelliteDatagramRequest:Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

.field private blacklist mSendingDatagramInProgress:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private final blacklist mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mShouldSendDatagramToModemInDemoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private blacklist mWaitTimeForDatagramSendingForLastMessageResponse:J

.field private blacklist mWaitTimeForDatagramSendingResponse:J


# direct methods
.method public static synthetic blacklist $r8$lambda$yVNEDUTzdfpOei2ojryNrcANNKY(J)J
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->lambda$sendSatelliteDatagram$0(J)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic blacklist -$$Nest$mplogd(Lcom/android/internal/telephony/satellite/DatagramDispatcher;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 72
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0xa

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    sput-object v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->TIMEOUT_DATAGRAM_DELAY_IN_DEMO_MODE:Ljava/lang/Long;

    .line 84
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mNextDatagramId:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method protected constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/DatagramController;)V
    .registers 9
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4    # Lcom/android/internal/telephony/satellite/DatagramController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 155
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 p2, 0x0

    .line 80
    iput-boolean p2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    .line 81
    iput-boolean p2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsAligned:Z

    const/4 v0, 0x0

    .line 82
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendSatelliteDatagramRequest:Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    .line 86
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mShouldSendDatagramToModemInDemoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 88
    new-instance v1, Ljava/lang/Object;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    .line 89
    sget-object v2, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->TIMEOUT_DATAGRAM_DELAY_IN_DEMO_MODE:Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDemoTimeoutDuration:J

    .line 98
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    .line 106
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    .line 112
    iput p2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLastSendRequestDatagramType:I

    .line 114
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 156
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mContext:Landroid/content/Context;

    .line 157
    iput-object p3, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 158
    iput-object p4, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    .line 159
    invoke-static {}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->getInstance()Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    move-result-object p4

    iput-object p4, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    .line 160
    invoke-static {}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->getInstance()Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p4

    iput-object p4, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    .line 161
    invoke-direct {p0, p1, p3}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result p3

    if-eqz p3, :cond_51

    .line 162
    new-instance p3, Landroid/telephony/PersistentLogger;

    .line 163
    invoke-static {p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object p1

    invoke-direct {p3, p1}, Landroid/telephony/PersistentLogger;-><init>(Landroid/telephony/PersistentLoggerBackend;)V

    iput-object p3, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 166
    :cond_51
    monitor-enter v1

    .line 167
    :try_start_52
    iput-boolean p2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    .line 168
    monitor-exit v1
    :try_end_55
    .catchall {:try_start_52 .. :try_end_55} :catchall_62

    .line 169
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getWaitForDatagramSendingResponseTimeoutMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mWaitTimeForDatagramSendingResponse:J

    .line 171
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getWaitForDatagramSendingResponseForLastMessageTimeoutMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mWaitTimeForDatagramSendingForLastMessageResponse:J

    return-void

    :catchall_62
    move-exception p0

    .line 168
    :try_start_63
    monitor-exit v1
    :try_end_64
    .catchall {:try_start_63 .. :try_end_64} :catchall_62

    throw p0
.end method

.method private blacklist abortSendingPendingDatagrams(II)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 583
    const-string p1, "abortSendingPendingDatagrams()"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    .line 584
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sendErrorCodeAndCleanupPendingDatagrams(Ljava/util/LinkedHashMap;I)V

    .line 585
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sendErrorCodeAndCleanupPendingDatagrams(Ljava/util/LinkedHashMap;I)V

    return-void
.end method

.method private blacklist cleanUpResources()V
    .registers 15
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 687
    const-string v0, "cleanUpResources"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 688
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    .line 689
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v1

    if-lez v1, :cond_1f

    .line 690
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v4, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLastSendRequestDatagramType:I

    .line 693
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v6

    const/16 v7, 0xf

    const v3, 0x7fffffff

    const/4 v5, 0x3

    .line 690
    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 695
    :cond_1f
    iget-object v8, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v10, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLastSendRequestDatagramType:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const v9, 0x7fffffff

    const/4 v11, 0x0

    invoke-virtual/range {v8 .. v13}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    const v1, 0x7fffffff

    const/16 v2, 0xf

    .line 699
    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->abortSendingPendingDatagrams(II)V

    .line 702
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->stopSatelliteAlignedTimer()V

    .line 703
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->stopDatagramWaitForConnectedStateTimer()V

    .line 704
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->stopWaitForDatagramSendingResponseTimer()V

    .line 705
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->stopWaitForSimulatedPollDatagramsDelayTimer()V

    .line 706
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    const/4 v1, 0x0

    .line 707
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendSatelliteDatagramRequest:Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    .line 708
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsAligned:Z

    .line 709
    iput v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLastSendRequestDatagramType:I

    return-void
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/satellite/DatagramDispatcher;
    .registers 1

    .line 137
    sget-object v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sInstance:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    if-nez v0, :cond_9

    .line 138
    const-string v0, "DatagramDispatcher was not yet initialized."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->loge(Ljava/lang/String;)V

    .line 140
    :cond_9
    sget-object v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sInstance:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    return-object v0
.end method

.method private blacklist getWaitForDatagramSendingResponseForLastMessageTimeoutMillis()J
    .registers 3

    .line 806
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e013f

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private blacklist getWaitForDatagramSendingResponseTimeoutMillis()J
    .registers 3

    .line 801
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0140

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private blacklist handleEventDatagramWaitForConnectedStateTimedOut(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V
    .registers 15
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 765
    const-string v0, "Timed out to wait for satellite connected before sending datagrams"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogw(Ljava/lang/String;)V

    .line 766
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 768
    :try_start_8
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v3, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    .line 771
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v5

    const/16 v6, 0x12

    const v2, 0x7fffffff

    const/4 v4, 0x3

    .line 768
    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 773
    iget-object v7, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v9, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const v8, 0x7fffffff

    const/4 v10, 0x0

    invoke-virtual/range {v7 .. v12}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    const p1, 0x7fffffff

    const/16 v1, 0x12

    .line 777
    invoke-direct {p0, p1, v1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->abortSendingPendingDatagrams(II)V

    .line 779
    monitor-exit v0

    return-void

    :catchall_30
    move-exception p0

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_8 .. :try_end_32} :catchall_30

    throw p0
.end method

.method private blacklist handleEventSatelliteAligned()V
    .registers 4

    .line 464
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->isSatelliteAlignedTimerStarted()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 465
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->stopSatelliteAlignedTimer()V

    .line 467
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendSatelliteDatagramRequest:Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    if-nez v0, :cond_13

    .line 468
    const-string v0, "handleEventSatelliteAligned: mSendSatelliteDatagramRequest is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->ploge(Ljava/lang/String;)V

    goto :goto_2d

    .line 470
    :cond_13
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    const/4 v2, 0x1

    .line 472
    iput-boolean v2, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->skipCheckingSatelliteAligned:Z

    const/4 v1, 0x2

    .line 473
    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x0

    .line 475
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendSatelliteDatagramRequest:Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    .line 476
    invoke-static {v0, v1, v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 477
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 478
    const-string v0, "handleEventSatelliteAligned: EVENT_SEND_SATELLITE_DATAGRAM_DONE"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    :cond_2d
    :goto_2d
    return-void
.end method

.method private blacklist handleEventSatelliteAlignedTimeout(Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 485
    const-string v0, "handleEventSatelliteAlignedTimeout"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 486
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendSatelliteDatagramRequest:Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    .line 487
    new-instance v1, Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    const/16 v2, 0x12

    invoke-direct {v1, v2}, Landroid/telephony/satellite/SatelliteManager$SatelliteException;-><init>(I)V

    const/4 v2, 0x2

    .line 490
    invoke-virtual {p0, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 491
    invoke-static {p0, v0, v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 492
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private blacklist handleEventWaitForDatagramSendingResponseTimedOut(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V
    .registers 16
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 823
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 824
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Timed out to wait for the response of the request to send the datagram "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramId:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogw(Ljava/lang/String;)V

    .line 828
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object v1

    const/4 v2, 0x6

    .line 829
    invoke-virtual {p0, v2, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    .line 828
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->abortSendingSatelliteDatagrams(Landroid/os/Message;)V

    const/4 v1, 0x0

    .line 830
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    .line 833
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v3, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->subId:I

    iget v4, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    .line 835
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v6

    const/16 v7, 0x18

    const/4 v5, 0x3

    .line 833
    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 836
    iget-object v8, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v9, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->subId:I

    iget v10, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x0

    invoke-virtual/range {v8 .. v13}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 842
    iget-object v1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->callback:Ljava/util/function/Consumer;

    const/16 v2, 0x18

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 845
    invoke-direct {p0, p1, v2}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->reportSendDatagramCompleted(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;I)V

    .line 847
    iget v1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isSosMessage(I)Z

    move-result v1

    if-eqz v1, :cond_68

    .line 848
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    iget-wide v3, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_73

    :catchall_66
    move-exception p0

    goto :goto_7a

    .line 850
    :cond_68
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    iget-wide v3, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 854
    :goto_73
    iget p1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->subId:I

    invoke-direct {p0, p1, v2}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->abortSendingPendingDatagrams(II)V

    .line 855
    monitor-exit v0

    return-void

    :goto_7a
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_3 .. :try_end_7b} :catchall_66

    throw p0
.end method

.method private blacklist handleEventWaitForSimulatedPollDatagramsDelayTimedOut(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 902
    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    if-eqz v0, :cond_1f

    .line 903
    const-string v0, "handleEventWaitForSimulatedPollDatagramsDelayTimedOut"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    .line 904
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    iget-object v2, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagram:Landroid/telephony/satellite/SatelliteDatagram;

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/satellite/DatagramController;->pushDemoModeDatagram(ILandroid/telephony/satellite/SatelliteDatagram;)V

    .line 905
    new-instance v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher$1;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher$1;-><init>(Lcom/android/internal/telephony/satellite/DatagramDispatcher;)V

    .line 911
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget p1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->subId:I

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/satellite/DatagramController;->pollPendingSatelliteDatagrams(ILjava/util/function/Consumer;)V

    goto :goto_24

    .line 913
    :cond_1f
    const-string p1, "Unexpected EVENT_WAIT_FOR_SIMULATED_POLL_DATAGRAMS_DELAY_TIMED_OUT in non-demo mode"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    :goto_24
    return-void
.end method

.method private blacklist isSatelliteAlignedTimerStarted()Z
    .registers 2

    const/4 v0, 0x3

    .line 496
    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    return p0
.end method

.method private blacklist isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z
    .registers 3
    .param p1    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 949
    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->satellitePersistentLogging()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 953
    :cond_8
    :try_start_8
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x1110159

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_13} :catch_14

    return p0

    :catch_14
    const/4 p0, 0x0

    return p0
.end method

.method private static synthetic blacklist lambda$sendSatelliteDatagram$0(J)J
    .registers 4

    const-wide/16 v0, 0x1

    add-long/2addr p0, v0

    .line 382
    sget-wide v0, Lcom/android/internal/telephony/satellite/DatagramController;->MAX_DATAGRAM_ID:J

    rem-long/2addr p0, v0

    return-wide p0
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 938
    const-string v0, "DatagramDispatcher"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 942
    const-string v0, "DatagramDispatcher"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist make(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/DatagramController;)Lcom/android/internal/telephony/satellite/DatagramDispatcher;
    .registers 5
    .param p0    # Landroid/content/Context;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1    # Landroid/os/Looper;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/satellite/DatagramController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 127
    sget-object v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sInstance:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    if-nez v0, :cond_b

    .line 128
    new-instance v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/DatagramController;)V

    sput-object v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sInstance:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    .line 130
    :cond_b
    sget-object p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sInstance:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    return-object p0
.end method

.method private blacklist plogd(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 961
    const-string v0, "DatagramDispatcher"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 962
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 963
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->debug(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist ploge(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 975
    const-string v0, "DatagramDispatcher"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 976
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 977
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist plogw(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 968
    const-string v0, "DatagramDispatcher"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 969
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 970
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist reportSendDatagramCompleted(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;I)V
    .registers 9
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 630
    invoke-static {}, Lcom/android/internal/telephony/metrics/SatelliteStats;->getInstance()Lcom/android/internal/telephony/metrics/SatelliteStats;

    move-result-object v0

    new-instance v1, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;

    invoke-direct {v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;-><init>()V

    iget v2, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    .line 632
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;->setDatagramType(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;

    move-result-object v1

    .line 633
    invoke-virtual {v1, p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;->setResultCode(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;

    move-result-object v1

    .line 634
    invoke-virtual {p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->getDatagramRoundedSizeBytes()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;->setDatagramSizeBytes(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;

    move-result-object v1

    .line 637
    iget-wide v2, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramStartTime:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-lez v2, :cond_2b

    .line 638
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramStartTime:J

    sub-long v4, v2, v4

    .line 637
    :cond_2b
    invoke-virtual {v1, v4, v5}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;->setDatagramTransferTimeMillis(J)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    .line 639
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;->setIsDemoMode(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;

    move-result-object v1

    .line 640
    invoke-virtual {v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams;

    move-result-object v1

    .line 630
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteOutgoingDatagramMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteOutgoingDatagramParams;)V

    if-nez p2, :cond_4f

    .line 642
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    iget v0, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    invoke-virtual {p2, v0, v1}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->reportOutgoingDatagramSuccessCount(IZ)V

    .line 644
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    iget p1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->addCountOfSuccessfulOutgoingDatagram(I)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    goto :goto_5f

    .line 646
    :cond_4f
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    iget v1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->reportOutgoingDatagramFailCount(IZ)V

    .line 648
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    iget p1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->addCountOfFailedOutgoingDatagram(II)Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    :goto_5f
    return-void
.end method

.method private blacklist sendErrorCodeAndCleanupPendingDatagrams(Ljava/util/LinkedHashMap;I)V
    .registers 6
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/Long;",
            "Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;",
            ">;I)V"
        }
    .end annotation

    .line 557
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->size()I

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 560
    :cond_7
    const-string v0, "sendErrorCodeAndCleanupPendingDatagrams: cleaning up resources"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->ploge(Ljava/lang/String;)V

    .line 564
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_14
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 565
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    .line 566
    invoke-direct {p0, v1, p2}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->reportSendDatagramCompleted(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;I)V

    .line 567
    iget-object v1, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->callback:Ljava/util/function/Consumer;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_14

    .line 571
    :cond_33
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->clear()V

    return-void
.end method

.method private blacklist sendPendingDatagrams()V
    .registers 10
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 509
    const-string v0, "sendPendingDatagrams()"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    .line 510
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->isPollingInIdleState()Z

    move-result v0

    if-nez v0, :cond_13

    .line 512
    const-string v0, "sendPendingDatagrams: modem is receiving datagrams"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    return-void

    .line 516
    :cond_13
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v0

    if-gtz v0, :cond_1f

    .line 517
    const-string v0, "sendPendingDatagrams: no pending datagrams to send"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    return-void

    .line 521
    :cond_1f
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 523
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    if-nez v1, :cond_36

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_36

    .line 524
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    goto :goto_4a

    .line 525
    :cond_36
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    if-nez v1, :cond_49

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_49

    .line 526
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    goto :goto_4a

    :cond_49
    const/4 v1, 0x0

    :goto_4a
    if-eqz v1, :cond_8e

    .line 529
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8e

    .line 531
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    .line 532
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v3, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    invoke-virtual {v2, v3}, Lcom/android/internal/telephony/satellite/DatagramController;->needsWaitingForSatelliteConnected(I)Z

    move-result v2

    if-eqz v2, :cond_76

    .line 533
    const-string v0, "sendPendingDatagrams: wait for satellite connected"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    return-void

    :cond_76
    const/4 v2, 0x1

    .line 537
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    .line 539
    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->setDatagramStartTime()V

    .line 540
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v4, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->subId:I

    iget v5, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    .line 542
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v7

    const/4 v8, 0x0

    const/4 v6, 0x1

    .line 540
    invoke-virtual/range {v3 .. v8}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 543
    invoke-direct {p0, v2, v1, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    :cond_8e
    return-void
.end method

.method private blacklist sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V
    .registers 5
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 622
    new-instance v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    invoke-direct {v0, p2, p3}, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;-><init>(Ljava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    .line 624
    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 625
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private blacklist shouldProcessEventSendSatelliteDatagramDone(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)Z
    .registers 5
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 812
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 813
    :try_start_3
    iget v1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isSosMessage(I)Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 814
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    iget-wide v1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    :catchall_19
    move-exception p0

    goto :goto_29

    .line 816
    :cond_1b
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    iget-wide v1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramId:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    monitor-exit v0

    return p0

    .line 818
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_19

    throw p0
.end method

.method private blacklist shouldSendDatagramToModemInDemoMode()Z
    .registers 4

    .line 783
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mShouldSendDatagramToModemInDemoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-eqz v0, :cond_9

    .line 784
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    return p0

    .line 788
    :cond_9
    :try_start_9
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mContext:Landroid/content/Context;

    .line 789
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x1110215

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mShouldSendDatagramToModemInDemoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 791
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0
    :try_end_21
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_9 .. :try_end_21} :catch_22

    return p0

    :catch_22
    move-exception v0

    .line 794
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shouldSendDatagramToModemInDemoMode: id= 17891861, ex="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private blacklist startDatagramWaitForConnectedStateTimer(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V
    .registers 5
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 714
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->isDatagramWaitForConnectedStateTimerStarted()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 715
    const-string p1, "DatagramWaitForConnectedStateTimer is already started"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x4

    .line 718
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget p1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    .line 721
    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isLastSosMessage(I)Z

    move-result p1

    .line 720
    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->getDatagramWaitTimeForConnectedState(Z)J

    move-result-wide v1

    .line 718
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private blacklist startSatelliteAlignedTimer(Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 448
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->isSatelliteAlignedTimerStarted()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 449
    const-string p1, "Satellite aligned timer was already started"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    return-void

    .line 452
    :cond_c
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendSatelliteDatagramRequest:Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    const/4 v0, 0x3

    .line 454
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 455
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getSatelliteAlignedTimeoutDuration()J

    move-result-wide v0

    .line 453
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private blacklist startWaitForDatagramSendingResponseTimer(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V
    .registers 7
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, 0x5

    .line 746
    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 747
    const-string p1, "WaitForDatagramSendingResponseTimer was already started"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    return-void

    .line 750
    :cond_d
    iget v1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    invoke-static {v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isLastSosMessage(I)Z

    move-result v1

    if-eqz v1, :cond_18

    .line 751
    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mWaitTimeForDatagramSendingForLastMessageResponse:J

    goto :goto_1a

    .line 752
    :cond_18
    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mWaitTimeForDatagramSendingResponse:J

    .line 753
    :goto_1a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "startWaitForDatagramSendingResponseTimer: datagramType="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", waitTime="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->logd(Ljava/lang/String;)V

    .line 755
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private blacklist startWaitForSimulatedPollDatagramsDelayTimer(Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;)V
    .registers 4
    .param p1    # Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 886
    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    if-eqz v0, :cond_16

    .line 887
    const-string v0, "startWaitForSimulatedPollDatagramsDelayTimer"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    const/4 v0, 0x7

    .line 889
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 890
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getDemoTimeoutDuration()J

    move-result-wide v0

    .line 888
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1b

    .line 892
    :cond_16
    const-string p1, "Should not start WaitForSimulatedPollDatagramsDelayTimer in non-demo mode"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    :goto_1b
    return-void
.end method

.method private blacklist stopDatagramWaitForConnectedStateTimer()V
    .registers 2

    const/4 v0, 0x4

    .line 725
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private blacklist stopSatelliteAlignedTimer()V
    .registers 2

    const/4 v0, 0x3

    .line 500
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private blacklist stopWaitForDatagramSendingResponseTimer()V
    .registers 2

    const/4 v0, 0x5

    .line 760
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private blacklist stopWaitForSimulatedPollDatagramsDelayTimer()V
    .registers 2

    const/4 v0, 0x7

    .line 897
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method


# virtual methods
.method public blacklist destroy()V
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    const/4 p0, 0x0

    .line 658
    sput-object p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sInstance:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    return-void
.end method

.method blacklist getDemoTimeoutDuration()J
    .registers 3

    .line 919
    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDemoTimeoutDuration:J

    return-wide v0
.end method

.method public blacklist getPendingDatagramCount()I
    .registers 3

    .line 593
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 594
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v1

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result p0

    add-int/2addr v1, p0

    monitor-exit v0

    return v1

    :catchall_12
    move-exception p0

    .line 595
    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw p0
.end method

.method public blacklist getPendingUserMessagesCount()I
    .registers 6

    .line 600
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 603
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 604
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    .line 605
    iget v3, v3, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    const/4 v4, 0x3

    if-eq v3, v4, :cond_e

    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    :catchall_28
    move-exception p0

    goto :goto_33

    .line 609
    :cond_2a
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->size()I

    move-result p0

    add-int/2addr v2, p0

    .line 610
    monitor-exit v0

    return v2

    .line 611
    :goto_33
    monitor-exit v0
    :try_end_34
    .catchall {:try_start_3 .. :try_end_34} :catchall_28

    throw p0
.end method

.method protected blacklist getSatelliteAlignedTimeoutDuration()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 460
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getSatelliteAlignedTimeoutDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 12

    .line 234
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eq v0, v1, :cond_14b

    if-eq v0, v3, :cond_55

    const/4 v1, 0x3

    if-eq v0, v1, :cond_4c

    const/4 v1, 0x4

    if-eq v0, v1, :cond_43

    const/4 v1, 0x5

    if-eq v0, v1, :cond_3a

    const/4 v1, 0x7

    if-eq v0, v1, :cond_2d

    .line 355
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DatagramDispatcherHandler: unexpected message code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogw(Ljava/lang/String;)V

    goto/16 :goto_1ad

    .line 349
    :cond_2d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    .line 350
    iget-object p1, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;->argument:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->handleEventWaitForSimulatedPollDatagramsDelayTimedOut(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V

    goto/16 :goto_1ad

    .line 334
    :cond_3a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->handleEventWaitForDatagramSendingResponseTimedOut(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V

    goto/16 :goto_1ad

    .line 344
    :cond_43
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->handleEventDatagramWaitForConnectedStateTimedOut(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V

    goto/16 :goto_1ad

    .line 339
    :cond_4c
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->handleEventSatelliteAlignedTimeout(Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;)V

    goto/16 :goto_1ad

    .line 259
    :cond_55
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 260
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    .line 261
    const-string v1, "sendDatagram"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p1

    .line 262
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    .line 265
    iget-object v9, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v9

    .line 266
    :try_start_6a
    iget-boolean v3, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    if-eqz v3, :cond_92

    if-nez p1, :cond_92

    .line 267
    iget-boolean v3, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->skipCheckingSatelliteAligned:Z

    if-eqz v3, :cond_7d

    .line 268
    const-string v3, "Satellite was already aligned. No need to check alignment again"

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    goto :goto_92

    :catchall_7a
    move-exception p0

    goto/16 :goto_149

    .line 270
    :cond_7d
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget-boolean v4, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsAligned:Z

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/satellite/DatagramController;->waitForAligningToSatellite(Z)Z

    move-result v3

    if-eqz v3, :cond_92

    .line 271
    const-string p1, "Satellite is not aligned in demo mode, wait for the alignment."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    .line 272
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->startSatelliteAlignedTimer(Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;)V

    .line 273
    monitor-exit v9

    goto/16 :goto_1ad

    .line 276
    :cond_92
    :goto_92
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "EVENT_SEND_SATELLITE_DATAGRAM_DONE error: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", mIsDemoMode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    .line 286
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->shouldProcessEventSendSatelliteDatagramDone(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)Z

    move-result v3

    if-nez v3, :cond_d4

    .line 287
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "The message "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramId:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " was already processed"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogw(Ljava/lang/String;)V

    .line 288
    monitor-exit v9

    goto/16 :goto_1ad

    .line 291
    :cond_d4
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->stopWaitForDatagramSendingResponseTimer()V

    .line 292
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    .line 295
    invoke-direct {p0, v1, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->reportSendDatagramCompleted(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;I)V

    .line 297
    iget v2, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    invoke-static {v2}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isSosMessage(I)Z

    move-result v2

    if-eqz v2, :cond_f0

    .line 298
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    iget-wide v3, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_fb

    .line 300
    :cond_f0
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    iget-wide v3, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_fb
    if-nez p1, :cond_110

    .line 305
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v4, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->subId:I

    iget v5, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    .line 307
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v7

    const/4 v6, 0x2

    move v8, p1

    .line 305
    invoke-virtual/range {v3 .. v8}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 308
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->startWaitForSimulatedPollDatagramsDelayTimer(Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;)V

    goto :goto_11f

    .line 311
    :cond_110
    iget-object v3, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v4, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->subId:I

    iget v5, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    .line 313
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v7

    const/4 v6, 0x3

    move v8, p1

    .line 311
    invoke-virtual/range {v3 .. v8}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 316
    :goto_11f
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v0

    if-lez v0, :cond_132

    .line 318
    iget-object v0, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->callback:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 320
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sendPendingDatagrams()V

    goto :goto_147

    .line 322
    :cond_132
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v3, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->subId:I

    iget v4, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 327
    iget-object p0, v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->callback:Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 329
    :goto_147
    monitor-exit v9

    goto :goto_1ad

    :goto_149
    monitor-exit v9
    :try_end_14a
    .catchall {:try_start_6a .. :try_end_14a} :catchall_7a

    throw p0

    .line 236
    :cond_14b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CMD_SEND_SATELLITE_DATAGRAM mIsDemoMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", shouldSendDatagramToModemInDemoMode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->shouldSendDatagramToModemInDemoMode()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 236
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    .line 239
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;

    .line 240
    iget-object v0, p1, Lcom/android/internal/telephony/satellite/DatagramDispatcher$DatagramDispatcherHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    .line 242
    invoke-virtual {p0, v3, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 244
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 245
    :try_start_17c
    iget-boolean v3, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    if-eqz v3, :cond_198

    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->shouldSendDatagramToModemInDemoMode()Z

    move-result v3

    if-nez v3, :cond_198

    .line 246
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {p1, v0, v2}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 247
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getDemoTimeoutDuration()J

    move-result-wide v2

    invoke-virtual {p0, p1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_1ac

    :catchall_196
    move-exception p0

    goto :goto_1ae

    .line 249
    :cond_198
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object v2

    iget-object v3, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagram:Landroid/telephony/satellite/SatelliteDatagram;

    iget v4, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->datagramType:I

    .line 251
    invoke-static {v4}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isSosMessage(I)Z

    move-result v4

    iget-boolean v5, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->needFullScreenPointingUI:Z

    .line 249
    invoke-virtual {v2, v3, v4, v5, p1}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->sendSatelliteDatagram(Landroid/telephony/satellite/SatelliteDatagram;ZZLandroid/os/Message;)V

    .line 253
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->startWaitForDatagramSendingResponseTimer(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V

    .line 255
    :goto_1ac
    monitor-exit v1

    :goto_1ad
    return-void

    :goto_1ae
    monitor-exit v1
    :try_end_1af
    .catchall {:try_start_17c .. :try_end_1af} :catchall_196

    throw p0
.end method

.method public blacklist isDatagramWaitForConnectedStateTimerStarted()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    const/4 v0, 0x4

    .line 730
    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    return p0
.end method

.method public blacklist onSatelliteModemStateChanged(I)V
    .registers 4

    .line 668
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x4

    if-eq p1, v1, :cond_12

    const/4 v1, 0x5

    if-ne p1, v1, :cond_a

    goto :goto_12

    :cond_a
    if-nez p1, :cond_1a

    .line 674
    :try_start_c
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sendPendingDatagrams()V

    goto :goto_1a

    :catchall_10
    move-exception p0

    goto :goto_2b

    .line 671
    :cond_12
    :goto_12
    const-string v1, "onSatelliteModemStateChanged: cleaning up resources"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    .line 672
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->cleanUpResources()V

    :cond_1a
    :goto_1a
    const/4 v1, 0x7

    if-ne p1, v1, :cond_29

    .line 678
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->isDatagramWaitForConnectedStateTimerStarted()Z

    move-result p1

    if-eqz p1, :cond_29

    .line 679
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->stopDatagramWaitForConnectedStateTimer()V

    .line 680
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sendPendingDatagrams()V

    .line 682
    :cond_29
    monitor-exit v0

    return-void

    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_c .. :try_end_2c} :catchall_10

    throw p0
.end method

.method public blacklist retrySendingDatagrams()V
    .registers 2

    .line 420
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 421
    :try_start_3
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sendPendingDatagrams()V

    .line 422
    monitor-exit v0

    return-void

    :catchall_8
    move-exception p0

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw p0
.end method

.method public blacklist sendSatelliteDatagram(IILandroid/telephony/satellite/SatelliteDatagram;ZLjava/util/function/Consumer;)V
    .registers 20
    .param p3    # Landroid/telephony/satellite/SatelliteDatagram;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Landroid/telephony/satellite/SatelliteDatagram;",
            "Z",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    move-object v0, p0

    move/from16 v9, p2

    .line 379
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v10

    .line 381
    sget-object v1, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mNextDatagramId:Ljava/util/concurrent/atomic/AtomicLong;

    new-instance v2, Lcom/android/internal/telephony/satellite/DatagramDispatcher$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/internal/telephony/satellite/DatagramDispatcher$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->getAndUpdate(Ljava/util/function/LongUnaryOperator;)J

    move-result-wide v11

    .line 383
    new-instance v13, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;

    move-object v1, v13

    move v2, p1

    move-wide v3, v11

    move/from16 v5, p2

    move-object/from16 v6, p3

    move/from16 v7, p4

    move-object/from16 v8, p5

    invoke-direct/range {v1 .. v8}, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;-><init>(IJILandroid/telephony/satellite/SatelliteDatagram;ZLjava/util/function/Consumer;)V

    .line 386
    iput v9, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLastSendRequestDatagramType:I

    .line 388
    iget-object v7, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 390
    :try_start_27
    invoke-static/range {p2 .. p2}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isSosMessage(I)Z

    move-result v1

    if-eqz v1, :cond_3a

    .line 391
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v13}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_43

    :catchall_37
    move-exception v0

    goto/16 :goto_ad

    .line 393
    :cond_3a
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mPendingNonEmergencyDatagramsMap:Ljava/util/LinkedHashMap;

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2, v13}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 396
    :goto_43
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {v1, v9}, Lcom/android/internal/telephony/satellite/DatagramController;->needsWaitingForSatelliteConnected(I)Z

    move-result v1

    if-eqz v1, :cond_63

    .line 397
    const-string v1, "sendDatagram: wait for satellite connected"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    .line 398
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    .line 400
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v5

    const/4 v6, 0x0

    const/16 v4, 0x8

    move v2, p1

    move/from16 v3, p2

    .line 398
    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 401
    invoke-direct {p0, v13}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->startDatagramWaitForConnectedStateTimer(Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;)V

    goto :goto_ab

    .line 402
    :cond_63
    iget-boolean v1, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    if-nez v1, :cond_87

    iget-object v1, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/DatagramController;->isPollingInIdleState()Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v8, 0x1

    .line 405
    iput-boolean v8, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    .line 406
    invoke-virtual {v13}, Lcom/android/internal/telephony/satellite/DatagramDispatcher$SendSatelliteDatagramArgument;->setDatagramStartTime()V

    .line 407
    iget-object v1, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    .line 409
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getPendingDatagramCount()I

    move-result v5

    const/4 v6, 0x0

    const/4 v4, 0x1

    move v2, p1

    move/from16 v3, p2

    .line 407
    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/satellite/DatagramController;->updateSendStatus(IIIII)V

    .line 410
    invoke-direct {p0, v8, v13, v10}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;)V

    goto :goto_ab

    .line 412
    :cond_87
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendDatagram: mSendingDatagramInProgress="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mSendingDatagramInProgress:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", isPollingInIdleState="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    .line 414
    invoke-virtual {v2}, Lcom/android/internal/telephony/satellite/DatagramController;->isPollingInIdleState()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 412
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    .line 416
    :goto_ab
    monitor-exit v7

    return-void

    :goto_ad
    monitor-exit v7
    :try_end_ae
    .catchall {:try_start_27 .. :try_end_ae} :catchall_37

    throw v0
.end method

.method protected blacklist setDemoMode(Z)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 431
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    .line 432
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setDemoMode: mIsDemoMode="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist setDeviceAlignedWithSatellite(Z)V
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 440
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 441
    :try_start_3
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsAligned:Z

    .line 442
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDeviceAlignedWithSatellite: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsAligned:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    if-eqz p1, :cond_27

    .line 443
    iget-boolean p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    if-eqz p1, :cond_27

    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->handleEventSatelliteAligned()V

    goto :goto_27

    :catchall_25
    move-exception p0

    goto :goto_29

    .line 444
    :cond_27
    :goto_27
    monitor-exit v0

    return-void

    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_25

    throw p0
.end method

.method protected blacklist setShouldSendDatagramToModemInDemoMode(Ljava/lang/Boolean;)V
    .registers 4
    .param p1    # Ljava/lang/Boolean;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 869
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setShouldSendDatagramToModemInDemoMode("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-nez p1, :cond_f

    .line 870
    const-string v1, "null"

    goto :goto_10

    :cond_f
    move-object v1, p1

    :goto_10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 869
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    if-nez p1, :cond_25

    const/4 p1, 0x0

    .line 873
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mShouldSendDatagramToModemInDemoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    goto :goto_3c

    .line 875
    :cond_25
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mShouldSendDatagramToModemInDemoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    if-nez v0, :cond_35

    .line 876
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 877
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mShouldSendDatagramToModemInDemoMode:Ljava/util/concurrent/atomic/AtomicBoolean;

    goto :goto_3c

    .line 879
    :cond_35
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :goto_3c
    return-void
.end method

.method blacklist setTimeoutDatagramDelayInDemoMode(ZJ)V
    .registers 6

    .line 926
    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mIsDemoMode:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_10

    .line 930
    sget-object p2, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->TIMEOUT_DATAGRAM_DELAY_IN_DEMO_MODE:Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDemoTimeoutDuration:J

    goto :goto_12

    .line 932
    :cond_10
    iput-wide p2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDemoTimeoutDuration:J

    .line 934
    :goto_12
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "setTimeoutDatagramDelayInDemoMode "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mDemoTimeoutDuration:J

    invoke-virtual {p2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " reset="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method blacklist setWaitTimeForDatagramSendingResponse(ZJ)V
    .registers 4

    if-eqz p1, :cond_9

    .line 738
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->getWaitForDatagramSendingResponseTimeoutMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mWaitTimeForDatagramSendingResponse:J

    goto :goto_b

    .line 740
    :cond_9
    iput-wide p2, p0, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->mWaitTimeForDatagramSendingResponse:J

    :goto_b
    return-void
.end method
