.class public Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
.super Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;
.source "MtkImsPhoneCallTracker.java"

# interfaces
.implements Lcom/android/internal/telephony/imsphone/ImsPullCall;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$IncomingCallEventRecevier;
    }
.end annotation


# static fields
.field private static final blacklist CODE_WFC_403_NOT_ALLOWED_FROM_THIS_REGION:I = 0x646

.field private static final blacklist EVENT_RESUME_BACKROUND_CALL:I = 0x68

.field private static final blacklist EVENT_RETRY_DATA_ENABLED_CHANGED:I = 0x69

.field private static final blacklist EVENT_ROAMING_OFF:I = 0x66

.field private static final blacklist EVENT_ROAMING_ON:I = 0x65

.field private static final blacklist EVENT_ROAMING_SETTING_CHANGE:I = 0x67

.field public static final blacklist IMS_SESSION_MODIFY_OPERATION_FLAG:I = 0x8000

.field private static final blacklist IMS_VIDEO_CALL:I = 0x15

.field private static final blacklist IMS_VIDEO_CONF:I = 0x17

.field private static final blacklist IMS_VIDEO_CONF_PARTS:I = 0x19

.field private static final blacklist IMS_VOICE_CALL:I = 0x14

.field private static final blacklist IMS_VOICE_CONF:I = 0x16

.field private static final blacklist IMS_VOICE_CONF_PARTS:I = 0x18

.field private static final blacklist INVALID_CALL_MODE:I = 0xff

.field static final blacklist LOG_TAG:Ljava/lang/String; = "MtkImsPhoneCallTracker"

.field private static final blacklist PROP_FORCE_DEBUG_KEY:Ljava/lang/String; = "persist.vendor.log.tel_dbg"

.field private static final blacklist SENLOG:Z

.field private static final blacklist TELDBG:Z


# instance fields
.field private blacklist mCallsDisconnectedDuringSrvccRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field private blacklist mCarrierSwitchWfcModeRequired:Z

.field private blacklist mDialAsECC:Z

.field private blacklist mIgnoreClirWhenEcc:Z

.field private blacklist mIgnoreDataRoaming:Z

.field protected blacklist mImsBaseReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mImsRegistrationErrorCode:I

.field private blacklist mImsStateListener:Lcom/mediatek/ims/MtkImsConnectionStateListener;

.field private blacklist mIncomingCallCheker:Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;

.field private blacklist mIndicationReceiver:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$IncomingCallEventRecevier;

.field private blacklist mIsDataRoaming:Z

.field private blacklist mIsDataRoamingSettingEnabled:Z

.field private blacklist mIsImsEccSupported:Z

.field private blacklist mIsOnCallResumed:Z

.field private blacklist mLastDataEnabledReason:I

.field private blacklist mMtkImsCallListener:Lcom/android/ims/ImsCall$Listener;

.field private blacklist mMultiSimConfigChangedReceiver:Landroid/content/BroadcastReceiver;

.field protected final blacklist mOnSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

.field private blacklist mRoamingVariablesInited:Z

.field private final blacklist mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

.field private blacklist mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private blacklist mWifiPdnOOSState:I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmImsStateListener(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/mediatek/ims/MtkImsConnectionStateListener;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsStateListener:Lcom/mediatek/ims/MtkImsConnectionStateListener;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIncomingCallCheker(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIncomingCallCheker:Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmRoamingVariablesInited(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRoamingVariablesInited:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIncomingCallCheker(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIncomingCallCheker:Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsImsEccSupported(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsImsEccSupported:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmRoamingVariablesInited(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRoamingVariablesInited:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWifiPdnOOSState(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mWifiPdnOOSState:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetConnectionCallId(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;)Ljava/lang/String;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getConnectionCallId(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetSENLOG()Z
    .registers 1

    sget-boolean v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->SENLOG:Z

    return v0
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetTELDBG()Z
    .registers 1

    sget-boolean v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->TELDBG:Z

    return v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 3

    .line 146
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "user"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->SENLOG:Z

    .line 147
    const-string v0, "persist.vendor.log.tel_dbg"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_15

    move v1, v2

    :cond_15
    sput-boolean v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->TELDBG:Z

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/imsphone/ImsPhone;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 9
    .param p1, "phone"    # Lcom/android/internal/telephony/imsphone/ImsPhone;
    .param p2, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 298
    new-instance v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$$ExternalSyntheticLambda0;-><init>()V

    invoke-direct {p0, p1, v0, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhone;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$ConnectorFactory;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 150
    new-instance v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;

    const-string v1, "RG"

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 151
    new-instance v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;

    const-string v1, "FG"

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 152
    new-instance v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;

    const-string v1, "BG"

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 153
    new-instance v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;

    const-string v1, "HO"

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;-><init>(Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mHandoverCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 160
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mDialAsECC:Z

    .line 163
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsOnCallResumed:Z

    .line 169
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsImsEccSupported:Z

    .line 171
    const/4 v1, 0x2

    iput v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mWifiPdnOOSState:I

    .line 175
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRoamingVariablesInited:Z

    .line 178
    new-instance v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$1;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$1;-><init>(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mOnSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 205
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    .line 206
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    .line 207
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIgnoreDataRoaming:Z

    .line 208
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIgnoreClirWhenEcc:Z

    .line 211
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mCarrierSwitchWfcModeRequired:Z

    .line 216
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIncomingCallCheker:Lcom/mediatek/internal/telephony/MtkIncomingCallChecker;

    .line 238
    new-instance v2, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v2}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mCallsDisconnectedDuringSrvccRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 240
    new-instance v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$2;

    invoke-direct {v2, p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$2;-><init>(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsStateListener:Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 728
    new-instance v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$3;

    invoke-direct {v2, p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$3;-><init>(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mMtkImsCallListener:Lcom/android/ims/ImsCall$Listener;

    .line 1118
    new-instance v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$4;

    invoke-direct {v2, p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$4;-><init>(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsBaseReceiver:Landroid/content/BroadcastReceiver;

    .line 1136
    new-instance v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$5;

    invoke-direct {v2, p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$5;-><init>(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mMultiSimConfigChangedReceiver:Landroid/content/BroadcastReceiver;

    .line 1151
    new-instance v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$IncomingCallEventRecevier;

    invoke-direct {v2, p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$IncomingCallEventRecevier;-><init>(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIndicationReceiver:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$IncomingCallEventRecevier;

    .line 300
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataNetworkController;->getDataSettingsManager()Lcom/android/internal/telephony/data/DataSettingsManager;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/data/DataSettingsManager;->isDataEnabled()Z

    move-result v2

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataEnabled:Z

    .line 303
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->registerIndicationReceiver()V

    .line 305
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 306
    .local v2, "intentfilter":Landroid/content/IntentFilter;
    const-string v3, "com.mediatek.ims.MTK_IMS_SERVICE_UP"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 307
    iget-object v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsBaseReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 309
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 310
    .local v3, "multiSimConfigChanged":Landroid/content/IntentFilter;
    const-string v4, "android.telephony.action.MULTI_SIM_CONFIG_CHANGED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 311
    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mMultiSimConfigChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v4, v5, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 313
    new-instance v4, Lcom/android/internal/telephony/SettingsObserver;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5, p0}, Lcom/android/internal/telephony/SettingsObserver;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

    .line 314
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->registerSettingsObserver()V

    .line 316
    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v4

    iput-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 317
    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mOnSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    invoke-virtual {v4, v5}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 320
    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v4

    const/16 v5, 0x65

    invoke-virtual {v4, p0, v5, v0}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForDataRoamingOn(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 322
    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v4

    const/16 v5, 0x66

    invoke-virtual {v4, p0, v5, v0, v1}, Lcom/android/internal/telephony/ServiceStateTracker;->registerForDataRoamingOff(Landroid/os/Handler;ILjava/lang/Object;Z)V

    .line 325
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1001(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$1101(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$1200(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1300(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1401(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$1501(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$1601(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$1701(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$1800(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$1901(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$200(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$2001(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$2101(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$2201(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$2301(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$2400(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Lcom/android/ims/ImsCall;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$2500(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$2601(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$2701(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$2801(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$2901(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$300(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$3001(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$3100(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$3201(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$3300(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$3401(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$3500(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$3601(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$3700(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$3801(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$3901(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$400(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsManager;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    return-object v0
.end method

.method static synthetic blacklist access$4001(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$4101(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$4200(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$4300(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Lcom/android/ims/ImsCall;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$4400(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$4500(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Lcom/android/ims/ImsCall;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$4600(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Lcom/android/ims/ImsCall;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$4700(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$4800(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$4900(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$500(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsManager;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    return-object v0
.end method

.method static synthetic blacklist access$5000(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Lcom/android/ims/ImsCall;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$5100(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$5200(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Lcom/android/ims/ImsCall;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$5300(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$5400(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Lcom/android/ims/ImsCall;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$5500(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$5600(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Lcom/android/ims/ImsCall;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$5700(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$5800(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$5900(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$600(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$6000(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$6100(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsManager;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    return-object v0
.end method

.method static synthetic blacklist access$6200(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$6300(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$6400(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$6500(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$6600(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$6700(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsManager;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    return-object v0
.end method

.method static synthetic blacklist access$6800(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsManager;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    return-object v0
.end method

.method static synthetic blacklist access$6900(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$7000(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$701(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method static synthetic blacklist access$7100(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsManager;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    return-object v0
.end method

.method static synthetic blacklist access$7200(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsManager;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    return-object v0
.end method

.method static synthetic blacklist access$7300(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Ljava/lang/String;)V
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Ljava/lang/String;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist access$800(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .param p1, "x1"    # Lcom/android/ims/ImsCall;

    .line 142
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$901(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;)Lcom/android/ims/ImsCall$Listener;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;

    .line 142
    iget-object v0, p0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->mImsCallListener:Lcom/android/ims/ImsCall$Listener;

    return-object v0
.end method

.method private blacklist getCallNumber(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)Ljava/lang/String;
    .registers 3
    .param p1, "conn"    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 1417
    if-nez p1, :cond_4

    .line 1418
    const/4 v0, 0x0

    return-object v0

    .line 1421
    :cond_4
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isMultiparty()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1422
    const-string v0, "conferenceCall"

    return-object v0

    .line 1424
    :cond_d
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getAddress()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getConnectionCallId(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;)Ljava/lang/String;
    .registers 5
    .param p1, "conn"    # Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    .line 1395
    const-string v0, ""

    if-nez p1, :cond_5

    .line 1396
    return-object v0

    .line 1399
    :cond_5
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getCallId()I

    move-result v1

    .line 1400
    .local v1, "callId":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_13

    .line 1401
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getCallIdBeforeDisconnected()I

    move-result v1

    .line 1402
    if-ne v1, v2, :cond_13

    .line 1403
    return-object v0

    .line 1406
    :cond_13
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist isEmergencyNumber(Ljava/lang/String;)Z
    .registers 3
    .param p1, "dialString"    # Ljava/lang/String;

    .line 1464
    invoke-static {}, Lcom/mediatek/internal/telephony/imsphone/MtkLocalPhoneNumberUtils;->getIsEmergencyNumber()Z

    move-result v0

    return v0
.end method

.method private blacklist isRttCall(Lcom/android/ims/ImsCall;)Z
    .registers 3
    .param p1, "call"    # Lcom/android/ims/ImsCall;

    .line 545
    if-eqz p1, :cond_d

    .line 546
    invoke-virtual {p1}, Lcom/android/ims/ImsCall;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v0

    iget-object v0, v0, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    invoke-virtual {v0}, Landroid/telephony/ims/ImsStreamMediaProfile;->isRttCall()Z

    move-result v0

    return v0

    .line 548
    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist isTestSim()Z
    .registers 4

    .line 1941
    const/4 v0, 0x0

    .line 1942
    .local v0, "isTestSim":Z
    const-string v1, "vendor.gsm.sim.ril.testsim"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 1943
    const-string v1, "vendor.gsm.sim.ril.testsim.2"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 1944
    const-string v1, "vendor.gsm.sim.ril.testsim.3"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    .line 1945
    const-string v1, "vendor.gsm.sim.ril.testsim.4"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    goto :goto_36

    :cond_34
    const/4 v1, 0x0

    goto :goto_37

    :cond_36
    :goto_36
    const/4 v1, 0x1

    :goto_37
    move v0, v1

    .line 1946
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isTestSim: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1947
    return v0
.end method

.method private blacklist onDataRoamingEnabledChanged(Z)V
    .registers 6
    .param p1, "enabled"    # Z

    .line 1764
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onDataRoamingEnabledChanged: enabled="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1766
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsViLteDataMetered:Z

    const-string v1, "enabled"

    const-string v2, "disabled"

    if-nez v0, :cond_3f

    .line 1767
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDataRoamingEnabledChanged: Ignore data "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_2c

    goto :goto_2d

    :cond_2c
    move-object v1, v2

    :goto_2d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - carrier policy indicates that data is not metered for ViLTE calls."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1769
    return-void

    .line 1772
    :cond_3f
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIgnoreDataRoaming:Z

    if-eqz v0, :cond_64

    .line 1773
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onDataRoaming: Ignore data "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    if-eqz p1, :cond_51

    goto :goto_52

    :cond_51
    move-object v1, v2

    :goto_52
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " - carrier policy indicates that ignore data roaming"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1775
    return-void

    .line 1778
    :cond_64
    if-eqz p1, :cond_70

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataEnabled:Z

    if-nez v0, :cond_70

    .line 1779
    const-string v0, "onDataRoamingEnabledChanged: Ignore on when data off"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1780
    return-void

    .line 1785
    :cond_70
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_76
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 1786
    .local v1, "conn":Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v2

    .line 1787
    .local v2, "imsCall":Lcom/android/ims/ImsCall;
    if-nez p1, :cond_93

    if-eqz v2, :cond_91

    invoke-virtual {v2}, Lcom/android/ims/ImsCall;->isWifiCall()Z

    move-result v3

    if-eqz v3, :cond_91

    goto :goto_93

    :cond_91
    const/4 v3, 0x0

    goto :goto_94

    :cond_93
    :goto_93
    const/4 v3, 0x1

    .line 1788
    .local v3, "isLocalVideoCapable":Z
    :goto_94
    invoke-virtual {v1, v3}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setLocalVideoCapable(Z)V

    .line 1789
    .end local v1    # "conn":Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .end local v2    # "imsCall":Lcom/android/ims/ImsCall;
    .end local v3    # "isLocalVideoCapable":Z
    goto :goto_76

    .line 1791
    :cond_98
    const/4 v0, 0x0

    .line 1792
    .local v0, "reason":I
    const/16 v1, 0x57e

    .line 1796
    .local v1, "reasonCode":I
    invoke-virtual {p0, p1, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->maybeNotifyDataDisabled(ZI)V

    .line 1798
    invoke-virtual {p0, p1, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->handleDataEnabledChange(ZI)V

    .line 1802
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mShouldUpdateImsConfigOnDisconnect:Z

    if-nez v2, :cond_b1

    const/4 v2, -0x1

    if-eq v0, v2, :cond_b1

    .line 1806
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    if-eqz v2, :cond_b1

    .line 1807
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    invoke-virtual {v2}, Lcom/android/ims/ImsManager;->updateImsServiceConfig()V

    .line 1810
    :cond_b1
    return-void
.end method

.method private blacklist registerIndicationReceiver()V
    .registers 4

    .line 1252
    const-string v0, "registerIndicationReceiver"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1254
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 1255
    .local v0, "intentfilter":Landroid/content/IntentFilter;
    const-string v1, "com.android.ims.IMS_INCOMING_CALL_INDICATION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1256
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIndicationReceiver:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$IncomingCallEventRecevier;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1258
    return-void
.end method

.method private blacklist sendRttSrvccOrCsfbEvent(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V
    .registers 7
    .param p1, "call"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 1855
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "sendRttSrvccOrCsfbEvent: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1856
    if-nez p1, :cond_1e

    .line 1857
    const-string v0, "sendRttSrvccOrCsfbEvent no call"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->loge(Ljava/lang/String;)V

    .line 1858
    return-void

    .line 1860
    :cond_1e
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->isRttCall(Lcom/android/ims/ImsCall;)Z

    move-result v0

    if-nez v0, :cond_2e

    .line 1861
    const-string v0, "sendRttSrvccOrCsfbEvent: not for RTT call"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1862
    return-void

    .line 1864
    :cond_2e
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->hasConnections()Z

    move-result v0

    if-eqz v0, :cond_58

    .line 1865
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getFirstConnection()Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v0

    .line 1866
    .local v0, "activeCall":Lcom/android/ims/ImsCall;
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getFirstConnection()Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v1

    .line 1867
    .local v1, "conn":Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    if-eqz v0, :cond_58

    if-eqz v1, :cond_58

    .line 1868
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/Call$State;->DIALING:Lcom/android/internal/telephony/Call$State;

    const/4 v4, 0x0

    if-ne v2, v3, :cond_53

    .line 1870
    const-string v2, "mediatek.telecom.event.EVENT_CSFB"

    invoke-virtual {v1, v2, v4}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->onConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_58

    .line 1874
    :cond_53
    const-string v2, "mediatek.telecom.event.EVENT_SRVCC"

    invoke-virtual {v1, v2, v4}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->onConnectionEvent(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1879
    .end local v0    # "activeCall":Lcom/android/ims/ImsCall;
    .end local v1    # "conn":Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    :cond_58
    :goto_58
    return-void
.end method

.method public static blacklist sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "input"    # Ljava/lang/String;

    .line 1608
    sget-boolean v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->SENLOG:Z

    if-eqz v0, :cond_c

    sget-boolean v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->TELDBG:Z

    if-eqz v0, :cond_9

    goto :goto_c

    .line 1611
    :cond_9
    const-string v0, "[hidden]"

    return-object v0

    .line 1609
    :cond_c
    :goto_c
    const-string v0, "MtkImsPhoneCallTracker"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist setCallTerminationFlag(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V
    .registers 5
    .param p1, "imsPhoneCall"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 1299
    const-string v0, "setCallTerminationFlag"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1302
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v0

    .line 1303
    .local v0, "imsCall":Lcom/android/ims/ImsCall;
    if-nez v0, :cond_28

    .line 1304
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCallTerminationFlag "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " no ims call"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1305
    return-void

    .line 1307
    :cond_28
    instance-of v1, v0, Lcom/mediatek/ims/MtkImsCall;

    if-eqz v1, :cond_33

    .line 1308
    move-object v1, v0

    check-cast v1, Lcom/mediatek/ims/MtkImsCall;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/mediatek/ims/MtkImsCall;->setTerminationRequestFlag(Z)V

    .line 1310
    :cond_33
    return-void
.end method

.method private blacklist unregisterIndicationReceiver()V
    .registers 3

    .line 1261
    const-string v0, "unregisterIndicationReceiver"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1263
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIndicationReceiver:Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker$IncomingCallEventRecevier;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1264
    return-void
.end method


# virtual methods
.method public blacklist acceptCall(I)V
    .registers 7
    .param p1, "videoState"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 505
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->STARTED:Lcom/android/internal/telephony/Call$SrvccState;

    if-eq v0, v1, :cond_38

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->COMPLETED:Lcom/android/internal/telephony/Call$SrvccState;

    if-eq v0, v1, :cond_38

    .line 510
    move v0, p1

    .line 512
    .local v0, "videoStateAfterCheckingData":I
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->isDataAvailableForViLTE()Z

    move-result v1

    if-nez v1, :cond_25

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 513
    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/ims/ImsCall;->isWifiCall()Z

    move-result v1

    if-nez v1, :cond_25

    .line 514
    const/4 v0, 0x0

    .line 515
    const-string v1, "Data is off, answer as voice call"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 518
    :cond_25
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getFirstConnection()Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v1

    const-string v2, ""

    const-string v3, "CC"

    const-string v4, "Answer"

    invoke-virtual {p0, v3, v4, v1, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->logDebugMessagesWithOpFormat(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Ljava/lang/String;)V

    .line 519
    invoke-super {p0, v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->acceptCall(I)V

    .line 520
    return-void

    .line 506
    .end local v0    # "videoStateAfterCheckingData":I
    :cond_38
    new-instance v0, Lcom/android/internal/telephony/CallStateException;

    const/4 v1, 0x3

    const-string v2, "cannot accept call: SRVCC"

    invoke-direct {v0, v1, v2}, Lcom/android/internal/telephony/CallStateException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method protected declared-synchronized blacklist addConnection(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    .registers 2
    .param p1, "conn"    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    monitor-enter p0

    .line 588
    :try_start_1
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->addConnection(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_6

    .line 589
    monitor-exit p0

    return-void

    .line 587
    .end local p0    # "this":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .end local p1    # "conn":Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    :catchall_6
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected blacklist canDailOnCallTerminated()Z
    .registers 2

    .line 1497
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPendingMO:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    if-eqz v0, :cond_e

    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->hasMessages(I)Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public blacklist checkForDialIssues()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 553
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    instance-of v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    if-eqz v0, :cond_22

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 554
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->shouldProcessSelfActivation()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 555
    const-string v0, "IMS: checkForDialIssues(), bypass checkForDialIssues for self activation"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 556
    return-void

    .line 558
    :cond_22
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->checkForDialIssues()V

    .line 559
    return-void
.end method

.method protected blacklist checkforCsfb()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 1473
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mHandoverCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    iget-object v0, v0, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v1, "cs_fallback"

    if-gtz v0, :cond_3b

    .line 1484
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    if-eqz v0, :cond_3a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    if-eqz v0, :cond_3a

    .line 1486
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1487
    .local v0, "defaultPhone":Lcom/android/internal/telephony/Phone;
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-eq v2, v3, :cond_3a

    .line 1488
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v2

    sget-object v3, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-eq v2, v3, :cond_2f

    goto :goto_3a

    .line 1489
    :cond_2f
    const-string v2, "There are CS connections, trigger CSFB!"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1490
    new-instance v2, Lcom/android/internal/telephony/CallStateException;

    invoke-direct {v2, v1}, Lcom/android/internal/telephony/CallStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1493
    .end local v0    # "defaultPhone":Lcom/android/internal/telephony/Phone;
    :cond_3a
    :goto_3a
    return-void

    .line 1474
    :cond_3b
    const-string v0, "SRVCC: there are connections during handover, trigger CSFB!"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1475
    new-instance v0, Lcom/android/internal/telephony/CallStateException;

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/CallStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public blacklist conference()V
    .registers 5

    .line 533
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getFirstConnection()Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " merge with "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 534
    invoke-virtual {v2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getFirstConnection()Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 533
    const-string v2, "CC"

    const-string v3, "Conference"

    invoke-virtual {p0, v2, v3, v0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->logDebugMessagesWithOpFormat(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Ljava/lang/String;)V

    .line 537
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mHoldSwitchingState:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;

    sget-object v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;->SWAPPING_ACTIVE_AND_HELD:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;

    if-ne v0, v1, :cond_32

    .line 538
    const-string v0, "Can\'t merge during swap call."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 539
    return-void

    .line 541
    :cond_32
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->conference()V

    .line 542
    return-void
.end method

.method public declared-synchronized blacklist dial(Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;)Lcom/android/internal/telephony/Connection;
    .registers 6
    .param p1, "dialString"    # Ljava/lang/String;
    .param p2, "dialArgs"    # Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    monitor-enter p0

    .line 330
    :try_start_1
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->STARTED:Lcom/android/internal/telephony/Call$SrvccState;

    if-eq v0, v1, :cond_13

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->COMPLETED:Lcom/android/internal/telephony/Call$SrvccState;

    if-eq v0, v1, :cond_13

    .line 334
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->dial(Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;)Lcom/android/internal/telephony/Connection;

    move-result-object v0
    :try_end_11
    .catchall {:try_start_1 .. :try_end_11} :catchall_1c

    monitor-exit p0

    return-object v0

    .line 331
    .end local p0    # "this":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    :cond_13
    :try_start_13
    new-instance v0, Lcom/android/internal/telephony/CallStateException;

    const-string v1, "cannot dial call: SRVCC"

    const/4 v2, 0x3

    invoke-direct {v0, v2, v1}, Lcom/android/internal/telephony/CallStateException;-><init>(ILjava/lang/String;)V

    throw v0
    :try_end_1c
    .catchall {:try_start_13 .. :try_end_1c} :catchall_1c

    .line 329
    .end local p1    # "dialString":Ljava/lang/String;
    .end local p2    # "dialArgs":Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;
    :catchall_1c
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method protected blacklist dialInternal(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;IIIILandroid/os/Bundle;)V
    .registers 23
    .param p1, "conn"    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .param p2, "clirMode"    # I
    .param p3, "videoState"    # I
    .param p4, "retryCallFailCause"    # I
    .param p5, "retryCallFailNetworkType"    # I
    .param p6, "intentExtras"    # Landroid/os/Bundle;

    .line 341
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p6

    if-nez v2, :cond_9

    .line 342
    return-void

    .line 345
    :cond_9
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isAdhocConference()Z

    move-result v0

    const-wide/16 v4, 0x1f4

    const/16 v6, 0x12

    if-nez v0, :cond_37

    .line 346
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getAddress()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2f

    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2f

    .line 347
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getAddress()Ljava/lang/String;

    move-result-object v0

    const/16 v7, 0x4e

    invoke-virtual {v0, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_37

    .line 349
    :cond_2f
    const/4 v0, 0x7

    invoke-virtual {v2, v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setDisconnectCause(I)V

    .line 350
    invoke-virtual {v1, v6, v4, v5}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sendEmptyMessageDelayed(IJ)Z

    .line 351
    return-void

    .line 355
    :cond_37
    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->setMute(Z)V

    .line 360
    const/4 v7, 0x0

    .line 361
    .local v7, "isEmergencyCall":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isAdhocConference()Z

    move-result v8

    if-nez v8, :cond_4a

    .line 362
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getAddress()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v1, v8}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v7

    .line 366
    :cond_4a
    const/4 v8, 0x1

    if-eqz v7, :cond_4f

    .line 367
    const/4 v9, 0x2

    goto :goto_50

    :cond_4f
    move v9, v8

    .line 370
    .local v9, "serviceType":I
    :goto_50
    iget-boolean v10, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mDialAsECC:Z

    if-eqz v10, :cond_71

    .line 371
    const/4 v9, 0x2

    .line 372
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Dial as ECC: conn.getAddress(): "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getAddress()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 373
    iput-boolean v0, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mDialAsECC:Z

    .line 376
    :cond_71
    invoke-static/range {p3 .. p3}, Landroid/telephony/ims/ImsCallProfile;->getCallTypeFromVideoState(I)I

    move-result v10

    .line 378
    .local v10, "callType":I
    move/from16 v11, p3

    invoke-virtual {v2, v11}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setVideoState(I)V

    .line 381
    :try_start_7a
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getAddress()Ljava/lang/String;

    move-result-object v12

    filled-new-array {v12}, [Ljava/lang/String;

    move-result-object v12

    .line 382
    .local v12, "callees":[Ljava/lang/String;
    iget-object v13, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    invoke-virtual {v13, v9, v10}, Lcom/android/ims/ImsManager;->createCallProfile(II)Landroid/telephony/ims/ImsCallProfile;

    move-result-object v13

    .line 383
    .local v13, "profile":Landroid/telephony/ims/ImsCallProfile;
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isAdhocConference()Z

    move-result v14

    if-eqz v14, :cond_98

    .line 384
    const-string v14, "android.telephony.ims.extra.CONFERENCE"

    invoke-virtual {v13, v14, v8}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 387
    const-string v14, "conference"

    invoke-virtual {v13, v14, v8}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraBoolean(Ljava/lang/String;Z)V

    .line 389
    :cond_98
    const-string v14, "oir"
    :try_end_9a
    .catch Lcom/android/ims/ImsException; {:try_start_7a .. :try_end_9a} :catch_1bf
    .catch Landroid/os/RemoteException; {:try_start_7a .. :try_end_9a} :catch_1b7

    move/from16 v15, p2

    :try_start_9c
    invoke-virtual {v13, v14, v15}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 390
    const-string v14, "android.telephony.ims.extra.RETRY_CALL_FAIL_REASON"
    :try_end_a1
    .catch Lcom/android/ims/ImsException; {:try_start_9c .. :try_end_a1} :catch_1b5
    .catch Landroid/os/RemoteException; {:try_start_9c .. :try_end_a1} :catch_1b3

    move/from16 v4, p4

    :try_start_a3
    invoke-virtual {v13, v14, v4}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 392
    const-string v5, "android.telephony.ims.extra.RETRY_CALL_FAIL_NETWORKTYPE"
    :try_end_a8
    .catch Lcom/android/ims/ImsException; {:try_start_a3 .. :try_end_a8} :catch_1b1
    .catch Landroid/os/RemoteException; {:try_start_a3 .. :try_end_a8} :catch_1af

    move/from16 v14, p5

    :try_start_aa
    invoke-virtual {v13, v5, v14}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 395
    if-eqz v7, :cond_b2

    .line 397
    invoke-virtual {v1, v13, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->setEmergencyCallInfo(Landroid/telephony/ims/ImsCallProfile;Lcom/android/internal/telephony/Connection;)V

    .line 402
    :cond_b2
    if-eqz v3, :cond_151

    .line 403
    const-string v5, "android.telecom.extra.CALL_SUBJECT"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d6

    .line 404
    const-string v5, "DisplayText"

    const-string v6, "android.telecom.extra.CALL_SUBJECT"

    .line 405
    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->cleanseInstantLetteringMessage(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 404
    invoke-virtual {v3, v5, v6}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    const-string v5, "android.telephony.ims.extra.CALL_SUBJECT"

    const-string v6, "android.telecom.extra.CALL_SUBJECT"

    .line 409
    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 408
    invoke-virtual {v13, v5, v6}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 412
    :cond_d6
    const-string v5, "android.telecom.extra.PRIORITY"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e9

    .line 413
    const-string v5, "android.telephony.ims.extra.PRIORITY"

    const-string v6, "android.telecom.extra.PRIORITY"

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v13, v5, v6}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraInt(Ljava/lang/String;I)V

    .line 417
    :cond_e9
    const-string v5, "android.telecom.extra.LOCATION"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_fc

    .line 418
    const-string v5, "android.telephony.ims.extra.LOCATION"

    const-string v6, "android.telecom.extra.LOCATION"

    .line 419
    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v6

    .line 418
    invoke-virtual {v13, v5, v6}, Landroid/telephony/ims/ImsCallProfile;->setCallExtraParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 423
    :cond_fc
    const-string v5, "android.telecom.extra.OUTGOING_PICTURE"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_11f

    .line 425
    iget-object v5, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 426
    invoke-virtual {v5}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getSubId()I

    move-result v5

    const-string v6, "android.telecom.extra.OUTGOING_PICTURE"

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v6

    check-cast v6, Landroid/os/ParcelUuid;

    .line 427
    invoke-virtual {v6}, Landroid/os/ParcelUuid;->getUuid()Ljava/util/UUID;

    move-result-object v6

    .line 425
    invoke-static {v5, v6}, Landroid/telephony/TelephonyLocalConnection;->getCallComposerServerUrlForHandle(ILjava/util/UUID;)Ljava/lang/String;

    move-result-object v5

    .line 428
    .local v5, "url":Ljava/lang/String;
    const-string v6, "android.telephony.ims.extra.PICTURE_URL"

    invoke-virtual {v13, v6, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    .end local v5    # "url":Ljava/lang/String;
    :cond_11f
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->hasRttTextStream()Z

    move-result v5

    if-eqz v5, :cond_129

    .line 432
    iget-object v5, v13, Landroid/telephony/ims/ImsCallProfile;->mMediaProfile:Landroid/telephony/ims/ImsStreamMediaProfile;

    iput v8, v5, Landroid/telephony/ims/ImsStreamMediaProfile;->mRttMode:I

    .line 435
    :cond_129
    const-string v5, "CallPull"

    invoke-virtual {v3, v5}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_14a

    .line 436
    iget-object v5, v13, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    const-string v6, "CallPull"

    const-string v0, "CallPull"

    .line 437
    invoke-virtual {v3, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 436
    invoke-virtual {v5, v6, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 438
    const-string v0, "android.telephony.ImsExternalCallTracker.extra.EXTERNAL_CALL_ID"

    invoke-virtual {v3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 440
    .local v0, "dialogId":I
    invoke-virtual {v2, v8}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setIsPulledCall(Z)V

    .line 441
    invoke-virtual {v2, v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setPulledDialogId(I)V

    .line 445
    .end local v0    # "dialogId":I
    :cond_14a
    iget-object v0, v13, Landroid/telephony/ims/ImsCallProfile;->mCallExtras:Landroid/os/Bundle;

    const-string v5, "android.telephony.ims.extra.OEM_EXTRAS"

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 458
    :cond_151
    array-length v0, v12

    if-ne v0, v8, :cond_164

    const-string v0, "android.telephony.ims.extra.CONFERENCE"

    .line 459
    invoke-virtual {v13, v0}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_164

    .line 460
    const-string v0, "oi"

    const/4 v5, 0x0

    aget-object v5, v12, v5

    invoke-virtual {v13, v0, v5}, Landroid/telephony/ims/ImsCallProfile;->setCallExtra(Ljava/lang/String;Ljava/lang/String;)V

    .line 464
    :cond_164
    iget-object v0, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getVoiceCallSessionStats()Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/metrics/VoiceCallSessionStats;->onImsDial(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V

    .line 472
    monitor-enter p0
    :try_end_16e
    .catch Lcom/android/ims/ImsException; {:try_start_aa .. :try_end_16e} :catch_1ad
    .catch Landroid/os/RemoteException; {:try_start_aa .. :try_end_16e} :catch_1ab

    .line 473
    :try_start_16e
    iget-object v0, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    .line 474
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isAdhocConference()Z

    move-result v5

    if-eqz v5, :cond_17b

    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getParticipantsToDial()[Ljava/lang/String;

    move-result-object v5

    goto :goto_17c

    :cond_17b
    move-object v5, v12

    :goto_17c
    iget-object v6, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mMtkImsCallListener:Lcom/android/ims/ImsCall$Listener;

    .line 473
    invoke-virtual {v0, v13, v5, v6}, Lcom/android/ims/ImsManager;->makeCall(Landroid/telephony/ims/ImsCallProfile;[Ljava/lang/String;Lcom/android/ims/ImsCall$Listener;)Lcom/android/ims/ImsCall;

    move-result-object v0

    .line 476
    .local v0, "imsCall":Lcom/android/ims/ImsCall;
    invoke-virtual {v2, v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setImsCall(Lcom/android/ims/ImsCall;)V

    .line 478
    iget-object v5, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mMetrics:Lcom/android/internal/telephony/metrics/TelephonyMetrics;

    iget-object v6, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v6}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getPhoneId()I

    move-result v6

    .line 479
    invoke-virtual {v0}, Lcom/android/ims/ImsCall;->getSession()Landroid/telephony/ims/ImsCallSession;

    move-result-object v8

    .line 478
    invoke-virtual {v5, v6, v8}, Lcom/android/internal/telephony/metrics/TelephonyMetrics;->writeOnImsCallStart(ILandroid/telephony/ims/ImsCallSession;)V

    .line 481
    invoke-virtual {v1, v2, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->setVideoCallProvider(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Lcom/android/ims/ImsCall;)V

    .line 482
    iget-boolean v5, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mAllowAddCallDuringVideoCall:Z

    invoke-virtual {v2, v5}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setAllowAddCallDuringVideoCall(Z)V

    .line 483
    iget-boolean v5, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mAllowHoldingVideoCall:Z

    invoke-virtual {v2, v5}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setAllowHoldingVideoCall(Z)V

    .line 484
    iget-object v5, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsCallInfoTracker:Lcom/android/internal/telephony/imsphone/ImsCallInfoTracker;

    invoke-virtual {v5, v2}, Lcom/android/internal/telephony/imsphone/ImsCallInfoTracker;->addImsCallStatus(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V

    .line 485
    .end local v0    # "imsCall":Lcom/android/ims/ImsCall;
    monitor-exit p0

    goto :goto_200

    :catchall_1a8
    move-exception v0

    monitor-exit p0
    :try_end_1aa
    .catchall {:try_start_16e .. :try_end_1aa} :catchall_1a8

    .end local v7    # "isEmergencyCall":Z
    .end local v9    # "serviceType":I
    .end local v10    # "callType":I
    .end local p0    # "this":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .end local p1    # "conn":Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .end local p2    # "clirMode":I
    .end local p3    # "videoState":I
    .end local p4    # "retryCallFailCause":I
    .end local p5    # "retryCallFailNetworkType":I
    .end local p6    # "intentExtras":Landroid/os/Bundle;
    :try_start_1aa
    throw v0
    :try_end_1ab
    .catch Lcom/android/ims/ImsException; {:try_start_1aa .. :try_end_1ab} :catch_1ad
    .catch Landroid/os/RemoteException; {:try_start_1aa .. :try_end_1ab} :catch_1ab

    .line 491
    .end local v12    # "callees":[Ljava/lang/String;
    .end local v13    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .restart local v7    # "isEmergencyCall":Z
    .restart local v9    # "serviceType":I
    .restart local v10    # "callType":I
    .restart local p0    # "this":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;
    .restart local p1    # "conn":Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .restart local p2    # "clirMode":I
    .restart local p3    # "videoState":I
    .restart local p4    # "retryCallFailCause":I
    .restart local p5    # "retryCallFailNetworkType":I
    .restart local p6    # "intentExtras":Landroid/os/Bundle;
    :catch_1ab
    move-exception v0

    goto :goto_201

    .line 486
    :catch_1ad
    move-exception v0

    goto :goto_1c6

    .line 491
    :catch_1af
    move-exception v0

    goto :goto_1bc

    .line 486
    :catch_1b1
    move-exception v0

    goto :goto_1c4

    .line 491
    :catch_1b3
    move-exception v0

    goto :goto_1ba

    .line 486
    :catch_1b5
    move-exception v0

    goto :goto_1c2

    .line 491
    :catch_1b7
    move-exception v0

    move/from16 v15, p2

    :goto_1ba
    move/from16 v4, p4

    :goto_1bc
    move/from16 v14, p5

    goto :goto_201

    .line 486
    :catch_1bf
    move-exception v0

    move/from16 v15, p2

    :goto_1c2
    move/from16 v4, p4

    :goto_1c4
    move/from16 v14, p5

    .line 487
    .local v0, "e":Lcom/android/ims/ImsException;
    :goto_1c6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "dialInternal : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->loge(Ljava/lang/String;)V

    .line 488
    iget-object v5, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mOperationLocalLog:Lcom/android/internal/telephony/LocalLog;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "dialInternal exception: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    .line 489
    const/16 v5, 0x24

    invoke-virtual {v2, v5}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setDisconnectCause(I)V

    .line 490
    const-wide/16 v5, 0x1f4

    const/16 v8, 0x12

    invoke-virtual {v1, v8, v5, v6}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sendEmptyMessageDelayed(IJ)Z

    .line 492
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_200
    nop

    .line 493
    :goto_201
    return-void
.end method

.method protected blacklist disconnectPendingMo()V
    .registers 4

    .line 1930
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPendingMO:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    if-eqz v0, :cond_22

    .line 1931
    const-string v0, "disconnectPendingMo"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1932
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPendingMO:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    sget-object v1, Lcom/android/internal/telephony/Call$State;->DISCONNECTED:Lcom/android/internal/telephony/Call$State;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->update(Lcom/android/ims/ImsCall;Lcom/android/internal/telephony/Call$State;)Z

    .line 1933
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPendingMO:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->onDisconnect()Z

    .line 1934
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPendingMO:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->removeConnection(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V

    .line 1935
    iput-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPendingMO:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 1936
    const/16 v0, 0x14

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->removeMessages(I)V

    .line 1938
    :cond_22
    return-void
.end method

.method protected blacklist doUnregisterWhenDispose()V
    .registers 4

    .line 1978
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsBaseReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1979
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mMultiSimConfigChangedReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 1982
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->unregisterIndicationReceiver()V

    .line 1985
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setServiceState(I)V

    .line 1986
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->setImsRegistered(Z)V

    .line 1987
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->resetImsCapabilities()V

    .line 1988
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->onFeatureCapabilityChanged()V

    .line 1991
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/ServiceStateTracker;->unregisterForDataRoamingOn(Landroid/os/Handler;)V

    .line 1992
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/ServiceStateTracker;->unregisterForDataRoamingOff(Landroid/os/Handler;)V

    .line 1994
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mOnSubscriptionsChangedListener:Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;

    .line 1995
    invoke-virtual {v0, v1}, Landroid/telephony/SubscriptionManager;->removeOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 1996
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

    invoke-virtual {v0}, Lcom/android/internal/telephony/SettingsObserver;->unobserve()V

    .line 1999
    :try_start_53
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 2000
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getPhoneId()I

    move-result v1

    .line 1999
    invoke-static {v0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ims/internal/MtkImsManager;

    .line 2001
    .local v0, "imsMgr":Lcom/mediatek/ims/internal/MtkImsManager;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsStateListener:Lcom/mediatek/ims/MtkImsConnectionStateListener;

    invoke-virtual {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->removeImsConnectionStateListener(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    :try_end_6a
    .catch Lcom/android/ims/ImsException; {:try_start_53 .. :try_end_6a} :catch_6b

    .line 2004
    .end local v0    # "imsMgr":Lcom/mediatek/ims/internal/MtkImsManager;
    goto :goto_82

    .line 2002
    :catch_6b
    move-exception v0

    .line 2003
    .local v0, "e":Lcom/android/ims/ImsException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dispose() : removeRegistrationListener failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->loge(Ljava/lang/String;)V

    .line 2005
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_82
    return-void
.end method

.method protected blacklist getCallStateChangeAsyncResult()Landroid/os/AsyncResult;
    .registers 4

    .line 1542
    new-instance v0, Landroid/os/AsyncResult;

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    invoke-direct {v0, v1, v2, v1}, Landroid/os/AsyncResult;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Throwable;)V

    return-object v0
.end method

.method public blacklist getDisconnectCauseFromReasonInfo(Landroid/telephony/ims/ImsReasonInfo;Lcom/android/internal/telephony/Call$State;)I
    .registers 5
    .param p1, "reasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;
    .param p2, "callState"    # Lcom/android/internal/telephony/Call$State;

    .line 610
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->maybeRemapReasonCode(Landroid/telephony/ims/ImsReasonInfo;)I

    move-result v0

    .line 611
    .local v0, "code":I
    sparse-switch v0, :sswitch_data_a8

    .line 722
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->getDisconnectCauseFromReasonInfo(Landroid/telephony/ims/ImsReasonInfo;Lcom/android/internal/telephony/Call$State;)I

    move-result v1

    return v1

    .line 622
    :sswitch_c
    const/16 v1, 0x193

    return v1

    .line 620
    :sswitch_f
    const/16 v1, 0x192

    return v1

    .line 618
    :sswitch_12
    const/16 v1, 0x191

    return v1

    .line 616
    :sswitch_15
    const/16 v1, 0x190

    return v1

    .line 626
    :sswitch_18
    const/16 v1, 0x3ee

    return v1

    .line 624
    :sswitch_1b
    const/16 v1, 0x3ed

    return v1

    .line 614
    :sswitch_1e
    const/16 v1, 0x17c

    return v1

    .line 715
    :sswitch_21
    const/16 v1, 0x3f3

    return v1

    .line 713
    :sswitch_24
    const/16 v1, 0x3f2

    return v1

    .line 711
    :sswitch_27
    const/16 v1, 0x3f0

    return v1

    .line 709
    :sswitch_2a
    const/16 v1, 0x3f1

    return v1

    .line 707
    :sswitch_2d
    const/16 v1, 0x603

    return v1

    .line 705
    :sswitch_30
    const/16 v1, 0x602

    return v1

    .line 703
    :sswitch_33
    const/16 v1, 0x601

    return v1

    .line 701
    :sswitch_36
    const/16 v1, 0x600

    return v1

    .line 699
    :sswitch_39
    const/16 v1, 0x5ff

    return v1

    .line 697
    :sswitch_3c
    const/16 v1, 0x5fe

    return v1

    .line 695
    :sswitch_3f
    const/16 v1, 0x5fd

    return v1

    .line 693
    :sswitch_42
    const/16 v1, 0x5fc

    return v1

    .line 691
    :sswitch_45
    const/16 v1, 0x5fb

    return v1

    .line 689
    :sswitch_48
    const/16 v1, 0x5fa

    return v1

    .line 687
    :sswitch_4b
    const/16 v1, 0x5f9

    return v1

    .line 685
    :sswitch_4e
    const/16 v1, 0x5f8

    return v1

    .line 683
    :sswitch_51
    const/16 v1, 0x5f7

    return v1

    .line 681
    :sswitch_54
    const/16 v1, 0x5f6

    return v1

    .line 679
    :sswitch_57
    const/16 v1, 0x5f5

    return v1

    .line 677
    :sswitch_5a
    const/16 v1, 0x5f4

    return v1

    .line 675
    :sswitch_5d
    const/16 v1, 0x5f3

    return v1

    .line 673
    :sswitch_60
    const/16 v1, 0x5f2

    return v1

    .line 671
    :sswitch_63
    const/16 v1, 0x5f1

    return v1

    .line 669
    :sswitch_66
    const/16 v1, 0x5f0

    return v1

    .line 667
    :sswitch_69
    const/16 v1, 0x5ef

    return v1

    .line 665
    :sswitch_6c
    const/16 v1, 0x5ee

    return v1

    .line 663
    :sswitch_6f
    const/16 v1, 0x5ed

    return v1

    .line 661
    :sswitch_72
    const/16 v1, 0x5ec

    return v1

    .line 659
    :sswitch_75
    const/16 v1, 0x5eb

    return v1

    .line 657
    :sswitch_78
    const/16 v1, 0x5ea

    return v1

    .line 655
    :sswitch_7b
    const/16 v1, 0x5e9

    return v1

    .line 653
    :sswitch_7e
    const/16 v1, 0x5e8

    return v1

    .line 651
    :sswitch_81
    const/16 v1, 0x5e7

    return v1

    .line 649
    :sswitch_84
    const/16 v1, 0x5e6

    return v1

    .line 647
    :sswitch_87
    const/16 v1, 0x5e5

    return v1

    .line 645
    :sswitch_8a
    const/16 v1, 0x5e4

    return v1

    .line 643
    :sswitch_8d
    const/16 v1, 0x5e3

    return v1

    .line 641
    :sswitch_90
    const/16 v1, 0x5e2

    return v1

    .line 639
    :sswitch_93
    const/16 v1, 0x5e1

    return v1

    .line 637
    :sswitch_96
    const/16 v1, 0x5e0

    return v1

    .line 635
    :sswitch_99
    const/16 v1, 0x5df

    return v1

    .line 633
    :sswitch_9c
    const/16 v1, 0x5de

    return v1

    .line 631
    :sswitch_9f
    const/16 v1, 0x5dd

    return v1

    .line 629
    :sswitch_a2
    const/16 v1, 0x5dc

    return v1

    .line 718
    :sswitch_a5
    const/16 v1, 0x51

    return v1

    :sswitch_data_a8
    .sparse-switch
        0x640 -> :sswitch_a5
        0x2328 -> :sswitch_a2
        0x2329 -> :sswitch_9f
        0x232a -> :sswitch_9c
        0x232b -> :sswitch_99
        0x232c -> :sswitch_96
        0x232d -> :sswitch_93
        0x232e -> :sswitch_90
        0x232f -> :sswitch_8d
        0x2330 -> :sswitch_8a
        0x2331 -> :sswitch_87
        0x2332 -> :sswitch_84
        0x2333 -> :sswitch_81
        0x2334 -> :sswitch_7e
        0x2335 -> :sswitch_7b
        0x2336 -> :sswitch_78
        0x2337 -> :sswitch_75
        0x2338 -> :sswitch_72
        0x2339 -> :sswitch_6f
        0x233a -> :sswitch_6c
        0x233b -> :sswitch_69
        0x233c -> :sswitch_66
        0x233d -> :sswitch_63
        0x233e -> :sswitch_60
        0x233f -> :sswitch_5d
        0x2340 -> :sswitch_5a
        0x2341 -> :sswitch_57
        0x2342 -> :sswitch_54
        0x2343 -> :sswitch_51
        0x2344 -> :sswitch_4e
        0x2345 -> :sswitch_4b
        0x2346 -> :sswitch_48
        0x2347 -> :sswitch_45
        0x2348 -> :sswitch_42
        0x2349 -> :sswitch_3f
        0x234a -> :sswitch_3c
        0x234b -> :sswitch_39
        0x234c -> :sswitch_36
        0x234d -> :sswitch_33
        0x234e -> :sswitch_30
        0x234f -> :sswitch_2d
        0x2350 -> :sswitch_2a
        0x2351 -> :sswitch_27
        0x2352 -> :sswitch_24
        0x2353 -> :sswitch_21
        0xf001 -> :sswitch_1e
        0xf002 -> :sswitch_1b
        0xf003 -> :sswitch_18
        0xf00b -> :sswitch_15
        0xf00c -> :sswitch_12
        0xf00d -> :sswitch_f
        0xf00e -> :sswitch_c
    .end sparse-switch
.end method

.method protected blacklist getHangupReasionInfo(IZ)I
    .registers 4
    .param p1, "disconnectCause"    # I
    .param p2, "rejectCall"    # Z

    .line 1884
    const/16 v0, 0x3f1

    if-ne p1, v0, :cond_7

    .line 1885
    const/16 v0, 0x2350

    return v0

    .line 1886
    :cond_7
    const/16 v0, 0x3f2

    if-ne p1, v0, :cond_e

    .line 1887
    const/16 v0, 0x2352

    return v0

    .line 1888
    :cond_e
    const/16 v0, 0x3f0

    if-ne p1, v0, :cond_15

    .line 1889
    const/16 v0, 0x2351

    return v0

    .line 1890
    :cond_15
    const/16 v0, 0x3f3

    if-ne p1, v0, :cond_1c

    .line 1891
    const/16 v0, 0x2353

    return v0

    .line 1896
    :cond_1c
    const/16 v0, 0x1f8

    return v0
.end method

.method protected blacklist getImsUssdCommandException(Landroid/telephony/ims/ImsReasonInfo;)Lcom/android/internal/telephony/CommandException;
    .registers 4
    .param p1, "reasonInfo"    # Landroid/telephony/ims/ImsReasonInfo;

    .line 1957
    invoke-virtual {p1}, Landroid/telephony/ims/ImsReasonInfo;->getCode()I

    move-result v0

    const/16 v1, 0xf1

    if-ne v0, v1, :cond_10

    .line 1958
    new-instance v0, Lcom/android/internal/telephony/CommandException;

    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->FDN_CHECK_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    return-object v0

    .line 1961
    :cond_10
    new-instance v0, Lcom/android/internal/telephony/CommandException;

    sget-object v1, Lcom/android/internal/telephony/CommandException$Error;->GENERIC_FAILURE:Lcom/android/internal/telephony/CommandException$Error;

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/CommandException;-><init>(Lcom/android/internal/telephony/CommandException$Error;)V

    return-object v0
.end method

.method public blacklist getUtInterface()Lcom/android/ims/ImsUtInterface;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1430
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    if-eqz v0, :cond_d

    .line 1434
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    check-cast v0, Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-virtual {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSupplementaryServiceConfiguration()Lcom/android/ims/ImsUtInterface;

    move-result-object v0

    .line 1435
    .local v0, "ut":Lcom/android/ims/ImsUtInterface;
    return-object v0

    .line 1431
    .end local v0    # "ut":Lcom/android/ims/ImsUtInterface;
    :cond_d
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getImsManagerIsNullException()Lcom/android/ims/ImsException;

    move-result-object v0

    throw v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 1083
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage what="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1085
    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_54

    .line 1113
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->handleMessage(Landroid/os/Message;)V

    goto :goto_53

    .line 1109
    :pswitch_21
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataEnabled:Z

    iget v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mLastDataEnabledReason:I

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->onDataEnabledChanged(ZI)V

    .line 1110
    goto :goto_53

    .line 1100
    :pswitch_29
    :try_start_29
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->unholdHeldCall()V
    :try_end_2e
    .catch Lcom/android/internal/telephony/CallStateException; {:try_start_29 .. :try_end_2e} :catch_2f

    .line 1105
    goto :goto_53

    .line 1101
    :catch_2f
    move-exception v0

    .line 1103
    .local v0, "e":Lcom/android/internal/telephony/CallStateException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage EVENT_RESUME_BACKROUND_CALL exception="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->loge(Ljava/lang/String;)V

    .line 1106
    .end local v0    # "e":Lcom/android/internal/telephony/CallStateException;
    goto :goto_53

    .line 1095
    :pswitch_47
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->onRoamingSettingsChanged()V

    .line 1096
    goto :goto_53

    .line 1091
    :pswitch_4b
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->onDataRoamingOff()V

    .line 1092
    goto :goto_53

    .line 1087
    :pswitch_4f
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->onDataRoamingOn()V

    .line 1088
    nop

    .line 1116
    :goto_53
    return-void

    :pswitch_data_54
    .packed-switch 0x65
        :pswitch_4f
        :pswitch_4b
        :pswitch_47
        :pswitch_29
        :pswitch_21
    .end packed-switch
.end method

.method public blacklist hangup(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V
    .registers 5
    .param p1, "call"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 565
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->STARTED:Lcom/android/internal/telephony/Call$SrvccState;

    if-eq v0, v1, :cond_10

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->COMPLETED:Lcom/android/internal/telephony/Call$SrvccState;

    if-eq v0, v1, :cond_10

    .line 570
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->hangup(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V

    .line 571
    return-void

    .line 566
    :cond_10
    new-instance v0, Lcom/android/internal/telephony/CallStateException;

    const/4 v1, 0x3

    const-string v2, "cannot hangup call: SRVCC"

    invoke-direct {v0, v1, v2}, Lcom/android/internal/telephony/CallStateException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method public blacklist hangup(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;I)V
    .registers 6
    .param p1, "call"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;
    .param p2, "reason"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 575
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "hangup call with reason: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 578
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->STARTED:Lcom/android/internal/telephony/Call$SrvccState;

    if-eq v0, v1, :cond_26

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->COMPLETED:Lcom/android/internal/telephony/Call$SrvccState;

    if-eq v0, v1, :cond_26

    .line 583
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->hangup(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;I)V

    .line 584
    return-void

    .line 579
    :cond_26
    new-instance v0, Lcom/android/internal/telephony/CallStateException;

    const/4 v1, 0x3

    const-string v2, "cannot hangup call: SRVCC"

    invoke-direct {v0, v1, v2}, Lcom/android/internal/telephony/CallStateException;-><init>(ILjava/lang/String;)V

    throw v0
.end method

.method blacklist hangupAll()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 1269
    const-string v0, "hangupAll"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1272
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    if-eqz v0, :cond_5f

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    instance-of v0, v0, Lcom/mediatek/ims/internal/MtkImsManager;

    if-eqz v0, :cond_5f

    .line 1277
    :try_start_f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    check-cast v0, Lcom/mediatek/ims/internal/MtkImsManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->hangupAllCall(I)V
    :try_end_1c
    .catch Lcom/android/ims/ImsException; {:try_start_f .. :try_end_1c} :catch_54

    .line 1280
    nop

    .line 1282
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->isIdle()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 1283
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->setCallTerminationFlag(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V

    .line 1284
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->onHangupLocal()V

    .line 1286
    :cond_2f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->isIdle()Z

    move-result v0

    if-nez v0, :cond_41

    .line 1287
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->setCallTerminationFlag(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V

    .line 1288
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->onHangupLocal()V

    .line 1290
    :cond_41
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->isIdle()Z

    move-result v0

    if-nez v0, :cond_53

    .line 1291
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->setCallTerminationFlag(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V

    .line 1292
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->onHangupLocal()V

    .line 1294
    :cond_53
    return-void

    .line 1278
    :catch_54
    move-exception v0

    .line 1279
    .local v0, "e":Lcom/android/ims/ImsException;
    new-instance v1, Lcom/android/internal/telephony/CallStateException;

    invoke-virtual {v0}, Lcom/android/ims/ImsException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/android/internal/telephony/CallStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1273
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :cond_5f
    new-instance v0, Lcom/android/internal/telephony/CallStateException;

    const-string v1, "No MtkImsManager Instance"

    invoke-direct {v0, v1}, Lcom/android/internal/telephony/CallStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected blacklist ignoreCarrierPauseSupport()Z
    .registers 2

    .line 1635
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist ignoreClirWhenEcc()Z
    .registers 2

    .line 1952
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIgnoreClirWhenEcc:Z

    return v0
.end method

.method protected blacklist ignoreConference(Lcom/android/ims/ImsCall;Lcom/android/ims/ImsCall;)Z
    .registers 6
    .param p1, "fgImsCall"    # Lcom/android/ims/ImsCall;
    .param p2, "bgImsCall"    # Lcom/android/ims/ImsCall;

    .line 1902
    const/4 v0, 0x1

    if-eqz p1, :cond_1d

    invoke-virtual {p1}, Lcom/android/ims/ImsCall;->getState()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_c

    goto :goto_1d

    .line 1907
    :cond_c
    if-eqz p2, :cond_17

    invoke-virtual {p2}, Lcom/android/ims/ImsCall;->getState()I

    move-result v1

    if-ne v1, v2, :cond_15

    goto :goto_17

    .line 1912
    :cond_15
    const/4 v0, 0x0

    return v0

    .line 1908
    :cond_17
    :goto_17
    const-string v1, "conference: skip; background call state terminated"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1909
    return v0

    .line 1903
    :cond_1d
    :goto_1d
    const-string v1, "conference: skip; foreground call state terminated"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1904
    return v0
.end method

.method public blacklist ignoreSwitchCallToBackground()Z
    .registers 3

    .line 1969
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mHoldSwitchingState:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;

    sget-object v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;->PENDING_RESUME_FOREGROUND_AFTER_HOLD:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;

    if-ne v0, v1, :cond_8

    .line 1970
    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    .line 1969
    :goto_9
    return v0
.end method

.method public blacklist initRoamingAndRoamingSetting(I)V
    .registers 7
    .param p1, "subId"    # I

    .line 1664
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    .line 1666
    const-string v0, "data_roaming"

    .line 1667
    .local v0, "dataRoamingSetting":Ljava/lang/String;
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_2e

    .line 1668
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1671
    :cond_2e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dataRoamingSetting uri: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1673
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 1674
    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1673
    const/4 v3, 0x0

    invoke-static {v1, v0, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 1676
    .local v1, "dataRoamingOn":I
    if-ne v1, v2, :cond_56

    goto :goto_57

    :cond_56
    move v2, v3

    :goto_57
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    .line 1678
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getPhoneId()I

    move-result v3

    invoke-static {v2, v3}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v2

    check-cast v2, Lcom/mediatek/ims/internal/MtkImsManager;

    .line 1679
    .local v2, "imsMgr":Lcom/mediatek/ims/internal/MtkImsManager;
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    invoke-virtual {v2, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->setDataRoamingSettingsEnabled(Z)V

    .line 1681
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initRoamingAndRoamingSetting, subId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mIsDataRoaming = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", mIsDataRoamingSettingEnabled = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1683
    return-void
.end method

.method protected blacklist isCarrierPauseAllowed(Lcom/android/ims/ImsCall;)Z
    .registers 4
    .param p1, "imsCall"    # Lcom/android/ims/ImsCall;

    .line 1620
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Lcom/android/ims/ImsCall;->getState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_b

    .line 1621
    const/4 v0, 0x0

    return v0

    .line 1623
    :cond_b
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist isDataAvailableForViLTE()Z
    .registers 2

    .line 1851
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsViLteDataMetered:Z

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataEnabled:Z

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->isRoamingOnAndRoamingSettingOff()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    :goto_12
    return v0
.end method

.method protected blacklist isEmergencyCall(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)Z
    .registers 4
    .param p1, "conn"    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 2014
    const/4 v0, 0x0

    .line 2015
    .local v0, "isEmergencyCall":Z
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isAdhocConference()Z

    move-result v1

    if-nez v1, :cond_f

    .line 2016
    invoke-virtual {p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->isEmergencyNumber(Ljava/lang/String;)Z

    move-result v0

    .line 2019
    :cond_f
    return v0
.end method

.method protected blacklist isRoamingOnAndRoamingSettingOff()Z
    .registers 2

    .line 1814
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    if-nez v0, :cond_e

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIgnoreDataRoaming:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public blacklist isSupportImsEcc()Z
    .registers 2

    .line 294
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsImsEccSupported:Z

    return v0
.end method

.method protected blacklist isVTDataMeteredByOpid(Ljava/lang/String;)Z
    .registers 4
    .param p1, "optr"    # Ljava/lang/String;

    .line 1918
    const-string v0, "OP01"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    const-string v0, "OP02"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    const-string v0, "OP09"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    .line 1919
    const-string v0, "OP17"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    const-string v0, "OP50"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    const-string v0, "OP149"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_39

    .line 1920
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_39

    .line 1924
    :cond_37
    const/4 v0, 0x1

    return v0

    .line 1921
    :cond_39
    :goto_39
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist logDebugMessagesWithDumpFormat(Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Ljava/lang/String;)V
    .registers 9
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "conn"    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .param p3, "msg"    # Ljava/lang/String;

    .line 1362
    if-eqz p1, :cond_82

    if-eqz p2, :cond_82

    instance-of v0, p2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    if-nez v0, :cond_a

    goto/16 :goto_82

    .line 1366
    :cond_a
    move-object v0, p2

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    .line 1367
    .local v0, "connExt":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    new-instance v1, Lmediatek/telecom/FormattedLog$Builder;

    invoke-direct {v1}, Lmediatek/telecom/FormattedLog$Builder;-><init>()V

    .line 1368
    const-string v2, "CC"

    invoke-virtual {v1, v2}, Lmediatek/telecom/FormattedLog$Builder;->setCategory(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1369
    const-string v2, "ImsPhone"

    invoke-virtual {v1, v2}, Lmediatek/telecom/FormattedLog$Builder;->setServiceName(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    sget-object v2, Lmediatek/telecom/FormattedLog$OpType;->DUMP:Lmediatek/telecom/FormattedLog$OpType;

    .line 1370
    invoke-virtual {v1, v2}, Lmediatek/telecom/FormattedLog$Builder;->setOpType(Lmediatek/telecom/FormattedLog$OpType;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1371
    invoke-direct {p0, p2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getCallNumber(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lmediatek/telecom/FormattedLog$Builder;->setCallNumber(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1372
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getConnectionCallId(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lmediatek/telecom/FormattedLog$Builder;->setCallId(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1373
    invoke-virtual {v1, p3}, Lmediatek/telecom/FormattedLog$Builder;->setExtraMessage(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1374
    invoke-virtual {p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getState()Lcom/android/internal/telephony/Call$State;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "state"

    invoke-virtual {v1, v3, v2}, Lmediatek/telecom/FormattedLog$Builder;->setStatusInfo(Ljava/lang/String;Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1375
    invoke-virtual {p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->isMultiparty()Z

    move-result v2

    const-string v3, "No"

    if-eqz v2, :cond_55

    const-string v2, "Yes"

    goto :goto_56

    :cond_55
    move-object v2, v3

    :goto_56
    const-string v4, "isConfCall"

    invoke-virtual {v1, v4, v2}, Lmediatek/telecom/FormattedLog$Builder;->setStatusInfo(Ljava/lang/String;Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1376
    const-string v2, "isConfChildCall"

    invoke-virtual {v1, v2, v3}, Lmediatek/telecom/FormattedLog$Builder;->setStatusInfo(Ljava/lang/String;Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1377
    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->getParentCallName()Ljava/lang/String;

    move-result-object v2

    const-string v3, "parent"

    invoke-virtual {v1, v3, v2}, Lmediatek/telecom/FormattedLog$Builder;->setStatusInfo(Ljava/lang/String;Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1378
    invoke-virtual {v1}, Lmediatek/telecom/FormattedLog$Builder;->buildDumpInfo()Lmediatek/telecom/FormattedLog;

    move-result-object v1

    .line 1380
    .local v1, "formattedLog":Lmediatek/telecom/FormattedLog;
    if-eqz v1, :cond_81

    .line 1381
    sget-boolean v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->SENLOG:Z

    if-eqz v2, :cond_7a

    sget-boolean v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->TELDBG:Z

    if-eqz v2, :cond_81

    .line 1382
    :cond_7a
    invoke-virtual {v1}, Lmediatek/telecom/FormattedLog;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1385
    :cond_81
    return-void

    .line 1364
    .end local v0    # "connExt":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    .end local v1    # "formattedLog":Lmediatek/telecom/FormattedLog;
    :cond_82
    :goto_82
    return-void
.end method

.method protected blacklist logDebugMessagesWithOpFormat(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Ljava/lang/String;)V
    .registers 8
    .param p1, "category"    # Ljava/lang/String;
    .param p2, "action"    # Ljava/lang/String;
    .param p3, "conn"    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .param p4, "msg"    # Ljava/lang/String;

    .line 1327
    if-eqz p1, :cond_51

    if-eqz p2, :cond_51

    if-nez p3, :cond_7

    goto :goto_51

    .line 1331
    :cond_7
    move-object v0, p3

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    .line 1332
    .local v0, "connExt":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    new-instance v1, Lmediatek/telecom/FormattedLog$Builder;

    invoke-direct {v1}, Lmediatek/telecom/FormattedLog$Builder;-><init>()V

    .line 1333
    invoke-virtual {v1, p1}, Lmediatek/telecom/FormattedLog$Builder;->setCategory(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1334
    const-string v2, "ImsPhone"

    invoke-virtual {v1, v2}, Lmediatek/telecom/FormattedLog$Builder;->setServiceName(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    sget-object v2, Lmediatek/telecom/FormattedLog$OpType;->OPERATION:Lmediatek/telecom/FormattedLog$OpType;

    .line 1335
    invoke-virtual {v1, v2}, Lmediatek/telecom/FormattedLog$Builder;->setOpType(Lmediatek/telecom/FormattedLog$OpType;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1336
    invoke-virtual {v1, p2}, Lmediatek/telecom/FormattedLog$Builder;->setActionName(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1337
    invoke-direct {p0, p3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getCallNumber(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lmediatek/telecom/FormattedLog$Builder;->setCallNumber(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1338
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getConnectionCallId(Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lmediatek/telecom/FormattedLog$Builder;->setCallId(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1339
    invoke-virtual {v1, p4}, Lmediatek/telecom/FormattedLog$Builder;->setExtraMessage(Ljava/lang/String;)Lmediatek/telecom/FormattedLog$Builder;

    move-result-object v1

    .line 1340
    invoke-virtual {v1}, Lmediatek/telecom/FormattedLog$Builder;->buildDebugMsg()Lmediatek/telecom/FormattedLog;

    move-result-object v1

    .line 1342
    .local v1, "formattedLog":Lmediatek/telecom/FormattedLog;
    if-eqz v1, :cond_50

    .line 1343
    sget-boolean v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->SENLOG:Z

    if-eqz v2, :cond_49

    sget-boolean v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->TELDBG:Z

    if-eqz v2, :cond_50

    .line 1344
    :cond_49
    invoke-virtual {v1}, Lmediatek/telecom/FormattedLog;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1347
    :cond_50
    return-void

    .line 1329
    .end local v0    # "connExt":Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;
    .end local v1    # "formattedLog":Lmediatek/telecom/FormattedLog;
    :cond_51
    :goto_51
    return-void
.end method

.method protected blacklist makeImsPhoneConnectionForConference([Ljava/lang/String;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 9
    .param p1, "participantsToDial"    # [Ljava/lang/String;

    .line 1453
    new-instance v6, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    const/4 v5, 0x0

    move-object v0, v6

    move-object v2, p1

    move-object v3, p0

    invoke-direct/range {v0 .. v5}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;-><init>(Lcom/android/internal/telephony/Phone;[Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Lcom/android/internal/telephony/imsphone/ImsPhoneCall;Z)V

    return-object v6
.end method

.method protected blacklist makeImsPhoneConnectionForMO(Ljava/lang/String;ZZLcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 14
    .param p1, "dialString"    # Ljava/lang/String;
    .param p2, "isEmergencyNumber"    # Z
    .param p3, "isWpsCall"    # Z
    .param p4, "dialArgs"    # Lcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;

    .line 1441
    new-instance v8, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-object v0, v8

    move-object v2, p1

    move-object v3, p0

    move v5, p2

    move v6, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v7}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;-><init>(Lcom/android/internal/telephony/Phone;Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Lcom/android/internal/telephony/imsphone/ImsPhoneCall;ZZLcom/android/internal/telephony/imsphone/ImsPhone$ImsDialArgs;)V

    return-object v8
.end method

.method protected blacklist makeImsPhoneConnectionForMT(Lcom/android/ims/ImsCall;Z)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    .registers 10
    .param p1, "imsCall"    # Lcom/android/ims/ImsCall;
    .param p2, "isUnknown"    # Z

    .line 1447
    new-instance v6, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    if-eqz p2, :cond_a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-object v4, v0

    goto :goto_d

    .line 1448
    :cond_a
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    move-object v4, v0

    :goto_d
    move-object v0, v6

    move-object v2, p1

    move-object v3, p0

    move v5, p2

    invoke-direct/range {v0 .. v5}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/ims/ImsCall;Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;Lcom/android/internal/telephony/imsphone/ImsPhoneCall;Z)V

    .line 1447
    return-object v6
.end method

.method protected blacklist modifyVideoCall(Lcom/android/ims/ImsCall;I)V
    .registers 8
    .param p1, "imsCall"    # Lcom/android/ims/ImsCall;
    .param p2, "newVideoState"    # I

    .line 1565
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    .line 1567
    .local v0, "conn":Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    const v1, 0x8000

    or-int/2addr p2, v1

    .line 1569
    if-eqz v0, :cond_25

    .line 1570
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getVideoState()I

    move-result v1

    .line 1571
    .local v1, "oldVideoState":I
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getVideoProvider()Landroid/telecom/Connection$VideoProvider;

    move-result-object v2

    if-eqz v2, :cond_25

    .line 1572
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getVideoProvider()Landroid/telecom/Connection$VideoProvider;

    move-result-object v2

    new-instance v3, Landroid/telecom/VideoProfile;

    invoke-direct {v3, v1}, Landroid/telecom/VideoProfile;-><init>(I)V

    new-instance v4, Landroid/telecom/VideoProfile;

    invoke-direct {v4, p2}, Landroid/telecom/VideoProfile;-><init>(I)V

    invoke-virtual {v2, v3, v4}, Landroid/telecom/Connection$VideoProvider;->onSendSessionModifyRequest(Landroid/telecom/VideoProfile;Landroid/telecom/VideoProfile;)V

    .line 1576
    .end local v1    # "oldVideoState":I
    :cond_25
    return-void
.end method

.method protected blacklist notifyPhoneStateInSomeCase()V
    .registers 3

    .line 2058
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    iget-object v0, v0, Lcom/android/internal/telephony/imsphone/ImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    if-eqz v0, :cond_29

    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    iget-object v0, v0, Lcom/android/internal/telephony/imsphone/ImsPhone;->mDefaultPhone:Lcom/android/internal/telephony/Phone;

    .line 2059
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getState()Lcom/android/internal/telephony/PhoneConstants$State;

    move-result-object v0

    sget-object v1, Lcom/android/internal/telephony/PhoneConstants$State;->IDLE:Lcom/android/internal/telephony/PhoneConstants$State;

    if-ne v0, v1, :cond_29

    .line 2063
    const-string v0, "SRVCC: notify ImsPhone state as idle."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 2064
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->notifyPhoneStateChanged()V

    .line 2066
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mCallsDisconnectedDuringSrvccRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 2067
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->getCallStateChangeAsyncResult()Landroid/os/AsyncResult;

    move-result-object v1

    .line 2066
    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/RegistrantList;->notifyRegistrants(Landroid/os/AsyncResult;)V

    .line 2070
    :cond_29
    return-void
.end method

.method public blacklist notifySrvccState(I)V
    .registers 4
    .param p1, "state"    # I

    .line 1048
    const/4 v0, 0x1

    if-ne p1, v0, :cond_12

    .line 1049
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mForegroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sendRttSrvccOrCsfbEvent(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V

    .line 1050
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sendRttSrvccOrCsfbEvent(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V

    .line 1051
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sendRttSrvccOrCsfbEvent(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V

    .line 1053
    :cond_12
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->notifySrvccState(I)V

    .line 1055
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->COMPLETED:Lcom/android/internal/telephony/Call$SrvccState;

    if-ne v0, v1, :cond_2a

    .line 1056
    sget-object v0, Lcom/android/internal/telephony/Call$SrvccState;->NONE:Lcom/android/internal/telephony/Call$SrvccState;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    .line 1060
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mHoldSwitchingState:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;

    sget-object v1, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;->INACTIVE:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;

    if-eq v0, v1, :cond_34

    .line 1061
    sget-object v0, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;->INACTIVE:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mHoldSwitchingState:Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker$HoldSwapState;

    goto :goto_34

    .line 1063
    :cond_2a
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->FAILED:Lcom/android/internal/telephony/Call$SrvccState;

    if-ne v0, v1, :cond_34

    .line 1064
    sget-object v0, Lcom/android/internal/telephony/Call$SrvccState;->NONE:Lcom/android/internal/telephony/Call$SrvccState;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    .line 1066
    :cond_34
    :goto_34
    return-void
.end method

.method protected blacklist onDataEnabledChanged(ZI)V
    .registers 3
    .param p1, "enabled"    # Z
    .param p2, "reason"    # I

    .line 1819
    iput p2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mLastDataEnabledReason:I

    .line 1820
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->onDataEnabledChanged(ZI)V

    .line 1821
    return-void
.end method

.method protected blacklist onDataRoamingOff()V
    .registers 2

    .line 1719
    const-string v0, "onDataRoamingOff"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1721
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    if-nez v0, :cond_f

    .line 1722
    const-string v0, "onDataRoamingOff: device already not roaming. ignored the update."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1723
    return-void

    .line 1726
    :cond_f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    .line 1728
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    if-nez v0, :cond_27

    .line 1729
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->onDataRoamingEnabledChanged(Z)V

    .line 1731
    :cond_27
    return-void
.end method

.method protected blacklist onDataRoamingOn()V
    .registers 2

    .line 1698
    const-string v0, "onDataRoamingOn"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1700
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    if-eqz v0, :cond_f

    .line 1701
    const-string v0, "onDataRoamingOn: device already in roaming. ignored the update."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1702
    return-void

    .line 1705
    :cond_f
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    .line 1707
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    if-eqz v0, :cond_2d

    .line 1708
    const-string v0, "onDataRoamingOn: setup data on roaming"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1709
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->onDataRoamingEnabledChanged(Z)V

    goto :goto_36

    .line 1712
    :cond_2d
    const-string v0, "onDataRoamingOn: Tear down data connection on roaming."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1713
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->onDataRoamingEnabledChanged(Z)V

    .line 1715
    :goto_36
    return-void
.end method

.method protected blacklist onRoamingSettingsChanged()V
    .registers 4

    .line 1735
    const-string v0, "onRoamingSettingsChanged"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1737
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getDataRoamingEnabled()Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    .line 1738
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 1739
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getPhoneId()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ims/internal/MtkImsManager;

    .line 1740
    .local v0, "imsMgr":Lcom/mediatek/ims/internal/MtkImsManager;
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    invoke-virtual {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->setDataRoamingSettingsEnabled(Z)V

    .line 1742
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onRoamingSettingsChanged: mIsDataRoaming = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mIsDataRoamingSettingEnabled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1746
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoaming:Z

    if-nez v1, :cond_56

    .line 1747
    const-string v1, "onRoamingSettingsChanged: device is not roaming. ignored the request."

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1748
    return-void

    .line 1751
    :cond_56
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataRoamingSettingEnabled:Z

    if-eqz v1, :cond_64

    .line 1752
    const-string v1, "onRoamingSettingsChanged: setup data on roaming"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1753
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->onDataRoamingEnabledChanged(Z)V

    goto :goto_6d

    .line 1756
    :cond_64
    const-string v1, "onRoamingSettingsChanged: Tear down data connection on roaming."

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1757
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->onDataRoamingEnabledChanged(Z)V

    .line 1759
    :goto_6d
    return-void
.end method

.method protected blacklist processCallStateChange(Lcom/android/ims/ImsCall;Lcom/android/internal/telephony/Call$State;IZ)V
    .registers 8
    .param p1, "imsCall"    # Lcom/android/ims/ImsCall;
    .param p2, "state"    # Lcom/android/internal/telephony/Call$State;
    .param p3, "cause"    # I
    .param p4, "ignoreState"    # Z

    .line 594
    invoke-super {p0, p1, p2, p3, p4}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->processCallStateChange(Lcom/android/ims/ImsCall;Lcom/android/internal/telephony/Call$State;IZ)V

    .line 596
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->findConnection(Lcom/android/ims/ImsCall;)Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    .line 597
    .local v0, "conn":Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;
    const-string v1, "CC"

    const-string v2, ""

    invoke-virtual {p0, v1, v0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->logDebugMessagesWithDumpFormat(Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Ljava/lang/String;)V

    .line 600
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsDataEnabled:Z

    if-nez v1, :cond_20

    sget-object v1, Lcom/android/internal/telephony/Call$State;->ACTIVE:Lcom/android/internal/telephony/Call$State;

    if-ne p2, v1, :cond_20

    .line 602
    const-string v1, "ImsCall updated to video call but data off, retry onDataEnabledChanged"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 604
    const/16 v1, 0x69

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sendEmptyMessage(I)Z

    .line 606
    :cond_20
    return-void
.end method

.method public blacklist registerForCallsDisconnectedDuringSrvcc(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 6
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 1641
    new-instance v0, Lcom/android/internal/telephony/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/telephony/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1642
    .local v0, "r":Lcom/android/internal/telephony/Registrant;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mCallsDisconnectedDuringSrvccRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/RegistrantList;->add(Lcom/android/internal/telephony/Registrant;)V

    .line 1643
    return-void
.end method

.method public blacklist registerSettingsObserver()V
    .registers 5

    .line 1652
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

    invoke-virtual {v0}, Lcom/android/internal/telephony/SettingsObserver;->unobserve()V

    .line 1653
    const-string v0, ""

    .line 1654
    .local v0, "simSuffix":Ljava/lang/String;
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSimCount()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_20

    .line 1655
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    .line 1658
    :cond_20
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "data_roaming"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1659
    invoke-static {v2}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    .line 1658
    const/16 v3, 0x67

    invoke-virtual {v1, v2, v3}, Lcom/android/internal/telephony/SettingsObserver;->observe(Landroid/net/Uri;I)V

    .line 1661
    return-void
.end method

.method public blacklist rejectCall()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/internal/telephony/CallStateException;
        }
    .end annotation

    .line 525
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mRingingCall:Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->getFirstConnection()Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    move-result-object v0

    const-string v1, ""

    const-string v2, "CC"

    const-string v3, "Reject"

    invoke-virtual {p0, v2, v3, v0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->logDebugMessagesWithOpFormat(Ljava/lang/String;Ljava/lang/String;Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;Ljava/lang/String;)V

    .line 526
    invoke-super {p0}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->rejectCall()V

    .line 527
    return-void
.end method

.method protected blacklist releasePendingMOIfRequired()V
    .registers 4

    .line 1070
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPendingMO:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    if-nez v0, :cond_5

    .line 1071
    return-void

    .line 1073
    :cond_5
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPendingMO:Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    const/16 v1, 0x24

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->setDisconnectCause(I)V

    .line 1074
    const/16 v0, 0x12

    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->sendEmptyMessageDelayed(IJ)Z

    .line 1075
    return-void
.end method

.method protected blacklist removeAllConnectionsByCall(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V
    .registers 6
    .param p1, "call"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 2045
    iget-object v0, p1, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/Connection;

    .line 2046
    .local v1, "conn":Lcom/android/internal/telephony/Connection;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "removeAllConnectionsByCall ="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 2047
    move-object v2, v1

    check-cast v2, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->removeConnection(Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;)V

    .line 2048
    .end local v1    # "conn":Lcom/android/internal/telephony/Connection;
    goto :goto_6

    .line 2050
    :cond_2f
    return-void
.end method

.method protected blacklist resetHoldToneWhenHandover(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V
    .registers 6
    .param p1, "call"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 2078
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "resetHoldToneWhenHandover mSrvccState:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 2079
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mSrvccState:Lcom/android/internal/telephony/Call$SrvccState;

    sget-object v1, Lcom/android/internal/telephony/Call$SrvccState;->COMPLETED:Lcom/android/internal/telephony/Call$SrvccState;

    if-ne v0, v1, :cond_53

    .line 2080
    iget-object v0, p1, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->mConnections:Ljava/util/ArrayList;

    if-eqz v0, :cond_53

    .line 2081
    iget-object v0, p1, Lcom/android/internal/telephony/imsphone/ImsPhoneCall;->mConnections:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_28
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/telephony/Connection;

    .line 2082
    .local v1, "conn":Lcom/android/internal/telephony/Connection;
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mOnHoldToneStarted:Z

    if-eqz v2, :cond_52

    if-eqz v1, :cond_52

    iget v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mOnHoldToneId:I

    .line 2083
    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v3

    if-ne v2, v3, :cond_52

    .line 2084
    const-string v2, "transferHandoverConnections reset the hold tone."

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 2085
    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->stopOnHoldTone(Lcom/android/internal/telephony/Connection;)V

    .line 2086
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mOnHoldToneStarted:Z

    .line 2087
    const/4 v2, -0x1

    iput v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mOnHoldToneId:I

    .line 2089
    .end local v1    # "conn":Lcom/android/internal/telephony/Connection;
    :cond_52
    goto :goto_28

    .line 2092
    :cond_53
    return-void
.end method

.method protected blacklist resetRingBackTone(Lcom/android/internal/telephony/imsphone/ImsPhoneCall;)V
    .registers 3
    .param p1, "call"    # Lcom/android/internal/telephony/imsphone/ImsPhoneCall;

    .line 1534
    instance-of v0, p1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;

    if-eqz v0, :cond_a

    .line 1535
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;->resetRingbackTone()V

    .line 1538
    :cond_a
    return-void
.end method

.method protected blacklist setMultiPartyState(Lcom/android/internal/telephony/Connection;)V
    .registers 4
    .param p1, "c"    # Lcom/android/internal/telephony/Connection;

    .line 1520
    instance-of v0, p1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    if-eqz v0, :cond_46

    .line 1521
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->isMultiparty()Z

    move-result v1

    iput-boolean v1, v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasMultiparty:Z

    .line 1522
    move-object v0, p1

    check-cast v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    invoke-virtual {p1}, Lcom/android/internal/telephony/Connection;->isConferenceHost()Z

    move-result v1

    iput-boolean v1, v0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasPreMultipartyHost:Z

    .line 1523
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SRVCC: Connection isMultiparty is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    iget-boolean v1, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasMultiparty:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "and isConfHost is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object v1, p1

    check-cast v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;

    iget-boolean v1, v1, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneConnection;->mWasPreMultipartyHost:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " before handover"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1527
    :cond_46
    return-void
.end method

.method protected blacklist setRedialAsEcc(I)V
    .registers 3
    .param p1, "cause"    # I

    .line 1502
    const/16 v0, 0x17c

    if-ne p1, v0, :cond_7

    .line 1503
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mDialAsECC:Z

    .line 1505
    :cond_7
    return-void
.end method

.method protected blacklist shouldRedialAsECCCall(I)I
    .registers 3
    .param p1, "serviceType"    # I

    .line 2028
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mDialAsECC:Z

    if-eqz v0, :cond_d

    .line 2029
    const/4 p1, 0x2

    .line 2030
    const-string v0, "Dial as ECC"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 2031
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mDialAsECC:Z

    .line 2033
    :cond_d
    return p1
.end method

.method public blacklist startListeningForCalls(I)V
    .registers 5
    .param p1, "subId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1549
    invoke-super {p0, p1}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->startListeningForCalls(I)V

    .line 1552
    :try_start_3
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    .line 1553
    invoke-virtual {v0}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mPhone:Lcom/android/internal/telephony/imsphone/ImsPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/imsphone/ImsPhone;->getPhoneId()I

    move-result v1

    .line 1552
    invoke-static {v0, v1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v0

    check-cast v0, Lcom/mediatek/ims/internal/MtkImsManager;

    .line 1554
    .local v0, "imsMgr":Lcom/mediatek/ims/internal/MtkImsManager;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsStateListener:Lcom/mediatek/ims/MtkImsConnectionStateListener;

    invoke-virtual {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->removeImsConnectionStateListener(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V

    .line 1555
    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsStateListener:Lcom/mediatek/ims/MtkImsConnectionStateListener;

    invoke-virtual {v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->addImsConnectionStateListener(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V

    .line 1556
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "startListeningForCalls() : register ims succeed, "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsStateListener:Lcom/mediatek/ims/MtkImsConnectionStateListener;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V
    :try_end_37
    .catch Lcom/android/ims/ImsException; {:try_start_3 .. :try_end_37} :catch_38

    .line 1560
    .end local v0    # "imsMgr":Lcom/mediatek/ims/internal/MtkImsManager;
    goto :goto_3e

    .line 1557
    :catch_38
    move-exception v0

    .line 1559
    .local v0, "e":Lcom/android/ims/ImsException;
    const-string v1, "startListeningForCalls() : register ims fail!"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1561
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_3e
    return-void
.end method

.method protected blacklist switchWfcModeIfRequired(Lcom/android/ims/ImsManager;ZZ)V
    .registers 6
    .param p1, "imsManager"    # Lcom/android/ims/ImsManager;
    .param p2, "isWfcEnabled"    # Z
    .param p3, "isEmergencyNumber"    # Z

    .line 1581
    if-eqz p1, :cond_16

    if-eqz p2, :cond_16

    if-eqz p3, :cond_16

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mCarrierSwitchWfcModeRequired:Z

    if-nez v0, :cond_b

    goto :goto_16

    .line 1589
    :cond_b
    invoke-virtual {p1}, Lcom/android/ims/ImsManager;->getWfcMode()I

    move-result v0

    if-nez v0, :cond_15

    .line 1590
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/android/ims/ImsManager;->setWfcMode(I)V

    .line 1592
    :cond_15
    return-void

    .line 1583
    :cond_16
    :goto_16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Do not switch WFC mode, isWfcEnabled:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", isEmergencyNumber:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mCarrierSwitchWfcModeRequired:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mCarrierSwitchWfcModeRequired:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1586
    return-void
.end method

.method protected blacklist takeCall(Lcom/android/ims/internal/IImsCallSession;Landroid/os/Bundle;)Lcom/android/ims/ImsCall;
    .registers 5
    .param p1, "c"    # Lcom/android/ims/internal/IImsCallSession;
    .param p2, "extras"    # Landroid/os/Bundle;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1460
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mImsManager:Lcom/android/ims/ImsManager;

    check-cast v0, Lcom/mediatek/ims/internal/MtkImsManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mMtkImsCallListener:Lcom/android/ims/ImsCall$Listener;

    invoke-virtual {v0, p1, p2, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->takeCall(Lcom/android/ims/internal/IImsCallSession;Landroid/os/Bundle;Lcom/android/ims/ImsCall$Listener;)Lcom/android/ims/ImsCall;

    move-result-object v0

    return-object v0
.end method

.method public blacklist unregisterForCallsDisconnectedDuringSrvcc(Landroid/os/Handler;)V
    .registers 3
    .param p1, "h"    # Landroid/os/Handler;

    .line 1646
    iget-object v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mCallsDisconnectedDuringSrvccRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 1647
    return-void
.end method

.method protected blacklist updateCarrierConfiguration(ILandroid/os/PersistableBundle;)V
    .registers 5
    .param p1, "subId"    # I
    .param p2, "carrierConfig"    # Landroid/os/PersistableBundle;

    .line 1825
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneCallTracker;->updateCarrierConfiguration(ILandroid/os/PersistableBundle;)V

    .line 1827
    if-nez p2, :cond_b

    .line 1828
    const-string v0, "updateCarrierConfiguration: Empty carrier config."

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->loge(Ljava/lang/String;)V

    .line 1829
    return-void

    .line 1832
    :cond_b
    const-string v0, "mtk_ignore_data_roaming_for_video_calls"

    invoke-virtual {p2, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIgnoreDataRoaming:Z

    .line 1835
    const-string v0, "mtk_carrier_switch_wfc_mode_required_bool"

    invoke-virtual {p2, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mCarrierSwitchWfcModeRequired:Z

    .line 1838
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->isTestSim()Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 1839
    nop

    .line 1840
    const-string v0, "persist.vendor.operator.optr"

    const-string v1, "OM"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->isVTDataMeteredByOpid(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsViLteDataMetered:Z

    .line 1841
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsViLteDataMetered:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIgnoreDataRoaming:Z

    .line 1842
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "updateCarrierConfiguration: For test sim, mIsViLteDataMetered = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIsViLteDataMetered:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->log(Ljava/lang/String;)V

    .line 1846
    :cond_4e
    const-string v0, "mtk_ignore_clir_when_ecc"

    invoke-virtual {p2, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCallTracker;->mIgnoreClirWhenEcc:Z

    .line 1848
    return-void
.end method

.method protected blacklist updateDisconnectCause(ILcom/android/internal/telephony/imsphone/ImsPhoneConnection;)I
    .registers 4
    .param p1, "cause"    # I
    .param p2, "conn"    # Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;

    .line 1509
    const/16 v0, 0x24

    if-ne p1, v0, :cond_13

    if-eqz p2, :cond_13

    .line 1510
    invoke-virtual {p2}, Lcom/android/internal/telephony/imsphone/ImsPhoneConnection;->getImsCall()Lcom/android/ims/ImsCall;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/ims/ImsCall;->isMerged()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 1512
    const/16 v0, 0x2d

    return v0

    .line 1514
    :cond_13
    return p1
.end method
