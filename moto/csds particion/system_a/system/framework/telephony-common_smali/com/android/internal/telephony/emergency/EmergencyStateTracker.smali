.class public Lcom/android/internal/telephony/emergency/EmergencyStateTracker;
.super Ljava/lang/Object;
.source "EmergencyStateTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;,
        Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneSwitcherProxy;,
        Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;,
        Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxyImpl;,
        Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;,
        Lcom/android/internal/telephony/emergency/EmergencyStateTracker$OnDisconnectListener;
    }
.end annotation


# static fields
.field public static final blacklist DEFAULT_WAIT_FOR_IN_SERVICE_TIMEOUT_MS:I = 0xbb8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final blacklist EMERGENCY_TYPE_CALL:I = 0x1

.field public static final blacklist EMERGENCY_TYPE_SMS:I = 0x2

.field private static blacklist INSTANCE:Lcom/android/internal/telephony/emergency/EmergencyStateTracker; = null

.field public static final blacklist MSG_EXIT_EMERGENCY_MODE_DONE:I = 0x2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final blacklist MSG_NEW_RINGING_CONNECTION:I = 0x5
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final blacklist MSG_SET_EMERGENCY_CALLBACK_MODE_DONE:I = 0x3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final blacklist MSG_SET_EMERGENCY_MODE_DONE:I = 0x1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static final blacklist MSG_VOICE_REG_STATE_CHANGED:I = 0x6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field


# instance fields
.field private final blacklist mActiveEmergencyCalls:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/telecom/Connection;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mBroadcastEmergencyCallStateChanges:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

.field private final blacklist mConfigManager:Landroid/telephony/CarrierConfigManager;

.field private final blacklist mContext:Landroid/content/Context;

.field private final blacklist mEcmExitReceiver:Landroid/content/BroadcastReceiver;

.field private final blacklist mEcmExitTimeoutMs:J

.field private blacklist mEmergencyCallDomain:I

.field private blacklist mEmergencyMode:I

.field private blacklist mEmergencyTransportChangedFuture:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mExitEcmRunnable:Ljava/lang/Runnable;

.field private final blacklist mHandler:Landroid/os/Handler;

.field private blacklist mIsEmergencyCallStartedDuringEmergencySms:Z

.field private blacklist mIsEmergencyModeInProgress:Z

.field private blacklist mIsEmergencySmsStartedDuringScbm:Z

.field private blacklist mIsInEcm:Z

.field private blacklist mIsInEmergencyCall:Z

.field private blacklist mIsInScbm:Z

.field private final blacklist mIsSuplDdsSwitchRequiredForEmergencyCall:Z

.field private blacklist mIsTestEmergencyNumber:Z

.field private blacklist mIsTestEmergencyNumberForSms:Z

.field private blacklist mIsWaitingForRadioOff:Z

.field private blacklist mLastEmergencyRegistrationResult:Landroid/telephony/EmergencyRegistrationResult;

.field private final blacklist mNoSimEcbmSupported:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mNormalRoutingEmergencyConnection:Landroid/telecom/Connection;

.field private blacklist mOnEcmExitCompleteRunnable:Ljava/lang/Runnable;

.field private blacklist mOngoingCallProperties:I

.field private blacklist mOngoingConnection:Landroid/telecom/Connection;

.field private final blacklist mOngoingEmergencySmsIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mPhone:Lcom/android/internal/telephony/Phone;

.field private blacklist mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

.field private blacklist mPhoneSwitcherProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneSwitcherProxy;

.field private blacklist mRadioOnHelper:Lcom/android/internal/telephony/emergency/RadioOnHelper;

.field private final blacklist mRegistrantidentifier:Ljava/lang/Object;

.field private blacklist mSentEmergencyCallState:Z

.field private blacklist mSmsEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mSmsPhone:Lcom/android/internal/telephony/Phone;

.field private final blacklist mTelephonyManagerProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;

.field private final blacklist mWakeLock:Landroid/os/PowerManager$WakeLock;

.field private blacklist mWasEmergencyModeSetOnModem:Z


# direct methods
.method public static synthetic blacklist $r8$lambda$EzDj4g_G1o8TrbCbS3pBJzONEq4(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;ILjava/lang/Boolean;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->lambda$switchDdsAndSetEmergencyMode$2(Lcom/android/internal/telephony/Phone;ILjava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$Job7oqdbYmp6uir-QQ4i-1S88Nc(Ljava/util/concurrent/CompletableFuture;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->lambda$maybeRejectIncomingCall$5(Ljava/util/concurrent/CompletableFuture;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$PzYBGLDVy5RboDqF9SPa8Yrhg_A(Ljava/lang/Throwable;)Ljava/lang/Void;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->lambda$maybeRejectIncomingCall$6(Ljava/lang/Throwable;)Ljava/lang/Void;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$XBlD6pcGlnFRN3sKoyh4Ema28OA(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->lambda$onEmergencyTransportChanged$3(II)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$mcxSygBRFHOxwOEMA2nAOzFTr0U(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/telecom/Connection;Ljava/lang/Boolean;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->lambda$startEmergencyCall$1(Landroid/telecom/Connection;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$qGrjZfef4D0nmBtaLiHPPKuVY40(Ljava/util/concurrent/CompletableFuture;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->lambda$switchDdsDelayed$4(Ljava/util/concurrent/CompletableFuture;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$xlV7jwJpuOZaevpayb1BigCSo1U(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;IIII)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->lambda$new$0(IIII)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmHandler(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyCallStartedDuringEmergencySms:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsEmergencySmsStartedDuringScbm(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencySmsStartedDuringScbm:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsTestEmergencyNumber(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumber:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsWaitingForRadioOff(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsWaitingForRadioOff:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmOnEcmExitCompleteRunnable(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Ljava/lang/Runnable;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOnEcmExitCompleteRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmOngoingConnection(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Landroid/telecom/Connection;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSmsPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Lcom/android/internal/telephony/Phone;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsEmergencyCallStartedDuringEmergencySms(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyCallStartedDuringEmergencySms:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsEmergencySmsStartedDuringScbm(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencySmsStartedDuringScbm:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmLastEmergencyRegistrationResult(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/telephony/EmergencyRegistrationResult;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mLastEmergencyRegistrationResult:Landroid/telephony/EmergencyRegistrationResult;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmOnEcmExitCompleteRunnable(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Ljava/lang/Runnable;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOnEcmExitCompleteRunnable:Ljava/lang/Runnable;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmPhone(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWasEmergencyModeSetOnModem(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mWasEmergencyModeSetOnModem:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->completeEmergencyMode(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcompleteEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->completeEmergencyMode(II)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mexitEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencyMode(Lcom/android/internal/telephony/Phone;I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mexitEmergencySmsCallbackMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencySmsCallbackMode()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mexitEmergencySmsCallbackModeAndEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencySmsCallbackModeAndEmergencyMode()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleNewRingingConnection(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/os/Message;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->handleNewRingingConnection(Landroid/os/Message;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$misPowerOff(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isPowerOff()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mmaybeNotifyTransportChangeCompleted(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->maybeNotifyTransportChangeCompleted(IZ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;III)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyMode(Lcom/android/internal/telephony/Phone;III)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetEmergencyModeInProgress(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyModeInProgress(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetIsInEmergencyCall(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setIsInEmergencyCall(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mswitchDdsAndSetEmergencyMode(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->switchDdsAndSetEmergencyMode(Lcom/android/internal/telephony/Phone;I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mturnOnRadioAndSwitchDds(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;IZ)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->turnOnRadioAndSwitchDds(Lcom/android/internal/telephony/Phone;IZ)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$munregisterForVoiceRegStateOrRatChanged(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->unregisterForVoiceRegStateOrRatChanged()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smemergencyTypeToString(I)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->emergencyTypeToString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$smisNetworkRegistered(Lcom/android/internal/telephony/Phone;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isNetworkRegistered(Lcom/android/internal/telephony/Phone;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$smisSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result p0

    return p0
.end method

.method static constructor blacklist <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Z)V
    .registers 9

    .line 484
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 140
    iput v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    .line 151
    new-instance v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mExitEcmRunnable:Ljava/lang/Runnable;

    .line 153
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mActiveEmergencyCalls:Ljava/util/Set;

    .line 158
    iput v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyCallDomain:I

    .line 169
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingEmergencySmsIds:Ljava/util/Set;

    .line 178
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mRegistrantidentifier:Ljava/lang/Object;

    .line 180
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNoSimEcbmSupported:Landroid/util/ArrayMap;

    .line 182
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mBroadcastEmergencyCallStateChanges:Landroid/util/ArrayMap;

    .line 184
    new-instance v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    .line 191
    new-instance v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$1;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$1;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEcmExitReceiver:Landroid/content/BroadcastReceiver;

    .line 215
    new-instance v2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda6;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    .line 224
    new-instance v2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda7;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneSwitcherProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneSwitcherProxy;

    const-wide/32 v2, 0x493e0

    .line 485
    iput-wide v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEcmExitTimeoutMs:J

    .line 486
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    .line 487
    new-instance v2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;

    invoke-direct {v2, p0, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    .line 488
    iput-boolean p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsSuplDdsSwitchRequiredForEmergencyCall:Z

    .line 490
    const-class p2, Landroid/os/PowerManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/os/PowerManager;

    const/4 p3, 0x0

    if-eqz p2, :cond_71

    const/4 v3, 0x1

    .line 491
    const-string v4, "telephony:EmergencyStateTracker"

    invoke-virtual {p2, v3, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p2

    goto :goto_72

    :cond_71
    move-object p2, p3

    .line 492
    :goto_72
    iput-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 493
    const-class p2, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/telephony/CarrierConfigManager;

    iput-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz p2, :cond_8c

    .line 496
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    invoke-virtual {p2, v3, v0}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    goto :goto_93

    .line 499
    :cond_8c
    const-string p2, "EmergencyStateTracker"

    const-string v0, "CarrierConfigLoader is not available."

    invoke-static {p2, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 503
    :goto_93
    new-instance p2, Landroid/content/IntentFilter;

    invoke-direct {p2}, Landroid/content/IntentFilter;-><init>()V

    .line 504
    const-string v0, "android.intent.action.EMERGENCY_CALLBACK_MODE_CHANGED"

    invoke-virtual {p2, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 505
    invoke-virtual {p1, v1, p2, p3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 506
    new-instance p2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxyImpl;

    invoke-direct {p2, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxyImpl;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mTelephonyManagerProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;

    .line 508
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->registerForNewRingingConnection()V

    .line 511
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->maybeResetEmergencyCallStateChangedIntent()V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;ZLcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneSwitcherProxy;Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;Lcom/android/internal/telephony/emergency/RadioOnHelper;J)V
    .registers 13
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 531
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 140
    iput v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    .line 151
    new-instance v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mExitEcmRunnable:Ljava/lang/Runnable;

    .line 153
    new-instance v1, Landroid/util/ArraySet;

    invoke-direct {v1}, Landroid/util/ArraySet;-><init>()V

    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mActiveEmergencyCalls:Ljava/util/Set;

    .line 158
    iput v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyCallDomain:I

    .line 169
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingEmergencySmsIds:Ljava/util/Set;

    .line 178
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mRegistrantidentifier:Ljava/lang/Object;

    .line 180
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNoSimEcbmSupported:Landroid/util/ArrayMap;

    .line 182
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mBroadcastEmergencyCallStateChanges:Landroid/util/ArrayMap;

    .line 184
    new-instance v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda5;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCarrierConfigChangeListener:Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;

    .line 191
    new-instance v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$1;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$1;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;)V

    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEcmExitReceiver:Landroid/content/BroadcastReceiver;

    .line 215
    new-instance v2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda6;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    .line 224
    new-instance v2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda7;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneSwitcherProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneSwitcherProxy;

    .line 532
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    .line 533
    new-instance v2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;

    invoke-direct {v2, p0, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$MyHandler;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    .line 534
    iput-boolean p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsSuplDdsSwitchRequiredForEmergencyCall:Z

    .line 535
    iput-object p4, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    .line 536
    iput-object p5, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneSwitcherProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneSwitcherProxy;

    .line 537
    iput-object p6, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mTelephonyManagerProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;

    .line 538
    iput-object p7, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mRadioOnHelper:Lcom/android/internal/telephony/emergency/RadioOnHelper;

    .line 539
    iput-wide p8, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEcmExitTimeoutMs:J

    const/4 p2, 0x0

    .line 540
    iput-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 541
    const-class p3, Landroid/telephony/CarrierConfigManager;

    invoke-virtual {p1, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/telephony/CarrierConfigManager;

    iput-object p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    .line 542
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p4, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;

    invoke-direct {p4, v2}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    invoke-virtual {p3, p4, v0}, Landroid/telephony/CarrierConfigManager;->registerCarrierConfigChangeListener(Ljava/util/concurrent/Executor;Landroid/telephony/CarrierConfigManager$CarrierConfigChangeListener;)V

    .line 544
    new-instance p3, Landroid/content/IntentFilter;

    invoke-direct {p3}, Landroid/content/IntentFilter;-><init>()V

    .line 545
    const-string p4, "android.intent.action.EMERGENCY_CALLBACK_MODE_CHANGED"

    invoke-virtual {p3, p4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 546
    invoke-virtual {p1, v1, p3, p2, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 547
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->registerForNewRingingConnection()V

    return-void
.end method

.method private blacklist clearEmergencyCallInfo()V
    .registers 3

    const/4 v0, 0x0

    .line 707
    iput v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyCallDomain:I

    .line 708
    iput-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumber:Z

    .line 709
    iput-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyCallStartedDuringEmergencySms:Z

    const/4 v1, 0x0

    .line 710
    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 711
    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    .line 712
    iput v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingCallProperties:I

    .line 713
    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    return-void
.end method

.method private blacklist clearEmergencySmsInfo()V
    .registers 2

    .line 1434
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingEmergencySmsIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    const/4 v0, 0x0

    .line 1435
    iput-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencySmsStartedDuringScbm:Z

    .line 1436
    iput-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumberForSms:Z

    const/4 v0, 0x0

    .line 1437
    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 1438
    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    return-void
.end method

.method private blacklist completeEmergencyMode(I)V
    .registers 3

    const/4 v0, 0x0

    .line 819
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->completeEmergencyMode(II)V

    return-void
.end method

.method private blacklist completeEmergencyMode(II)V
    .registers 4

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1c

    .line 825
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result p1

    if-nez p1, :cond_16

    .line 826
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    :cond_16
    if-eqz p2, :cond_37

    .line 830
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->clearEmergencyCallInfo()V

    goto :goto_37

    :cond_1c
    const/4 v0, 0x2

    if-ne p1, v0, :cond_37

    .line 833
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    if-eqz p1, :cond_32

    invoke-virtual {p1}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result p1

    if-nez p1, :cond_32

    .line 834
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    :cond_32
    if-eqz p2, :cond_37

    .line 838
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->clearEmergencySmsInfo()V

    :cond_37
    :goto_37
    return-void
.end method

.method private static blacklist emergencyTypeToString(I)Ljava/lang/String;
    .registers 2

    const/4 v0, 0x1

    if-eq p0, v0, :cond_c

    const/4 v0, 0x2

    if-eq p0, v0, :cond_9

    .line 1849
    const-string p0, "UNKNOWN"

    return-object p0

    .line 1848
    :cond_9
    const-string p0, "SMS"

    return-object p0

    .line 1847
    :cond_c
    const-string p0, "CALL"

    return-object p0
.end method

.method private blacklist enterEmergencyCallbackMode()V
    .registers 5

    .line 1139
    const-string v0, "EmergencyStateTracker"

    const-string v1, "enter ECBM"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    .line 1140
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setIsInEmergencyCall(Z)V

    .line 1142
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_33

    .line 1143
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setIsInEcm(Z)V

    .line 1144
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getUnitTestMode()Z

    move-result v0

    if-nez v0, :cond_22

    .line 1145
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v0}, Landroid/internal/telephony/sysprop/TelephonyProperties;->in_ecm_mode(Ljava/lang/Boolean;)V

    .line 1149
    :cond_22
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->sendEmergencyCallbackModeChange()V

    .line 1150
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInImsEcm()Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 1153
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    check-cast v0, Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->notifyEmergencyCallRegistrants(Z)V

    goto :goto_3c

    .line 1157
    :cond_33
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    check-cast v0, Lcom/android/internal/telephony/GsmCdmaPhone;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->notifyEcbmTimerReset(Ljava/lang/Boolean;)V

    .line 1160
    :cond_3c
    :goto_3c
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyCallbackMode(Lcom/android/internal/telephony/Phone;I)V

    .line 1164
    invoke-static {}, Landroid/internal/telephony/sysprop/TelephonyProperties;->ecm_exit_timer()Ljava/util/Optional;

    move-result-object v0

    iget-wide v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEcmExitTimeoutMs:J

    .line 1165
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 1166
    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mExitEcmRunnable:Ljava/lang/Runnable;

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1169
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz p0, :cond_63

    invoke-virtual {p0, v0, v1}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    :cond_63
    return-void
.end method

.method private blacklist enterEmergencySmsCallbackMode()V
    .registers 5

    .line 1462
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enter SCBM while "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result v1

    if-eqz v1, :cond_13

    const-string v1, "in"

    goto :goto_15

    :cond_13
    const-string v1, "not in"

    :goto_15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " SCBM"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EmergencyStateTracker"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1464
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1466
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result v0

    if-nez v0, :cond_36

    const/4 v0, 0x1

    .line 1467
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setIsInScbm(Z)V

    .line 1470
    :cond_36
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    const/4 v2, 0x2

    invoke-direct {p0, v0, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyCallbackMode(Lcom/android/internal/telephony/Phone;I)V

    .line 1474
    iget-wide v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEcmExitTimeoutMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    .line 1475
    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    .line 1476
    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v3

    if-eqz v3, :cond_64

    .line 1477
    const-string v3, "emergency_sms_mode_timer_ms_int"

    invoke-direct {p0, v2, v3, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfig(ILjava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_64

    .line 1481
    iget-wide v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEcmExitTimeoutMs:J

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Long;->intValue()I

    move-result v0

    .line 1486
    :cond_64
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    int-to-long v2, v0

    invoke-virtual {p0, v1, v2, v3}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    return-void
.end method

.method private blacklist exitEmergencyMode(Lcom/android/internal/telephony/Phone;I)V
    .registers 8

    .line 890
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "exitEmergencyMode for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->emergencyTypeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EmergencyStateTracker"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p2, v3, :cond_32

    .line 893
    iget-object v4, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v4, :cond_44

    invoke-static {p1, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result v4

    if-eqz v4, :cond_44

    .line 895
    const-string p1, "exitEmergencyMode: waits for emergency SMS end."

    invoke-static {v1, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 896
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setIsInEmergencyCall(Z)V

    return-void

    :cond_32
    if-ne p2, v0, :cond_44

    .line 900
    iget-object v4, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v4, :cond_44

    invoke-static {p1, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result v4

    if-eqz v4, :cond_44

    .line 902
    const-string p0, "exitEmergencyMode: waits for emergency call end."

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 907
    :cond_44
    iget v4, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    if-nez v4, :cond_49

    return-void

    .line 910
    :cond_49
    iput v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    .line 911
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyModeInProgress(Z)V

    .line 913
    iget-object v3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    .line 914
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    .line 913
    invoke-virtual {v3, v0, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    .line 915
    iget-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mWasEmergencyModeSetOnModem:Z

    if-nez v0, :cond_69

    .line 916
    const-string p0, "Emergency mode was not set on modem: Skipping exiting emergency mode."

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 918
    invoke-static {p2, p0, p0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 921
    invoke-virtual {p2}, Landroid/os/Message;->sendToTarget()V

    return-void

    .line 925
    :cond_69
    iput-boolean v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mWasEmergencyModeSetOnModem:Z

    .line 926
    invoke-virtual {p1, p2}, Lcom/android/internal/telephony/Phone;->exitEmergencyMode(Landroid/os/Message;)V

    return-void
.end method

.method private blacklist exitEmergencySmsCallbackMode()V
    .registers 4

    .line 1511
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 1513
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    .line 1514
    const-string v0, "EmergencyStateTracker"

    const-string v2, "exit SCBM"

    invoke-static {v0, v2}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1515
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setIsInScbm(Z)V

    .line 1518
    :cond_17
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingEmergencySmsIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 1519
    iput-boolean v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumberForSms:Z

    const/4 v0, 0x0

    .line 1520
    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    :cond_24
    return-void
.end method

.method private blacklist exitEmergencySmsCallbackModeAndEmergencyMode()V
    .registers 3

    .line 1494
    const-string v0, "EmergencyStateTracker"

    const-string v1, "exit SCBM and emergency mode"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1495
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    .line 1496
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result v1

    .line 1497
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencySmsCallbackMode()V

    if-eqz v1, :cond_1e

    .line 1500
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingEmergencySmsIds:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    const/4 v1, 0x2

    .line 1502
    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencyMode(Lcom/android/internal/telephony/Phone;I)V

    :cond_1e
    return-void
.end method

.method private blacklist getBroadcastEmergencyCallStateChanges(Lcom/android/internal/telephony/Phone;)Z
    .registers 2

    .line 1923
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mBroadcastEmergencyCallStateChanges:Landroid/util/ArrayMap;

    .line 1924
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    .line 1923
    invoke-virtual {p0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    if-nez p0, :cond_14

    const/4 p0, 0x0

    goto :goto_18

    .line 1925
    :cond_14
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    :goto_18
    return p0
.end method

.method private blacklist getConfig(ILjava/lang/String;I)I
    .registers 5

    .line 1796
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfigBundle(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Landroid/os/PersistableBundle;->getInt(Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method private blacklist getConfig(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 1793
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfigBundle(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Landroid/os/PersistableBundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private blacklist getConfig(ILjava/lang/String;Z)Z
    .registers 5

    .line 1802
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfigBundle(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private blacklist getConfig(ILjava/lang/String;)[Ljava/lang/String;
    .registers 4

    .line 1799
    filled-new-array {p2}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfigBundle(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    invoke-virtual {p0, p2}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private varargs blacklist getConfigBundle(I[Ljava/lang/String;)Landroid/os/PersistableBundle;
    .registers 3

    .line 1805
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    if-nez p0, :cond_a

    new-instance p0, Landroid/os/PersistableBundle;

    invoke-direct {p0}, Landroid/os/PersistableBundle;-><init>()V

    return-object p0

    .line 1806
    :cond_a
    invoke-virtual {p0, p1, p2}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p0

    return-object p0
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/emergency/EmergencyStateTracker;
    .registers 2

    .line 474
    sget-object v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->INSTANCE:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    if-eqz v0, :cond_5

    return-object v0

    .line 475
    :cond_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "EmergencyStateTracker is not ready!"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist getRingingCall(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/Call;
    .registers 5

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return-object p0

    .line 1950
    :cond_4
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 1952
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    sget-object v2, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    if-eq v1, v2, :cond_1b

    .line 1953
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v1

    sget-object v2, Lcom/android/internal/telephony/Call$State;->DISCONNECTED:Lcom/android/internal/telephony/Call$State;

    if-eq v1, v2, :cond_1b

    return-object v0

    .line 1957
    :cond_1b
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object p1

    if-eqz p1, :cond_25

    .line 1959
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    :cond_25
    if-eqz p1, :cond_3a

    if-eqz v0, :cond_3a

    .line 1962
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object p1

    sget-object v1, Lcom/android/internal/telephony/Call$State;->IDLE:Lcom/android/internal/telephony/Call$State;

    if-eq p1, v1, :cond_3a

    .line 1963
    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object p1

    sget-object v1, Lcom/android/internal/telephony/Call$State;->DISCONNECTED:Lcom/android/internal/telephony/Call$State;

    if-eq p1, v1, :cond_3a

    return-object v0

    :cond_3a
    return-object p0
.end method

.method private blacklist handleNewRingingConnection(Landroid/os/Message;)V
    .registers 5

    .line 2042
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/Connection;

    if-nez p1, :cond_b

    return-void

    .line 2044
    :cond_b
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNormalRoutingEmergencyConnection:Landroid/telecom/Connection;

    const/4 v1, 0x6

    const/4 v2, 0x4

    if-eqz v0, :cond_1f

    .line 2045
    invoke-virtual {v0}, Landroid/telecom/Connection;->getState()I

    move-result v0

    if-eq v0, v2, :cond_1f

    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNormalRoutingEmergencyConnection:Landroid/telecom/Connection;

    .line 2046
    invoke-virtual {v0}, Landroid/telecom/Connection;->getState()I

    move-result v0

    if-ne v0, v1, :cond_32

    :cond_1f
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    if-eqz v0, :cond_5d

    .line 2048
    invoke-virtual {v0}, Landroid/telecom/Connection;->getState()I

    move-result v0

    if-eq v0, v2, :cond_5d

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    .line 2049
    invoke-virtual {p0}, Landroid/telecom/Connection;->getState()I

    move-result p0

    if-ne p0, v1, :cond_32

    goto :goto_5d

    .line 2052
    :cond_32
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getPhoneType()I

    move-result p0

    const/4 v0, 0x5

    const-string v1, "EmergencyStateTracker"

    if-ne p0, v0, :cond_4a

    move-object p0, p1

    check-cast p0, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 2053
    invoke-virtual {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isIncomingCallAutoRejected()Z

    move-result p0

    if-eqz p0, :cond_4a

    .line 2054
    const-string p0, "handleNewRingingConnection auto rejected call"

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5d

    .line 2057
    :cond_4a
    :try_start_4a
    const-string p0, "handleNewRingingConnection silently drop incoming call"

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2058
    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->getCall()Lcom/android/internal/telephony/Call;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/Call;->hangup()V
    :try_end_56
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_4a .. :try_end_56} :catch_57

    goto :goto_5d

    :catch_57
    move-exception p0

    .line 2060
    const-string p1, "handleNewRingingConnection"

    invoke-static {v1, p1, p0}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_5d
    :goto_5d
    return-void
.end method

.method private blacklist isAirplaneModeOn(Landroid/content/Context;)Z
    .registers 3

    .line 1567
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string p1, "airplane_mode_on"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    if-lez p0, :cond_e

    const/4 v0, 0x1

    :cond_e
    return v0
.end method

.method private blacklist isAvailableForEmergencyCalls(Lcom/android/internal/telephony/Phone;)Z
    .registers 2

    .line 1813
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->getState()I

    move-result p0

    if-eqz p0, :cond_17

    .line 1814
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    invoke-virtual {p0}, Landroid/telephony/ServiceState;->isEmergencyOnly()Z

    move-result p0

    if-eqz p0, :cond_15

    goto :goto_17

    :cond_15
    const/4 p0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 p0, 0x1

    :goto_18
    return p0
.end method

.method private blacklist isEmergencyModeInProgress()Z
    .registers 1

    .line 862
    iget-boolean p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyModeInProgress:Z

    return p0
.end method

.method private static blacklist isNetworkRegistered(Lcom/android/internal/telephony/Phone;)Z
    .registers 3

    .line 1818
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object p0

    if-eqz p0, :cond_26

    const/4 v0, 0x2

    const/4 v1, 0x1

    .line 1820
    invoke-virtual {p0, v0, v1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    if-eqz v0, :cond_19

    .line 1823
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->isNetworkRegistered()Z

    move-result v0

    if-eqz v0, :cond_19

    return v1

    .line 1827
    :cond_19
    invoke-virtual {p0, v1, v1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object p0

    if-eqz p0, :cond_26

    .line 1830
    invoke-virtual {p0}, Landroid/telephony/NetworkRegistrationInfo;->isNetworkRegistered()Z

    move-result p0

    if-eqz p0, :cond_26

    return v1

    :cond_26
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist isPowerOff()Z
    .registers 6

    .line 1539
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    invoke-interface {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_9
    if-ge v2, v0, :cond_20

    aget-object v3, p0, v2

    .line 1540
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/ServiceStateTracker;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v3

    .line 1541
    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getState()I

    move-result v3

    const/4 v4, 0x3

    if-eq v3, v4, :cond_1d

    return v1

    :cond_1d
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_20
    const/4 p0, 0x1

    return p0
.end method

.method private blacklist isRadioOn()Z
    .registers 5

    .line 1529
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    invoke-interface {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_9
    if-ge v1, v0, :cond_15

    aget-object v3, p0, v1

    .line 1530
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->isRadioOn()Z

    move-result v3

    or-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_15
    return v2
.end method

.method private static blacklist isSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z
    .registers 2

    if-eqz p0, :cond_10

    if-eqz p1, :cond_10

    .line 1842
    invoke-virtual {p0}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p0

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p1

    if-ne p0, p1, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private blacklist isSimReady(II)Z
    .registers 3

    .line 1917
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result p2

    if-eqz p2, :cond_11

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mTelephonyManagerProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;

    .line 1918
    invoke-interface {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;->getSimState(I)I

    move-result p0

    const/4 p1, 0x5

    if-ne p0, p1, :cond_11

    const/4 p0, 0x1

    goto :goto_12

    :cond_11
    const/4 p0, 0x0

    :goto_12
    return p0
.end method

.method private blacklist isThereOtherPhone(IZ)Z
    .registers 14

    .line 2148
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_9
    if-ge v3, v1, :cond_8f

    aget-object v4, v0, v3

    .line 2149
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v5

    if-ne v5, p1, :cond_14

    goto :goto_69

    .line 2154
    :cond_14
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v4

    .line 2155
    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v6

    const-string v7, "isThereOtherPhone phoneId="

    const-string v8, "EmergencyStateTracker"

    if-nez v6, :cond_3d

    .line 2156
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", subId="

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_69

    .line 2159
    :cond_3d
    iget-object v4, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mTelephonyManagerProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;

    invoke-interface {v4, v5}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;->getSimState(I)I

    move-result v4

    const/4 v6, 0x5

    .line 2160
    const-string v9, ", simState="

    const/4 v10, 0x1

    if-eq v4, v6, :cond_6c

    if-eqz p2, :cond_51

    if-eq v4, v10, :cond_51

    const/4 v6, 0x6

    if-eq v4, v6, :cond_51

    goto :goto_6c

    .line 2167
    :cond_51
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_69
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 2163
    :cond_6c
    :goto_6c
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "isThereOtherPhone found, ignoreLockState="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, ", phoneId="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v10

    :cond_8f
    return v2
.end method

.method private static blacklist isVoWiFi(I)Z
    .registers 2

    .line 0
    and-int/lit8 v0, p0, 0x8

    if-gtz v0, :cond_b

    and-int/lit16 p0, p0, 0x2000

    if-lez p0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 p0, 0x1

    :goto_c
    return p0
.end method

.method private static synthetic blacklist lambda$maybeRejectIncomingCall$5(Ljava/util/concurrent/CompletableFuture;)V
    .registers 2

    .line 2011
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method private static synthetic blacklist lambda$maybeRejectIncomingCall$6(Ljava/lang/Throwable;)Ljava/lang/Void;
    .registers 3

    .line 2015
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "maybeRejectIncomingCall - exceptionally= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "EmergencyStateTracker"

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method private synthetic blacklist lambda$new$0(IIII)V
    .registers 5

    .line 185
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->onCarrierConfigurationChanged(II)V

    return-void
.end method

.method private synthetic blacklist lambda$onEmergencyTransportChanged$3(II)V
    .registers 3

    .line 1018
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->onEmergencyTransportChanged(II)V

    return-void
.end method

.method private synthetic blacklist lambda$startEmergencyCall$1(Landroid/telecom/Connection;Ljava/lang/Boolean;)V
    .registers 5

    .line 644
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "maybeRejectIncomingCall : result = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "EmergencyStateTracker"

    invoke-static {v0, p2}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 645
    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    invoke-static {p2, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3c

    .line 646
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "maybeRejectIncomingCall "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 647
    invoke-virtual {p1}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " canceled."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 646
    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 650
    :cond_3c
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 p2, 0x1

    iget-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumber:Z

    invoke-direct {p0, p1, p2, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->turnOnRadioAndSwitchDds(Lcom/android/internal/telephony/Phone;IZ)V

    return-void
.end method

.method private synthetic blacklist lambda$switchDdsAndSetEmergencyMode$2(Lcom/android/internal/telephony/Phone;ILjava/lang/Boolean;)V
    .registers 16

    .line 718
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "switchDdsDelayed: result = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EmergencyStateTracker"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 719
    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    if-nez p3, :cond_21

    .line 721
    const-string p3, "DDS Switch failed."

    invoke-static {v1, p3}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    :cond_21
    iget p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    const/4 v0, 0x1

    if-eq p3, v0, :cond_2a

    .line 729
    invoke-direct {p0, p1, p2, v0, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyMode(Lcom/android/internal/telephony/Phone;III)V

    goto :goto_47

    .line 733
    :cond_2a
    new-instance p1, Landroid/telephony/EmergencyRegistrationResult;

    const-string v10, ""

    const-string v11, ""

    const/4 v2, 0x0

    const/4 v3, 0x4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const-string v9, ""

    move-object v1, p1

    invoke-direct/range {v1 .. v11}, Landroid/telephony/EmergencyRegistrationResult;-><init>(IIIZZIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mLastEmergencyRegistrationResult:Landroid/telephony/EmergencyRegistrationResult;

    if-ne p2, v0, :cond_44

    .line 738
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setIsInEmergencyCall(Z)V

    .line 740
    :cond_44
    invoke-direct {p0, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->completeEmergencyMode(I)V

    :goto_47
    return-void
.end method

.method private static synthetic blacklist lambda$switchDdsDelayed$4(Ljava/util/concurrent/CompletableFuture;)V
    .registers 2

    .line 1692
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    return-void
.end method

.method public static blacklist make(Landroid/content/Context;Z)V
    .registers 4

    .line 462
    sget-object v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->INSTANCE:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    if-nez v0, :cond_f

    .line 463
    new-instance v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;-><init>(Landroid/content/Context;Landroid/os/Looper;Z)V

    sput-object v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->INSTANCE:Lcom/android/internal/telephony/emergency/EmergencyStateTracker;

    :cond_f
    return-void
.end method

.method private blacklist maybeNotifyTransportChangeCompleted(IZ)V
    .registers 5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    return-void

    .line 963
    :cond_4
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyTransportChangedFuture:Ljava/util/concurrent/CompletableFuture;

    if-eqz p1, :cond_2a

    .line 965
    monitor-enter p1

    .line 966
    :try_start_9
    invoke-virtual {p1}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result v1

    if-nez v1, :cond_26

    .line 967
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isEmergencyModeInProgress()Z

    move-result v1

    if-nez v1, :cond_1c

    iget p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    if-eq p0, v0, :cond_1e

    goto :goto_1c

    :catchall_1a
    move-exception p0

    goto :goto_28

    :cond_1c
    :goto_1c
    if-eqz p2, :cond_26

    .line 969
    :cond_1e
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 970
    invoke-virtual {p1}, Ljava/lang/Object;->notifyAll()V

    .line 972
    :cond_26
    monitor-exit p1

    goto :goto_2a

    :goto_28
    monitor-exit p1
    :try_end_29
    .catchall {:try_start_9 .. :try_end_29} :catchall_1a

    throw p0

    :cond_2a
    :goto_2a
    return-void
.end method

.method private blacklist maybeRejectIncomingCall(Ljava/util/function/Consumer;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 1977
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-nez v0, :cond_10

    if-eqz p1, :cond_f

    .line 1980
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_f
    return-void

    .line 1986
    :cond_10
    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_13
    const-string v4, "EmergencyStateTracker"

    if-ge v3, v1, :cond_28

    aget-object v2, v0, v3

    .line 1987
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getRingingCall(Lcom/android/internal/telephony/Phone;)Lcom/android/internal/telephony/Call;

    move-result-object v2

    if-eqz v2, :cond_25

    .line 1989
    const-string v0, "maybeRejectIncomingCall found a ringing call"

    invoke-static {v4, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_28

    :cond_25
    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :cond_28
    :goto_28
    if-nez v2, :cond_32

    if-eqz p1, :cond_31

    .line 1996
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_31
    return-void

    .line 2002
    :cond_32
    :try_start_32
    invoke-virtual {v2}, Lcom/android/internal/telephony/Call;->hangup()V

    if-nez p1, :cond_38

    return-void

    .line 2005
    :cond_38
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 2006
    invoke-virtual {v2}, Lcom/android/internal/telephony/Call;->getLatestConnection()Lcom/android/internal/telephony/Connection;

    move-result-object v1

    .line 2007
    new-instance v2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$OnDisconnectListener;

    invoke-direct {v2, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$OnDisconnectListener;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/Connection;->addListener(Lcom/android/internal/telephony/Connection$Listener;)V

    .line 2009
    new-instance v1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 2010
    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    new-instance v3, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda2;

    invoke-direct {v3, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda2;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    const-wide/16 v5, 0xbb8

    invoke-virtual {v2, v3, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2013
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    .line 2014
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    .line 2013
    invoke-virtual {v0, v1, p1, v2}, Ljava/util/concurrent/CompletableFuture;->acceptEitherAsync(Ljava/util/concurrent/CompletionStage;Ljava/util/function/Consumer;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    new-instance v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda3;-><init>()V

    .line 2014
    invoke-virtual {p0, v0}, Ljava/util/concurrent/CompletableFuture;->exceptionally(Ljava/util/function/Function;)Ljava/util/concurrent/CompletableFuture;
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_70} :catch_71

    goto :goto_91

    :catch_71
    move-exception p0

    .line 2019
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "maybeRejectIncomingCall - exception= "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v4, p0}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_91

    .line 2021
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_91
    :goto_91
    return-void
.end method

.method private blacklist onCarrierConfigurationChanged(II)V
    .registers 15

    .line 1854
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onCarrierConfigChanged slotIndex="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", subId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "EmergencyStateTracker"

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-gez p1, :cond_21

    return-void

    .line 1861
    :cond_21
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNoSimEcbmSupported:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    .line 1862
    const-string v3, ", ecbmSupported="

    const-string v4, "no_sim_ecbm_support"

    if-nez v0, :cond_78

    .line 1863
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 1864
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    .line 1865
    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 1864
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    .line 1866
    iget-object v6, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNoSimEcbmSupported:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1867
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onCarrierConfigChanged load from preference slotIndex="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v11, v5

    move-object v5, v0

    move-object v0, v11

    goto :goto_79

    :cond_78
    const/4 v5, 0x0

    .line 1871
    :goto_79
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSimReady(II)Z

    move-result v6

    if-nez v6, :cond_85

    .line 1872
    const-string p0, "onCarrierConfigChanged SIM not ready"

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1876
    :cond_85
    const-string v6, "imsemergency.emergency_callback_mode_supported_bool"

    const-string v7, "broadcast_emergency_call_state_changes_bool"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v8

    invoke-direct {p0, p2, v8}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfigBundle(I[Ljava/lang/String;)Landroid/os/PersistableBundle;

    move-result-object p2

    .line 1879
    invoke-virtual {p2}, Landroid/os/PersistableBundle;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_9d

    .line 1880
    const-string p0, "onCarrierConfigChanged empty result"

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1884
    :cond_9d
    invoke-static {p2}, Landroid/telephony/CarrierConfigManager;->isConfigForIdentifiedCarrier(Landroid/os/PersistableBundle;)Z

    move-result v8

    if-nez v8, :cond_a9

    .line 1885
    const-string p0, "onCarrierConfigChanged not carrier specific configuration"

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1890
    :cond_a9
    invoke-virtual {p2, v7}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v7

    .line 1891
    iget-object v8, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mBroadcastEmergencyCallStateChanges:Landroid/util/ArrayMap;

    .line 1892
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    .line 1891
    invoke-virtual {v8, v9, v10}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1894
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", broadcastEmergencyCallStateChanges="

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1898
    invoke-virtual {p2, v6}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result p2

    .line 1899
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-ne p2, v0, :cond_df

    return-void

    .line 1903
    :cond_df
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNoSimEcbmSupported:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-virtual {v0, v1, v6}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-nez v5, :cond_f4

    .line 1906
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 1908
    :cond_f4
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 1909
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1910
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1912
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onCarrierConfigChanged preference updated slotIndex="

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private blacklist possiblyOverrideDefaultDataForEmergencyCall(Lcom/android/internal/telephony/Phone;)Ljava/util/concurrent/CompletableFuture;
    .registers 8
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            ")",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation

    .line 1717
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mTelephonyManagerProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;

    invoke-interface {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$TelephonyManagerProxy;->getPhoneCount()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_10

    .line 1720
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    .line 1724
    :cond_10
    iget-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsSuplDdsSwitchRequiredForEmergencyCall:Z

    const-string v2, "EmergencyStateTracker"

    if-nez v0, :cond_22

    .line 1725
    const-string p0, "possiblyOverrideDefaultDataForEmergencyCall: not switching DDS, does not require DDS switch."

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1727
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    .line 1731
    :cond_22
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isAvailableForEmergencyCalls(Lcom/android/internal/telephony/Phone;)Z

    move-result v0

    if-nez v0, :cond_34

    .line 1732
    const-string p0, "possiblyOverrideDefaultDataForEmergencyCall: not switching DDS"

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1733
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    .line 1738
    :cond_34
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getVoiceRoaming()Z

    move-result v0

    .line 1743
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    const-string v4, "gps.es_supl_data_plane_only_roaming_plmn_string_array"

    invoke-direct {p0, v3, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfig(ILjava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_5c

    .line 1745
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    .line 1746
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5c

    move v1, v4

    :cond_5c
    if-eqz v0, :cond_6c

    if-eqz v1, :cond_6c

    .line 1750
    const-string p0, "possiblyOverrideDefaultDataForEmergencyCall: roaming network is assumed to support CP fallback, not switching DDS."

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1752
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    .line 1757
    :cond_6c
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    const-string v3, "gps.es_supl_control_plane_support_int"

    invoke-direct {p0, v0, v3, v4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfig(ILjava/lang/String;I)I

    move-result v0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_87

    if-eqz v1, :cond_87

    .line 1762
    const-string p0, "possiblyOverrideDefaultDataForEmergencyCall: not switching DDS, carrier supports CP fallback."

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1764
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    .line 1771
    :cond_87
    :try_start_87
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    const-string v1, "gps.es_extension_sec"

    const-string v3, "0"

    invoke-direct {p0, v0, v1, v3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfig(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_97
    .catch Ljava/lang/NumberFormatException; {:try_start_87 .. :try_end_97} :catch_97

    .line 1776
    :catch_97
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 1778
    :try_start_9c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "possiblyOverrideDefaultDataForEmergencyCall: overriding DDS for "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "seconds"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1780
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneSwitcherProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneSwitcherProxy;

    invoke-interface {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneSwitcherProxy;->getPhoneSwitcher()Lcom/android/internal/telephony/data/PhoneSwitcher;

    move-result-object p0

    .line 1781
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p1

    .line 1780
    invoke-virtual {p0, p1, v4, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->overrideDefaultDataForEmergency(IILjava/util/concurrent/CompletableFuture;)V
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_9c .. :try_end_c2} :catch_c3

    goto :goto_e2

    :catch_c3
    move-exception p0

    .line 1784
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "possiblyOverrideDefaultDataForEmergencyCall: exception = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1785
    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1784
    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1786
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    :goto_e2
    return-object v0
.end method

.method private blacklist registerForNewRingingConnection()V
    .registers 8

    .line 2027
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 2032
    :cond_9
    array-length v1, v0

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_1a

    aget-object v3, v0, v2

    .line 2033
    iget-object v4, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    const/4 v5, 0x5

    iget-object v6, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mRegistrantidentifier:Ljava/lang/Object;

    invoke-virtual {v3, v4, v5, v6}, Lcom/android/internal/telephony/Phone;->registerForNewRingingConnection(Landroid/os/Handler;ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_1a
    return-void
.end method

.method private blacklist registerForVoiceRegStateOrRatChanged()V
    .registers 8

    .line 1547
    iget-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsWaitingForRadioOff:Z

    if-eqz v0, :cond_5

    return-void

    .line 1548
    :cond_5
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1f

    aget-object v3, v0, v2

    .line 1549
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v3

    iget-object v4, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    const/4 v5, 0x6

    const/4 v6, 0x0

    invoke-virtual {v3, v4, v5, v6}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForVoiceRegStateOrRatChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_1f
    const/4 v0, 0x1

    .line 1552
    iput-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsWaitingForRadioOff:Z

    return-void
.end method

.method private blacklist releaseWakeLock()V
    .registers 3

    .line 1205
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_2b

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1207
    :try_start_a
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {p0}, Landroid/os/PowerManager$WakeLock;->release()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_f} :catch_10

    goto :goto_2b

    :catch_10
    move-exception p0

    .line 1210
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WakeLock already released: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "EmergencyStateTracker"

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2b
    :goto_2b
    return-void
.end method

.method private blacklist sendEmergencyCallStateChange(Lcom/android/internal/telephony/Phone;Z)V
    .registers 5

    if-eqz p2, :cond_c

    .line 1283
    iget-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSentEmergencyCallState:Z

    if-nez v0, :cond_c

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getBroadcastEmergencyCallStateChanges(Lcom/android/internal/telephony/Phone;)Z

    move-result v0

    if-nez v0, :cond_12

    :cond_c
    if-nez p2, :cond_44

    iget-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSentEmergencyCallState:Z

    if-eqz v0, :cond_44

    .line 1285
    :cond_12
    iput-boolean p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSentEmergencyCallState:Z

    .line 1286
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendEmergencyCallStateChange: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EmergencyStateTracker"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1287
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.EMERGENCY_CALL_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1288
    const-string v1, "android.telephony.extra.PHONE_IN_EMERGENCY_CALL"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1289
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p1

    invoke-static {v0, p1}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 1290
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    sget-object p1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, p1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    :cond_44
    return-void
.end method

.method private blacklist sendEmergencyCallbackModeChange()V
    .registers 4

    .line 1227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendEmergencyCallbackModeChange: isInEcm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "EmergencyStateTracker"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1229
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.EMERGENCY_CALLBACK_MODE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1230
    const-string v1, "android.telephony.extra.PHONE_IN_ECM_STATE"

    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1231
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {v0, v1}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 1232
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private blacklist setEmergencyCallbackMode(Lcom/android/internal/telephony/Phone;I)V
    .registers 4

    const/4 v0, 0x1

    if-ne p2, v0, :cond_4

    goto :goto_1b

    :cond_4
    const/4 v0, 0x2

    if-ne p2, v0, :cond_1f

    .line 805
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mActiveEmergencyCalls:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingEmergencySmsIds:Ljava/util/Set;

    .line 806
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    :goto_1b
    const/4 v0, 0x3

    .line 813
    invoke-direct {p0, p1, p2, v0, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyMode(Lcom/android/internal/telephony/Phone;III)V

    :cond_1f
    return-void
.end method

.method private blacklist setEmergencyMode(Lcom/android/internal/telephony/Phone;III)V
    .registers 9

    .line 755
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setEmergencyMode from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 756
    invoke-static {p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->emergencyTypeToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 755
    const-string v1, "EmergencyStateTracker"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    iget v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    if-ne v0, p3, :cond_35

    const/4 p1, 0x0

    .line 760
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->maybeNotifyTransportChangeCompleted(IZ)V

    return-void

    :cond_35
    const/4 v0, 0x1

    if-ne p2, v0, :cond_4e

    if-ne p3, v0, :cond_4e

    .line 766
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isEmergencyModeInProgress()Z

    move-result v2

    if-eqz v2, :cond_4e

    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEmergencyMode()Z

    move-result v2

    if-nez v2, :cond_4e

    .line 768
    iput p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    .line 769
    const-string p0, "setEmergencyMode wait for the completion of exitEmergencyMode"

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 773
    :cond_4e
    iput p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    .line 774
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyModeInProgress(Z)V

    .line 776
    iget-object v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, p4, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p4

    .line 777
    iget-boolean v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumberForSms:Z

    if-eqz v2, :cond_89

    const/4 v2, 0x2

    if-ne p2, v2, :cond_89

    .line 778
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "TestEmergencyNumber for "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->emergencyTypeToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": Skipping setting emergency mode on modem."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    .line 781
    invoke-static {p4, p0, p0}, Landroid/os/AsyncResult;->forMessage(Landroid/os/Message;Ljava/lang/Object;Ljava/lang/Throwable;)Landroid/os/AsyncResult;

    .line 784
    invoke-virtual {p4}, Landroid/os/Message;->sendToTarget()V

    return-void

    .line 788
    :cond_89
    iput-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mWasEmergencyModeSetOnModem:Z

    .line 789
    invoke-virtual {p1, p3, p4}, Lcom/android/internal/telephony/Phone;->setEmergencyMode(ILandroid/os/Message;)V

    return-void
.end method

.method private blacklist setEmergencyModeInProgress(Z)V
    .registers 2

    .line 855
    iput-boolean p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyModeInProgress:Z

    return-void
.end method

.method private blacklist setIsInEcm(Z)V
    .registers 2

    .line 1252
    iput-boolean p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsInEcm:Z

    return-void
.end method

.method private blacklist setIsInEmergencyCall(Z)V
    .registers 2

    .line 871
    iput-boolean p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsInEmergencyCall:Z

    return-void
.end method

.method private blacklist setIsInScbm(Z)V
    .registers 2

    .line 1455
    iput-boolean p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsInScbm:Z

    return-void
.end method

.method private blacklist switchDdsAndSetEmergencyMode(Lcom/android/internal/telephony/Phone;I)V
    .registers 4

    .line 717
    new-instance v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda9;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/Phone;I)V

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->switchDdsDelayed(Lcom/android/internal/telephony/Phone;Ljava/util/function/Consumer;)V

    return-void
.end method

.method private blacklist turnOnRadioAndSwitchDds(Lcom/android/internal/telephony/Phone;IZ)V
    .registers 17

    move-object v1, p0

    .line 1588
    iget-object v0, v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v0

    .line 1589
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isRadioOn()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_13

    if-eqz v0, :cond_11

    goto :goto_13

    :cond_11
    move v2, v3

    goto :goto_14

    :cond_13
    :goto_13
    const/4 v2, 0x1

    .line 1590
    :goto_14
    invoke-static {}, Lcom/android/internal/telephony/satellite/SatelliteController;->getInstance()Lcom/android/internal/telephony/satellite/SatelliteController;

    move-result-object v4

    .line 1591
    invoke-virtual {v4}, Lcom/android/internal/telephony/satellite/SatelliteController;->isSatelliteEnabled()Z

    move-result v5

    .line 1593
    const-string v6, "EmergencyStateTracker"

    if-eqz v0, :cond_39

    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isPowerOff()Z

    move-result v0

    if-nez v0, :cond_39

    .line 1594
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->getDesiredPowerState()Z

    move-result v0

    if-nez v0, :cond_39

    .line 1596
    const-string v0, "turnOnRadioAndSwitchDds: wait for the delayed power off"

    invoke-static {v6, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1597
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->registerForVoiceRegStateOrRatChanged()V

    return-void

    :cond_39
    if-nez v2, :cond_43

    if-eqz v5, :cond_3e

    goto :goto_43

    .line 1666
    :cond_3e
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->switchDdsAndSetEmergencyMode(Lcom/android/internal/telephony/Phone;I)V

    goto/16 :goto_a9

    .line 1602
    :cond_43
    :goto_43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "turnOnRadioAndSwitchDds: phoneId="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " for "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1603
    invoke-static {p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->emergencyTypeToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1602
    invoke-static {v6, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1604
    iget-object v0, v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mRadioOnHelper:Lcom/android/internal/telephony/emergency/RadioOnHelper;

    if-nez v0, :cond_74

    .line 1605
    new-instance v0, Lcom/android/internal/telephony/emergency/RadioOnHelper;

    iget-object v5, v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    invoke-direct {v0, v5}, Lcom/android/internal/telephony/emergency/RadioOnHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mRadioOnHelper:Lcom/android/internal/telephony/emergency/RadioOnHelper;

    .line 1609
    :cond_74
    iget-object v5, v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    if-eqz v2, :cond_7a

    const/16 v3, 0xbb8

    :cond_7a
    move v12, v3

    .line 1612
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "turnOnRadioAndSwitchDds: timeout="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1613
    iget-object v8, v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mRadioOnHelper:Lcom/android/internal/telephony/emergency/RadioOnHelper;

    new-instance v9, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;

    move-object v0, v9

    move-object v1, p0

    move-object v2, v4

    move v3, p2

    move-object v4, v5

    move-object v5, p1

    move-object v6, p1

    move v7, v12

    invoke-direct/range {v0 .. v7}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$2;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Lcom/android/internal/telephony/satellite/SatelliteController;ILandroid/telecom/Connection;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;I)V

    xor-int/lit8 v0, p3, 0x1

    move-object v7, v8

    move-object v8, v9

    move v9, v0

    move-object v10, p1

    move/from16 v11, p3

    invoke-virtual/range {v7 .. v12}, Lcom/android/internal/telephony/emergency/RadioOnHelper;->triggerRadioOnAndListen(Lcom/android/internal/telephony/emergency/RadioOnStateListener$Callback;ZLcom/android/internal/telephony/Phone;ZI)V

    :goto_a9
    return-void
.end method

.method private blacklist unregisterForVoiceRegStateOrRatChanged()V
    .registers 7

    .line 1556
    iget-boolean v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsWaitingForRadioOff:Z

    if-nez v0, :cond_5

    return-void

    .line 1557
    :cond_5
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhoneFactoryProxy:Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;

    invoke-interface {v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$PhoneFactoryProxy;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_e
    if-ge v3, v1, :cond_1e

    aget-object v4, v0, v3

    .line 1558
    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v4

    iget-object v5, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/ServiceStateTracker;->unregisterForVoiceRegStateOrRatChanged(Landroid/os/Handler;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 1560
    :cond_1e
    iput-boolean v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsWaitingForRadioOff:Z

    return-void
.end method

.method private blacklist waitForTransportChangeCompleted(Ljava/util/concurrent/CompletableFuture;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_4f

    .line 936
    monitor-enter p1

    .line 937
    :try_start_3
    iget v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    if-eqz v0, :cond_4b

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    .line 938
    invoke-virtual {p0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->isCurrentThread()Z

    move-result p0

    if-eqz p0, :cond_14

    goto :goto_4b

    .line 942
    :cond_14
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    add-long/2addr v2, v0

    .line 945
    :goto_1b
    invoke-virtual {p1}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result p0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_2b

    if-nez p0, :cond_49

    cmp-long p0, v0, v2

    if-gez p0, :cond_49

    sub-long v0, v2, v0

    .line 947
    :try_start_27
    invoke-virtual {p1, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2a} :catch_2d
    .catchall {:try_start_27 .. :try_end_2a} :catchall_2b

    goto :goto_44

    :catchall_2b
    move-exception p0

    goto :goto_4d

    :catch_2d
    move-exception p0

    .line 949
    :try_start_2e
    const-string v0, "EmergencyStateTracker"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "waitForTransportChangeCompleted wait e="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 951
    :goto_44
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    goto :goto_1b

    .line 953
    :cond_49
    monitor-exit p1

    goto :goto_4f

    .line 940
    :cond_4b
    :goto_4b
    monitor-exit p1

    return-void

    .line 953
    :goto_4d
    monitor-exit p1
    :try_end_4e
    .catchall {:try_start_2e .. :try_end_4e} :catchall_2b

    throw p0

    :cond_4f
    :goto_4f
    return-void
.end method


# virtual methods
.method public blacklist endCall(Landroid/telecom/Connection;)V
    .registers 5
    .param p1    # Landroid/telecom/Connection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 665
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mActiveEmergencyCalls:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    .line 667
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    invoke-static {v1, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz p1, :cond_1c

    .line 668
    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    .line 669
    iput v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingCallProperties:I

    .line 670
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, p1, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->sendEmergencyCallStateChange(Lcom/android/internal/telephony/Phone;Z)V

    .line 671
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->unregisterForVoiceRegStateOrRatChanged()V

    :cond_1c
    const/4 p1, 0x1

    if-eqz v0, :cond_3b

    .line 674
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mActiveEmergencyCalls:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 675
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isEmergencyCallbackModeSupported(Lcom/android/internal/telephony/Phone;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 676
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->enterEmergencyCallbackMode()V

    .line 678
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    if-nez v0, :cond_6d

    .line 679
    iput-boolean v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyCallStartedDuringEmergencySms:Z

    .line 680
    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    goto :goto_6d

    .line 682
    :cond_3b
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    if-nez v0, :cond_6d

    .line 683
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result v0

    if-eqz v0, :cond_55

    .line 684
    iput-boolean v2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyCallStartedDuringEmergencySms:Z

    .line 685
    iput-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 688
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mActiveEmergencyCalls:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6d

    .line 689
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->enterEmergencyCallbackMode()V

    goto :goto_6d

    .line 692
    :cond_55
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result v0

    if-eqz v0, :cond_65

    .line 693
    invoke-direct {p0, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setIsInEmergencyCall(Z)V

    .line 694
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyCallbackMode(Lcom/android/internal/telephony/Phone;I)V

    goto :goto_6a

    .line 696
    :cond_65
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencyMode(Lcom/android/internal/telephony/Phone;I)V

    .line 698
    :goto_6a
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->clearEmergencyCallInfo()V

    .line 703
    :cond_6d
    :goto_6d
    invoke-direct {p0, p1, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->maybeNotifyTransportChangeCompleted(IZ)V

    return-void
.end method

.method public blacklist endNormalRoutingEmergencyCall(Landroid/telecom/Connection;)V
    .registers 4
    .param p1    # Landroid/telecom/Connection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2092
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNormalRoutingEmergencyConnection:Landroid/telecom/Connection;

    if-eq p1, v0, :cond_5

    return-void

    .line 2093
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "endNormalRoutingEmergencyCall: callId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "EmergencyStateTracker"

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 2094
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNormalRoutingEmergencyConnection:Landroid/telecom/Connection;

    return-void
.end method

.method public blacklist endSms(Ljava/lang/String;ZIZ)V
    .registers 5
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    if-eqz p2, :cond_c

    if-nez p4, :cond_c

    .line 1388
    const-string p1, "EmergencyStateTracker"

    const-string p4, "endSms: wait for additional SMS parts to be sent."

    invoke-static {p1, p4}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11

    .line 1390
    :cond_c
    iget-object p4, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingEmergencySmsIds:Ljava/util/Set;

    invoke-interface {p4, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1394
    :goto_11
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingEmergencySmsIds:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_64

    const/4 p1, 0x0

    .line 1395
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    const/4 p1, 0x0

    .line 1396
    iput-boolean p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencySmsStartedDuringScbm:Z

    .line 1398
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result p1

    if-eqz p1, :cond_37

    .line 1401
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mActiveEmergencyCalls:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_37

    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    if-nez p1, :cond_37

    .line 1402
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 p4, 0x1

    invoke-direct {p0, p1, p4}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyCallbackMode(Lcom/android/internal/telephony/Phone;I)V

    :cond_37
    const/4 p1, 0x2

    if-eqz p2, :cond_4e

    if-ne p3, p1, :cond_4e

    .line 1408
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result p2

    if-nez p2, :cond_4a

    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isEmergencyCallbackModeSupported(Lcom/android/internal/telephony/Phone;)Z

    move-result p2

    if-eqz p2, :cond_4e

    .line 1409
    :cond_4a
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->enterEmergencySmsCallbackMode()V

    goto :goto_64

    .line 1410
    :cond_4e
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result p2

    if-eqz p2, :cond_5a

    .line 1412
    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyCallbackMode(Lcom/android/internal/telephony/Phone;I)V

    goto :goto_64

    .line 1414
    :cond_5a
    iget-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    if-eqz p2, :cond_61

    .line 1415
    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencyMode(Lcom/android/internal/telephony/Phone;I)V

    .line 1417
    :cond_61
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->clearEmergencySmsInfo()V

    :cond_64
    :goto_64
    return-void
.end method

.method public blacklist exitEmergencyCallbackMode()V
    .registers 4

    .line 1176
    const-string v0, "EmergencyStateTracker"

    const-string v1, "exit ECBM"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1178
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mExitEcmRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1180
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_36

    .line 1181
    invoke-direct {p0, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setIsInEcm(Z)V

    .line 1182
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getUnitTestMode()Z

    move-result v0

    if-nez v0, :cond_25

    .line 1183
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0}, Landroid/internal/telephony/sysprop/TelephonyProperties;->in_ecm_mode(Ljava/lang/Boolean;)V

    .line 1187
    :cond_25
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->releaseWakeLock()V

    .line 1189
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    check-cast v0, Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1191
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->sendEmergencyCallbackModeChange()V

    .line 1192
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->notifyEmergencyCallRegistrants(Z)V

    const/4 v2, 0x1

    .line 1195
    invoke-direct {p0, v0, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencyMode(Lcom/android/internal/telephony/Phone;I)V

    .line 1198
    :cond_36
    iput v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyCallDomain:I

    .line 1199
    iput-boolean v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumber:Z

    const/4 v0, 0x0

    .line 1200
    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    return-void
.end method

.method public blacklist exitEmergencyCallbackMode(Ljava/lang/Runnable;)V
    .registers 2

    .line 1219
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOnEcmExitCompleteRunnable:Ljava/lang/Runnable;

    .line 1220
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencyCallbackMode()V

    return-void
.end method

.method public blacklist getEmergencyRegistrationResult()Landroid/telephony/EmergencyRegistrationResult;
    .registers 1

    .line 931
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mLastEmergencyRegistrationResult:Landroid/telephony/EmergencyRegistrationResult;

    return-object p0
.end method

.method public blacklist getHandler()Landroid/os/Handler;
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 260
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method public blacklist isEmergencyCallbackModeSupported(Lcom/android/internal/telephony/Phone;)Z
    .registers 7
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return v0

    .line 1109
    :cond_4
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 1110
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p1

    .line 1111
    invoke-direct {p0, p1, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSimReady(II)Z

    move-result v2

    if-nez v2, :cond_68

    .line 1114
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNoSimEcbmSupported:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    .line 1115
    const-string v2, "EmergencyStateTracker"

    if-nez v1, :cond_4f

    .line 1120
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 1121
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "no_sim_ecbm_support"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1122
    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 1121
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    .line 1123
    const-string v0, "ECBM value not cached, load from preference"

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1124
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNoSimEcbmSupported:Landroid/util/ArrayMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1126
    :cond_4f
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "isEmergencyCallbackModeSupported savedConfig="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1127
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0

    .line 1129
    :cond_68
    const-string p1, "imsemergency.emergency_callback_mode_supported_bool"

    const/4 v0, 0x1

    invoke-direct {p0, v1, p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->getConfig(ILjava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method public blacklist isInCdmaEcm()Z
    .registers 4

    .line 1267
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 1269
    :cond_6
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_19

    iget v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyCallDomain:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_19

    .line 1270
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result p0

    if-eqz p0, :cond_19

    move v1, v2

    :cond_19
    return v1
.end method

.method public blacklist isInEcm()Z
    .registers 1

    .line 1243
    iget-boolean p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsInEcm:Z

    return p0
.end method

.method public blacklist isInEcm(Lcom/android/internal/telephony/Phone;)Z
    .registers 3

    .line 1279
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-static {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method public blacklist isInEmergencyCall()Z
    .registers 1

    .line 880
    iget-boolean p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsInEmergencyCall:Z

    return p0
.end method

.method public blacklist isInEmergencyMode()Z
    .registers 1
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 848
    iget p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method public blacklist isInImsEcm()Z
    .registers 3

    .line 1259
    iget v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyCallDomain:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result p0

    if-eqz p0, :cond_d

    const/4 p0, 0x1

    goto :goto_e

    :cond_d
    const/4 p0, 0x0

    :goto_e
    return p0
.end method

.method public blacklist isInScbm()Z
    .registers 1

    .line 1445
    iget-boolean p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsInScbm:Z

    return p0
.end method

.method public blacklist maybeResetEmergencyCallStateChangedIntent()V
    .registers 7
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1933
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/content/IntentFilter;

    const-string v2, "android.intent.action.EMERGENCY_CALL_STATE_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/4 v3, 0x4

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_49

    .line 1936
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_49

    .line 1937
    const-string v1, "android.telephony.extra.PHONE_IN_EMERGENCY_CALL"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 1939
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "maybeResetEmergencyCallStateChangedIntent isAlive="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "EmergencyStateTracker"

    invoke-static {v5, v4}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_49

    .line 1941
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1942
    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1943
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mContext:Landroid/content/Context;

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    :cond_49
    return-void
.end method

.method public blacklist needToSwitchPhone(Lcom/android/internal/telephony/Phone;)Z
    .registers 6
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2122
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    .line 2123
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p1

    .line 2125
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSimReady(II)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_10

    return v2

    .line 2128
    :cond_10
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    const-string v1, "EmergencyStateTracker"

    const/4 v3, 0x1

    if-nez v0, :cond_28

    .line 2129
    const-string v0, "needToSwitchPhone SIM absent"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_26

    .line 2130
    invoke-direct {p0, p1, v3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isThereOtherPhone(IZ)Z

    move-result p0

    if-eqz p0, :cond_3e

    :cond_26
    :goto_26
    move v2, v3

    goto :goto_3e

    .line 2135
    :cond_28
    const-string v0, "needToSwitchPhone SIM not ready"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez p1, :cond_35

    .line 2136
    invoke-direct {p0, p1, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isThereOtherPhone(IZ)Z

    move-result v0

    if-nez v0, :cond_26

    :cond_35
    if-eqz p1, :cond_3e

    .line 2137
    invoke-direct {p0, p1, v3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isThereOtherPhone(IZ)Z

    move-result p0

    if-eqz p0, :cond_3e

    goto :goto_26

    .line 2143
    :cond_3e
    :goto_3e
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "needToSwitchPhone "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method public blacklist onCellularRadioPowerOffRequested()V
    .registers 1

    .line 1090
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencySmsCallbackModeAndEmergencyMode()V

    .line 1091
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencyCallbackMode()V

    return-void
.end method

.method public blacklist onEmergencyCallDomainUpdated(ILandroid/telecom/Connection;)V
    .registers 6

    .line 1029
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "domain update for callId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "EmergencyStateTracker"

    invoke-static {v0, p2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, 0x1

    if-eq p1, p2, :cond_3d

    const/4 v1, 0x2

    if-eq p1, v1, :cond_3d

    const/4 v2, 0x5

    if-eq p1, v2, :cond_3c

    const/4 v1, 0x6

    if-eq p1, v1, :cond_3d

    .line 1045
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "domain updated: Unexpected phoneType:"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p2, -0x1

    goto :goto_3d

    :cond_3c
    move p2, v1

    .line 1048
    :cond_3d
    :goto_3d
    iget p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyCallDomain:I

    if-ne p1, p2, :cond_42

    return-void

    .line 1049
    :cond_42
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "domain updated: from "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyCallDomain:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " to "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1050
    iput p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyCallDomain:I

    return-void
.end method

.method public blacklist onEmergencyCallPropertiesChanged(ILandroid/telecom/Connection;)V
    .registers 4

    .line 1081
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    invoke-static {v0, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_a

    .line 1082
    iput p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingCallProperties:I

    :cond_a
    return-void
.end method

.method public blacklist onEmergencyCallStateChanged(Lcom/android/internal/telephony/Call$State;Landroid/telecom/Connection;)V
    .registers 4

    .line 1060
    sget-object v0, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    if-ne p1, v0, :cond_43

    .line 1061
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mActiveEmergencyCalls:Ljava/util/Set;

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1062
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    invoke-static {p1, p2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_43

    .line 1063
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "call connected "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "EmergencyStateTracker"

    invoke-static {p2, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1064
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    if-eqz p1, :cond_43

    iget p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingCallProperties:I

    .line 1065
    invoke-static {p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isVoWiFi(I)Z

    move-result p1

    if-eqz p1, :cond_43

    iget p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyMode:I

    const/4 p2, 0x2

    if-ne p1, p2, :cond_43

    .line 1068
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 p1, 0x1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/Phone;->cancelEmergencyNetworkScan(ZLandroid/os/Message;)V

    :cond_43
    return-void
.end method

.method public blacklist onEmergencySmsReceived()V
    .registers 3

    .line 1426
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 1427
    const-string v0, "EmergencyStateTracker"

    const-string v1, "Emergency SMS received, re-initiate SCBM timer"

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1429
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->enterEmergencySmsCallbackMode()V

    :cond_10
    return-void
.end method

.method public blacklist onEmergencyTransportChanged(II)V
    .registers 5

    .line 1005
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z

    move-result v0

    if-eqz v0, :cond_1f

    const/4 v0, 0x1

    if-ne p1, v0, :cond_12

    .line 1008
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    goto :goto_19

    :cond_12
    const/4 v1, 0x2

    if-ne p1, v1, :cond_18

    .line 1010
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    goto :goto_19

    :cond_18
    const/4 v1, 0x0

    :goto_19
    if-eqz v1, :cond_29

    .line 1014
    invoke-direct {p0, v1, p1, p2, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyMode(Lcom/android/internal/telephony/Phone;III)V

    goto :goto_29

    .line 1017
    :cond_1f
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda0;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_29
    :goto_29
    return-void
.end method

.method public blacklist onEmergencyTransportChangedAndWait(II)V
    .registers 4

    const/4 v0, 0x1

    if-ne p1, v0, :cond_18

    if-ne p2, v0, :cond_18

    .line 986
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 987
    monitor-enter v0

    .line 988
    :try_start_b
    iput-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mEmergencyTransportChangedFuture:Ljava/util/concurrent/CompletableFuture;

    .line 989
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->onEmergencyTransportChanged(II)V

    .line 990
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->waitForTransportChangeCompleted(Ljava/util/concurrent/CompletableFuture;)V

    .line 991
    monitor-exit v0

    return-void

    :catchall_15
    move-exception p0

    monitor-exit v0
    :try_end_17
    .catchall {:try_start_b .. :try_end_17} :catchall_15

    throw p0

    .line 994
    :cond_18
    invoke-virtual {p0, p1, p2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->onEmergencyTransportChanged(II)V

    return-void
.end method

.method public blacklist onNormalRoutingEmergencyCallStateChanged(Landroid/telecom/Connection;I)V
    .registers 4

    .line 2105
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNormalRoutingEmergencyConnection:Landroid/telecom/Connection;

    if-eq p1, v0, :cond_5

    return-void

    :cond_5
    const/4 v0, 0x4

    if-eq p2, v0, :cond_b

    const/4 v0, 0x6

    if-ne p2, v0, :cond_e

    .line 2110
    :cond_b
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->endNormalRoutingEmergencyCall(Landroid/telecom/Connection;)V

    :cond_e
    return-void
.end method

.method public blacklist startEmergencyCall(Lcom/android/internal/telephony/Phone;Landroid/telecom/Connection;Z)Ljava/util/concurrent/CompletableFuture;
    .registers 22
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/telecom/Connection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Landroid/telecom/Connection;",
            "Z)",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    .line 564
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "startEmergencyCall: phoneId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", callId="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 565
    invoke-virtual/range {p2 .. p2}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 564
    const-string v5, "EmergencyStateTracker"

    invoke-static {v5, v4}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 567
    invoke-virtual/range {p0 .. p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->needToSwitchPhone(Lcom/android/internal/telephony/Phone;)Z

    move-result v4

    if-eqz v4, :cond_44

    .line 568
    const-string v0, "startEmergencyCall failed. need to switch stacks."

    invoke-static {v5, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x40

    .line 569
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    return-object v0

    .line 572
    :cond_44
    iget-object v4, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_bd

    .line 576
    invoke-static {v4, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result v1

    if-eqz v1, :cond_ad

    iget-object v1, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mActiveEmergencyCalls:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5e

    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result v1

    if-eqz v1, :cond_ad

    .line 577
    :cond_5e
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencySmsCallbackMode()V

    .line 578
    iput-object v2, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    .line 579
    iput-boolean v3, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumber:Z

    .line 580
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEcm()Z

    move-result v1

    if-eqz v1, :cond_8f

    .line 582
    iget-object v1, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    iget-object v2, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mExitEcmRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 583
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->releaseWakeLock()V

    .line 584
    iget-object v1, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    check-cast v1, Lcom/android/internal/telephony/GsmCdmaPhone;

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->notifyEcbmTimerReset(Ljava/lang/Boolean;)V

    .line 586
    iput v6, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingCallProperties:I

    .line 587
    new-instance v1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v1, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 588
    iget-object v1, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-direct {v0, v1, v7, v7, v7}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyMode(Lcom/android/internal/telephony/Phone;III)V

    .line 590
    iget-object v0, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    return-object v0

    .line 593
    :cond_8f
    new-instance v1, Landroid/telephony/EmergencyRegistrationResult;

    const-string v16, ""

    const-string v17, ""

    const/4 v8, 0x0

    const/4 v9, 0x4

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-string v15, ""

    move-object v7, v1

    invoke-direct/range {v7 .. v17}, Landroid/telephony/EmergencyRegistrationResult;-><init>(IIIZZIILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mLastEmergencyRegistrationResult:Landroid/telephony/EmergencyRegistrationResult;

    .line 597
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    return-object v0

    .line 600
    :cond_ad
    const-string v0, "startEmergencyCall failed. Existing emergency call in progress."

    invoke-static {v5, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x24

    .line 601
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object v0

    return-object v0

    .line 604
    :cond_bd
    iput v6, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingCallProperties:I

    .line 605
    new-instance v4, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v4}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v4, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 607
    iget-object v4, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v4, :cond_100

    .line 608
    iput-boolean v7, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyCallStartedDuringEmergencySms:Z

    .line 614
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEmergencyMode()Z

    move-result v4

    if-eqz v4, :cond_ec

    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isEmergencyModeInProgress()Z

    move-result v4

    if-nez v4, :cond_ec

    .line 615
    iget-object v4, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    invoke-static {v4, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result v4

    if-nez v4, :cond_e7

    .line 616
    iget-object v4, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    const/4 v5, 0x2

    invoke-direct {v0, v4, v5}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencyMode(Lcom/android/internal/telephony/Phone;I)V

    goto :goto_e9

    .line 622
    :cond_e7
    iput-boolean v6, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyCallStartedDuringEmergencySms:Z

    .line 625
    :goto_e9
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencySmsCallbackMode()V

    .line 628
    :cond_ec
    iget-boolean v4, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencyCallStartedDuringEmergencySms:Z

    if-eqz v4, :cond_100

    .line 629
    iput-object v1, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 630
    iput-object v2, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    .line 631
    iput-boolean v3, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumber:Z

    .line 632
    invoke-direct {v0, v1, v7}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->sendEmergencyCallStateChange(Lcom/android/internal/telephony/Phone;Z)V

    const/4 v1, 0x0

    .line 633
    invoke-direct {v0, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->maybeRejectIncomingCall(Ljava/util/function/Consumer;)V

    .line 634
    iget-object v0, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    return-object v0

    .line 638
    :cond_100
    iput-object v1, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 639
    iput-object v2, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    .line 640
    iput-boolean v3, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumber:Z

    .line 641
    invoke-direct {v0, v1, v7}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->sendEmergencyCallStateChange(Lcom/android/internal/telephony/Phone;Z)V

    .line 642
    iget-object v1, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingConnection:Landroid/telecom/Connection;

    .line 643
    new-instance v2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, v1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda1;-><init>(Lcom/android/internal/telephony/emergency/EmergencyStateTracker;Landroid/telecom/Connection;)V

    invoke-direct {v0, v2}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->maybeRejectIncomingCall(Ljava/util/function/Consumer;)V

    .line 652
    iget-object v0, v0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mCallEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    return-object v0
.end method

.method public blacklist startEmergencySms(Lcom/android/internal/telephony/Phone;Ljava/lang/String;Z)Ljava/util/concurrent/CompletableFuture;
    .registers 11
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 1305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startEmergencySms: phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", smsId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", scbm="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1306
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1305
    const-string v1, "EmergencyStateTracker"

    invoke-static {v1, v0}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1310
    iget-object v0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mPhone:Lcom/android/internal/telephony/Phone;

    const/16 v2, 0x24

    .line 1312
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    if-eqz v0, :cond_48

    .line 1310
    invoke-static {v0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result v0

    if-nez v0, :cond_48

    .line 1311
    const-string p0, "Emergency call is in progress on the other slot."

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1312
    invoke-static {v2}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    .line 1316
    :cond_48
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInScbm()Z

    move-result v0

    .line 1320
    iget-object v3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eqz v3, :cond_6b

    invoke-static {v3, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isSamePhone(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/Phone;)Z

    move-result v3

    if-nez v3, :cond_6b

    if-eqz v0, :cond_61

    .line 1325
    iput-boolean v5, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsEmergencySmsStartedDuringScbm:Z

    .line 1326
    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->exitEmergencySmsCallbackModeAndEmergencyMode()V

    move v3, v5

    goto :goto_6c

    .line 1328
    :cond_61
    const-string p0, "Emergency SMS is in progress on the other slot."

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1329
    invoke-static {v2}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    :cond_6b
    move v3, v4

    .line 1335
    :goto_6c
    iget-object v6, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v6, :cond_88

    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEmergencyMode()Z

    move-result v6

    if-eqz v6, :cond_88

    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isEmergencyModeInProgress()Z

    move-result v6

    if-eqz v6, :cond_88

    if-nez v0, :cond_88

    .line 1337
    const-string p0, "Existing emergency SMS is in progress and not in SCBM."

    invoke-static {v1, p0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1338
    invoke-static {v2}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    .line 1341
    :cond_88
    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    .line 1342
    iput-boolean p3, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mIsTestEmergencyNumberForSms:Z

    .line 1343
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mOngoingEmergencySmsIds:Ljava/util/Set;

    invoke-interface {p1, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_a6

    if-nez v3, :cond_9e

    .line 1350
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    .line 1353
    :cond_9e
    new-instance p1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {p1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    goto :goto_ce

    .line 1357
    :cond_a6
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEmergencyMode()Z

    move-result p1

    if-eqz p1, :cond_bb

    invoke-direct {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isEmergencyModeInProgress()Z

    move-result p1

    if-nez p1, :cond_bb

    .line 1359
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p0}, Ljava/util/concurrent/CompletableFuture;->completedFuture(Ljava/lang/Object;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p0

    return-object p0

    .line 1362
    :cond_bb
    new-instance p1, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {p1}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    .line 1364
    invoke-virtual {p0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->isInEmergencyMode()Z

    move-result p1

    if-nez p1, :cond_ce

    .line 1365
    iget-object p1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsPhone:Lcom/android/internal/telephony/Phone;

    const/4 p2, 0x2

    invoke-direct {p0, p1, p2, v5, v5}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->setEmergencyMode(Lcom/android/internal/telephony/Phone;III)V

    .line 1370
    :cond_ce
    :goto_ce
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mSmsEmergencyModeFuture:Ljava/util/concurrent/CompletableFuture;

    return-object p0
.end method

.method public blacklist startNormalRoutingEmergencyCall(Lcom/android/internal/telephony/Phone;Landroid/telecom/Connection;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1    # Lcom/android/internal/telephony/Phone;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Landroid/telecom/Connection;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3    # Ljava/util/function/Consumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Landroid/telecom/Connection;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 2079
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startNormalRoutingEmergencyCall: phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", callId="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2080
    invoke-virtual {p2}, Landroid/telecom/Connection;->getTelecomCallId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2079
    const-string v0, "EmergencyStateTracker"

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2082
    iput-object p2, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mNormalRoutingEmergencyConnection:Landroid/telecom/Connection;

    .line 2083
    invoke-direct {p0, p3}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->maybeRejectIncomingCall(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public blacklist switchDdsDelayed(Lcom/android/internal/telephony/Phone;Ljava/util/function/Consumer;)V
    .registers 8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/telephony/Phone;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_7

    .line 1683
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p2, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 1687
    :cond_7
    :try_start_7
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->possiblyOverrideDefaultDataForEmergencyCall(Lcom/android/internal/telephony/Phone;)Ljava/util/concurrent/CompletableFuture;

    move-result-object p1

    .line 1691
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    .line 1692
    iget-object v1, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    new-instance v2, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lcom/android/internal/telephony/emergency/EmergencyStateTracker$$ExternalSyntheticLambda8;-><init>(Ljava/util/concurrent/CompletableFuture;)V

    const-wide/16 v3, 0x3e8

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1694
    iget-object p0, p0, Lcom/android/internal/telephony/emergency/EmergencyStateTracker;->mHandler:Landroid/os/Handler;

    .line 1695
    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/NetworkTypeController$$ExternalSyntheticLambda0;-><init>(Landroid/os/Handler;)V

    .line 1694
    invoke-virtual {p1, v0, p2, v1}, Ljava/util/concurrent/CompletableFuture;->acceptEitherAsync(Ljava/util/concurrent/CompletionStage;Ljava/util/function/Consumer;Ljava/util/concurrent/Executor;)Ljava/util/concurrent/CompletableFuture;
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_29} :catch_2a

    goto :goto_45

    :catch_2a
    move-exception p0

    .line 1697
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "switchDdsDelayed - exception= "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "EmergencyStateTracker"

    invoke-static {p1, p0}, Lcom/android/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_45
    return-void
.end method
