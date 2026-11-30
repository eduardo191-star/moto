.class public Lcom/android/internal/telephony/satellite/DatagramController;
.super Ljava/lang/Object;
.source "DatagramController.java"


# static fields
.field public static final blacklist BOOLEAN_TYPE_WAIT_FOR_DEVICE_ALIGNMENT_IN_DEMO_DATAGRAM:I = 0x1

.field private static final blacklist DEBUG:Z

.field public static final blacklist MAX_DATAGRAM_ID:J

.field public static final blacklist ROUNDING_UNIT:I = 0xa

.field public static final blacklist SATELLITE_ALIGN_TIMEOUT:J

.field public static final blacklist TIMEOUT_TYPE_ALIGN:I = 0x1

.field public static final blacklist TIMEOUT_TYPE_DATAGRAM_DELAY_IN_DEMO_MODE:I = 0x4

.field public static final blacklist TIMEOUT_TYPE_DATAGRAM_WAIT_FOR_CONNECTED_STATE:I = 0x2

.field public static final blacklist TIMEOUT_TYPE_WAIT_FOR_DATAGRAM_SENDING_RESPONSE:I = 0x3

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/DatagramController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# instance fields
.field private blacklist mAlignTimeoutDuration:J

.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDatagramReceiver:Lcom/android/internal/telephony/satellite/DatagramReceiver;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mDatagramType:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mDatagramWaitTimeForConnectedState:J

.field private blacklist mDatagramWaitTimeForConnectedStateForLastMessage:J

.field private final blacklist mDemoModeDatagramList:Ljava/util/List;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/telephony/satellite/SatelliteDatagram;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIsDemoMode:Z

.field private final blacklist mLock:Ljava/lang/Object;

.field private blacklist mModemImageSwitchingDuration:J

.field private blacklist mPersistentLogger:Landroid/telephony/PersistentLogger;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mReceiveDatagramTransferState:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mReceiveErrorCode:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mReceivePendingCount:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mReceiveSubId:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mSatelltieModemState:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mSendDatagramTransferState:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mSendErrorCode:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mSendPendingCount:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mSendSubId:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field private blacklist mWaitForDeviceAlignmentInDemoDatagram:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$mplogd(Lcom/android/internal/telephony/satellite/DatagramController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    const-wide/high16 v0, 0x4000000000000000L    # 2.0

    const-wide/high16 v2, 0x4030000000000000L    # 16.0

    .line 67
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    double-to-long v0, v0

    sput-wide v0, Lcom/android/internal/telephony/satellite/DatagramController;->MAX_DATAGRAM_ID:J

    .line 69
    sget-object v0, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x1e

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v0

    sput-wide v0, Lcom/android/internal/telephony/satellite/DatagramController;->SATELLITE_ALIGN_TIMEOUT:J

    .line 81
    const-string v0, "user"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/android/internal/telephony/satellite/DatagramController;->DEBUG:Z

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/PointingAppController;)V
    .registers 7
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
    .param p4    # Lcom/android/internal/telephony/satellite/PointingAppController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 84
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 87
    iput v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramType:I

    .line 89
    iput v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendDatagramTransferState:I

    .line 92
    iput v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendPendingCount:I

    .line 94
    iput v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendErrorCode:I

    .line 99
    iput v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveDatagramTransferState:I

    .line 102
    iput v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceivePendingCount:I

    .line 104
    iput v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveErrorCode:I

    .line 108
    iput-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mIsDemoMode:Z

    .line 109
    sget-wide v0, Lcom/android/internal/telephony/satellite/DatagramController;->SATELLITE_ALIGN_TIMEOUT:J

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mAlignTimeoutDuration:J

    const/4 v0, -0x1

    .line 114
    iput v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSatelltieModemState:I

    const/4 v0, 0x0

    .line 117
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 162
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mContext:Landroid/content/Context;

    .line 163
    iput-object p3, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mFeatureFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 164
    iput-object p4, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    .line 168
    invoke-static {p1, p2, p3, p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->make(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/DatagramController;)Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    move-result-object p4

    iput-object p4, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    .line 173
    invoke-static {p1, p2, p3, p0}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->make(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/DatagramController;)Lcom/android/internal/telephony/satellite/DatagramReceiver;

    move-result-object p2

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramReceiver:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    .line 176
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getDatagramWaitForConnectedStateTimeoutMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramWaitTimeForConnectedState:J

    .line 177
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getSatelliteModemImageSwitchingDurationMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mModemImageSwitchingDuration:J

    .line 179
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getWaitForDeviceAlignmentInDemoDatagramFromResources()Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mWaitForDeviceAlignmentInDemoDatagram:Z

    .line 181
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getDatagramWaitForConnectedStateForLastMessageTimeoutMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramWaitTimeForConnectedStateForLastMessage:J

    .line 182
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDemoModeDatagramList:Ljava/util/List;

    .line 184
    invoke-direct {p0, p1, p3}, Lcom/android/internal/telephony/satellite/DatagramController;->isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result p2

    if-eqz p2, :cond_67

    .line 185
    new-instance p2, Landroid/telephony/PersistentLogger;

    .line 186
    invoke-static {p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object p1

    invoke-direct {p2, p1}, Landroid/telephony/PersistentLogger;-><init>(Landroid/telephony/PersistentLoggerBackend;)V

    iput-object p2, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    :cond_67
    return-void
.end method

.method private blacklist getDatagramWaitForConnectedStateForLastMessageTimeoutMillis()J
    .registers 3

    .line 584
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0045

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private blacklist getDatagramWaitForConnectedStateTimeoutMillis()J
    .registers 3

    .line 574
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0046

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/satellite/DatagramController;
    .registers 1

    .line 124
    sget-object v0, Lcom/android/internal/telephony/satellite/DatagramController;->sInstance:Lcom/android/internal/telephony/satellite/DatagramController;

    if-nez v0, :cond_9

    .line 125
    const-string v0, "DatagramController was not yet initialized."

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->loge(Ljava/lang/String;)V

    .line 127
    :cond_9
    sget-object v0, Lcom/android/internal/telephony/satellite/DatagramController;->sInstance:Lcom/android/internal/telephony/satellite/DatagramController;

    return-object v0
.end method

.method private blacklist getSatelliteModemImageSwitchingDurationMillis()J
    .registers 3

    .line 579
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0104

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private blacklist getWaitForDeviceAlignmentInDemoDatagram()Z
    .registers 1

    .line 634
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mWaitForDeviceAlignmentInDemoDatagram:Z

    return p0
.end method

.method private blacklist getWaitForDeviceAlignmentInDemoDatagramFromResources()Z
    .registers 3

    .line 640
    :try_start_0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x1110287

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0
    :try_end_d
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_d} :catch_e

    goto :goto_24

    :catch_e
    move-exception p0

    .line 643
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getWaitForDeviceAlignmentInDemoDatagram: ex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->loge(Ljava/lang/String;)V

    const/4 p0, 0x0

    :goto_24
    return p0
.end method

.method private blacklist isMockModemAllowed()Z
    .registers 2

    .line 559
    sget-boolean p0, Lcom/android/internal/telephony/satellite/DatagramController;->DEBUG:Z

    if-nez p0, :cond_d

    const-string p0, "persist.radio.allow_mock_modem"

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_e

    :cond_d
    const/4 v0, 0x1

    :cond_e
    return v0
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

    .line 659
    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->satellitePersistentLogging()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 663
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

    .line 650
    const-string v0, "DatagramController"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 654
    const-string v0, "DatagramController"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static blacklist make(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/PointingAppController;)Lcom/android/internal/telephony/satellite/DatagramController;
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
    .param p3    # Lcom/android/internal/telephony/satellite/PointingAppController;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 142
    sget-object v0, Lcom/android/internal/telephony/satellite/DatagramController;->sInstance:Lcom/android/internal/telephony/satellite/DatagramController;

    if-nez v0, :cond_b

    .line 143
    new-instance v0, Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/DatagramController;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/satellite/PointingAppController;)V

    sput-object v0, Lcom/android/internal/telephony/satellite/DatagramController;->sInstance:Lcom/android/internal/telephony/satellite/DatagramController;

    .line 146
    :cond_b
    sget-object p0, Lcom/android/internal/telephony/satellite/DatagramController;->sInstance:Lcom/android/internal/telephony/satellite/DatagramController;

    return-object p0
.end method

.method private blacklist notifyDatagramTransferStateChangedToSessionController()V
    .registers 3

    .line 563
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    move-result-object v0

    if-nez v0, :cond_c

    .line 565
    const-string v0, "notifyDatagramTransferStateChangeToSessionController: SatelliteSessionController is not initialized yet"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramController;->ploge(Ljava/lang/String;)V

    goto :goto_13

    .line 568
    :cond_c
    iget v1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendDatagramTransferState:I

    iget p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveDatagramTransferState:I

    invoke-virtual {v0, v1, p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->onDatagramTransferStateChanged(II)V

    :goto_13
    return-void
.end method

.method private blacklist plogd(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 671
    const-string v0, "DatagramController"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 672
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 673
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

    .line 678
    const-string v0, "DatagramController"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 679
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 680
    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->error(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist retryPollPendingDatagramsInDemoMode()V
    .registers 4

    .line 601
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 602
    :try_start_3
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mIsDemoMode:Z

    if-eqz v1, :cond_29

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->isSendingInIdleState()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->isPollingInIdleState()Z

    move-result v1

    if-eqz v1, :cond_29

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDemoModeDatagramList:Ljava/util/List;

    .line 603
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_29

    .line 604
    new-instance v1, Lcom/android/internal/telephony/satellite/DatagramController$1;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/satellite/DatagramController$1;-><init>(Lcom/android/internal/telephony/satellite/DatagramController;)V

    const v2, 0x7fffffff

    .line 612
    invoke-virtual {p0, v2, v1}, Lcom/android/internal/telephony/satellite/DatagramController;->pollPendingSatelliteDatagrams(ILjava/util/function/Consumer;)V

    goto :goto_29

    :catchall_27
    move-exception p0

    goto :goto_2b

    .line 614
    :cond_29
    :goto_29
    monitor-exit v0

    return-void

    :goto_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_27

    throw p0
.end method

.method private blacklist shouldSuppressDatagramTransferStateUpdate(I)Z
    .registers 5

    .line 294
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 295
    :try_start_3
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteAttachRequired()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_12

    .line 296
    monitor-exit v0

    return v2

    :catchall_10
    move-exception p0

    goto :goto_1f

    :cond_12
    const/4 v1, 0x3

    if-ne p1, v1, :cond_1d

    .line 298
    iget p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSatelltieModemState:I

    const/4 p1, 0x6

    if-ne p0, p1, :cond_1d

    .line 300
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 302
    :cond_1d
    monitor-exit v0

    return v2

    .line 303
    :goto_1f
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_10

    throw p0
.end method


# virtual methods
.method public blacklist getDatagramWaitTimeForConnectedState(Z)J
    .registers 7
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 474
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p1, :cond_a

    .line 475
    :try_start_5
    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramWaitTimeForConnectedStateForLastMessage:J

    goto :goto_c

    :catchall_8
    move-exception p0

    goto :goto_41

    .line 476
    :cond_a
    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramWaitTimeForConnectedState:J

    .line 477
    :goto_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getDatagramWaitTimeForConnectedState: isLastSosMessage="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", timeout="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ", modemState="

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSatelltieModemState:I

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/DatagramController;->logd(Ljava/lang/String;)V

    .line 479
    iget p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSatelltieModemState:I

    const/4 v3, 0x4

    if-eq p1, v3, :cond_3c

    if-nez p1, :cond_3a

    goto :goto_3c

    .line 483
    :cond_3a
    monitor-exit v0

    return-wide v1

    .line 481
    :cond_3c
    :goto_3c
    iget-wide p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mModemImageSwitchingDuration:J

    add-long/2addr v1, p0

    monitor-exit v0

    return-wide v1

    .line 484
    :goto_41
    monitor-exit v0
    :try_end_42
    .catchall {:try_start_5 .. :try_end_42} :catchall_8

    throw p0
.end method

.method public blacklist getReceivePendingCount()I
    .registers 1

    .line 344
    iget p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceivePendingCount:I

    return p0
.end method

.method blacklist getSatelliteAlignedTimeoutDuration()J
    .registers 3

    .line 469
    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mAlignTimeoutDuration:J

    return-wide v0
.end method

.method public blacklist isPollingInIdleState()Z
    .registers 2

    .line 412
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 413
    :try_start_3
    iget p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveDatagramTransferState:I

    if-nez p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 415
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public blacklist isReceivingDatagrams()Z
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 375
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 376
    :try_start_3
    iget p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveDatagramTransferState:I

    const/4 v1, 0x4

    if-ne p0, v1, :cond_a

    const/4 p0, 0x1

    goto :goto_b

    :cond_a
    const/4 p0, 0x0

    :goto_b
    monitor-exit v0

    return p0

    :catchall_d
    move-exception p0

    .line 378
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_3 .. :try_end_f} :catchall_d

    throw p0
.end method

.method public blacklist isSendingInIdleState()Z
    .registers 2

    .line 405
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 406
    :try_start_3
    iget p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendDatagramTransferState:I

    if-nez p0, :cond_9

    const/4 p0, 0x1

    goto :goto_a

    :cond_9
    const/4 p0, 0x0

    :goto_a
    monitor-exit v0

    return p0

    :catchall_c
    move-exception p0

    .line 408
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public blacklist needsWaitingForSatelliteConnected(I)Z
    .registers 5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 388
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 389
    :try_start_3
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteAttachRequired()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_12

    .line 390
    monitor-exit v0

    return v2

    :catchall_10
    move-exception p0

    goto :goto_29

    :cond_12
    const/4 v1, 0x3

    if-ne p1, v1, :cond_1c

    .line 392
    iget p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSatelltieModemState:I

    const/4 v1, 0x6

    if-ne p1, v1, :cond_1c

    .line 394
    monitor-exit v0

    return v2

    .line 396
    :cond_1c
    iget p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSatelltieModemState:I

    const/4 p1, 0x7

    if-eq p0, p1, :cond_27

    const/4 p1, 0x2

    if-eq p0, p1, :cond_27

    .line 398
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    .line 400
    :cond_27
    monitor-exit v0

    return v2

    .line 401
    :goto_29
    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_3 .. :try_end_2a} :catchall_10

    throw p0
.end method

.method public blacklist onSatelliteModemStateChanged(I)V
    .registers 3

    .line 354
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 355
    :try_start_3
    iput p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSatelltieModemState:I

    .line 356
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_11

    .line 357
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->onSatelliteModemStateChanged(I)V

    .line 358
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramReceiver:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->onSatelliteModemStateChanged(I)V

    return-void

    :catchall_11
    move-exception p0

    .line 356
    :try_start_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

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

    .line 228
    const-string v0, "pollPendingSatelliteDatagrams"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramController;->plogd(Ljava/lang/String;)V

    .line 229
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramReceiver:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->pollPendingSatelliteDatagrams(ILjava/util/function/Consumer;)V

    return-void
.end method

.method public blacklist popDemoModeDatagram()Landroid/telephony/satellite/SatelliteDatagram;
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 440
    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mIsDemoMode:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 444
    :cond_6
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 445
    :try_start_9
    const-string v2, "popDemoModeDatagram"

    invoke-direct {p0, v2}, Lcom/android/internal/telephony/satellite/DatagramController;->plogd(Ljava/lang/String;)V

    .line 446
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDemoModeDatagramList:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_23

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDemoModeDatagramList:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Landroid/telephony/satellite/SatelliteDatagram;

    goto :goto_23

    :catchall_21
    move-exception p0

    goto :goto_25

    :cond_23
    :goto_23
    monitor-exit v0

    return-object v1

    .line 447
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_9 .. :try_end_26} :catchall_21

    throw p0
.end method

.method public blacklist pushDemoModeDatagram(ILandroid/telephony/satellite/SatelliteDatagram;)V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 460
    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mIsDemoMode:Z

    if-eqz v0, :cond_31

    invoke-static {p1}, Lcom/android/internal/telephony/satellite/SatelliteServiceUtils;->isSosMessage(I)Z

    move-result p1

    if-eqz p1, :cond_31

    .line 461
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 462
    :try_start_d
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDemoModeDatagramList:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 463
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pushDemoModeDatagram size="

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDemoModeDatagramList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/DatagramController;->plogd(Ljava/lang/String;)V

    .line 464
    monitor-exit p1

    goto :goto_31

    :catchall_2e
    move-exception p0

    monitor-exit p1
    :try_end_30
    .catchall {:try_start_d .. :try_end_30} :catchall_2e

    throw p0

    :cond_31
    :goto_31
    return-void
.end method

.method public blacklist registerForSatelliteDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)I
    .registers 3
    .param p2    # Landroid/telephony/satellite/ISatelliteDatagramCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 200
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramReceiver:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->registerForSatelliteDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)I

    move-result p0

    return p0
.end method

.method public blacklist sendSatelliteDatagram(IILandroid/telephony/satellite/SatelliteDatagram;ZLjava/util/function/Consumer;)V
    .registers 12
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

    .line 254
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    move v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->sendSatelliteDatagram(IILandroid/telephony/satellite/SatelliteDatagram;ZLjava/util/function/Consumer;)V

    return-void
.end method

.method blacklist setDatagramControllerBooleanConfig(ZIZ)Z
    .registers 7

    .line 537
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->isMockModemAllowed()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 538
    const-string p0, "Updating boolean config is not allowed"

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->loge(Ljava/lang/String;)V

    return v1

    .line 542
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDatagramControllerTimeoutDuration: booleanType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", reset="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", enable="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->logd(Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_40

    if-eqz p1, :cond_3d

    .line 547
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getWaitForDeviceAlignmentInDemoDatagramFromResources()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mWaitForDeviceAlignmentInDemoDatagram:Z

    goto :goto_3f

    .line 549
    :cond_3d
    iput-boolean p3, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mWaitForDeviceAlignmentInDemoDatagram:Z

    :goto_3f
    return v0

    .line 552
    :cond_40
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "Invalid boolean type "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->loge(Ljava/lang/String;)V

    return v1
.end method

.method blacklist setDatagramControllerTimeoutDuration(ZIJ)Z
    .registers 8

    .line 495
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->isMockModemAllowed()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 496
    const-string p1, "Updating timeout duration is not allowed"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->ploge(Ljava/lang/String;)V

    return v1

    .line 500
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setDatagramControllerTimeoutDuration: timeoutMillis="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, ", reset="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", timeoutType="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/DatagramController;->plogd(Ljava/lang/String;)V

    const/4 v0, 0x1

    if-ne p2, v0, :cond_3e

    if-eqz p1, :cond_3b

    .line 504
    sget-wide p1, Lcom/android/internal/telephony/satellite/DatagramController;->SATELLITE_ALIGN_TIMEOUT:J

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mAlignTimeoutDuration:J

    goto :goto_68

    .line 506
    :cond_3b
    iput-wide p3, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mAlignTimeoutDuration:J

    goto :goto_68

    :cond_3e
    const/4 v2, 0x2

    if-ne p2, v2, :cond_57

    if-eqz p1, :cond_50

    .line 511
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getDatagramWaitForConnectedStateTimeoutMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramWaitTimeForConnectedState:J

    .line 512
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getSatelliteModemImageSwitchingDurationMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mModemImageSwitchingDuration:J

    goto :goto_68

    .line 514
    :cond_50
    iput-wide p3, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramWaitTimeForConnectedState:J

    const-wide/16 p1, 0x0

    .line 515
    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mModemImageSwitchingDuration:J

    goto :goto_68

    :cond_57
    const/4 v2, 0x3

    if-ne p2, v2, :cond_60

    .line 518
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    invoke-virtual {p0, p1, p3, p4}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->setWaitTimeForDatagramSendingResponse(ZJ)V

    goto :goto_68

    :cond_60
    const/4 v2, 0x4

    if-ne p2, v2, :cond_69

    .line 520
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    invoke-virtual {p0, p1, p3, p4}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->setTimeoutDatagramDelayInDemoMode(ZJ)V

    :goto_68
    return v0

    .line 522
    :cond_69
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Invalid timeout type "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->ploge(Ljava/lang/String;)V

    return v1
.end method

.method public blacklist setDemoMode(Z)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 424
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mIsDemoMode:Z

    .line 425
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->setDemoMode(Z)V

    .line 426
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramReceiver:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->setDemoMode(Z)V

    if-nez p1, :cond_1f

    .line 429
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 430
    :try_start_11
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDemoModeDatagramList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 431
    monitor-exit p1
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_1c

    const/4 p1, 0x0

    .line 432
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->setDeviceAlignedWithSatellite(Z)V

    goto :goto_1f

    :catchall_1c
    move-exception p0

    .line 431
    :try_start_1d
    monitor-exit p1
    :try_end_1e
    .catchall {:try_start_1d .. :try_end_1e} :catchall_1c

    throw p0

    .line 434
    :cond_1f
    :goto_1f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "setDemoMode: mIsDemoMode="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mIsDemoMode:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method public blacklist setDeviceAlignedWithSatellite(Z)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 366
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->setDeviceAlignedWithSatellite(Z)V

    .line 367
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramReceiver:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->setDeviceAlignedWithSatellite(Z)V

    if-eqz p1, :cond_f

    .line 369
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->retryPollPendingDatagramsInDemoMode()V

    :cond_f
    return-void
.end method

.method blacklist setShouldSendDatagramToModemInDemoMode(Z)V
    .registers 2

    .line 597
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->setShouldSendDatagramToModemInDemoMode(Ljava/lang/Boolean;)V

    return-void
.end method

.method public blacklist unregisterForSatelliteDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)V
    .registers 3
    .param p2    # Landroid/telephony/satellite/ISatelliteDatagramCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 213
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramReceiver:Lcom/android/internal/telephony/satellite/DatagramReceiver;

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/satellite/DatagramReceiver;->unregisterForSatelliteDatagram(ILandroid/telephony/satellite/ISatelliteDatagramCallback;)V

    return-void
.end method

.method public blacklist updateReceiveStatus(IIII)V
    .registers 8

    .line 317
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 318
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateReceiveStatus subId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " datagramTransferState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " receivePendingCount: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " errorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramController;->plogd(Ljava/lang/String;)V

    .line 323
    iput p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveSubId:I

    .line 324
    iput p2, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveDatagramTransferState:I

    .line 325
    iput p3, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceivePendingCount:I

    .line 326
    iput p4, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveErrorCode:I

    .line 328
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->notifyDatagramTransferStateChangedToSessionController()V

    .line 329
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    iget p2, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveSubId:I

    iget p3, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveDatagramTransferState:I

    iget p4, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceivePendingCount:I

    iget v1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mReceiveErrorCode:I

    invoke-virtual {p1, p2, p3, p4, v1}, Lcom/android/internal/telephony/satellite/PointingAppController;->updateReceiveDatagramTransferState(IIII)V

    .line 331
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->retryPollPendingDatagramsInDemoMode()V

    .line 332
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_3 .. :try_end_4b} :catchall_57

    .line 334
    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->isPollingInIdleState()Z

    move-result p1

    if-eqz p1, :cond_56

    .line 335
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramDispatcher:Lcom/android/internal/telephony/satellite/DatagramDispatcher;

    invoke-virtual {p0}, Lcom/android/internal/telephony/satellite/DatagramDispatcher;->retrySendingDatagrams()V

    :cond_56
    return-void

    :catchall_57
    move-exception p0

    .line 332
    :try_start_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_57

    throw p0
.end method

.method public blacklist updateSendStatus(IIIII)V
    .registers 13

    .line 269
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 270
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateSendStatus subId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " datagramType: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " datagramTransferState: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " sendPendingCount: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " errorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/internal/telephony/satellite/DatagramController;->plogd(Ljava/lang/String;)V

    .line 275
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/satellite/DatagramController;->shouldSuppressDatagramTransferStateUpdate(I)Z

    move-result v1

    if-eqz v1, :cond_46

    .line 276
    const-string p1, "Ignore the request to update send status"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->plogd(Ljava/lang/String;)V

    .line 277
    monitor-exit v0

    return-void

    :catchall_44
    move-exception p0

    goto :goto_67

    .line 280
    :cond_46
    iput p1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendSubId:I

    .line 281
    iput p2, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramType:I

    .line 282
    iput p3, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendDatagramTransferState:I

    .line 283
    iput p4, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendPendingCount:I

    .line 284
    iput p5, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendErrorCode:I

    .line 285
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->notifyDatagramTransferStateChangedToSessionController()V

    .line 286
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mPointingAppController:Lcom/android/internal/telephony/satellite/PointingAppController;

    iget v2, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendSubId:I

    iget v3, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mDatagramType:I

    iget v4, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendDatagramTransferState:I

    iget v5, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendPendingCount:I

    iget v6, p0, Lcom/android/internal/telephony/satellite/DatagramController;->mSendErrorCode:I

    invoke-virtual/range {v1 .. v6}, Lcom/android/internal/telephony/satellite/PointingAppController;->updateSendDatagramTransferState(IIIII)V

    .line 288
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->retryPollPendingDatagramsInDemoMode()V

    .line 289
    monitor-exit v0

    return-void

    :goto_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_3 .. :try_end_68} :catchall_44

    throw p0
.end method

.method public blacklist waitForAligningToSatellite(Z)Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    if-eqz p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 630
    :cond_4
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/DatagramController;->getWaitForDeviceAlignmentInDemoDatagram()Z

    move-result p0

    return p0
.end method
