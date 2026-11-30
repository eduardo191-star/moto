.class public Lcom/android/internal/telephony/satellite/SatelliteSessionController;
.super Lcom/android/internal/telephony/StateMachine;
.source "SatelliteSessionController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$UnavailableState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$EnablingState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$DisablingState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$TransferringState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$ListeningState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$NotConnectedState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$ConnectedState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;,
        Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection;
    }
.end annotation


# static fields
.field private static final blacklist DEBUG:Z

.field public static final blacklist DEFAULT_SATELLITE_STAY_AT_LISTENING_FROM_RECEIVING_MILLIS:J = 0x7530L

.field public static final blacklist DEFAULT_SATELLITE_STAY_AT_LISTENING_FROM_SENDING_MILLIS:J = 0x2bf20L

.field public static final blacklist DEMO_MODE_SATELLITE_STAY_AT_LISTENING_MILLIS:J = 0xbb8L

.field protected static final blacklist EVENT_NB_IOT_INACTIVITY_TIMER_TIMED_OUT:I = 0x6

.field public static final blacklist SATELLITE_STAY_AT_LISTENING_FROM_RECEIVING_MILLIS:Ljava/lang/String; = "satellite_stay_at_listening_from_receiving_millis"

.field public static final blacklist SATELLITE_STAY_AT_LISTENING_FROM_SENDING_MILLIS:Ljava/lang/String; = "satellite_stay_at_listening_from_sending_millis"

.field private static blacklist sInstance:Lcom/android/internal/telephony/satellite/SatelliteSessionController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# instance fields
.field private final blacklist mConnectedState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$ConnectedState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mContext:Landroid/content/Context;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mCurrentState:I

.field private final blacklist mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mDisablingState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$DisablingState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mEnablingState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$EnablingState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mIdleState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mIsBinding:Z

.field private blacklist mIsBound:Z

.field private blacklist mIsDemoMode:Z

.field private blacklist mIsDisableCellularModemInProgress:Z
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field final blacklist mIsSatelliteSupported:Z

.field protected blacklist mIsSendingTriggeredDuringTransferringState:Ljava/util/concurrent/atomic/AtomicBoolean;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation
.end field

.field private final blacklist mListeners:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Landroid/os/IBinder;",
            "Landroid/telephony/satellite/ISatelliteModemStateCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mListeningState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$ListeningState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mLock:Ljava/lang/Object;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mNotConnectedState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$NotConnectedState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPersistentLogger:Landroid/telephony/PersistentLogger;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final blacklist mPowerOffState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSatelliteGatewayService:Landroid/telephony/satellite/stub/ISatelliteGateway;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mSatelliteGatewayServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private blacklist mSatelliteGatewayServicePackageName:Ljava/lang/String;

.field private final blacklist mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mSatelliteNbIotInactivityTimeoutMillis:J

.field private blacklist mSatelliteStayAtListeningFromReceivingMillis:J

.field private blacklist mSatelliteStayAtListeningFromSendingMillis:J

.field private final blacklist mTransferringState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$TransferringState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final blacklist mUnavailableState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$UnavailableState;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$CwImlXTahQ1q4NLV7XY_7uEy7Sw(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->lambda$new$0()V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$_Oj1A57Jm77V4vEjlbfdapTT3Qo(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Landroid/telephony/satellite/ISatelliteModemStateCallback;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->lambda$notifyStateChangedEvent$2(Landroid/telephony/satellite/ISatelliteModemStateCallback;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$wOCqJY11xoXKwjoBkf4w22QiGVY(Lcom/android/internal/telephony/satellite/SatelliteSessionController;ILjava/util/List;Landroid/telephony/satellite/ISatelliteModemStateCallback;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->lambda$notifyStateChangedEvent$1(ILjava/util/List;Landroid/telephony/satellite/ISatelliteModemStateCallback;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmConnectedState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteSessionController$ConnectedState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mConnectedState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$ConnectedState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEnablingState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteSessionController$EnablingState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mEnablingState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$EnablingState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmExponentialBackoff(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/ExponentialBackoff;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIdleState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIdleState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsDisableCellularModemInProgress(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsDisableCellularModemInProgress:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmListeningState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteSessionController$ListeningState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mListeningState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$ListeningState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLock(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmNotConnectedState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteSessionController$NotConnectedState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mNotConnectedState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$NotConnectedState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPowerOffState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mPowerOffState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteController(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteModemInterface(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteModemInterface;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteStayAtListeningFromReceivingMillis(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteStayAtListeningFromReceivingMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSatelliteStayAtListeningFromSendingMillis(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteStayAtListeningFromSendingMillis:J

    return-wide v0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmTransferringState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)Lcom/android/internal/telephony/satellite/SatelliteSessionController$TransferringState;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mTransferringState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$TransferringState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmCurrentState(Lcom/android/internal/telephony/satellite/SatelliteSessionController;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mCurrentState:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsBinding(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsBound(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBound:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsDisableCellularModemInProgress(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsDisableCellularModemInProgress:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmSatelliteGatewayService(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Landroid/telephony/satellite/stub/ISatelliteGateway;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayService:Landroid/telephony/satellite/stub/ISatelliteGateway;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mbindService(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->bindService()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleSatelliteEnabledStateChanged(Lcom/android/internal/telephony/satellite/SatelliteSessionController;ZLjava/lang/String;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->handleSatelliteEnabledStateChanged(ZLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleSatelliteEnablementStarted(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->handleSatelliteEnablementStarted(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$misReceiving(Lcom/android/internal/telephony/satellite/SatelliteSessionController;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isReceiving(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$misSending(Lcom/android/internal/telephony/satellite/SatelliteSessionController;I)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isSending(I)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mnotifyStateChangedEvent(Lcom/android/internal/telephony/satellite/SatelliteSessionController;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->notifyStateChangedEvent(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mplogd(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->plogd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mploge(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->ploge(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mplogw(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->plogw(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mrestartNbIotInactivityTimer(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->restartNbIotInactivityTimer()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mstartNbIotInactivityTimer(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->startNbIotInactivityTimer()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mstopNbIotInactivityTimer(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->stopNbIotInactivityTimer()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$munbindService(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->unbindService()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 73
    const-string v0, "user"

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    sput-boolean v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->DEBUG:Z

    return-void
.end method

.method protected constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;ZLcom/android/internal/telephony/satellite/SatelliteModemInterface;)V
    .registers 31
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
    .param p5    # Lcom/android/internal/telephony/satellite/SatelliteModemInterface;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PRIVATE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p4

    .line 200
    const-string v3, "SatelliteSessionController"

    move-object/from16 v10, p2

    invoke-direct {v0, v3, v10}, Lcom/android/internal/telephony/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    .line 114
    new-instance v3, Ljava/lang/Object;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iput-object v3, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    .line 117
    const-string v3, ""

    iput-object v3, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServicePackageName:Ljava/lang/String;

    .line 126
    new-instance v3, Lcom/android/internal/telephony/satellite/SatelliteSessionController$UnavailableState;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$UnavailableState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$UnavailableState-IA;)V

    iput-object v3, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mUnavailableState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$UnavailableState;

    .line 127
    new-instance v12, Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState;

    invoke-direct {v12, v0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState-IA;)V

    iput-object v12, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mPowerOffState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState;

    .line 128
    new-instance v13, Lcom/android/internal/telephony/satellite/SatelliteSessionController$EnablingState;

    invoke-direct {v13, v0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$EnablingState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$EnablingState-IA;)V

    iput-object v13, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mEnablingState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$EnablingState;

    .line 129
    new-instance v14, Lcom/android/internal/telephony/satellite/SatelliteSessionController$DisablingState;

    invoke-direct {v14, v0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$DisablingState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$DisablingState-IA;)V

    iput-object v14, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mDisablingState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$DisablingState;

    .line 130
    new-instance v15, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;

    invoke-direct {v15, v0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState-IA;)V

    iput-object v15, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIdleState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$IdleState;

    .line 131
    new-instance v11, Lcom/android/internal/telephony/satellite/SatelliteSessionController$TransferringState;

    invoke-direct {v11, v0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$TransferringState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$TransferringState-IA;)V

    iput-object v11, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mTransferringState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$TransferringState;

    .line 132
    new-instance v9, Lcom/android/internal/telephony/satellite/SatelliteSessionController$ListeningState;

    invoke-direct {v9, v0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$ListeningState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$ListeningState-IA;)V

    iput-object v9, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mListeningState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$ListeningState;

    .line 133
    new-instance v7, Lcom/android/internal/telephony/satellite/SatelliteSessionController$NotConnectedState;

    invoke-direct {v7, v0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$NotConnectedState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$NotConnectedState-IA;)V

    iput-object v7, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mNotConnectedState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$NotConnectedState;

    .line 134
    new-instance v8, Lcom/android/internal/telephony/satellite/SatelliteSessionController$ConnectedState;

    invoke-direct {v8, v0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$ConnectedState;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$ConnectedState-IA;)V

    iput-object v8, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mConnectedState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$ConnectedState;

    const/4 v5, 0x0

    .line 143
    iput-boolean v5, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsDemoMode:Z

    .line 144
    iput-boolean v5, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsDisableCellularModemInProgress:Z

    .line 148
    iput-object v4, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    move-object/from16 v4, p3

    .line 202
    invoke-direct {v0, v1, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isSatellitePersistentLoggingEnabled(Landroid/content/Context;Lcom/android/internal/telephony/flags/FeatureFlags;)Z

    move-result v4

    if-eqz v4, :cond_72

    .line 203
    new-instance v4, Landroid/telephony/PersistentLogger;

    .line 204
    invoke-static/range {p1 .. p1}, Landroid/telephony/DropBoxManagerLoggerBackend;->getInstance(Landroid/content/Context;)Landroid/telephony/DropBoxManagerLoggerBackend;

    move-result-object v6

    invoke-direct {v4, v6}, Landroid/telephony/PersistentLogger;-><init>(Landroid/telephony/PersistentLoggerBackend;)V

    iput-object v4, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    .line 207
    :cond_72
    iput-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mContext:Landroid/content/Context;

    move-object/from16 v1, p5

    .line 208
    iput-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteModemInterface:Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    .line 209
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v1

    iput-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteController:Lcom/android/internal/telephony/satellite/SatelliteController;

    .line 210
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramController;->getInstance()Lcom/android/internal/telephony/satellite/DatagramController;

    move-result-object v1

    iput-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    .line 211
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->getSatelliteStayAtListeningFromSendingMillis()J

    move-result-wide v5

    iput-wide v5, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteStayAtListeningFromSendingMillis:J

    .line 213
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->getSatelliteStayAtListeningFromReceivingMillis()J

    move-result-wide v4

    iput-wide v4, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteStayAtListeningFromReceivingMillis:J

    .line 215
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->getSatelliteNbIotInactivityTimeoutMillis()J

    move-result-wide v4

    iput-wide v4, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteNbIotInactivityTimeoutMillis:J

    .line 216
    new-instance v4, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v4}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v4, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    .line 217
    new-instance v4, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v4, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v4, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsSendingTriggeredDuringTransferringState:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, -0x1

    .line 218
    iput v1, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mCurrentState:I

    .line 219
    iput-boolean v2, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsSatelliteSupported:Z

    .line 220
    new-instance v1, Lcom/android/internal/telephony/ExponentialBackoff;

    new-instance v5, Lcom/android/internal/telephony/satellite/SatelliteSessionController$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V

    const-wide/16 v16, 0x7d0

    const-wide/32 v18, 0xfa00

    const/16 v20, 0x2

    move-object v4, v1

    move-object/from16 v21, v5

    move-wide/from16 v5, v16

    move-object/from16 v22, v7

    move-object/from16 v23, v8

    move-wide/from16 v7, v18

    move-object/from16 v24, v9

    move/from16 v9, v20

    move-object/from16 v10, p2

    move-object v2, v11

    move-object/from16 v11, v21

    invoke-direct/range {v4 .. v11}, Lcom/android/internal/telephony/ExponentialBackoff;-><init>(JJILandroid/os/Looper;Ljava/lang/Runnable;)V

    iput-object v1, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    .line 237
    invoke-virtual {v0, v3}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    .line 238
    invoke-virtual {v0, v12}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    .line 239
    invoke-virtual {v0, v13}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    .line 240
    invoke-virtual {v0, v14}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    .line 241
    invoke-virtual {v0, v15}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    .line 242
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    move-object/from16 v1, v24

    .line 243
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    move-object/from16 v1, v22

    .line 244
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    move-object/from16 v1, v23

    .line 245
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/StateMachine;->addState(Lcom/android/internal/telephony/State;)V

    move/from16 v1, p4

    .line 246
    invoke-direct {v0, v1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->setInitialState(Z)V

    .line 247
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/StateMachine;->start()V

    return-void
.end method

.method static synthetic blacklist access$000(Lcom/android/internal/telephony/satellite/SatelliteSessionController;I)V
    .registers 2

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->removeDeferredMessages(I)V

    return-void
.end method

.method static synthetic blacklist access$100(Lcom/android/internal/telephony/satellite/SatelliteSessionController;I)V
    .registers 2

    .line 69
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->removeMessages(I)V

    return-void
.end method

.method private blacklist bindService()V
    .registers 6

    .line 1019
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1020
    :try_start_3
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    if-nez v1, :cond_b8

    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBound:Z

    if-eqz v1, :cond_d

    goto/16 :goto_b8

    :cond_d
    const/4 v1, 0x1

    .line 1021
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    .line 1022
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_b6

    .line 1023
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {v0}, Lcom/android/internal/telephony/ExponentialBackoff;->start()V

    .line 1025
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->getSatelliteGatewayPackageName()Ljava/lang/String;

    move-result-object v0

    .line 1026
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_35

    .line 1027
    const-string v0, "Unable to bind to the satellite gateway service because the package is undefined."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->ploge(Ljava/lang/String;)V

    .line 1031
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 1032
    :try_start_29
    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    .line 1033
    monitor-exit v2
    :try_end_2c
    .catchall {:try_start_29 .. :try_end_2c} :catchall_32

    .line 1034
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {p0}, Lcom/android/internal/telephony/ExponentialBackoff;->stop()V

    return-void

    :catchall_32
    move-exception p0

    .line 1033
    :try_start_33
    monitor-exit v2
    :try_end_34
    .catchall {:try_start_33 .. :try_end_34} :catchall_32

    throw p0

    .line 1037
    :cond_35
    new-instance v2, Landroid/content/Intent;

    const-string v4, "android.telephony.satellite.SatelliteGatewayService"

    invoke-direct {v2, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1038
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 1040
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection;

    const/4 v4, 0x0

    invoke-direct {v0, p0, v4}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection-IA;)V

    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection;

    .line 1042
    :try_start_47
    iget-object v4, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mContext:Landroid/content/Context;

    invoke-virtual {v4, v2, v0, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    if-eqz v0, :cond_57

    .line 1045
    const-string v0, "Successfully bound to the satellite gateway service."

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->plogd(Ljava/lang/String;)V

    goto :goto_b2

    :catch_55
    move-exception v0

    goto :goto_85

    .line 1047
    :cond_57
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_5a
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_5a} :catch_55

    .line 1048
    :try_start_5a
    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    .line 1049
    monitor-exit v0
    :try_end_5d
    .catchall {:try_start_5a .. :try_end_5d} :catchall_82

    .line 1050
    :try_start_5d
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {v0}, Lcom/android/internal/telephony/ExponentialBackoff;->notifyFailed()V

    .line 1051
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Error binding to the satellite gateway service. Retrying in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    .line 1052
    invoke-virtual {v1}, Lcom/android/internal/telephony/ExponentialBackoff;->getCurrentDelay()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " ms."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1051
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->ploge(Ljava/lang/String;)V
    :try_end_81
    .catch Ljava/lang/Exception; {:try_start_5d .. :try_end_81} :catch_55

    goto :goto_b2

    :catchall_82
    move-exception v1

    .line 1049
    :try_start_83
    monitor-exit v0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_82

    :try_start_84
    throw v1
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_85} :catch_55

    .line 1055
    :goto_85
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1056
    :try_start_88
    iput-boolean v3, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    .line 1057
    monitor-exit v1
    :try_end_8b
    .catchall {:try_start_88 .. :try_end_8b} :catchall_b3

    .line 1058
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {v1}, Lcom/android/internal/telephony/ExponentialBackoff;->notifyFailed()V

    .line 1059
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception binding to the satellite gateway service. Retrying in "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    .line 1060
    invoke-virtual {v2}, Lcom/android/internal/telephony/ExponentialBackoff;->getCurrentDelay()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " ms. Exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1059
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->ploge(Ljava/lang/String;)V

    :goto_b2
    return-void

    :catchall_b3
    move-exception p0

    .line 1057
    :try_start_b4
    monitor-exit v1
    :try_end_b5
    .catchall {:try_start_b4 .. :try_end_b5} :catchall_b3

    throw p0

    :catchall_b6
    move-exception p0

    goto :goto_ba

    .line 1020
    :cond_b8
    :goto_b8
    :try_start_b8
    monitor-exit v0

    return-void

    .line 1022
    :goto_ba
    monitor-exit v0
    :try_end_bb
    .catchall {:try_start_b8 .. :try_end_bb} :catchall_b6

    throw p0
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/satellite/SatelliteSessionController;
    .registers 2

    .line 155
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-nez v0, :cond_b

    .line 156
    const-string v0, "SatelliteSessionController"

    const-string v1, "SatelliteSessionController was not yet initialized."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    :cond_b
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    return-object v0
.end method

.method private blacklist getSatelliteGatewayPackageName()Ljava/lang/String;
    .registers 2
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1011
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServicePackageName:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 1012
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServicePackageName:Ljava/lang/String;

    return-object p0

    .line 1014
    :cond_b
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10402aa

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getSatelliteNbIotInactivityTimeoutMillis()J
    .registers 3

    .line 1140
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isDemoMode()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1141
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0102

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_13
    int-to-long v0, p0

    return-wide v0

    .line 1144
    :cond_15
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0105

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    goto :goto_13
.end method

.method private blacklist getSatelliteStayAtListeningFromReceivingMillis()J
    .registers 3

    .line 1131
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isDemoMode()Z

    move-result v0

    if-eqz v0, :cond_9

    const-wide/16 v0, 0xbb8

    return-wide v0

    .line 1134
    :cond_9
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0106

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private blacklist getSatelliteStayAtListeningFromSendingMillis()J
    .registers 3

    .line 1122
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isDemoMode()Z

    move-result v0

    if-eqz v0, :cond_9

    const-wide/16 v0, 0xbb8

    return-wide v0

    .line 1125
    :cond_9
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v0, 0x10e0107

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    int-to-long v0, p0

    return-wide v0
.end method

.method private blacklist handleSatelliteEnabledStateChanged(ZLjava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_8

    .line 992
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mPowerOffState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    goto :goto_1c

    .line 994
    :cond_8
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": Unexpected satellite radio powered-on state changed event"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->ploge(Ljava/lang/String;)V

    :goto_1c
    return-void
.end method

.method private blacklist handleSatelliteEnablementStarted(Z)V
    .registers 2

    if-nez p1, :cond_7

    .line 1113
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mDisablingState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$DisablingState;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->transitionTo(Lcom/android/internal/telephony/IState;)V

    :cond_7
    return-void
.end method

.method private blacklist isDemoMode()Z
    .registers 1

    .line 426
    iget-boolean p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsDemoMode:Z

    return p0
.end method

.method private blacklist isMockModemAllowed()Z
    .registers 2

    .line 1118
    sget-boolean p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->DEBUG:Z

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

.method private blacklist isNbIotInactivityTimerStarted()Z
    .registers 2

    const/4 v0, 0x6

    .line 1174
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->hasMessages(I)Z

    move-result p0

    return p0
.end method

.method private blacklist isReceiving(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x4

    if-eq p1, p0, :cond_c

    const/4 p0, 0x5

    if-eq p1, p0, :cond_c

    const/4 p0, 0x6

    if-ne p1, p0, :cond_a

    goto :goto_c

    :cond_a
    const/4 p0, 0x0

    goto :goto_d

    :cond_c
    :goto_c
    const/4 p0, 0x1

    :goto_d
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

    .line 1179
    invoke-interface {p2}, Lcom/android/internal/telephony/flags/FeatureFlags;->satellitePersistentLogging()Z

    move-result p0

    if-eqz p0, :cond_8

    const/4 p0, 0x1

    return p0

    .line 1183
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

.method private blacklist isSending(I)Z
    .registers 3

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_8

    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    goto :goto_8

    :cond_7
    const/4 p0, 0x0

    :cond_8
    :goto_8
    return p0
.end method

.method private synthetic blacklist lambda$new$0()V
    .registers 3

    .line 222
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 223
    :try_start_3
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBound:Z

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayService:Landroid/telephony/satellite/stub/ISatelliteGateway;

    if-nez v1, :cond_12

    goto :goto_e

    :catchall_c
    move-exception p0

    goto :goto_2d

    :cond_e
    :goto_e
    iget-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    if-eqz v1, :cond_14

    .line 224
    :cond_12
    monitor-exit v0

    return-void

    .line 226
    :cond_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_c

    .line 227
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection;

    if-eqz v0, :cond_29

    .line 228
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    .line 229
    :try_start_1d
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBound:Z

    .line 230
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    .line 231
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_1d .. :try_end_22} :catchall_26

    .line 232
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->unbindService()V

    goto :goto_29

    :catchall_26
    move-exception p0

    .line 231
    :try_start_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    throw p0

    .line 234
    :cond_29
    :goto_29
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->bindService()V

    return-void

    .line 226
    :goto_2d
    :try_start_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_c

    throw p0
.end method

.method private synthetic blacklist lambda$notifyStateChangedEvent$1(ILjava/util/List;Landroid/telephony/satellite/ISatelliteModemStateCallback;)V
    .registers 6

    .line 978
    :try_start_0
    invoke-interface {p3, p1}, Landroid/telephony/satellite/ISatelliteModemStateCallback;->onSatelliteModemStateChanged(I)V
    :try_end_3
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_3} :catch_4

    goto :goto_1c

    :catch_4
    move-exception p1

    .line 980
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "notifyStateChangedEvent RemoteException: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->plogd(Ljava/lang/String;)V

    .line 981
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1c
    return-void
.end method

.method private synthetic blacklist lambda$notifyStateChangedEvent$2(Landroid/telephony/satellite/ISatelliteModemStateCallback;)V
    .registers 2

    .line 986
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Landroid/telephony/satellite/ISatelliteModemStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static blacklist make(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Z)Lcom/android/internal/telephony/satellite/SatelliteSessionController;
    .registers 11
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

    .line 175
    sget-object v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    if-eqz v0, :cond_8

    iget-boolean v0, v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsSatelliteSupported:Z

    if-eq p3, v0, :cond_18

    .line 176
    :cond_8
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    .line 181
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteModemInterface;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteModemInterface;

    move-result-object v6

    move-object v1, v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;ZLcom/android/internal/telephony/satellite/SatelliteModemInterface;)V

    sput-object v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    .line 183
    :cond_18
    sget-object p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->sInstance:Lcom/android/internal/telephony/satellite/SatelliteSessionController;

    return-object p0
.end method

.method private blacklist notifyStateChangedEvent(I)V
    .registers 5

    .line 973
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mDatagramController:Lcom/android/internal/telephony/satellite/DatagramController;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/satellite/DatagramController;->onSatelliteModemStateChanged(I)V

    .line 975
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 976
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    new-instance v2, Lcom/android/internal/telephony/satellite/SatelliteSessionController$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;ILjava/util/List;)V

    invoke-interface {v1, v2}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 985
    new-instance p1, Lcom/android/internal/telephony/satellite/SatelliteSessionController$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/satellite/SatelliteSessionController;)V

    invoke-interface {v0, p1}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private blacklist plogd(Ljava/lang/String;)V
    .registers 3
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1191
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logd(Ljava/lang/String;)V

    .line 1192
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 1193
    const-string v0, "SatelliteSessionController"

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

    .line 1205
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->loge(Ljava/lang/String;)V

    .line 1206
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 1207
    const-string v0, "SatelliteSessionController"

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

    .line 1198
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->logw(Ljava/lang/String;)V

    .line 1199
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mPersistentLogger:Landroid/telephony/PersistentLogger;

    if-eqz p0, :cond_c

    .line 1200
    const-string v0, "SatelliteSessionController"

    invoke-virtual {p0, v0, p1}, Landroid/telephony/PersistentLogger;->warn(Ljava/lang/String;Ljava/lang/String;)V

    :cond_c
    return-void
.end method

.method private blacklist restartNbIotInactivityTimer()V
    .registers 1

    .line 1150
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->stopNbIotInactivityTimer()V

    .line 1151
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->startNbIotInactivityTimer()V

    return-void
.end method

.method private blacklist setInitialState(Z)V
    .registers 2

    if-eqz p1, :cond_8

    .line 966
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mPowerOffState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$PowerOffState;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->setInitialState(Lcom/android/internal/telephony/State;)V

    goto :goto_d

    .line 968
    :cond_8
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mUnavailableState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$UnavailableState;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/StateMachine;->setInitialState(Lcom/android/internal/telephony/State;)V

    :goto_d
    return-void
.end method

.method private blacklist startNbIotInactivityTimer()V
    .registers 4

    .line 1155
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isNbIotInactivityTimerStarted()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1156
    const-string v0, "NB IOT inactivity timer is already started"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->plogd(Ljava/lang/String;)V

    return-void

    .line 1160
    :cond_c
    invoke-static {}, Lcom/android/internal/telephony/satellite/DatagramController;->getInstance()Lcom/android/internal/telephony/satellite/DatagramController;

    move-result-object v0

    .line 1161
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->isSendingInIdleState()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 1162
    invoke-virtual {v0}, Lcom/android/internal/telephony/satellite/DatagramController;->isPollingInIdleState()Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x6

    .line 1163
    iget-wide v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteNbIotInactivityTimeoutMillis:J

    invoke-virtual {p0, v0, v1, v2}, Lcom/android/internal/telephony/StateMachine;->sendMessageDelayed(IJ)V

    :cond_22
    return-void
.end method

.method private blacklist stopNbIotInactivityTimer()V
    .registers 2

    const/4 v0, 0x6

    .line 1170
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->removeMessages(I)V

    return-void
.end method

.method private blacklist unbindService()V
    .registers 4

    .line 1065
    const-string v0, "unbindService"

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->plogd(Ljava/lang/String;)V

    .line 1066
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mExponentialBackoff:Lcom/android/internal/telephony/ExponentialBackoff;

    invoke-virtual {v0}, Lcom/android/internal/telephony/ExponentialBackoff;->stop()V

    const/4 v0, 0x0

    .line 1067
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayService:Landroid/telephony/satellite/stub/ISatelliteGateway;

    .line 1068
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    monitor-enter v1

    const/4 v2, 0x0

    .line 1069
    :try_start_11
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    .line 1070
    iput-boolean v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBound:Z

    .line 1071
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_11 .. :try_end_16} :catchall_22

    .line 1072
    iget-object v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection;

    if-eqz v1, :cond_21

    .line 1073
    iget-object v2, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 1074
    iput-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection;

    :cond_21
    return-void

    :catchall_22
    move-exception p0

    .line 1071
    :try_start_23
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_23 .. :try_end_24} :catchall_22

    throw p0
.end method


# virtual methods
.method protected blacklist getWhatToString(I)Ljava/lang/String;
    .registers 3

    packed-switch p1, :pswitch_data_2e

    .line 959
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "UNKNOWN EVENT "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2c

    .line 957
    :pswitch_15
    const-string p0, "EVENT_SATELLITE_ENABLEMENT_FAILED"

    goto :goto_2c

    .line 954
    :pswitch_18
    const-string p0, "EVENT_SATELLITE_ENABLEMENT_STARTED"

    goto :goto_2c

    .line 951
    :pswitch_1b
    const-string p0, "EVENT_NB_IOT_INACTIVITY_TIMER_TIMED_OUT"

    goto :goto_2c

    .line 945
    :pswitch_1e
    const-string p0, "EVENT_DISABLE_CELLULAR_MODEM_WHILE_SATELLITE_MODE_IS_ON_DONE"

    goto :goto_2c

    .line 948
    :pswitch_21
    const-string p0, "EVENT_SATELLITE_MODEM_STATE_CHANGED"

    goto :goto_2c

    .line 942
    :pswitch_24
    const-string p0, "EVENT_SATELLITE_ENABLED_STATE_CHANGED"

    goto :goto_2c

    .line 939
    :pswitch_27
    const-string p0, "EVENT_LISTENING_TIMER_TIMEOUT"

    goto :goto_2c

    .line 936
    :pswitch_2a
    const-string p0, "EVENT_DATAGRAM_TRANSFER_STATE_CHANGED"

    :goto_2c
    return-object p0

    nop

    :pswitch_data_2e
    .packed-switch 0x1
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
    .end packed-switch
.end method

.method public blacklist isInEnablingState()Z
    .registers 3

    .line 421
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isInEnablingState: getCurrentState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->plogd(Ljava/lang/String;)V

    .line 422
    invoke-virtual {p0}, Lcom/android/internal/telephony/StateMachine;->getCurrentState()Lcom/android/internal/telephony/IState;

    move-result-object v0

    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mEnablingState:Lcom/android/internal/telephony/satellite/SatelliteSessionController$EnablingState;

    if-ne v0, p0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    :goto_23
    return p0
.end method

.method public blacklist onDatagramTransferStateChanged(II)V
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 261
    new-instance v0, Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;

    invoke-direct {v0, p1, p2}, Lcom/android/internal/telephony/satellite/SatelliteSessionController$DatagramTransferState;-><init>(II)V

    const/4 p2, 0x1

    invoke-virtual {p0, p2, v0}, Lcom/android/internal/telephony/StateMachine;->sendMessage(ILjava/lang/Object;)V

    if-ne p1, p2, :cond_10

    .line 264
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsSendingTriggeredDuringTransferringState:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    :cond_10
    return-void
.end method

.method public blacklist onSatelliteEnabledStateChanged(Z)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 276
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x3

    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist onSatelliteEnablementFailed()V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    const/16 v0, 0x8

    .line 296
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public blacklist onSatelliteEnablementStarted(Z)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 287
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v0, 0x7

    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/StateMachine;->sendMessage(ILjava/lang/Object;)V

    return-void
.end method

.method public blacklist onSatelliteModemStateChanged(I)V
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    const/4 v0, 0x4

    .line 307
    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public blacklist registerForSatelliteModemStateChanged(Landroid/telephony/satellite/ISatelliteModemStateCallback;)V
    .registers 4
    .param p1    # Landroid/telephony/satellite/ISatelliteModemStateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 318
    :try_start_0
    iget v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mCurrentState:I

    invoke-interface {p1, v0}, Landroid/telephony/satellite/ISatelliteModemStateCallback;->onSatelliteModemStateChanged(I)V

    .line 319
    iget-object v0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Landroid/telephony/satellite/ISatelliteModemStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_e} :catch_f

    goto :goto_24

    :catch_f
    move-exception p1

    .line 321
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "registerForSatelliteModemStateChanged: Got RemoteException ex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->ploge(Ljava/lang/String;)V

    :goto_24
    return-void
.end method

.method public blacklist setDemoMode(Z)V
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
        visibility = .enum Lcom/android/internal/annotations/VisibleForTesting$Visibility;->PACKAGE:Lcom/android/internal/annotations/VisibleForTesting$Visibility;
    .end annotation

    .line 412
    iput-boolean p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsDemoMode:Z

    return-void
.end method

.method blacklist setSatelliteGatewayServicePackageName(Ljava/lang/String;)Z
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 376
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isMockModemAllowed()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_d

    .line 377
    const-string p1, "setSatelliteGatewayServicePackageName: modifying satellite gateway service package name is not allowed"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->ploge(Ljava/lang/String;)V

    return v1

    .line 382
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setSatelliteGatewayServicePackageName: config_satellite_gateway_service_package is updated, new packageName="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->plogd(Ljava/lang/String;)V

    if-eqz p1, :cond_2f

    .line 385
    const-string v0, "null"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2c

    goto :goto_2f

    .line 388
    :cond_2c
    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServicePackageName:Ljava/lang/String;

    goto :goto_33

    .line 386
    :cond_2f
    :goto_2f
    const-string p1, ""

    iput-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServicePackageName:Ljava/lang/String;

    .line 391
    :goto_33
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteGatewayServiceConnection:Lcom/android/internal/telephony/satellite/SatelliteSessionController$SatelliteGatewayServiceConnection;

    if-eqz p1, :cond_49

    .line 392
    iget-object p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 393
    :try_start_3a
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBound:Z

    .line 394
    iput-boolean v1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mIsBinding:Z

    .line 395
    monitor-exit p1
    :try_end_3f
    .catchall {:try_start_3a .. :try_end_3f} :catchall_46

    .line 396
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->unbindService()V

    .line 397
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->bindService()V

    goto :goto_49

    :catchall_46
    move-exception p0

    .line 395
    :try_start_47
    monitor-exit p1
    :try_end_48
    .catchall {:try_start_47 .. :try_end_48} :catchall_46

    throw p0

    :cond_49
    :goto_49
    const/4 p0, 0x1

    return p0
.end method

.method blacklist setSatelliteListeningTimeoutDuration(J)Z
    .registers 5

    .line 346
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->isMockModemAllowed()Z

    move-result v0

    if-nez v0, :cond_d

    .line 347
    const-string p1, "Updating listening timeout duration is not allowed"

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->ploge(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0

    .line 351
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSatelliteListeningTimeoutDuration: timeoutMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->plogd(Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-nez v0, :cond_3a

    .line 354
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->getSatelliteStayAtListeningFromSendingMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteStayAtListeningFromSendingMillis:J

    .line 356
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->getSatelliteStayAtListeningFromReceivingMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteStayAtListeningFromReceivingMillis:J

    .line 358
    invoke-direct {p0}, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->getSatelliteNbIotInactivityTimeoutMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteNbIotInactivityTimeoutMillis:J

    goto :goto_40

    .line 360
    :cond_3a
    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteStayAtListeningFromSendingMillis:J

    .line 361
    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteStayAtListeningFromReceivingMillis:J

    .line 362
    iput-wide p1, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mSatelliteNbIotInactivityTimeoutMillis:J

    :goto_40
    const/4 p0, 0x1

    return p0
.end method

.method public blacklist unregisterForSatelliteModemStateChanged(Landroid/telephony/satellite/ISatelliteModemStateCallback;)V
    .registers 2
    .param p1    # Landroid/telephony/satellite/ISatelliteModemStateCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 334
    iget-object p0, p0, Lcom/android/internal/telephony/satellite/SatelliteSessionController;->mListeners:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-interface {p1}, Landroid/telephony/satellite/ISatelliteModemStateCallback;->asBinder()Landroid/os/IBinder;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
