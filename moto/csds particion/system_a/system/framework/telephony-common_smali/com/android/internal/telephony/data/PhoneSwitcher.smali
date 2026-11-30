.class public Lcom/android/internal/telephony/data/PhoneSwitcher;
.super Landroid/os/Handler;
.source "PhoneSwitcher.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegisterCallback;,
        Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback;,
        Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegTechProvider;,
        Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;,
        Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneSwitcherNetworkRequestListener;,
        Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;
    }
.end annotation


# static fields
.field public static blacklist DEFAULT_DATA_OVERRIDE_TIMEOUT_MS:I = 0x0
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public static blacklist ECBM_DEFAULT_DATA_SWITCH_BASE_TIME_MS:I = 0x0
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field protected static final blacklist EVENT_IMS_RADIO_TECH_CHANGED:I = 0x78

.field public static final blacklist EVENT_PRECISE_CALL_STATE_CHANGED:I = 0x6d

.field protected static final blacklist EVENT_RADIO_ON:I = 0x6c

.field protected static final blacklist HAL_COMMAND_ALLOW_DATA:I = 0x1

.field protected static final blacklist HAL_COMMAND_PREFERRED_DATA:I = 0x2

.field protected static final blacklist HAL_COMMAND_UNKNOWN:I = 0x0

.field protected static final blacklist REQUESTS_CHANGED:Z = true

.field protected static final blacklist REQUESTS_UNCHANGED:Z = false

.field protected static final blacklist VDBG:Z

.field protected static blacklist sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;


# instance fields
.field protected blacklist mActiveModemCount:I

.field protected final blacklist mActivePhoneRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field private final blacklist mAutoDataSwitchCallback:Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected final blacklist mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mAutoSelectedDataSubId:I

.field private final blacklist mConnectivityManager:Landroid/net/ConnectivityManager;

.field protected final blacklist mContext:Landroid/content/Context;

.field private final blacklist mCurrentDdsSwitchFailure:Ljava/util/List;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/Set<",
            "Lcom/android/internal/telephony/CommandException$Error;",
            ">;>;"
        }
    .end annotation
.end field

.field private final blacklist mDataSettingsManagerCallbacks:Ljava/util/Map;
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mDefaultDataChangedReceiver:Landroid/content/BroadcastReceiver;

.field private final blacklist mDefaultNetworkCallback:Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback;

.field private blacklist mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

.field private final blacklist mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field protected blacklist mHalCommandToUse:I

.field public blacklist mImsRegTechProvider:Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegTechProvider;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public blacklist mImsRegisterCallback:Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegisterCallback;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field public final blacklist mImsRegistrationRadioTechMap:Landroid/util/SparseIntArray;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private blacklist mImsRegistrationTech:I

.field private blacklist mIsRegisteredForImsRadioTechChange:Z

.field protected blacklist mLastSwitchPreferredDataReason:I

.field private final blacklist mLocalLog:Lcom/android/internal/telephony/LocalLog;

.field protected blacklist mMaxDataAttachModemCount:I

.field private final blacklist mNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private blacklist mPendingSwitchNeedValidation:Z

.field private blacklist mPendingSwitchSubId:I

.field protected blacklist mPhoneIdInVoiceCall:I

.field protected blacklist mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

.field protected blacklist mPhoneSubscriptions:[I

.field protected blacklist mPreferredDataPhoneId:I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field protected blacklist mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

.field protected blacklist mPrimaryDataSubId:I

.field protected blacklist mRadioConfig:Lcom/android/internal/telephony/RadioConfig;

.field private final blacklist mRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

.field private blacklist mSetOpptSubCallback:Lcom/android/internal/telephony/ISetOpportunisticDataCallback;

.field private final blacklist mSimStateIntentReceiver:Landroid/content/BroadcastReceiver;

.field protected final blacklist mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

.field private final blacklist mSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

.field public final blacklist mValidationCallback:Lcom/android/internal/telephony/data/CellularNetworkValidator$ValidationCallback;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field protected final blacklist mValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$DuhzZ6HZovr4T-Tbp1hxU0XUcLo(Lcom/android/internal/telephony/data/PhoneSwitcher;Ljava/lang/Integer;)Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->lambda$new$2(Ljava/lang/Integer;)Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$L4s1oh2sRbiRICNwVBrP1DIJBZ4(Landroid/content/Context;ILandroid/telephony/ims/RegistrationManager$RegistrationCallback;Ljava/util/concurrent/Executor;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->lambda$new$1(Landroid/content/Context;ILandroid/telephony/ims/RegistrationManager$RegistrationCallback;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method public static synthetic blacklist $r8$lambda$cbz-GDGqFzbrlTX_rsKdXDCnlGM(Lcom/android/internal/telephony/data/PhoneSwitcher;Ljava/lang/Integer;)Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->lambda$onMultiSimConfigChanged$3(Ljava/lang/Integer;)Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic blacklist $r8$lambda$xYrVLGbSjQHlSr-hs3ekud2zTfI(Landroid/content/Context;I)I
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->lambda$new$0(Landroid/content/Context;I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmImsRegistrationTech(Lcom/android/internal/telephony/data/PhoneSwitcher;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegistrationTech:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmImsRegistrationTech(Lcom/android/internal/telephony/data/PhoneSwitcher;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegistrationTech:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcancelPendingAutoDataSwitchValidation(Lcom/android/internal/telephony/data/PhoneSwitcher;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->cancelPendingAutoDataSwitchValidation()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mevaluateIfImmediateDataSwitchIsNeeded(Lcom/android/internal/telephony/data/PhoneSwitcher;Ljava/lang/String;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->evaluateIfImmediateDataSwitchIsNeeded(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlogDataSwitchEvent(Lcom/android/internal/telephony/data/PhoneSwitcher;III)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logDataSwitchEvent(III)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mvalidate(Lcom/android/internal/telephony/data/PhoneSwitcher;IZILcom/android/internal/telephony/ISetOpportunisticDataCallback;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/data/PhoneSwitcher;->validate(IZILcom/android/internal/telephony/ISetOpportunisticDataCallback;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 117
    const-string v0, "PhoneSwitcher"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Lcom/android/telephony/Rlog;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    sput-boolean v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->VDBG:Z

    const/16 v0, 0x1388

    .line 124
    sput v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->ECBM_DEFAULT_DATA_SWITCH_BASE_TIME_MS:I

    .line 128
    sput v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->DEFAULT_DATA_OVERRIDE_TIMEOUT_MS:I

    const/4 v0, 0x0

    .line 228
    sput-object v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    return-void
.end method

.method public constructor blacklist <init>(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 15
    .param p4    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 486
    invoke-direct {p0, p3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 186
    new-instance v0, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-direct {v0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;-><init>()V

    iput-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    const/4 v0, -0x1

    .line 200
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchSubId:I

    .line 203
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLastSwitchPreferredDataReason:I

    .line 205
    new-instance v1, Lcom/android/internal/telephony/data/PhoneSwitcher$1;

    invoke-direct {v1, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$1;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    iput-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidationCallback:Lcom/android/internal/telephony/data/CellularNetworkValidator$ValidationCallback;

    .line 233
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    const v1, 0x7fffffff

    .line 241
    iput v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    .line 245
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    .line 247
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    .line 257
    new-instance v1, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-direct {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;-><init>(I)V

    iput-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    const/4 v1, 0x0

    .line 314
    iput v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mHalCommandToUse:I

    .line 330
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegistrationTech:I

    .line 331
    new-instance v2, Landroid/util/SparseIntArray;

    invoke-direct {v2}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegistrationRadioTechMap:Landroid/util/SparseIntArray;

    .line 337
    new-instance v2, Landroid/util/ArrayMap;

    invoke-direct {v2}, Landroid/util/ArrayMap;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDataSettingsManagerCallbacks:Ljava/util/Map;

    .line 368
    new-instance v2, Lcom/android/internal/telephony/data/PhoneSwitcher$2;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$2;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    iput-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 388
    new-instance v2, Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback-IA;)V

    iput-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDefaultNetworkCallback:Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback;

    .line 399
    new-instance v2, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda0;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegTechProvider:Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegTechProvider;

    .line 413
    new-instance v2, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda1;-><init>()V

    iput-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegisterCallback:Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegisterCallback;

    .line 668
    new-instance v2, Lcom/android/internal/telephony/data/PhoneSwitcher$5;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$5;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    iput-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDefaultDataChangedReceiver:Landroid/content/BroadcastReceiver;

    .line 676
    new-instance v2, Lcom/android/internal/telephony/data/PhoneSwitcher$6;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$6;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    iput-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSimStateIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 710
    new-instance v4, Lcom/android/internal/telephony/data/PhoneSwitcher$7;

    invoke-direct {v4, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$7;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    iput-object v4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 487
    iput-object p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    .line 488
    iput-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 489
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getTm()Landroid/telephony/TelephonyManager;

    move-result-object p4

    invoke-virtual {p4}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result p4

    iput p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    .line 490
    new-array v4, p4, [I

    iput-object v4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    .line 491
    new-array p4, p4, [Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    iput-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    .line 492
    iput p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mMaxDataAttachModemCount:I

    .line 493
    new-instance p1, Lcom/android/internal/telephony/LocalLog;

    const/16 p4, 0x100

    invoke-direct {p1, p4}, Lcom/android/internal/telephony/LocalLog;-><init>(I)V

    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    .line 495
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 497
    invoke-static {}, Lcom/android/internal/telephony/RadioConfig;->getInstance()Lcom/android/internal/telephony/RadioConfig;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mRadioConfig:Lcom/android/internal/telephony/RadioConfig;

    .line 498
    invoke-static {}, Lcom/android/internal/telephony/data/CellularNetworkValidator;->getInstance()Lcom/android/internal/telephony/data/CellularNetworkValidator;

    move-result-object p1

    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;

    .line 500
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    .line 501
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 502
    const-string p4, "android.telephony.action.SIM_APPLICATION_STATE_CHANGED"

    invoke-virtual {p1, p4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 503
    invoke-virtual {p2, v2, p1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 505
    new-instance p1, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {p1}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActivePhoneRegistrants:Lcom/android/internal/telephony/RegistrantList;

    move p1, v1

    .line 506
    :goto_bc
    iget p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge p1, p4, :cond_14c

    .line 507
    iget-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    new-instance v2, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;-><init>()V

    aput-object v2, p4, p1

    .line 508
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p4

    if-eqz p4, :cond_13e

    const/16 v2, 0x69

    .line 510
    invoke-virtual {p4, p0, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForEmergencyCallToggle(Landroid/os/Handler;ILjava/lang/Object;)V

    const/16 v2, 0x6d

    .line 513
    invoke-virtual {p4, p0, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForPreciseCallStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 515
    invoke-virtual {p4}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v4

    if-eqz v4, :cond_112

    .line 516
    invoke-virtual {p4}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v4

    invoke-virtual {v4, p0, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForPreciseCallStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 518
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v2}, Lcom/android/internal/telephony/flags/FeatureFlags;->changeMethodOfObtainingImsRegistrationRadioTech()Z

    move-result v2

    if-eqz v2, :cond_112

    .line 520
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegistrationRadioTechMap:Landroid/util/SparseIntArray;

    invoke-virtual {v2, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 521
    invoke-virtual {p4}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/imsphone/ImsPhone;

    const/16 v4, 0x78

    invoke-virtual {v2, p0, v4, v3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->registerForImsRegistrationChanges(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 524
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "register handler to receive IMS registration : "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    .line 527
    :cond_112
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDataSettingsManagerCallbacks:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v5, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda2;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    invoke-interface {v2, v4, v5}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 555
    invoke-virtual {p4}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object p4

    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDataSettingsManagerCallbacks:Ljava/util/Map;

    .line 556
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;

    .line 555
    invoke-virtual {p4, v2}, Lcom/android/internal/telephony/data/DataSettingsManager;->registerCallback(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    .line 558
    iget-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p4}, Lcom/android/internal/telephony/flags/FeatureFlags;->changeMethodOfObtainingImsRegistrationRadioTech()Z

    move-result p4

    if-nez p4, :cond_13e

    .line 559
    invoke-virtual {p0, p2, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->registerForImsRadioTechChange(Landroid/content/Context;I)V

    .line 562
    :cond_13e
    new-instance p4, Ljava/util/HashSet;

    invoke-direct {p4}, Ljava/util/HashSet;-><init>()V

    .line 563
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    invoke-interface {v2, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p1, p1, 0x1

    goto/16 :goto_bc

    :cond_14c
    if-lez p4, :cond_159

    .line 567
    invoke-static {v1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p1

    iget-object p1, p1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 p4, 0x6c

    invoke-interface {p1, p0, p4, v3}, Lcom/android/internal/telephony/CommandsInterface;->registerForOn(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 570
    :cond_159
    const-string p1, "telephony_registry"

    .line 571
    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/telephony/TelephonyRegistryManager;

    .line 572
    iget-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    new-instance v0, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    invoke-virtual {p1, p4, v0}, Landroid/telephony/TelephonyRegistryManager;->addOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;Ljava/util/concurrent/Executor;)V

    .line 575
    const-string p1, "connectivity"

    .line 576
    invoke-virtual {p2, p1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/ConnectivityManager;

    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mConnectivityManager:Landroid/net/ConnectivityManager;

    .line 578
    new-instance v9, Lcom/android/internal/telephony/data/PhoneSwitcher$4;

    invoke-direct {v9, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$4;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    iput-object v9, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchCallback:Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;

    .line 609
    invoke-static {}, Lcom/android/internal/telephony/TelephonyComponentFactory;->getInstance()Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object p4

    const-class v0, Lcom/android/internal/telephony/TelephonyComponentFactory;

    .line 610
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 609
    invoke-virtual {p4, v0}, Lcom/android/internal/telephony/TelephonyComponentFactory;->inject(Ljava/lang/String;)Lcom/android/internal/telephony/TelephonyComponentFactory;

    move-result-object v4

    .line 611
    iget-object v8, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    move-object v5, p2

    move-object v6, p3

    move-object v7, p0

    invoke-virtual/range {v4 .. v9}, Lcom/android/internal/telephony/TelephonyComponentFactory;->makeAutoDataSwitchController(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/data/PhoneSwitcher;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/AutoDataSwitchController$AutoDataSwitchControllerCallback;)Lcom/android/internal/telephony/data/AutoDataSwitchController;

    move-result-object p4

    iput-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    .line 615
    iget-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDefaultDataChangedReceiver:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v4, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-direct {v2, v4}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    const/16 p4, 0x75

    .line 618
    invoke-static {p0, p4, v3}, Lcom/android/internal/telephony/PhoneConfigurationManager;->registerForMultiSimConfigChange(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 621
    iget-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDefaultNetworkCallback:Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback;

    invoke-virtual {p1, p4, p0}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 623
    new-instance p1, Landroid/net/NetworkCapabilities$Builder;

    invoke-direct {p1}, Landroid/net/NetworkCapabilities$Builder;-><init>()V

    .line 624
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    .line 625
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/4 p4, 0x1

    .line 626
    invoke-virtual {p1, p4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/4 v0, 0x2

    .line 627
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/4 v1, 0x3

    .line 628
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/4 v2, 0x4

    .line 629
    invoke-virtual {p1, v2}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/4 v3, 0x5

    .line 630
    invoke-virtual {p1, v3}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/4 v4, 0x7

    .line 631
    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v4, 0x8

    .line 632
    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v4, 0x21

    .line 633
    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v4, 0x9

    .line 634
    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v4, 0x1d

    .line 635
    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v4, 0xa

    .line 636
    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v5, 0xd

    .line 637
    invoke-virtual {p1, v5}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v5, 0xc

    .line 638
    invoke-virtual {p1, v5}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v5, 0x17

    .line 639
    invoke-virtual {p1, v5}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v5, 0x22

    .line 640
    invoke-virtual {p1, v5}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    const/16 v5, 0x23

    .line 641
    invoke-virtual {p1, v5}, Landroid/net/NetworkCapabilities$Builder;->addCapability(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    .line 642
    invoke-virtual {p1, p4}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    .line 643
    invoke-virtual {p1, v0}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    .line 644
    invoke-virtual {p1, v1}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    .line 645
    invoke-virtual {p1, v2}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    .line 646
    invoke-virtual {p1, v3}, Landroid/net/NetworkCapabilities$Builder;->addEnterpriseId(I)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    new-instance p4, Landroid/net/MatchAllNetworkSpecifier;

    invoke-direct {p4}, Landroid/net/MatchAllNetworkSpecifier;-><init>()V

    .line 647
    invoke-virtual {p1, p4}, Landroid/net/NetworkCapabilities$Builder;->setNetworkSpecifier(Landroid/net/NetworkSpecifier;)Landroid/net/NetworkCapabilities$Builder;

    move-result-object p1

    .line 649
    iget-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p4}, Lcom/android/internal/telephony/flags/FeatureFlags;->satelliteInternet()Z

    move-result p4

    if-eqz p4, :cond_242

    .line 652
    :try_start_239
    invoke-virtual {p1, v4}, Landroid/net/NetworkCapabilities$Builder;->addTransportType(I)Landroid/net/NetworkCapabilities$Builder;
    :try_end_23c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_239 .. :try_end_23c} :catch_23d

    goto :goto_242

    .line 654
    :catch_23d
    const-string p4, "TRANSPORT_SATELLITE is not supported."

    invoke-virtual {p0, p4}, Lcom/android/internal/telephony/data/PhoneSwitcher;->loge(Ljava/lang/String;)V

    .line 658
    :cond_242
    :goto_242
    new-instance p4, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneSwitcherNetworkRequestListener;

    .line 659
    invoke-virtual {p1}, Landroid/net/NetworkCapabilities$Builder;->build()Landroid/net/NetworkCapabilities;

    move-result-object p1

    invoke-direct {p4, p3, p2, p1, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneSwitcherNetworkRequestListener;-><init>(Landroid/os/Looper;Landroid/content/Context;Landroid/net/NetworkCapabilities;Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    .line 661
    invoke-virtual {p4}, Lcom/android/internal/telephony/NetworkFactory;->registerIgnoringScore()V

    .line 663
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->updateHalCommandToUse()V

    .line 665
    const-string p1, "PhoneSwitcher started"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    return-void
.end method

.method private blacklist cancelPendingAutoDataSwitchValidation()V
    .registers 2

    .line 1169
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/CellularNetworkValidator;->isValidating()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 1170
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/CellularNetworkValidator;->stopValidation()V

    const/16 v0, 0x6e

    .line 1172
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    const/16 v0, 0x76

    .line 1173
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v0, -0x1

    .line 1174
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchSubId:I

    const/4 v0, 0x0

    .line 1175
    iput-boolean v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchNeedValidation:Z

    :cond_1d
    return-void
.end method

.method private blacklist collectReleaseNetworkMetrics(Landroid/net/NetworkRequest;)V
    .registers 3

    .line 1156
    iget p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    const/4 v0, 0x1

    if-le p0, v0, :cond_1d

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result p0

    if-eqz p0, :cond_1d

    .line 1158
    new-instance p0, Lcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$OnDemandDataSwitch;

    invoke-direct {p0}, Lcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$OnDemandDataSwitch;-><init>()V

    const/4 p1, 0x2

    .line 1159
    iput p1, p0, Lcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$OnDemandDataSwitch;->apn:I

    .line 1160
    iput p1, p0, Lcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$OnDemandDataSwitch;->state:I

    .line 1161
    invoke-static {}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->getInstance()Lcom/android/internal/telephony/metrics/TelephonyMetrics;

    move-result-object p1

    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->writeOnDemandDataSwitch(Lcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$OnDemandDataSwitch;)V

    :cond_1d
    return-void
.end method

.method private blacklist confirmSwitch(IZ)V
    .registers 6

    .line 1751
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "confirmSwitch: subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_12

    const-string v2, " confirmed."

    goto :goto_14

    :cond_12
    const-string v2, " cancelled."

    :goto_14
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1753
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isActiveSubId(I)Z

    move-result v0

    if-nez v0, :cond_3d

    .line 1754
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " is no longer active"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    const/4 p1, 0x2

    goto :goto_5f

    :cond_3d
    if-nez p2, :cond_4b

    .line 1760
    iget p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLastSwitchPreferredDataReason:I

    const/4 p2, 0x4

    if-ne p1, p2, :cond_49

    .line 1761
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateRetryOnValidationFailed()V

    :cond_49
    const/4 p1, 0x1

    goto :goto_5f

    .line 1764
    :cond_4b
    iget p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    if-ne p1, p2, :cond_56

    const p1, 0x7fffffff

    .line 1765
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->setAutoSelectedDataSubIdInternal(I)V

    goto :goto_59

    .line 1767
    :cond_56
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->setAutoSelectedDataSubIdInternal(I)V

    .line 1770
    :goto_59
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->resetFailedCount()V

    const/4 p1, 0x0

    .line 1774
    :goto_5f
    iget-object p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSetOpptSubCallback:Lcom/android/internal/telephony/ISetOpportunisticDataCallback;

    invoke-direct {p0, p2, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendSetOpptCallbackHelper(Lcom/android/internal/telephony/ISetOpportunisticDataCallback;I)V

    const/4 p1, 0x0

    .line 1775
    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSetOpptSubCallback:Lcom/android/internal/telephony/ISetOpportunisticDataCallback;

    const/4 p1, -0x1

    .line 1776
    iput p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchSubId:I

    return-void
.end method

.method private blacklist evaluateIfImmediateDataSwitchIsNeeded(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, 0x0

    .line 474
    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 475
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result p1

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logDataSwitchEvent(III)V

    .line 478
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result p1

    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->registerDefaultNetworkChangeCallback(II)V

    :cond_1a
    return-void
.end method

.method private blacklist getFallbackDataPhoneIdForInternetRequests()I
    .registers 4

    .line 1507
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isActiveSubId(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1508
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    goto :goto_d

    :cond_b
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    .line 1510
    :goto_d
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isUsableSubIdValue(I)Z

    move-result v1

    if-eqz v1, :cond_22

    const/4 v1, 0x0

    .line 1511
    :goto_14
    iget v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge v1, v2, :cond_22

    .line 1512
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    aget v2, v2, v1

    if-ne v2, v0, :cond_1f

    return v1

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_22
    const/4 p0, -0x1

    return p0
.end method

.method public static blacklist getInstance()Lcom/android/internal/telephony/data/PhoneSwitcher;
    .registers 1

    .line 422
    sget-object v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    return-object v0
.end method

.method private blacklist getTm()Landroid/telephony/TelephonyManager;
    .registers 2

    .line 1180
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    const-string v0, "phone"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/TelephonyManager;

    return-object p0
.end method

.method private blacklist getValidationTimeout(IZ)J
    .registers 5

    const-wide/16 v0, 0x7d0

    if-nez p2, :cond_5

    return-wide v0

    .line 1717
    :cond_5
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    const-string p2, "carrier_config"

    .line 1718
    invoke-virtual {p0, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/telephony/CarrierConfigManager;

    if-eqz p0, :cond_1d

    .line 1720
    invoke-virtual {p0, p1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object p0

    if-eqz p0, :cond_1d

    .line 1722
    const-string p1, "data_switch_validation_timeout_long"

    invoke-virtual {p0, p1}, Landroid/os/PersistableBundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    :cond_1d
    return-wide v0
.end method

.method private blacklist isActiveSubId(I)Z
    .registers 2

    .line 1468
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1469
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object p0

    if-eqz p0, :cond_10

    .line 1470
    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->isActive()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method

.method private blacklist isAnyVoiceCallActiveOnDevice()Z
    .registers 4

    .line 1988
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 1989
    :goto_8
    sget-boolean v1, Lcom/android/internal/telephony/data/PhoneSwitcher;->VDBG:Z

    if-eqz v1, :cond_20

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isAnyVoiceCallActiveOnDevice: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    :cond_20
    return v0
.end method

.method private blacklist isInEmergencyCallbackMode()Z
    .registers 7

    .line 1082
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-ge v2, v0, :cond_26

    aget-object v3, p0, v2

    if-nez v3, :cond_e

    goto :goto_23

    .line 1084
    :cond_e
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_16

    return v5

    .line 1085
    :cond_16
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    if-eqz v3, :cond_23

    .line 1086
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->isInEcm()Z

    move-result v3

    if-eqz v3, :cond_23

    return v5

    :cond_23
    :goto_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_26
    return v1
.end method

.method private blacklist isPhoneIdValidForRetry(I)Z
    .registers 6

    .line 2051
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 2052
    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v1

    .line 2051
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v0

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, v1, :cond_11

    if-ne v0, p1, :cond_11

    return v2

    .line 2056
    :cond_11
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    return v1

    .line 2057
    :cond_1b
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 2058
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->phoneIdForRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)I

    move-result v3

    if-ne v3, p1, :cond_21

    return v2

    :cond_34
    return v1
.end method

.method private blacklist isSimApplicationReady(I)Z
    .registers 6

    .line 692
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 696
    :cond_8
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    .line 698
    invoke-virtual {v2}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v3

    .line 697
    invoke-virtual {v0, p1, v2, v3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getActiveSubscriptionInfoForSimSlotIndex(ILjava/lang/String;Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_25

    .line 699
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->areUiccApplicationsEnabled()Z

    move-result v0

    if-eqz v0, :cond_25

    move v0, v2

    goto :goto_26

    :cond_25
    move v0, v1

    .line 701
    :goto_26
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v3

    .line 702
    invoke-virtual {v3}, Lcom/android/internal/telephony/IccCard;->isEmptyProfile()Z

    move-result v3

    if-nez v3, :cond_4b

    if-eqz v0, :cond_4b

    .line 703
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "isSimApplicationReady: SIM is ready for slotIndex: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    return v2

    :cond_4b
    return v1
.end method

.method private static synthetic blacklist lambda$new$0(Landroid/content/Context;I)I
    .registers 2

    .line 401
    invoke-static {p0, p1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/ims/ImsManager;->getRegistrationTech()I

    move-result p0

    return p0
.end method

.method private static synthetic blacklist lambda$new$1(Landroid/content/Context;ILandroid/telephony/ims/RegistrationManager$RegistrationCallback;Ljava/util/concurrent/Executor;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 415
    invoke-static {p0, p1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object p0

    .line 416
    invoke-virtual {p0, p2, p3}, Lcom/android/ims/ImsManager;->addRegistrationCallback(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method private synthetic blacklist lambda$new$2(Ljava/lang/Integer;)Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
    .registers 3

    .line 528
    new-instance p1, Lcom/android/internal/telephony/data/PhoneSwitcher$3;

    new-instance v0, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    invoke-direct {p1, p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher$3;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;Ljava/util/concurrent/Executor;)V

    return-object p1
.end method

.method private synthetic blacklist lambda$onMultiSimConfigChanged$3(Ljava/lang/Integer;)Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;
    .registers 3

    .line 1024
    new-instance p1, Lcom/android/internal/telephony/data/PhoneSwitcher$8;

    new-instance v0, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    invoke-direct {p1, p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher$8;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;Ljava/util/concurrent/Executor;)V

    return-object p1
.end method

.method private blacklist logDataSwitchEvent(III)V
    .registers 6

    .line 1919
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Data switch state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->switchStateToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " due to reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1920
    invoke-static {p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->switchReasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " on subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1919
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1921
    new-instance p0, Lcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$DataSwitch;

    invoke-direct {p0}, Lcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$DataSwitch;-><init>()V

    .line 1922
    iput p2, p0, Lcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$DataSwitch;->state:I

    .line 1923
    iput p3, p0, Lcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$DataSwitch;->reason:I

    .line 1924
    invoke-static {}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->getInstance()Lcom/android/internal/telephony/metrics/TelephonyMetrics;

    move-result-object p2

    invoke-virtual {p2, p1, p0}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->writeDataSwitch(ILcom/android/internal/telephony/nano/TelephonyProto$TelephonyEvent$DataSwitch;)V

    return-void
.end method

.method public static blacklist make(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)Lcom/android/internal/telephony/data/PhoneSwitcher;
    .registers 5
    .param p3    # Lcom/android/internal/telephony/flags/FeatureFlags;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 430
    sget-object v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    if-nez v0, :cond_b

    .line 431
    new-instance v0, Lcom/android/internal/telephony/data/PhoneSwitcher;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;-><init>(ILandroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    sput-object v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    .line 434
    :cond_b
    sget-object p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->sPhoneSwitcher:Lcom/android/internal/telephony/data/PhoneSwitcher;

    return-object p0
.end method

.method private blacklist onDdsSwitchResponse(Landroid/os/AsyncResult;)V
    .registers 10

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_a

    .line 1994
    iget-object v2, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_a

    move v2, v1

    goto :goto_b

    :cond_a
    move v2, v0

    .line 1995
    :goto_b
    iget-object v3, p1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 2003
    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v5

    if-nez v5, :cond_2d

    .line 2005
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "onDdsSwitchResponse: invalid phoneid="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/android/internal/telephony/data/PhoneSwitcher;->loge(Ljava/lang/String;)V

    .line 2007
    :cond_2d
    iget-object v6, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    if-eqz v6, :cond_4b

    .line 2008
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Emergency override result sent = "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 2009
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    invoke-virtual {p1, v2}, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->sendOverrideCompleteCallbackResultAndClear(Z)V

    goto :goto_a3

    :cond_4b
    if-nez v2, :cond_a3

    .line 2013
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDdsSwitchResponse: DDS switch failed. with exception "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 2014
    iget-object p1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    instance-of v0, p1, Lcom/android/internal/telephony/CommandException;

    if-eqz v0, :cond_90

    .line 2015
    check-cast p1, Lcom/android/internal/telephony/CommandException;

    .line 2016
    invoke-virtual {p1}, Lcom/android/internal/telephony/CommandException;->getCommandError()Lcom/android/internal/telephony/CommandException$Error;

    move-result-object p1

    if-eqz v5, :cond_7c

    .line 2018
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 2020
    :cond_7c
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->OP_NOT_ALLOWED_DURING_VOICE_CALL:Lcom/android/internal/telephony/CommandException$Error;

    if-ne p1, v0, :cond_86

    .line 2021
    const-string p1, "onDdsSwitchResponse: Wait for call end indication"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    return-void

    .line 2023
    :cond_86
    sget-object v0, Lcom/android/internal/telephony/CommandException$Error;->INVALID_SIM_STATE:Lcom/android/internal/telephony/CommandException$Error;

    if-ne p1, v0, :cond_90

    .line 2026
    const-string p1, "onDdsSwitchResponse: Wait for SIM to get READY"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    return-void

    :cond_90
    if-eqz v5, :cond_a2

    .line 2031
    const-string p1, "onDdsSwitchResponse: Scheduling DDS switch retry"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    const/16 p1, 0x71

    .line 2032
    invoke-static {p0, p1, v3}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    const-wide/16 v0, 0x1388

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_a2
    return-void

    :cond_a3
    :goto_a3
    if-eqz v2, :cond_c4

    .line 2038
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onDdsSwitchResponse: DDS switch success on phoneId = "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 2039
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    iget v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLastSwitchPreferredDataReason:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_c1

    move v0, v1

    :cond_c1
    invoke-virtual {p1, v4, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->displayAutoDataSwitchNotification(IZ)V

    :cond_c4
    if-eqz v5, :cond_d1

    .line 2043
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->clear()V

    .line 2046
    :cond_d1
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActivePhoneRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants()V

    .line 2047
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->notifyPreferredDataSubIdChanged()V

    return-void
.end method

.method private blacklist onImsRadioTechChanged(Landroid/os/AsyncResult;)Z
    .registers 9
    .param p1    # Landroid/os/AsyncResult;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 957
    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;

    const/4 v0, 0x0

    if-eqz p1, :cond_66

    .line 960
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->phoneId()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_66

    .line 961
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationState()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_16

    goto :goto_66

    .line 968
    :cond_16
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->phoneId()I

    move-result v1

    .line 969
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v4

    .line 970
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhone$ImsRegistrationRadioTechInfo;->imsRegistrationTech()I

    move-result p1

    .line 971
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "onImsRadioTechChanged phoneId : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " subId : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " old tech : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegistrationRadioTechMap:Landroid/util/SparseIntArray;

    .line 972
    invoke-virtual {v6, v1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " new tech : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 971
    invoke-virtual {p0, v5}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    .line 975
    iget-object v5, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegistrationRadioTechMap:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v5

    if-ne v5, p1, :cond_5d

    return v0

    .line 980
    :cond_5d
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegistrationRadioTechMap:Landroid/util/SparseIntArray;

    invoke-virtual {p0, v1, p1}, Landroid/util/SparseIntArray;->put(II)V

    if-eq v4, v2, :cond_65

    move v0, v3

    :cond_65
    return v0

    .line 964
    :cond_66
    :goto_66
    const-string p1, "onImsRadioTechChanged : result is not available"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    return v0
.end method

.method private declared-synchronized blacklist onMultiSimConfigChanged(I)V
    .registers 7

    monitor-enter p0

    .line 989
    :try_start_1
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_2b

    if-ne v0, p1, :cond_7

    monitor-exit p0

    return-void

    .line 991
    :cond_7
    :try_start_7
    iput p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    .line 993
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    invoke-static {v1, p1}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v1

    iput-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    .line 994
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    iget v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    iput-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    add-int/lit8 v1, v0, -0x1

    .line 997
    :goto_1f
    iget v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-lt v1, v2, :cond_2e

    .line 998
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v1, v1, -0x1

    goto :goto_1f

    :catchall_2b
    move-exception p1

    goto/16 :goto_d3

    .line 1002
    :cond_2e
    :goto_2e
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge v0, v1, :cond_cc

    .line 1003
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    new-instance v2, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    invoke-direct {v2}, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;-><init>()V

    aput-object v2, v1, v0

    .line 1004
    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    if-nez v1, :cond_43

    goto/16 :goto_c8

    :cond_43
    const/16 v2, 0x69

    const/4 v3, 0x0

    .line 1007
    invoke-virtual {v1, p0, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForEmergencyCallToggle(Landroid/os/Handler;ILjava/lang/Object;)V

    const/16 v2, 0x6d

    .line 1009
    invoke-virtual {v1, p0, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForPreciseCallStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1010
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v4

    if-eqz v4, :cond_88

    .line 1011
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v4

    invoke-virtual {v4, p0, v2, v3}, Lcom/android/internal/telephony/Phone;->registerForPreciseCallStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1013
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v2}, Lcom/android/internal/telephony/flags/FeatureFlags;->changeMethodOfObtainingImsRegistrationRadioTech()Z

    move-result v2

    if-eqz v2, :cond_88

    .line 1015
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegistrationRadioTechMap:Landroid/util/SparseIntArray;

    const/4 v4, -0x1

    invoke-virtual {v2, v0, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 1016
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v2

    check-cast v2, Lcom/android/internal/telephony/imsphone/ImsPhone;

    const/16 v4, 0x78

    invoke-virtual {v2, p0, v4, v3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->registerForImsRegistrationChanges(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1019
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "register handler to receive IMS registration : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    .line 1023
    :cond_88
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDataSettingsManagerCallbacks:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    new-instance v4, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda4;

    invoke-direct {v4, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda4;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    .line 1049
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDataSettingsManagerCallbacks:Ljava/util/Map;

    .line 1050
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;

    .line 1049
    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/data/DataSettingsManager;->registerCallback(Lcom/android/internal/telephony/data/DataSettingsManager$DataSettingsManagerCallback;)V

    .line 1052
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1053
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1055
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v1}, Lcom/android/internal/telephony/flags/FeatureFlags;->changeMethodOfObtainingImsRegistrationRadioTech()Z

    move-result v1

    if-nez v1, :cond_c8

    .line 1056
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->registerForImsRadioTechChange(Landroid/content/Context;I)V

    :cond_c8
    :goto_c8
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2e

    .line 1060
    :cond_cc
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->onMultiSimConfigChanged(I)V
    :try_end_d1
    .catchall {:try_start_7 .. :try_end_d1} :catchall_2b

    .line 1061
    monitor-exit p0

    return-void

    :goto_d3
    monitor-exit p0

    throw p1
.end method

.method private blacklist onNetworkAvailable(ILandroid/net/Network;)V
    .registers 4

    .line 1780
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "onNetworkAvailable: on subId "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    .line 1783
    iget p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchSubId:I

    const/4 v0, -0x1

    if-eq p2, v0, :cond_24

    if-ne p2, p1, :cond_24

    iget-boolean p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchNeedValidation:Z

    if-eqz p2, :cond_20

    goto :goto_24

    :cond_20
    const/4 p2, 0x1

    .line 1787
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->confirmSwitch(IZ)V

    :cond_24
    :goto_24
    return-void
.end method

.method private blacklist onReleaseNetwork(Landroid/net/NetworkRequest;)V
    .registers 5

    .line 1128
    new-instance v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 1129
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-direct {v0, p1, v1, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;-><init>(Landroid/net/NetworkRequest;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 1130
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v1, v0}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const/4 v0, 0x1

    .line 1131
    const-string v1, "netReleased"

    invoke-virtual {p0, v0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    .line 1132
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->collectReleaseNetworkMetrics(Landroid/net/NetworkRequest;)V

    :cond_1c
    return-void
.end method

.method private blacklist onRequestNetwork(Landroid/net/NetworkRequest;)V
    .registers 5

    .line 1119
    new-instance v0, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 1120
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-direct {v0, p1, v1, v2}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;-><init>(Landroid/net/NetworkRequest;Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 1121
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p1, v0}, Ljava/util/LinkedList;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e

    .line 1122
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {p1, v0}, Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;->add(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    const/4 p1, 0x1

    .line 1123
    const-string v0, "netRequest"

    invoke-virtual {p0, p1, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    :cond_1e
    return-void
.end method

.method private blacklist onValidationDone(IZ)V
    .registers 5

    .line 1791
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onValidationDone: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_f

    const-string v1, "passed"

    goto :goto_11

    :cond_f
    const-string v1, "failed"

    :goto_11
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " on subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1792
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchSubId:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_38

    if-eq v0, p1, :cond_2b

    goto :goto_38

    :cond_2b
    if-nez p2, :cond_34

    .line 1796
    iget-boolean p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchNeedValidation:Z

    if-nez p2, :cond_32

    goto :goto_34

    :cond_32
    const/4 p2, 0x0

    goto :goto_35

    :cond_34
    :goto_34
    const/4 p2, 0x1

    :goto_35
    invoke-direct {p0, p1, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->confirmSwitch(IZ)V

    :cond_38
    :goto_38
    return-void
.end method

.method private blacklist phoneIdForRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)I
    .registers 6

    .line 1423
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getNativeNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object p1

    .line 1424
    invoke-virtual {p1}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getSubIdFromNetworkSpecifier(Landroid/net/NetworkSpecifier;)I

    move-result v0

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_14

    .line 1426
    iget p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    return p0

    :cond_14
    const/4 v1, -0x1

    if-ne v0, v1, :cond_18

    return v1

    .line 1429
    :cond_18
    iget v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    if-ltz v2, :cond_25

    iget v3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge v2, v3, :cond_25

    .line 1431
    iget-object v3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    aget v2, v3, v2

    goto :goto_26

    :cond_25
    move v2, v1

    :goto_26
    const/16 v3, 0xc

    .line 1439
    invoke-virtual {p1, v3}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result v3

    if-eqz v3, :cond_41

    const/16 v3, 0xd

    .line 1440
    invoke-virtual {p1, v3}, Landroid/net/NetworkRequest;->hasCapability(I)Z

    move-result p1

    if-eqz p1, :cond_41

    if-eq v0, v2, :cond_41

    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;

    .line 1441
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/CellularNetworkValidator;->getSubIdInValidation()I

    move-result p1

    if-eq v0, p1, :cond_41

    return v1

    :cond_41
    const/4 p1, 0x0

    .line 1448
    :goto_42
    iget v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge p1, v2, :cond_51

    .line 1449
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    aget v2, v2, p1

    if-ne v2, v0, :cond_4e

    move v1, p1

    goto :goto_51

    :cond_4e
    add-int/lit8 p1, p1, 0x1

    goto :goto_42

    :cond_51
    :goto_51
    return v1
.end method

.method private blacklist registerDefaultNetworkChangeCallback(II)V
    .registers 3

    .line 1137
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mDefaultNetworkCallback:Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback;

    iput p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback;->mExpectedSubId:I

    .line 1138
    iput p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$DefaultNetworkCallback;->mSwitchReason:I

    return-void
.end method

.method private blacklist registerForImsRadioTechChange()V
    .registers 3

    .line 466
    iget-boolean v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mIsRegisteredForImsRadioTechChange:Z

    if-nez v0, :cond_11

    const/4 v0, 0x0

    .line 467
    :goto_5
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge v0, v1, :cond_11

    .line 468
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v1, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->registerForImsRadioTechChange(Landroid/content/Context;I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    :cond_11
    return-void
.end method

.method private blacklist sendSetOpptCallbackHelper(Lcom/android/internal/telephony/ISetOpportunisticDataCallback;I)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 1731
    :cond_3
    :try_start_3
    invoke-interface {p1, p2}, Lcom/android/internal/telephony/ISetOpportunisticDataCallback;->onComplete(I)V
    :try_end_6
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_6} :catch_7

    goto :goto_1c

    :catch_7
    move-exception p1

    .line 1733
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "RemoteException "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    :goto_1c
    return-void
.end method

.method private blacklist setAutoSelectedDataSubIdInternal(I)V
    .registers 3

    .line 1744
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    if-eq v0, p1, :cond_10

    .line 1745
    iput p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    .line 1746
    iget p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLastSwitchPreferredDataReason:I

    invoke-static {p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->switchReasonToString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    :cond_10
    return-void
.end method

.method private blacklist setOpportunisticDataSubscription(IZLcom/android/internal/telephony/ISetOpportunisticDataCallback;)V
    .registers 5

    const/4 v0, 0x3

    .line 1629
    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->validate(IZILcom/android/internal/telephony/ISetOpportunisticDataCallback;)V

    return-void
.end method

.method private blacklist switchPhone(IZ)V
    .registers 6

    .line 1355
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    aget-object v0, v0, p1

    .line 1356
    iget-boolean v1, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;->active:Z

    if-ne v1, p2, :cond_9

    return-void

    .line 1357
    :cond_9
    iput-boolean p2, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;->active:Z

    .line 1358
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p2, :cond_15

    const-string p2, "activate "

    goto :goto_17

    :cond_15
    const-string p2, "deactivate "

    :goto_17
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1359
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;->lastRequested:J

    .line 1360
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendRilCommands(I)V

    return-void
.end method

.method private static blacklist switchReasonToString(I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    if-eqz p0, :cond_31

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2e

    const/4 v0, 0x2

    if-eq p0, v0, :cond_2b

    const/4 v0, 0x3

    if-eq p0, v0, :cond_28

    const/4 v0, 0x4

    if-eq p0, v0, :cond_25

    .line 1891
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_33

    .line 1890
    :cond_25
    const-string p0, "AUTO"

    goto :goto_33

    .line 1889
    :cond_28
    const-string p0, "CBRS"

    goto :goto_33

    .line 1888
    :cond_2b
    const-string p0, "IN_CALL"

    goto :goto_33

    .line 1887
    :cond_2e
    const-string p0, "MANUAL"

    goto :goto_33

    .line 1886
    :cond_31
    const-string p0, "UNKNOWN"

    :goto_33
    return-object p0
.end method

.method private static blacklist switchStateToString(I)Ljava/lang/String;
    .registers 3
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    if-eqz p0, :cond_25

    const/4 v0, 0x1

    if-eq p0, v0, :cond_22

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1f

    .line 1907
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "UNKNOWN("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_27

    .line 1906
    :cond_1f
    const-string p0, "END"

    goto :goto_27

    .line 1905
    :cond_22
    const-string p0, "START"

    goto :goto_27

    .line 1904
    :cond_25
    const-string p0, "UNKNOWN"

    :goto_27
    return-object p0
.end method

.method private blacklist updatesIfPhoneInVoiceCallChanged()Z
    .registers 4

    .line 438
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    const/4 v1, -0x1

    .line 442
    iput v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    .line 444
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onGetInVoiceCallPhoneId()V

    .line 446
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    if-eq v1, v0, :cond_2c

    .line 447
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isPhoneInVoiceCallChanged from phoneId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " to phoneId "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0

    :cond_2c
    const/4 p0, 0x0

    return p0
.end method

.method private blacklist validate(IZILcom/android/internal/telephony/ISetOpportunisticDataCallback;)V
    .registers 13
    .param p4    # Lcom/android/internal/telephony/ISetOpportunisticDataCallback;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    const v0, 0x7fffffff

    if-ne p1, v0, :cond_9

    .line 1647
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    move v3, v1

    goto :goto_a

    :cond_9
    move v3, p1

    .line 1648
    :goto_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Validate subId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " due to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->switchReasonToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " needValidation="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " subIdToValidate="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mAutoSelectedDataSubId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " mPreferredDataSubId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    .line 1651
    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1648
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1652
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isActiveSubId(I)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_7a

    .line 1653
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Can\'t switch data to inactive subId "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    if-ne p1, v0, :cond_75

    .line 1657
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    .line 1658
    invoke-direct {p0, p4, v2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendSetOpptCallbackHelper(Lcom/android/internal/telephony/ISetOpportunisticDataCallback;I)V

    goto :goto_79

    :cond_75
    const/4 p1, 0x2

    .line 1660
    invoke-direct {p0, p4, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendSetOpptCallbackHelper(Lcom/android/internal/telephony/ISetOpportunisticDataCallback;I)V

    :goto_79
    return-void

    .line 1665
    :cond_7a
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/CellularNetworkValidator;->isValidating()Z

    move-result v1

    const/4 v4, 0x1

    if-eqz v1, :cond_90

    .line 1666
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/CellularNetworkValidator;->stopValidation()V

    .line 1667
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSetOpptSubCallback:Lcom/android/internal/telephony/ISetOpportunisticDataCallback;

    invoke-direct {p0, v1, v4}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendSetOpptCallbackHelper(Lcom/android/internal/telephony/ISetOpportunisticDataCallback;I)V

    const/4 v1, 0x0

    .line 1668
    iput-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSetOpptSubCallback:Lcom/android/internal/telephony/ISetOpportunisticDataCallback;

    :cond_90
    const/16 v1, 0x6e

    .line 1673
    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/16 v1, 0x76

    .line 1674
    invoke-virtual {p0, v1}, Landroid/os/Handler;->removeMessages(I)V

    const/4 v1, -0x1

    .line 1676
    iput v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchSubId:I

    .line 1678
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v1

    if-ne v3, v1, :cond_ad

    if-ne p1, v0, :cond_a9

    .line 1680
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    .line 1682
    :cond_a9
    invoke-direct {p0, p4, v2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendSetOpptCallbackHelper(Lcom/android/internal/telephony/ISetOpportunisticDataCallback;I)V

    return-void

    .line 1686
    :cond_ad
    iput p3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLastSwitchPreferredDataReason:I

    .line 1687
    invoke-direct {p0, v3, v4, p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logDataSwitchEvent(III)V

    .line 1690
    invoke-direct {p0, v3, p3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->registerDefaultNetworkChangeCallback(II)V

    .line 1695
    iget-object p3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;

    invoke-virtual {p3}, Lcom/android/internal/telephony/data/CellularNetworkValidator;->isValidationFeatureSupported()Z

    move-result p3

    if-nez p3, :cond_c4

    .line 1696
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->setAutoSelectedDataSubIdInternal(I)V

    .line 1697
    invoke-direct {p0, p4, v2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendSetOpptCallbackHelper(Lcom/android/internal/telephony/ISetOpportunisticDataCallback;I)V

    return-void

    .line 1706
    :cond_c4
    iput v3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchSubId:I

    .line 1707
    iput-boolean p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchNeedValidation:Z

    .line 1708
    iput-object p4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSetOpptSubCallback:Lcom/android/internal/telephony/ISetOpportunisticDataCallback;

    .line 1709
    invoke-direct {p0, v3, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getValidationTimeout(IZ)J

    move-result-wide v4

    .line 1710
    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidator:Lcom/android/internal/telephony/data/CellularNetworkValidator;

    const/4 v6, 0x0

    iget-object v7, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mValidationCallback:Lcom/android/internal/telephony/data/CellularNetworkValidator$ValidationCallback;

    invoke-virtual/range {v2 .. v7}, Lcom/android/internal/telephony/data/CellularNetworkValidator;->validate(IJZLcom/android/internal/telephony/data/CellularNetworkValidator$ValidationCallback;)V

    return-void
.end method


# virtual methods
.method protected blacklist activate(I)V
    .registers 3

    const/4 v0, 0x1

    .line 1347
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->switchPhone(IZ)V

    return-void
.end method

.method protected blacklist deactivate(I)V
    .registers 3

    const/4 v0, 0x0

    .line 1351
    invoke-direct {p0, p1, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->switchPhone(IZ)V

    return-void
.end method

.method public blacklist dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 14

    .line 1952
    new-instance v0, Lcom/android/internal/telephony/IndentingPrintWriter;

    const-string v1, "  "

    invoke-direct {v0, p2, v1}, Lcom/android/internal/telephony/IndentingPrintWriter;-><init>(Ljava/io/Writer;Ljava/lang/String;)V

    .line 1953
    const-string p2, "PhoneSwitcher:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1954
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 1955
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    const/4 v1, 0x0

    move v7, v1

    .line 1956
    :goto_15
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge v7, v1, :cond_66

    .line 1957
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    aget-object v1, v1, v7

    .line 1958
    iget-wide v2, v1, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;->lastRequested:J

    invoke-virtual {p2, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 1959
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PhoneId("

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ") active="

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, v1, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;->active:Z

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", lastRequest="

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1961
    iget-wide v1, v1, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;->lastRequested:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_49

    const-string v1, "never"

    goto :goto_59

    .line 1962
    :cond_49
    const-string v9, "%tm-%td %tH:%tM:%tS.%tL"

    move-object v1, p2

    move-object v2, p2

    move-object v3, p2

    move-object v4, p2

    move-object v5, p2

    move-object v6, p2

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v9, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    :goto_59
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1959
    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_15

    .line 1964
    :cond_66
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mPreferredDataPhoneId="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1965
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mPreferredDataSubId="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1966
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DefaultDataSubId="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1967
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DefaultDataPhoneId="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    .line 1968
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v2

    .line 1967
    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1969
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mPrimaryDataSubId="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1970
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mAutoSelectedDataSubId="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1971
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mIsRegisteredForImsRadioTechChange="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mIsRegisteredForImsRadioTechChange:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1972
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mPendingSwitchNeedValidation="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPendingSwitchNeedValidation:Z

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1973
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mMaxDataAttachModemCount="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mMaxDataAttachModemCount:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1974
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mActiveModemCount="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1975
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mPhoneIdInVoiceCall="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1976
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mCurrentDdsSwitchFailure="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1977
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mLastSwitchPreferredDataReason="

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLastSwitchPreferredDataReason:I

    .line 1978
    invoke-static {v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->switchReasonToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1977
    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1979
    const-string p2, "Local logs:"

    invoke-virtual {v0, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1980
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->increaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 1981
    iget-object p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p2, p1, v0, p3}, Lcom/android/internal/telephony/LocalLog;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1982
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    .line 1983
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    invoke-virtual {p0, p1, v0, p3}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1984
    invoke-virtual {v0}, Lcom/android/internal/telephony/IndentingPrintWriter;->decreaseIndent()Lcom/android/internal/telephony/IndentingPrintWriter;

    return-void
.end method

.method protected blacklist findPhoneById(I)Lcom/android/internal/telephony/Phone;
    .registers 2

    .line 1560
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result p0

    if-nez p0, :cond_8

    const/4 p0, 0x0

    return-object p0

    .line 1563
    :cond_8
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getActiveDataSubId()I
    .registers 1

    .line 1941
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result p0

    return p0
.end method

.method public blacklist getAutoSelectedDataSubId()I
    .registers 1

    .line 1948
    iget p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    return p0
.end method

.method protected blacklist getPhoneBySubId(I)Lcom/android/internal/telephony/Phone;
    .registers 3

    .line 1555
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getPhoneId(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->findPhoneById(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    return-object p0
.end method

.method public blacklist getPreferredDataPhoneId()I
    .registers 1

    .line 1846
    iget p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    return p0
.end method

.method protected blacklist getSubIdFromNetworkSpecifier(Landroid/net/NetworkSpecifier;)I
    .registers 2

    if-nez p1, :cond_6

    const p0, 0x7fffffff

    return p0

    .line 1461
    :cond_6
    instance-of p0, p1, Landroid/net/TelephonyNetworkSpecifier;

    if-eqz p0, :cond_11

    .line 1462
    check-cast p1, Landroid/net/TelephonyNetworkSpecifier;

    invoke-virtual {p1}, Landroid/net/TelephonyNetworkSpecifier;->getSubscriptionId()I

    move-result p0

    return p0

    :cond_11
    const/4 p0, -0x1

    return p0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8

    .line 721
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    const/16 v2, 0x74

    const/4 v3, 0x0

    const/4 v4, 0x1

    packed-switch v0, :pswitch_data_286

    :pswitch_a
    goto/16 :goto_285

    .line 777
    :pswitch_c
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {v0}, Lcom/android/internal/telephony/flags/FeatureFlags;->changeMethodOfObtainingImsRegistrationRadioTech()Z

    move-result v0

    if-nez v0, :cond_18

    .line 778
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->registerForImsRadioTechChange()V

    goto :goto_2d

    .line 780
    :cond_18
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-nez p1, :cond_23

    .line 781
    const-string p1, "EVENT_IMS_RADIO_TECH_CHANGED but parameter is not available"

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    goto/16 :goto_285

    .line 784
    :cond_23
    check-cast p1, Landroid/os/AsyncResult;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onImsRadioTechChanged(Landroid/os/AsyncResult;)Z

    move-result p1

    if-nez p1, :cond_2d

    goto/16 :goto_285

    .line 791
    :cond_2d
    :goto_2d
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->updatesIfPhoneInVoiceCallChanged()Z

    move-result p1

    if-nez p1, :cond_39

    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isAnyVoiceCallActiveOnDevice()Z

    move-result p1

    if-eqz p1, :cond_285

    .line 792
    :cond_39
    const-string p1, "Ims radio tech changed"

    invoke-direct {p0, p1, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->evaluateIfImmediateDataSwitchIsNeeded(Ljava/lang/String;I)V

    goto/16 :goto_285

    .line 930
    :pswitch_40
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 931
    iget p1, p1, Landroid/os/Message;->arg2:I

    .line 933
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v1

    if-nez v1, :cond_60

    .line 934
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EVENT_PROCESS_SIM_STATE_CHANGE: skip processing due to invalid slotId: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    goto/16 :goto_285

    :cond_60
    const/16 v1, 0xa

    if-ne v1, p1, :cond_285

    .line 937
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Set;

    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->INVALID_SIM_STATE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7d

    .line 939
    invoke-direct {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isSimApplicationReady(I)Z

    move-result p1

    if-eqz p1, :cond_7d

    .line 940
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendRilCommands(I)V

    .line 944
    :cond_7d
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    const/4 p1, 0x7

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    goto/16 :goto_285

    .line 852
    :pswitch_85
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 853
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/Network;

    .line 854
    invoke-direct {p0, v0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onNetworkAvailable(ILandroid/net/Network;)V

    goto/16 :goto_285

    .line 925
    :pswitch_90
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    iget-object p1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 926
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onMultiSimConfigChanged(I)V

    goto/16 :goto_285

    .line 919
    :pswitch_a1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Emergency override removed - "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 920
    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    .line 921
    const-string p1, "emer_rm_override_dds"

    invoke-virtual {p0, v3, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    goto/16 :goto_285

    .line 877
    :pswitch_c1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    .line 878
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    if-eqz v0, :cond_114

    .line 882
    iget v1, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPhoneId:I

    iget v5, p1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPhoneId:I

    if-eq v1, v5, :cond_105

    .line 883
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "emergency override requested for phone id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " when there is already an override in place for phone id "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    iget v1, v1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ". Ignoring."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 886
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->isCallbackAvailable()Z

    move-result p0

    if-eqz p0, :cond_285

    .line 888
    iget-object p0, p1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mOverrideCompleteFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    goto/16 :goto_285

    .line 892
    :cond_105
    invoke-virtual {v0}, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->isCallbackAvailable()Z

    move-result v0

    if-eqz v0, :cond_114

    .line 895
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    iget-object v0, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mOverrideCompleteFuture:Ljava/util/concurrent/CompletableFuture;

    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->complete(Ljava/lang/Object;)Z

    .line 899
    :cond_114
    iput-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    .line 901
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "new emergency override - "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 903
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 904
    invoke-virtual {p0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 906
    sget v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->DEFAULT_DATA_OVERRIDE_TIMEOUT_MS:I

    int-to-long v0, v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 909
    const-string p1, "emer_override_dds"

    invoke-virtual {p0, v3, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_285

    .line 912
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    invoke-virtual {p0, v4}, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->sendOverrideCompleteCallbackResultAndClear(Z)V

    goto/16 :goto_285

    .line 863
    :pswitch_148
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 864
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-gt v0, p1, :cond_156

    goto/16 :goto_285

    .line 867
    :cond_156
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isPhoneIdValidForRetry(I)Z

    move-result v0

    if-eqz v0, :cond_175

    .line 868
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "EVENT_MODEM_COMMAND_RETRY: resend modem command on phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 869
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendRilCommands(I)V

    goto/16 :goto_285

    .line 871
    :cond_175
    const-string v0, "EVENT_MODEM_COMMAND_RETRY: skip retry as DDS sub changed"

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 872
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    goto/16 :goto_285

    .line 858
    :pswitch_187
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/os/AsyncResult;

    .line 859
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onDdsSwitchResponse(Landroid/os/AsyncResult;)V

    goto/16 :goto_285

    .line 846
    :pswitch_190
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 847
    iget p1, p1, Landroid/os/Message;->arg2:I

    if-ne p1, v4, :cond_197

    move v3, v4

    .line 848
    :cond_197
    invoke-direct {p0, v0, v3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onValidationDone(IZ)V

    goto/16 :goto_285

    .line 800
    :pswitch_19c
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->changeMethodOfObtainingImsRegistrationRadioTech()Z

    move-result p1

    if-nez p1, :cond_1a7

    .line 801
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->registerForImsRadioTechChange()V

    .line 805
    :cond_1a7
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->updatesIfPhoneInVoiceCallChanged()Z

    move-result p1

    if-nez p1, :cond_1af

    goto/16 :goto_285

    .line 809
    :cond_1af
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isAnyVoiceCallActiveOnDevice()Z

    move-result p1

    if-nez p1, :cond_1d6

    move p1, v3

    .line 810
    :goto_1b6
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge p1, v0, :cond_1d6

    .line 811
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mCurrentDdsSwitchFailure:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    sget-object v4, Lcom/android/internal/telephony/CommandException$Error;->OP_NOT_ALLOWED_DURING_VOICE_CALL:Lcom/android/internal/telephony/CommandException$Error;

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d3

    .line 813
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isPhoneIdValidForRetry(I)Z

    move-result v0

    if-eqz v0, :cond_1d3

    .line 814
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendRilCommands(I)V

    :cond_1d3
    add-int/lit8 p1, p1, 0x1

    goto :goto_1b6

    .line 821
    :cond_1d6
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    if-eqz p1, :cond_1f9

    iget-boolean p1, p1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPendingOriginatingCall:Z

    if-eqz p1, :cond_1f9

    .line 822
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 823
    iget p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    const/4 v0, -0x1

    if-ne p1, v0, :cond_1f9

    .line 825
    invoke-virtual {p0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 826
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    iget v0, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mGnssOverrideTimeMs:I

    sget v2, Lcom/android/internal/telephony/data/PhoneSwitcher;->ECBM_DEFAULT_DATA_SWITCH_BASE_TIME_MS:I

    add-int/2addr v0, v2

    int-to-long v4, v0

    invoke-virtual {p0, p1, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 831
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    iput-boolean v3, p1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPendingOriginatingCall:Z

    .line 836
    :cond_1f9
    const-string p1, "precise call state changed"

    invoke-direct {p0, p1, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->evaluateIfImmediateDataSwitchIsNeeded(Ljava/lang/String;I)V

    .line 838
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isAnyVoiceCallActiveOnDevice()Z

    move-result p1

    if-nez p1, :cond_285

    .line 840
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    const/16 p1, 0x8

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    goto/16 :goto_285

    .line 770
    :pswitch_20d
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->updateHalCommandToUse()V

    .line 771
    const-string p1, "EVENT_RADIO_ON"

    invoke-virtual {p0, v3, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    goto/16 :goto_285

    .line 762
    :pswitch_217
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 763
    iget v1, p1, Landroid/os/Message;->arg2:I

    if-ne v1, v4, :cond_21e

    move v3, v4

    .line 764
    :cond_21e
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/internal/telephony/ISetOpportunisticDataCallback;

    .line 766
    invoke-direct {p0, v0, v3, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->setOpportunisticDataSubscription(IZLcom/android/internal/telephony/ISetOpportunisticDataCallback;)V

    goto :goto_285

    .line 757
    :pswitch_226
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 758
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendRilCommands(I)V

    goto :goto_285

    .line 740
    :pswitch_22c
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isInEmergencyCallbackMode()Z

    move-result p1

    .line 741
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    if-eqz v0, :cond_264

    .line 742
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Emergency override - ecbm status = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    if-eqz p1, :cond_252

    .line 745
    invoke-virtual {p0, v2}, Landroid/os/Handler;->removeMessages(I)V

    .line 746
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    iput-boolean v4, p1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mRequiresEcmFinish:Z

    goto :goto_264

    .line 747
    :cond_252
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    iget-boolean p1, p1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mRequiresEcmFinish:Z

    if-eqz p1, :cond_264

    .line 749
    invoke-virtual {p0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p1

    .line 750
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    iget v0, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mGnssOverrideTimeMs:I

    int-to-long v0, v0

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 753
    :cond_264
    :goto_264
    const-string p1, "emergencyToggle"

    invoke-virtual {p0, v4, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    goto :goto_285

    .line 736
    :pswitch_26a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/NetworkRequest;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onReleaseNetwork(Landroid/net/NetworkRequest;)V

    goto :goto_285

    .line 732
    :pswitch_272
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/NetworkRequest;

    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onRequestNetwork(Landroid/net/NetworkRequest;)V

    goto :goto_285

    .line 723
    :pswitch_27a
    const-string p1, "subscription changed"

    invoke-virtual {p0, v3, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->onEvaluate(ZLjava/lang/String;)Z

    goto :goto_285

    .line 727
    :pswitch_280
    const-string p1, "primary data sub changed"

    invoke-direct {p0, p1, v4}, Lcom/android/internal/telephony/data/PhoneSwitcher;->evaluateIfImmediateDataSwitchIsNeeded(Ljava/lang/String;I)V

    :cond_285
    :goto_285
    return-void

    :pswitch_data_286
    .packed-switch 0x65
        :pswitch_280
        :pswitch_27a
        :pswitch_272
        :pswitch_26a
        :pswitch_22c
        :pswitch_226
        :pswitch_217
        :pswitch_20d
        :pswitch_19c
        :pswitch_190
        :pswitch_a
        :pswitch_187
        :pswitch_148
        :pswitch_a
        :pswitch_c1
        :pswitch_a1
        :pswitch_90
        :pswitch_85
        :pswitch_40
        :pswitch_c
    .end packed-switch
.end method

.method protected blacklist handlePrimaryDataSubChanged(I)V
    .registers 2

    .line 0
    return-void
.end method

.method blacklist isEmergencyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z
    .registers 2

    const/16 p0, 0xa

    .line 1593
    invoke-virtual {p1, p0}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->hasCapability(I)Z

    move-result p0

    return p0
.end method

.method protected blacklist isPhoneActive(I)Z
    .registers 3
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1598
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-lt p1, v0, :cond_6

    const/4 p0, 0x0

    return p0

    .line 1600
    :cond_6
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    aget-object p0, p0, p1

    iget-boolean p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;->active:Z

    return p0
.end method

.method protected blacklist isPhoneInVoiceCall(Lcom/android/internal/telephony/Phone;)Z
    .registers 4

    const/4 p0, 0x0

    if-nez p1, :cond_4

    return p0

    .line 1833
    :cond_4
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->isIdle()Z

    move-result v0

    if-nez v0, :cond_1a

    .line 1834
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/Call$State;->DIALING:Lcom/android/internal/telephony/Call$State;

    if-ne v0, v1, :cond_30

    .line 1835
    :cond_1a
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Call;->isIdle()Z

    move-result v0

    if-nez v0, :cond_31

    .line 1836
    invoke-interface {p1}, Lcom/android/internal/telephony/PhoneInternalInterface;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/internal/telephony/Call;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object p1

    sget-object v0, Lcom/android/internal/telephony/Call$State;->DIALING:Lcom/android/internal/telephony/Call$State;

    if-eq p1, v0, :cond_31

    :cond_30
    const/4 p0, 0x1

    :cond_31
    return p0
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1864
    const-string p0, "PhoneSwitcher"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p1    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1873
    const-string p0, "PhoneSwitcher"

    invoke-static {p0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected blacklist logl(Ljava/lang/String;)V
    .registers 2

    .line 1854
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    .line 1855
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLocalLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    return-void
.end method

.method protected blacklist notifyPreferredDataSubIdChanged()V
    .registers 4

    .line 1931
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    const-string v1, "telephony_registry"

    .line 1932
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyRegistryManager;

    .line 1933
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "notifyPreferredDataSubIdChanged to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1934
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/telephony/TelephonyRegistryManager;->notifyActiveDataSubIdChanged(I)V

    return-void
.end method

.method protected blacklist onDataEnabledChanged()V
    .registers 3

    .line 1070
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isAnyVoiceCallActiveOnDevice()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1072
    const-string v0, "user changed data settings during call"

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->evaluateIfImmediateDataSwitchIsNeeded(Ljava/lang/String;I)V

    goto :goto_13

    .line 1076
    :cond_d
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->evaluateAutoDataSwitch(I)V

    :goto_13
    return-void
.end method

.method protected blacklist onEvaluate(ZLjava/lang/String;)Z
    .registers 13

    .line 1195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1198
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mHalCommandToUse:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    if-eq v1, v4, :cond_10

    if-eqz p1, :cond_10

    move p1, v3

    goto :goto_11

    :cond_10
    move p1, v2

    .line 1201
    :goto_11
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v1

    .line 1202
    iget v5, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    const-string v6, "->"

    if-eq v1, v5, :cond_34

    .line 1203
    const-string v5, " mPrimaryDataSubId "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1204
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1205
    iput v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    .line 1206
    iput v3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLastSwitchPreferredDataReason:I

    .line 1208
    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->handlePrimaryDataSubChanged(I)V

    :cond_34
    move v1, v2

    move v5, v1

    .line 1216
    :goto_36
    iget v7, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    const-string v8, " phone["

    if-ge v1, v7, :cond_90

    .line 1217
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v7

    .line 1219
    invoke-static {v7}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v9

    if-eqz v9, :cond_47

    move v5, v3

    .line 1221
    :cond_47
    iget-object v9, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    aget v9, v9, v1

    if-eq v7, v9, :cond_8d

    .line 1222
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "] "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    aget p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1223
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1224
    iget p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    iget-object v8, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    aget v9, v8, v1

    if-ne p1, v9, :cond_72

    const p1, 0x7fffffff

    .line 1225
    iput p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    .line 1227
    :cond_72
    aput v7, v8, v1

    .line 1229
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mFlags:Lcom/android/internal/telephony/flags/FeatureFlags;

    invoke-interface {p1}, Lcom/android/internal/telephony/flags/FeatureFlags;->changeMethodOfObtainingImsRegistrationRadioTech()Z

    move-result p1

    if-nez p1, :cond_87

    .line 1231
    invoke-static {v7}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result p1

    if-eqz p1, :cond_87

    .line 1232
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    invoke-virtual {p0, p1, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->registerForImsRadioTechChange(Landroid/content/Context;I)V

    .line 1237
    :cond_87
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoDataSwitchController:Lcom/android/internal/telephony/data/AutoDataSwitchController;

    invoke-virtual {p1}, Lcom/android/internal/telephony/data/AutoDataSwitchController;->notifySubscriptionsMappingChanged()V

    move p1, v3

    :cond_8d
    add-int/lit8 v1, v1, 0x1

    goto :goto_36

    :cond_90
    if-nez v5, :cond_96

    .line 1242
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->transitionToEmergencyPhone()V

    goto :goto_9f

    .line 1244
    :cond_96
    sget-boolean v1, Lcom/android/internal/telephony/data/PhoneSwitcher;->VDBG:Z

    if-eqz v1, :cond_9f

    const-string v1, "Found an active subscription"

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    .line 1248
    :cond_9f
    :goto_9f
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    .line 1251
    iget-object v7, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v7}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v7

    if-eqz v5, :cond_ac

    .line 1258
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->updatePreferredDataPhoneId()V

    .line 1260
    :cond_ac
    iget v5, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    if-eq v1, v5, :cond_c2

    .line 1261
    const-string p1, " preferred data phoneId "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1262
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move p1, v3

    goto :goto_d2

    .line 1264
    :cond_c2
    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v1

    if-eq v7, v1, :cond_d2

    .line 1265
    const-string v1, "SIM refresh, notify dds change"

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1267
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->notifyPreferredDataSubIdChanged()V

    :cond_d2
    :goto_d2
    if-nez p1, :cond_dc

    .line 1273
    const-string v1, "EVENT_RADIO_ON"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_23f

    .line 1274
    :cond_dc
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "evaluating due to "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1275
    iget p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mHalCommandToUse:I

    if-ne p2, v4, :cond_108

    .line 1279
    :goto_f4
    iget p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge v2, p2, :cond_101

    .line 1280
    iget-object p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneStates:[Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;

    aget-object p2, p2, v2

    iput-boolean v3, p2, Lcom/android/internal/telephony/data/PhoneSwitcher$PhoneState;->active:Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_f4

    .line 1282
    :cond_101
    iget p2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->sendRilCommands(I)V

    goto/16 :goto_23f

    .line 1284
    :cond_108
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 1289
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mMaxDataAttachModemCount:I

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ne v0, v1, :cond_122

    move v0, v2

    .line 1290
    :goto_114
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mMaxDataAttachModemCount:I

    if-ge v0, v1, :cond_18e

    .line 1291
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_114

    .line 1295
    :cond_122
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_12e

    .line 1296
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1299
    :cond_12e
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    iget v3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mMaxDataAttachModemCount:I

    if-ge v0, v3, :cond_169

    .line 1300
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mNetworkRequestList:Lcom/android/internal/telephony/data/DataNetworkController$NetworkRequestList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_13c
    :goto_13c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_169

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;

    .line 1301
    invoke-direct {p0, v3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->phoneIdForRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)I

    move-result v3

    if-ne v3, v1, :cond_14f

    goto :goto_13c

    .line 1303
    :cond_14f
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15a

    goto :goto_13c

    .line 1304
    :cond_15a
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1305
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    iget v4, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mMaxDataAttachModemCount:I

    if-lt v3, v4, :cond_13c

    .line 1309
    :cond_169
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mMaxDataAttachModemCount:I

    if-ge v0, v1, :cond_18e

    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    .line 1310
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18e

    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    .line 1311
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isUsableSubIdValue(I)Z

    move-result v0

    if-eqz v0, :cond_18e

    .line 1312
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1316
    :cond_18e
    sget-boolean v0, Lcom/android/internal/telephony/data/PhoneSwitcher;->VDBG:Z

    if-eqz v0, :cond_213

    .line 1317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mPrimaryDataSubId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    .line 1318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mAutoSelectedDataSubId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mAutoSelectedDataSubId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    move v0, v2

    .line 1319
    :goto_1bf
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge v0, v1, :cond_1e9

    .line 1320
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "] using sub["

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneSubscriptions:[I

    aget v3, v3, v0

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1bf

    .line 1322
    :cond_1e9
    const-string v0, " newActivePhones:"

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    .line 1323
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1f2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_213

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->log(Ljava/lang/String;)V

    goto :goto_1f2

    .line 1326
    :cond_213
    :goto_213
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-ge v2, v0, :cond_227

    .line 1327
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_224

    .line 1328
    invoke-virtual {p0, v2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->deactivate(I)V

    :cond_224
    add-int/lit8 v2, v2, 0x1

    goto :goto_213

    .line 1333
    :cond_227
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_22b
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1334
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->activate(I)V

    goto :goto_22b

    :cond_23f
    :goto_23f
    return p1
.end method

.method protected blacklist onGetInVoiceCallPhoneId()V
    .registers 6

    .line 2070
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v1, :cond_24

    aget-object v3, v0, v2

    .line 2071
    invoke-virtual {p0, v3}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isPhoneInVoiceCall(Lcom/android/internal/telephony/Phone;)Z

    move-result v4

    if-nez v4, :cond_1e

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isPhoneInVoiceCall(Lcom/android/internal/telephony/Phone;)Z

    move-result v4

    if-eqz v4, :cond_1b

    goto :goto_1e

    :cond_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 2072
    :cond_1e
    :goto_1e
    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    :cond_24
    return-void
.end method

.method public blacklist onRadioCapChanged(I)V
    .registers 3

    .line 1368
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/16 v0, 0x6a

    .line 1369
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 1370
    iput p1, p0, Landroid/os/Message;->arg1:I

    .line 1371
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public blacklist overrideDefaultDataForEmergency(IILjava/util/concurrent/CompletableFuture;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    .line 1393
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/16 v0, 0x73

    .line 1394
    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object p0

    .line 1395
    new-instance v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest-IA;)V

    .line 1396
    iput p1, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPhoneId:I

    mul-int/lit16 p2, p2, 0x3e8

    .line 1397
    iput p2, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mGnssOverrideTimeMs:I

    .line 1398
    iput-object p3, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mOverrideCompleteFuture:Ljava/util/concurrent/CompletableFuture;

    .line 1399
    iput-object v0, p0, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1400
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public blacklist registerForActivePhoneSwitch(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 5

    .line 1608
    new-instance v0, Lcom/android/internal/telephony/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/telephony/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1609
    iget-object p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActivePhoneRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/RegistrantList;->add(Lcom/android/internal/telephony/Registrant;)V

    .line 1610
    invoke-virtual {v0}, Lcom/android/internal/telephony/Registrant;->notifyRegistrant()V

    return-void
.end method

.method public blacklist registerForImsRadioTechChange(Landroid/content/Context;I)V
    .registers 6

    .line 457
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegisterCallback:Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegisterCallback;

    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mRegistrationCallback:Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    new-instance v2, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0}, Lcom/android/internal/telephony/data/PhoneSwitcher$$ExternalSyntheticLambda3;-><init>(Lcom/android/internal/telephony/data/PhoneSwitcher;)V

    invoke-interface {v0, p1, p2, v1, v2}, Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegisterCallback;->setCallback(Landroid/content/Context;ILandroid/telephony/ims/RegistrationManager$RegistrationCallback;Ljava/util/concurrent/Executor;)V

    const/4 p1, 0x1

    .line 458
    iput-boolean p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mIsRegisteredForImsRadioTechChange:Z
    :try_end_f
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_f} :catch_10

    goto :goto_13

    :catch_10
    const/4 p1, 0x0

    .line 460
    iput-boolean p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mIsRegisteredForImsRadioTechChange:Z

    :goto_13
    return-void
.end method

.method protected blacklist sendRilCommands(I)V
    .registers 5

    .line 1404
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 1405
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendRilCommands: skip dds switch due to invalid phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    return-void

    .line 1409
    :cond_1b
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/16 v1, 0x70

    invoke-static {p0, v1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 1410
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mHalCommandToUse:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_4d

    if-nez v1, :cond_2d

    goto :goto_4d

    .line 1415
    :cond_2d
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    if-ne p1, v1, :cond_5e

    .line 1417
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sendRilCommands: setPreferredDataModem - phoneId: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1418
    iget-object p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mRadioConfig:Lcom/android/internal/telephony/RadioConfig;

    iget p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    invoke-virtual {p1, p0, v0}, Lcom/android/internal/telephony/RadioConfig;->setPreferredDataModem(ILandroid/os/Message;)V

    goto :goto_5e

    .line 1412
    :cond_4d
    :goto_4d
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-le v1, v2, :cond_5e

    .line 1413
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    iget-object v1, v1, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isPhoneActive(I)Z

    move-result p0

    invoke-interface {v1, p0, v0}, Lcom/android/internal/telephony/CommandsInterface;->setDataAllowed(ZLandroid/os/Message;)V

    :cond_5e
    :goto_5e
    return-void
.end method

.method public declared-synchronized blacklist shouldApplyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;I)Z
    .registers 8

    monitor-enter p0

    .line 1568
    :try_start_1
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_1e

    const/4 v1, 0x0

    if-nez v0, :cond_a

    monitor-exit p0

    return v1

    .line 1570
    :cond_a
    :try_start_a
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result v0

    .line 1573
    invoke-virtual {p0, p2}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isPhoneActive(I)Z

    move-result v2

    if-eqz v2, :cond_50

    const/4 v2, -0x1

    if-ne v0, v2, :cond_20

    .line 1574
    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isEmergencyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result v0

    if-nez v0, :cond_20

    goto :goto_50

    :catchall_1e
    move-exception p1

    goto :goto_52

    .line 1578
    :cond_20
    invoke-virtual {p1}, Lcom/android/internal/telephony/data/TelephonyNetworkRequest;->getNativeNetworkRequest()Landroid/net/NetworkRequest;

    move-result-object v0

    .line 1579
    invoke-virtual {v0}, Landroid/net/NetworkRequest;->getNetworkSpecifier()Landroid/net/NetworkSpecifier;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getSubIdFromNetworkSpecifier(Landroid/net/NetworkSpecifier;)I

    move-result v0

    .line 1583
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isAnyVoiceCallActiveOnDevice()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_47

    invoke-virtual {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isEmergencyNetworkRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)Z

    move-result v3

    if-eqz v3, :cond_47

    const v3, 0x7fffffff

    if-eq v0, v3, :cond_40

    if-ne v0, v2, :cond_47

    .line 1585
    :cond_40
    iget p1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I
    :try_end_42
    .catchall {:try_start_a .. :try_end_42} :catchall_1e

    if-ne p2, p1, :cond_45

    move v1, v4

    :cond_45
    monitor-exit p0

    return v1

    .line 1588
    :cond_47
    :try_start_47
    invoke-direct {p0, p1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->phoneIdForRequest(Lcom/android/internal/telephony/data/TelephonyNetworkRequest;)I

    move-result p1
    :try_end_4b
    .catchall {:try_start_47 .. :try_end_4b} :catchall_1e

    if-ne p2, p1, :cond_4e

    move v1, v4

    .line 1589
    :cond_4e
    monitor-exit p0

    return v1

    .line 1575
    :cond_50
    :goto_50
    monitor-exit p0

    return v1

    :goto_52
    monitor-exit p0

    throw p1
.end method

.method protected blacklist shouldSwitchDataDueToInCall()Z
    .registers 3

    .line 1528
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->findPhoneById(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1529
    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPrimaryDataSubId:I

    invoke-virtual {p0, v1}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getPhoneBySubId(I)Lcom/android/internal/telephony/Phone;

    move-result-object p0

    if-eqz p0, :cond_22

    .line 1531
    invoke-interface {p0}, Lcom/android/internal/telephony/PhoneInternalInterface;->isUserDataEnabled()Z

    move-result p0

    if-eqz p0, :cond_22

    if-eqz v0, :cond_22

    .line 1533
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled()Z

    move-result p0

    if-eqz p0, :cond_22

    const/4 p0, 0x1

    goto :goto_23

    :cond_22
    const/4 p0, 0x0

    :goto_23
    return p0
.end method

.method protected blacklist transitionToEmergencyPhone()V
    .registers 3

    .line 1537
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mActiveModemCount:I

    if-gtz v0, :cond_a

    .line 1538
    const-string v0, "No phones: unable to reset preferred phone for emergency"

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    return-void

    .line 1542
    :cond_a
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    if-eqz v0, :cond_16

    .line 1543
    const-string v0, "No active subscriptions: resetting preferred phone to 0 for emergency"

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1544
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    .line 1547
    :cond_16
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->get()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_27

    .line 1548
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->set(I)Z

    .line 1549
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->notifyPreferredDataSubIdChanged()V

    :cond_27
    return-void
.end method

.method public blacklist trySetOpportunisticDataSubscription(IZLcom/android/internal/telephony/ISetOpportunisticDataCallback;)V
    .registers 6

    .line 1817
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Try set opportunistic data subscription to subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_12

    .line 1818
    const-string v1, " with "

    goto :goto_14

    :cond_12
    const-string v1, " without "

    :goto_14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "validation"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1817
    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    const/16 v0, 0x6b

    .line 1819
    invoke-virtual {p0, v0, p1, p2, p3}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1820
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method protected blacklist updateHalCommandToUse()V
    .registers 2

    .line 1841
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mRadioConfig:Lcom/android/internal/telephony/RadioConfig;

    invoke-virtual {v0}, Lcom/android/internal/telephony/RadioConfig;->isSetPreferredDataCommandSupported()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x2

    goto :goto_b

    :cond_a
    const/4 v0, 0x1

    .line 1842
    :goto_b
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mHalCommandToUse:I

    return-void
.end method

.method protected blacklist updatePreferredDataPhoneId()V
    .registers 4

    .line 1476
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    if-eqz v0, :cond_2e

    iget v0, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPhoneId:I

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->findPhoneById(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 1481
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updatePreferredDataPhoneId: preferred data overridden for emergency. phoneId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    iget v1, v1, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    .line 1483
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mEmergencyOverride:Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;

    iget v0, v0, Lcom/android/internal/telephony/data/PhoneSwitcher$EmergencyOverrideRequest;->mPhoneId:I

    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    const/4 v0, 0x0

    .line 1484
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mLastSwitchPreferredDataReason:I

    goto :goto_71

    .line 1486
    :cond_2e
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mImsRegTechProvider:Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegTechProvider;

    iget-object v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mContext:Landroid/content/Context;

    iget v2, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    invoke-interface {v0, v1, v2}, Lcom/android/internal/telephony/data/PhoneSwitcher$ImsRegTechProvider;->get(Landroid/content/Context;I)I

    move-result v0

    .line 1487
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->isAnyVoiceCallActiveOnDevice()Z

    move-result v1

    if-eqz v1, :cond_6b

    const/4 v1, 0x1

    if-eq v0, v1, :cond_6b

    const/4 v1, 0x2

    if-eq v0, v1, :cond_54

    .line 1489
    invoke-virtual {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->shouldSwitchDataDueToInCall()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 1490
    iget v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    goto :goto_51

    :cond_4d
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getFallbackDataPhoneIdForInternetRequests()I

    move-result v0

    :goto_51
    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    goto :goto_71

    .line 1492
    :cond_54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "IMS call on cross-SIM, skip switching data to phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPhoneIdInVoiceCall:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->logl(Ljava/lang/String;)V

    goto :goto_71

    .line 1496
    :cond_6b
    invoke-direct {p0}, Lcom/android/internal/telephony/data/PhoneSwitcher;->getFallbackDataPhoneIdForInternetRequests()I

    move-result v0

    iput v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    .line 1500
    :goto_71
    iget-object v0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataSubId:Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;

    iget p0, p0, Lcom/android/internal/telephony/data/PhoneSwitcher;->mPreferredDataPhoneId:I

    invoke-static {p0}, Landroid/telephony/SubscriptionManager;->getSubscriptionId(I)I

    move-result p0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService$WatchedInt;->set(I)Z

    return-void
.end method
