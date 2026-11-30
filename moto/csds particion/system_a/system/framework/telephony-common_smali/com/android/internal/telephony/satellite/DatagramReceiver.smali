.class public Lcom/android/internal/telephony/satellite/DatagramReceiver;
.super Landroid/os/Handler;
.source "DatagramReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;,
        Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;
    }
.end annotation


# static fields
.field private static blacklist mNextDatagramId:Ljava/util/concurrent/atomic/AtomicLong;

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/DatagramReceiver;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# instance fields
.field private final blacklist mContentResolver:Landroid/content/ContentResolver;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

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

.field private blacklist mDatagramTransferStartTime:J

.field private blacklist mDemoPollPendingSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIsAligned:Z
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mIsDemoMode:Z

.field private final blacklist mLock:Ljava/lang/Object;

.field private final blacklist mLooper:Landroid/os/Looper;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mPendingAckCountHashMap:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mPersistentLogger:Landroid/telephony/PersistentLogger;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mSatelliteDatagramListenerHandlers:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSharedPreferences:Landroid/content/SharedPreferences;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmContentResolver(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/ContentResolver;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mContentResolver:Landroid/content/ContentResolver;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmDatagramController(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Lcom/android/internal/telephony/satellite/DatagramController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPendingAckCountHashMap(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Ljava/util/concurrent/ConcurrentHashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingAckCountHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSharedPreferences(Lcom/android/internal/telephony/satellite/DatagramReceiver;)Landroid/content/SharedPreferences;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSharedPreferences:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSharedPreferences(Lcom/android/internal/telephony/satellite/DatagramReceiver;Landroid/content/SharedPreferences;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSharedPreferences:Landroid/content/SharedPreferences;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mpollPendingSatelliteDatagramsInternal(Lcom/android/internal/telephony/satellite/DatagramReceiver;ILjava/util/function/Consumer;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->pollPendingSatelliteDatagramsInternal(ILjava/util/function/Consumer;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mreportMetrics(Lcom/android/internal/telephony/satellite/DatagramReceiver;Landroid/telephony/satellite/SatelliteDatagram;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->reportMetrics(Landroid/telephony/satellite/SatelliteDatagram;I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetmNextDatagramId()Ljava/util/concurrent/atomic/AtomicLong;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mNextDatagramId:Ljava/util/concurrent/atomic/AtomicLong;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetsInstance()Lcom/android/internal/telephony/satellite/DatagramReceiver;
    .registers 1

    .line 0
    sget-object v0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->sInstance:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    return-object v0
.end method

.method static bridge synthetic blacklist -$$Nest$smlogd(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smloge(Ljava/lang/String;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 79
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide/16 v1, 0x0

    invoke-direct {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    sput-object v0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mNextDatagramId:Ljava/util/concurrent/atomic/AtomicLong;

    return-void
.end method

.method protected constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/DatagramController;)V
    .registers 8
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

    .line 147
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    const/4 v0, 0x0

    .line 84
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSharedPreferences:Landroid/content/SharedPreferences;

    const-wide/16 v1, 0x0

    .line 91
    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramTransferStartTime:J

    const/4 v1, 0x0

    .line 92
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsDemoMode:Z

    .line 93
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsAligned:Z

    .line 95
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDemoPollPendingSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 97
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 99
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLock:Ljava/lang/Object;

    .line 100
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 106
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSatelliteDatagramListenerHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 114
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingAckCountHashMap:Ljava/util/concurrent/ConcurrentHashMap;

    .line 148
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mContext:Landroid/content/Context;

    .line 149
    iput-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLooper:Landroid/os/Looper;

    .line 150
    iput-object p3, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 151
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mContentResolver:Landroid/content/ContentResolver;

    .line 152
    iput-object p4, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    .line 153
    invoke-static {}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->getInstance()Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    .line 154
    invoke-static {}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->getInstance()Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    .line 155
    invoke-direct {p0, p1, p3}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result p2

    if-eqz p2, :cond_55

    .line 156
    new-instance p2, Landroid/telephony/PersistentLogger;

    .line 157
    invoke-static {p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object p3

    invoke-direct {p2, p3}, Landroid/telephony/PersistentLogger;-><init>(Landroid/telephony/PersistentLoggerBackend;)V

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 160
    :cond_55
    :try_start_55
    const-string p2, "satellite_shared_pref"

    .line 161
    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSharedPreferences:Landroid/content/SharedPreferences;
    :try_end_5d
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_5d} :catch_5e

    goto :goto_73

    :catch_5e
    move-exception p1

    .line 164
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Cannot get default shared preferences: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->ploge(Ljava/lang/String;)V

    :goto_73
    return-void
.end method

.method private blacklist cleanUpResources()V
    .registers 6
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 689
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 690
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    const/16 v2, 0xf

    if-eqz v1, :cond_1a

    .line 691
    iget-object v1, v1, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v1, Ljava/util/function/Consumer;

    .line 693
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    const/4 v1, 0x0

    .line 694
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    goto :goto_1a

    :catchall_18
    move-exception p0

    goto :goto_3d

    .line 696
    :cond_1a
    :goto_1a
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->stopDatagramWaitForConnectedStateTimer()V

    .line 697
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_18

    .line 698
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->isReceivingDatagrams()Z

    move-result v0

    const v1, 0x7fffffff

    if-eqz v0, :cond_33

    .line 699
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    const/4 v3, 0x7

    .line 701
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->getReceivePendingCount()I

    move-result v4

    .line 699
    invoke-virtual {v0, v1, v3, v4, v2}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    .line 704
    :cond_33
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2, v2}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    .line 707
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->cleanupDemoModeResources()V

    return-void

    .line 697
    :goto_3d
    :try_start_3d
    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_18

    throw p0
.end method

.method private blacklist cleanupDemoModeResources()V
    .registers 3
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 671
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->isSatelliteAlignedTimerStarted()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 672
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->stopSatelliteAlignedTimer()V

    .line 673
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDemoPollPendingSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    if-nez v0, :cond_13

    .line 674
    const-string v0, "Satellite aligned timer was started but mDemoPollPendingSatelliteDatagramsRequest is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->ploge(Ljava/lang/String;)V

    goto :goto_20

    .line 677
    :cond_13
    iget-object v0, v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v0, Ljava/util/function/Consumer;

    const/16 v1, 0xf

    .line 679
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_20
    :goto_20
    const/4 v0, 0x0

    .line 682
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsDemoMode:Z

    const/4 v1, 0x0

    .line 683
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDemoPollPendingSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 684
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsAligned:Z

    return-void
.end method

.method private blacklist handleEventDatagramWaitForConnectedStateTimedOut()V
    .registers 7

    .line 848
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 849
    :try_start_3
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    if-nez v1, :cond_10

    .line 850
    const-string v1, "handleEventDatagramWaitForConnectedStateTimedOut: mPendingPollSatelliteDatagramsRequest is null"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogw(Ljava/lang/String;)V

    .line 852
    monitor-exit v0

    return-void

    :catchall_e
    move-exception p0

    goto :goto_48

    .line 855
    :cond_10
    const-string v1, "Timed out to wait for satellite connected before polling datagrams"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogw(Ljava/lang/String;)V

    .line 856
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    iget v2, v2, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->subId:I

    .line 858
    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/DatagramController;->getReceivePendingCount()I

    move-result v3

    const/16 v4, 0x12

    const/4 v5, 0x7

    .line 856
    invoke-virtual {v1, v2, v5, v3, v4}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    .line 861
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    iget v2, v2, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->subId:I

    .line 863
    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/DatagramController;->getReceivePendingCount()I

    move-result v3

    const/4 v5, 0x0

    .line 861
    invoke-virtual {v1, v2, v5, v3, v5}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    const/4 v1, 0x0

    .line 866
    invoke-direct {p0, v1, v4}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->reportMetrics(Landroid/telephony/satellite/SatelliteDatagram;I)V

    .line 868
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    iget-object v2, v2, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v2, Ljava/util/function/Consumer;

    .line 870
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 871
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 872
    monitor-exit v0

    return-void

    :goto_48
    monitor-exit v0
    :try_end_49
    .catchall {:try_start_3 .. :try_end_49} :catchall_e

    throw p0
.end method

.method private blacklist handleEventSatelliteAligned()V
    .registers 3

    .line 794
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->isSatelliteAlignedTimerStarted()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 795
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->stopSatelliteAlignedTimer()V

    .line 797
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDemoPollPendingSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    if-nez v0, :cond_13

    .line 798
    const-string v0, "handleSatelliteAlignedTimer: mDemoPollPendingSatelliteDatagramsRequest is null"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->ploge(Ljava/lang/String;)V

    goto :goto_21

    :cond_13
    const/4 v1, 0x2

    .line 801
    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    const/4 v1, 0x0

    .line 804
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDemoPollPendingSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 805
    invoke-static {v0, v1, v1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 806
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_21
    :goto_21
    return-void
.end method

.method private blacklist handleEventSatelliteAlignedTimeout(Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;)V
    .registers 4

    .line 812
    new-instance v0, Landroid/telephony/satellite/SatelliteManager$SatelliteException;

    const/16 v1, 0x12

    invoke-direct {v0, v1}, Landroid/telephony/satellite/SatelliteManager$SatelliteException;-><init>(I)V

    const/4 v1, 0x2

    .line 815
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    const/4 p1, 0x0

    .line 816
    invoke-static {p0, p1, v0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 817
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private blacklist handleSatelliteConnectedEvent()V
    .registers 4

    .line 583
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 584
    :try_start_3
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->isDatagramWaitForConnectedStateTimerStarted()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 585
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->stopDatagramWaitForConnectedStateTimer()V

    .line 586
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    if-nez v1, :cond_19

    .line 587
    const-string v1, "handleSatelliteConnectedEvent: mPendingPollSatelliteDatagramsRequest is null"

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->ploge(Ljava/lang/String;)V

    .line 589
    monitor-exit v0

    return-void

    :catchall_17
    move-exception p0

    goto :goto_27

    .line 592
    :cond_19
    iget-object v2, v1, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->argument:Ljava/lang/Object;

    check-cast v2, Ljava/util/function/Consumer;

    .line 594
    iget v1, v1, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->subId:I

    invoke-direct {p0, v1, v2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->pollPendingSatelliteDatagramsInternal(ILjava/util/function/Consumer;)V

    const/4 v1, 0x0

    .line 596
    iput-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 598
    :cond_25
    monitor-exit v0

    return-void

    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_3 .. :try_end_28} :catchall_17

    throw p0
.end method

.method private blacklist isSatelliteAlignedTimerStarted()Z
    .registers 2

    const/4 v0, 0x3

    .line 821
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

    .line 897
    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->satellitePersistentLogging()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 901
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

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 884
    const-string v0, "DatagramReceiver"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 888
    const-string v0, "DatagramReceiver"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist make(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/DatagramController;)Lcom/android/internal/telephony/satellite/DatagramReceiver;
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

    .line 128
    sget-object v0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->sInstance:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    if-nez v0, :cond_b

    .line 129
    new-instance v0, Lcom/android/internal/telephony/satellite/DatagramReceiver;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/DatagramReceiver;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/DatagramController;)V

    sput-object v0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->sInstance:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    .line 131
    :cond_b
    sget-object p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->sInstance:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    return-object p0
.end method

.method private blacklist plogd(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 909
    const-string v0, "DatagramReceiver"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 910
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 911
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

    .line 923
    const-string v0, "DatagramReceiver"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 924
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 925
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

    .line 916
    const-string v0, "DatagramReceiver"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 917
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 918
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist pollPendingSatelliteDatagramsInternal(ILjava/util/function/Consumer;)V
    .registers 7
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 603
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->isSendingInIdleState()Z

    move-result v0

    if-nez v0, :cond_17

    .line 605
    const-string p1, "pollPendingSatelliteDatagramsInternal: satellite modem is busy sending datagrams."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogd(Ljava/lang/String;)V

    const/16 p0, 0x16

    .line 607
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 611
    :cond_17
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/satellite/DatagramController;->needsWaitingForSatelliteConnected(I)Z

    move-result v0

    if-eqz v0, :cond_46

    .line 613
    const-string v0, "pollPendingSatelliteDatagramsInternal: wait for satellite connected"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogd(Ljava/lang/String;)V

    .line 614
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 615
    :try_start_28
    new-instance v2, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 616
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    invoke-direct {v2, p2, v3, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;-><init>(Ljava/lang/Object;Lcom/android/internal/telephony/Phone;I)V

    iput-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mPendingPollSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 617
    iget-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    .line 619
    invoke-virtual {p2}, Lcom/android/internal/telephony/satellite/DatagramController;->getReceivePendingCount()I

    move-result v2

    const/16 v3, 0x8

    .line 617
    invoke-virtual {p2, p1, v3, v2, v1}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    .line 621
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->startDatagramWaitForConnectedStateTimer()V

    .line 622
    monitor-exit v0

    return-void

    :catchall_43
    move-exception p0

    monitor-exit v0
    :try_end_45
    .catchall {:try_start_28 .. :try_end_45} :catchall_43

    throw p0

    .line 626
    :cond_46
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    const/4 v2, 0x4

    .line 628
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->getReceivePendingCount()I

    move-result v3

    .line 626
    invoke-virtual {v0, p1, v2, v3, v1}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    .line 630
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramTransferStartTime:J

    .line 631
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 633
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsDemoMode:Z

    if-eqz v1, :cond_86

    .line 634
    new-instance v1, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    invoke-direct {v1, p2, v0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;-><init>(Ljava/lang/Object;Lcom/android/internal/telephony/Phone;I)V

    .line 636
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 637
    :try_start_66
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget-boolean p2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsAligned:Z

    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/satellite/DatagramController;->waitForAligningToSatellite(Z)Z

    move-result p1

    if-nez p1, :cond_7f

    const/4 p1, 0x2

    .line 638
    invoke-virtual {p0, p1, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    const/4 p1, 0x0

    .line 640
    invoke-static {p0, p1, p1}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 641
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_82

    :catchall_7d
    move-exception p0

    goto :goto_84

    .line 643
    :cond_7f
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->startSatelliteAlignedTimer(Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;)V

    .line 645
    :goto_82
    monitor-exit v2

    goto :goto_8a

    :goto_84
    monitor-exit v2
    :try_end_85
    .catchall {:try_start_66 .. :try_end_85} :catchall_7d

    throw p0

    :cond_86
    const/4 v1, 0x1

    .line 647
    invoke-direct {p0, v1, p2, v0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;I)V

    :goto_8a
    return-void
.end method

.method private blacklist reportMetrics(Landroid/telephony/satellite/SatelliteDatagram;I)V
    .registers 10
    .param p1    # Landroid/telephony/satellite/SatelliteDatagram;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    const/4 v0, -0x1

    const-wide/16 v1, 0x0

    if-eqz p1, :cond_26

    .line 733
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteDatagram;->getSatelliteDatagram()[B

    move-result-object v3

    if-eqz v3, :cond_1c

    .line 734
    invoke-virtual {p1}, Landroid/telephony/satellite/SatelliteDatagram;->getSatelliteDatagram()[B

    move-result-object p1

    array-length p1, p1

    int-to-double v3, p1

    const-wide/high16 v5, 0x4024000000000000L    # 10.0

    div-double/2addr v3, v5

    .line 737
    invoke-static {v3, v4}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    const-wide/16 v5, 0xa

    mul-long/2addr v3, v5

    long-to-int v0, v3

    .line 739
    :cond_1c
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramTransferStartTime:J

    sub-long/2addr v3, v5

    .line 740
    iput-wide v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramTransferStartTime:J

    move-wide v1, v3

    .line 743
    :cond_26
    invoke-static {}, Lcom/android/internal/telephony/metrics/SatelliteStats;->getInstance()Lcom/android/internal/telephony/metrics/SatelliteStats;

    move-result-object p1

    new-instance v3, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;

    invoke-direct {v3}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;-><init>()V

    .line 745
    invoke-virtual {v3, p2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;->setResultCode(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;

    move-result-object v3

    .line 746
    invoke-virtual {v3, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;->setDatagramSizeBytes(I)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;

    move-result-object v0

    .line 747
    invoke-virtual {v0, v1, v2}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;->setDatagramTransferTimeMillis(J)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsDemoMode:Z

    .line 748
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;->setIsDemoMode(Z)Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;

    move-result-object v0

    .line 749
    invoke-virtual {v0}, Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams$Builder;->build()Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams;

    move-result-object v0

    .line 743
    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/metrics/SatelliteStats;->onSatelliteIncomingDatagramMetrics(Lcom/android/internal/telephony/metrics/SatelliteStats$SatelliteIncomingDatagramParams;)V

    .line 751
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mControllerMetricsStats:Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;

    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsDemoMode:Z

    invoke-virtual {p1, p2, v0}, Lcom/android/internal/telephony/satellite/metrics/ControllerMetricsStats;->reportIncomingDatagramCount(IZ)V

    if-nez p2, :cond_57

    .line 753
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->addCountOfSuccessfulIncomingDatagram()Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    goto :goto_5c

    .line 755
    :cond_57
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSessionMetricsStats:Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;->addCountOfFailedIncomingDatagram()Lcom/android/internal/telephony/satellite/metrics/SessionMetricsStats;

    :goto_5c
    return-void
.end method

.method private blacklist sendRequestAsync(ILjava/lang/Object;Lcom/android/internal/telephony/Phone;I)V
    .registers 6
    .param p2    # Ljava/lang/Object;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 720
    new-instance v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    invoke-direct {v0, p2, p3, p4}, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;-><init>(Ljava/lang/Object;Lcom/android/internal/telephony/Phone;I)V

    .line 722
    invoke-virtual {p0, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 723
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method private blacklist startDatagramWaitForConnectedStateTimer()V
    .registers 4

    .line 829
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->isDatagramWaitForConnectedStateTimerStarted()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 830
    const-string v0, "DatagramWaitForConnectedStateTimer is already started"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogd(Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v0, 0x4

    .line 833
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    const/4 v2, 0x0

    .line 835
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/satellite/DatagramController;->getDatagramWaitTimeForConnectedState(Z)J

    move-result-wide v1

    .line 833
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private blacklist startSatelliteAlignedTimer(Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;)V
    .registers 4

    .line 778
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->isSatelliteAlignedTimerStarted()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 779
    const-string p1, "Satellite aligned timer was already started"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogd(Ljava/lang/String;)V

    return-void

    .line 782
    :cond_c
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDemoPollPendingSatelliteDatagramsRequest:Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    const/4 v0, 0x3

    .line 784
    invoke-virtual {p0, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    .line 785
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->getSatelliteAlignedTimeoutDuration()J

    move-result-wide v0

    .line 783
    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method private blacklist stopDatagramWaitForConnectedStateTimer()V
    .registers 2

    const/4 v0, 0x4

    .line 839
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method

.method private blacklist stopSatelliteAlignedTimer()V
    .registers 2

    const/4 v0, 0x3

    .line 825
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    return-void
.end method


# virtual methods
.method public blacklist destroy()V
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    const/4 p0, 0x0

    .line 880
    sput-object p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->sInstance:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    return-void
.end method

.method protected blacklist getSatelliteAlignedTimeoutDuration()J
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 790
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getSatelliteAlignedTimeoutDuration()J

    move-result-wide v0

    return-wide v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 10

    .line 441
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v2, :cond_b9

    if-eq v0, v1, :cond_34

    const/4 v1, 0x3

    if-eq v0, v1, :cond_2b

    const/4 v1, 0x4

    if-eq v0, v1, :cond_26

    .line 502
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DatagramDispatcherHandler: unexpected message code: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogw(Ljava/lang/String;)V

    goto/16 :goto_c8

    .line 498
    :cond_26
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->handleEventDatagramWaitForConnectedStateTimedOut()V

    goto/16 :goto_c8

    .line 493
    :cond_2b
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->handleEventSatelliteAlignedTimeout(Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;)V

    goto/16 :goto_c8

    .line 451
    :cond_34
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 452
    iget-object v0, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 453
    const-string v1, "pollPendingSatelliteDatagrams"

    invoke-static {p1, v1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getSatelliteError(Landroid/os/AsyncResult;Ljava/lang/String;)I

    move-result p1

    .line 456
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsDemoMode:Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    if-eqz v1, :cond_7d

    if-nez p1, :cond_7d

    .line 457
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/DatagramController;->popDemoModeDatagram()Landroid/telephony/satellite/SatelliteDatagram;

    move-result-object v1

    .line 458
    iget v5, v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->subId:I

    iget-object v6, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mContext:Landroid/content/Context;

    invoke-static {v5, v6}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getValidSatelliteSubId(ILandroid/content/Context;)I

    move-result v5

    .line 460
    iget-object v6, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSatelliteDatagramListenerHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 461
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;

    if-eqz v5, :cond_7c

    .line 463
    new-instance v6, Landroid/util/Pair;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v6, v1, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 464
    new-instance v1, Landroid/os/AsyncResult;

    invoke-direct {v1, v3, v6, v3}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    .line 465
    invoke-virtual {v5, v2, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 468
    invoke-virtual {v5, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_7d

    :cond_7c
    const/4 p1, 0x6

    .line 474
    :cond_7d
    :goto_7d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "EVENT_POLL_PENDING_SATELLITE_DATAGRAMS_DONE error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogd(Ljava/lang/String;)V

    if-eqz p1, :cond_ad

    .line 476
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v2, v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->subId:I

    const/4 v5, 0x7

    .line 478
    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/DatagramController;->getReceivePendingCount()I

    move-result v6

    .line 476
    invoke-virtual {v1, v2, v5, v6, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    .line 480
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    iget v2, v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->subId:I

    .line 482
    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/DatagramController;->getReceivePendingCount()I

    move-result v5

    .line 480
    invoke-virtual {v1, v2, v4, v5, v4}, Lcom/android/internal/telephony/satellite/DatagramController;->updateReceiveStatus(IIII)V

    .line 485
    invoke-direct {p0, v3, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->reportMetrics(Landroid/telephony/satellite/SatelliteDatagram;I)V

    .line 488
    :cond_ad
    iget-object p0, v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;->argument:Ljava/lang/Object;

    check-cast p0, Ljava/util/function/Consumer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    goto :goto_c8

    .line 443
    :cond_b9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/satellite/DatagramReceiver$DatagramReceiverHandlerRequest;

    .line 445
    invoke-virtual {p0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 446
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->pollPendingSatelliteDatagrams(Landroid/os/Message;)V

    :goto_c8
    return-void
.end method

.method public blacklist isDatagramWaitForConnectedStateTimerStarted()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    const/4 v0, 0x4

    .line 844
    invoke-virtual {p0, v0}, Landroid/os/Handler;->hasMessages(I)Z

    move-result p0

    return p0
.end method

.method public blacklist onSatelliteModemStateChanged(I)V
    .registers 4

    .line 658
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x4

    if-eq p1, v1, :cond_13

    const/4 v1, 0x5

    if-ne p1, v1, :cond_a

    goto :goto_13

    :cond_a
    const/4 v1, 0x7

    if-ne p1, v1, :cond_1b

    .line 664
    :try_start_d
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->handleSatelliteConnectedEvent()V

    goto :goto_1b

    :catchall_11
    move-exception p0

    goto :goto_1d

    .line 661
    :cond_13
    :goto_13
    const-string p1, "onSatelliteModemStateChanged: cleaning up resources"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogd(Ljava/lang/String;)V

    .line 662
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->cleanUpResources()V

    .line 666
    :cond_1b
    :goto_1b
    monitor-exit v0

    return-void

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_d .. :try_end_1e} :catchall_11

    throw p0
.end method

.method public blacklist pollPendingSatelliteDatagrams(ILjava/util/function/Consumer;)V
    .registers 4
    .param p2    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 573
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->isPollingInIdleState()Z

    move-result v0

    if-nez v0, :cond_17

    .line 575
    const-string p1, "pollPendingSatelliteDatagrams: satellite modem is busy receiving datagrams."

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogd(Ljava/lang/String;)V

    const/16 p0, 0x16

    .line 576
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void

    .line 579
    :cond_17
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->pollPendingSatelliteDatagramsInternal(ILjava/util/function/Consumer;)V

    return-void
.end method

.method public blacklist registerForSatelliteDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)I
    .registers 7
    .param p2    # Landroid/telephony/satellite/ISatelliteDatagramCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 517
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteSupportedViaOem()Z

    move-result v0

    if-nez v0, :cond_d

    const/16 p0, 0x14

    return p0

    .line 521
    :cond_d
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mContext:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getValidSatelliteSubId(ILandroid/content/Context;)I

    move-result p1

    .line 522
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSatelliteDatagramListenerHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 523
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;

    if-nez v0, :cond_31

    .line 525
    new-instance v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLooper:Landroid/os/Looper;

    invoke-direct {v0, v1, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;-><init>(Landroid/os/Looper;I)V

    .line 527
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->registerForSatelliteDatagramsReceived(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 532
    :cond_31
    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->addListener(Landroid/telephony/satellite/ISatelliteDatagramCallback;)V

    .line 533
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSatelliteDatagramListenerHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x0

    return p0
.end method

.method protected blacklist setDemoMode(Z)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 765
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsDemoMode:Z

    return-void
.end method

.method public blacklist setDeviceAlignedWithSatellite(Z)V
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 770
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 771
    :try_start_3
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsAligned:Z

    .line 772
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDeviceAlignedWithSatellite: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsAligned:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->plogd(Ljava/lang/String;)V

    if-eqz p1, :cond_27

    .line 773
    iget-boolean p1, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mIsDemoMode:Z

    if-eqz p1, :cond_27

    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->handleEventSatelliteAligned()V

    goto :goto_27

    :catchall_25
    move-exception p0

    goto :goto_29

    .line 774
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

.method public blacklist unregisterForSatelliteDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)V
    .registers 5
    .param p2    # Landroid/telephony/satellite/ISatelliteDatagramCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 547
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mContext:Landroid/content/Context;

    invoke-static {p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->getValidSatelliteSubId(ILandroid/content/Context;)I

    move-result p1

    .line 548
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSatelliteDatagramListenerHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    .line 549
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;

    if-eqz v0, :cond_2d

    .line 551
    invoke-virtual {v0, p2}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->removeListener(Landroid/telephony/satellite/ISatelliteDatagramCallback;)V

    .line 553
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramReceiver$SatelliteDatagramListenerHandler;->hasListeners()Z

    move-result p2

    if-nez p2, :cond_2d

    .line 554
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramReceiver;->mSatelliteDatagramListenerHandlers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 555
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->unregisterForSatelliteDatagramsReceived(Landroid/os/Handler;)V

    :cond_2d
    return-void
.end method
