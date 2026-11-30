.class public Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;
.super Lcom/android/internal/telephony/data/DataProfileManager;
.source "MtkDataProfileManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;,
        Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$WorkerHandler;
    }
.end annotation


# static fields
.field private static final blacklist BASE:I = 0x64

.field private static final blacklist DBG:Z = true

.field private static final blacklist EVENT_CHECK_FDN_LIST:I = 0x69

.field private static final blacklist EVENT_FDN_CHANGED:I = 0x67

.field private static final blacklist EVENT_FDN_ENABLE_CHANGED:I = 0x6a

.field private static final blacklist EVENT_ICC_CHANGED:I = 0x65

.field private static final blacklist EVENT_PLMN_DATA:I = 0x66

.field private static final blacklist EVENT_RADIO_NOT_AVAILABLE:I = 0x6b

.field private static final blacklist EVENT_RECORDS_OVERRIDE:I = 0x68

.field private static final blacklist FDN_CONTENT_URI:Ljava/lang/String; = "content://icc/fdn"

.field private static final blacklist FDN_CONTENT_URI_WITH_SUB_ID:Ljava/lang/String; = "content://icc/fdn/subId/"

.field private static final blacklist FDN_FOR_ALLOW_DATA:Ljava/lang/String; = "*99#"

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MtkDPM"

.field private static final blacklist MAX_COUNT_DATA_PROFILE:I = 0x10

.field private static final blacklist VDBG:Z

.field private static final blacklist mLimitDataProfilesCapability:Z


# instance fields
.field private blacklist mCurrentOperatorNumeric:Ljava/lang/String;

.field private blacklist mFdnConstraint:Z

.field private blacklist mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

.field private final blacklist mIntentReceiverEx:Landroid/content/BroadcastReceiver;

.field private blacklist mIsFdnChecked:Z

.field private blacklist mIsFdnEnableStateChangedRegistered:Z

.field private blacklist mIsMatchFdnForAllowData:Z

.field private blacklist mIsPhbStateChangedIntentRegistered:Z

.field private blacklist mIsRecordsOverride:Z

.field private blacklist mMtuFromResource:I

.field private final blacklist mOnSubscriptionsChangedListener:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;

.field private blacklist mPhbStateChangedIntentReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mPhoneType:I

.field private blacklist mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

.field private final blacklist mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

.field private blacklist mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private blacklist mWorkerHandler:Landroid/os/Handler;


# direct methods
.method public static synthetic blacklist $r8$lambda$ku3VteusQvod_gkP9D-X2TkQ0_8(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->lambda$sortAndLimitDataProfiles$2(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmCurrentOperatorNumeric(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mCurrentOperatorNumeric:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmWorkerHandler(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Landroid/os/Handler;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mWorkerHandler:Landroid/os/Handler;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcleanOrSetupDataConnByCheckFdn(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Z)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->cleanOrSetupDataConnByCheckFdn(Z)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mmtkGetOperatorNumeric(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Ljava/lang/String;
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mtkGetOperatorNumeric()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$monFdnChanged(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->onFdnChanged()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monSubIdReady(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->onSubIdReady()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mregisterFdnContentObserver(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->registerFdnContentObserver()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mregisterForFdnEnableChanged(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->registerForFdnEnableChanged()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$munregisterForFdnEnableChanged(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->unregisterForFdnEnableChanged()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 107
    sget-boolean v0, Landroid/os/Build;->IS_ENG:Z

    sput-boolean v0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->VDBG:Z

    .line 121
    invoke-static {}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->hasLimitDataProfilesCapability()Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mLimitDataProfilesCapability:Z

    .line 120
    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V
    .registers 15
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;
    .param p2, "dataNetworkController"    # Lcom/android/internal/telephony/data/DataNetworkController;
    .param p3, "dataServiceManager"    # Lcom/android/internal/telephony/data/DataServiceManager;
    .param p4, "looper"    # Landroid/os/Looper;
    .param p5, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;
    .param p6, "callback"    # Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;

    .line 220
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/telephony/data/DataProfileManager;-><init>(Lcom/android/internal/telephony/Phone;Lcom/android/internal/telephony/data/DataNetworkController;Lcom/android/internal/telephony/data/DataServiceManager;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/data/DataProfileManager$DataProfileManagerCallback;)V

    .line 124
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    .line 125
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    .line 126
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsRecordsOverride:Z

    .line 127
    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mCurrentOperatorNumeric:Ljava/lang/String;

    .line 128
    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    .line 129
    iput v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mMtuFromResource:I

    .line 135
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mFdnConstraint:Z

    .line 139
    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;

    invoke-direct {v2, p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener-IA;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mOnSubscriptionsChangedListener:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;

    .line 160
    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;

    invoke-direct {v2, p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$1;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIntentReceiverEx:Landroid/content/BroadcastReceiver;

    .line 815
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsFdnChecked:Z

    .line 816
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsMatchFdnForAllowData:Z

    .line 817
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsPhbStateChangedIntentRegistered:Z

    .line 818
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsFdnEnableStateChangedRegistered:Z

    .line 820
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$2;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$2;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhbStateChangedIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 222
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 223
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.RADIO_TECHNOLOGY"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 225
    const-string v2, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 226
    const-string v2, "android.telephony.action.CARRIER_CONFIG_CHANGED"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 228
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIntentReceiverEx:Landroid/content/BroadcastReceiver;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v7, 0x2

    const/4 v5, 0x0

    move-object v4, v0

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;I)Landroid/content/Intent;

    .line 232
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 233
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mOnSubscriptionsChangedListener:Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$DpmOnSubscriptionsChangedListener;

    invoke-virtual {v2, v3}, Landroid/telephony/SubscriptionManager;->addOnSubscriptionsChangedListener(Landroid/telephony/SubscriptionManager$OnSubscriptionsChangedListener;)V

    .line 234
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v2

    const/16 v3, 0x65

    invoke-virtual {v2, p0, v3, v1}, Lcom/android/internal/telephony/uicc/UiccController;->registerForIccChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 238
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->createWorkerHandler()V

    .line 242
    new-instance v1, Lcom/android/internal/telephony/SettingsObserver;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p0}, Lcom/android/internal/telephony/SettingsObserver;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

    .line 244
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Lcom/android/internal/telephony/Phone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    .line 104
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object v0
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Lcom/android/internal/telephony/Phone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    .line 104
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object v0
.end method

.method static synthetic blacklist access$200(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)Lcom/android/internal/telephony/Phone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;

    .line 104
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    return-object v0
.end method

.method private blacklist checkFdnState()V
    .registers 8

    .line 885
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getDataFdnSupported()Z

    move-result v0

    if-nez v0, :cond_b

    .line 886
    return-void

    .line 889
    :cond_b
    nop

    .line 890
    const-string v0, "phoneEx"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 889
    invoke-static {v0}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/IMtkTelephonyEx;

    move-result-object v0

    .line 891
    .local v0, "telephonyEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    if-nez v0, :cond_1e

    .line 892
    const-string v1, "checkFdnState(), get telephonyEx failed!!"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->loge(Ljava/lang/String;)V

    .line 893
    return-void

    .line 896
    :cond_1e
    const/4 v1, 0x0

    .line 898
    .local v1, "bFdnEnabled":Z
    :try_start_1f
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx;->isFdnEnabled(I)Z

    move-result v2

    move v1, v2

    .line 899
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkFdnState(), bFdnEnabled = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 900
    if-eqz v1, :cond_af

    .line 901
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsFdnChecked:Z

    if-eqz v2, :cond_5f

    .line 902
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "checkFdnState(), match FDN for allow data = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsMatchFdnForAllowData:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    goto :goto_c1

    .line 905
    :cond_5f
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-interface {v0, v2}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx;->isPhbReady(I)Z

    move-result v2

    .line 906
    .local v2, "bPhbReady":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "checkFdnState(), bPhbReady = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 907
    if-eqz v2, :cond_91

    .line 908
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mWorkerHandler:Landroid/os/Handler;

    .line 909
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    .line 908
    const/16 v5, 0x69

    invoke-virtual {p0, v5, v4}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_ae

    .line 910
    :cond_91
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsPhbStateChangedIntentRegistered:Z

    if-nez v3, :cond_ae

    .line 911
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 912
    .local v3, "filter":Landroid/content/IntentFilter;
    const-string v4, "mediatek.intent.action.PHB_STATE_CHANGED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 913
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhbStateChangedIntentReceiver:Landroid/content/BroadcastReceiver;

    const/4 v6, 0x2

    invoke-virtual {v4, v5, v3, v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 915
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsPhbStateChangedIntentRegistered:Z

    .line 917
    .end local v2    # "bPhbReady":Z
    .end local v3    # "filter":Landroid/content/IntentFilter;
    :cond_ae
    :goto_ae
    goto :goto_c1

    .line 918
    :cond_af
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsPhbStateChangedIntentRegistered:Z

    if-eqz v2, :cond_c1

    .line 919
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsPhbStateChangedIntentRegistered:Z

    .line 920
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhbStateChangedIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_c1
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_c1} :catch_c2

    .line 924
    :cond_c1
    :goto_c1
    goto :goto_c6

    .line 922
    :catch_c2
    move-exception v2

    .line 923
    .local v2, "ex":Landroid/os/RemoteException;
    invoke-virtual {v2}, Landroid/os/RemoteException;->printStackTrace()V

    .line 925
    .end local v2    # "ex":Landroid/os/RemoteException;
    :goto_c6
    return-void
.end method

.method private blacklist cleanOrSetupDataConnByCheckFdn(Z)V
    .registers 12
    .param p1, "bFdnEnabled"    # Z

    .line 964
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "cleanOrSetupDataConnByCheckFdn(), bFdnEnabled:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 966
    const/4 v0, 0x0

    if-eqz p1, :cond_ae

    .line 968
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v1

    if-eqz v1, :cond_43

    .line 969
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "content://icc/fdn/subId/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .local v1, "uriFdn":Landroid/net/Uri;
    goto :goto_49

    .line 971
    .end local v1    # "uriFdn":Landroid/net/Uri;
    :cond_43
    const-string v1, "content://icc/fdn"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 973
    .restart local v1    # "uriFdn":Landroid/net/Uri;
    :goto_49
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    .line 974
    .local v8, "cr":Landroid/content/ContentResolver;
    const-string v9, "number"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v5, 0x0

    move-object v2, v8

    move-object v3, v1

    invoke-virtual/range {v2 .. v7}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 976
    .local v2, "cursor":Landroid/database/Cursor;
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsMatchFdnForAllowData:Z

    .line 977
    const/4 v0, 0x1

    if-eqz v2, :cond_a8

    .line 978
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsFdnChecked:Z

    .line 979
    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v3

    if-lez v3, :cond_a5

    .line 980
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_a5

    .line 982
    :cond_75
    nop

    .line 983
    invoke-interface {v2, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v3

    .line 982
    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 984
    .local v3, "strFdnNumber":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "strFdnNumber = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 985
    const-string v4, "*99#"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9f

    .line 986
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsMatchFdnForAllowData:Z

    .line 987
    goto :goto_a5

    .line 989
    .end local v3    # "strFdnNumber":Ljava/lang/String;
    :cond_9f
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-nez v3, :cond_75

    .line 992
    :cond_a5
    :goto_a5
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 994
    :cond_a8
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsMatchFdnForAllowData:Z

    xor-int/2addr v0, v3

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mFdnConstraint:Z

    .line 995
    .end local v1    # "uriFdn":Landroid/net/Uri;
    .end local v2    # "cursor":Landroid/database/Cursor;
    .end local v8    # "cr":Landroid/content/ContentResolver;
    goto :goto_b0

    .line 996
    :cond_ae
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mFdnConstraint:Z

    .line 999
    :goto_b0
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mDataNetworkController:Lcom/android/internal/telephony/data/DataNetworkController;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->fdnStateChanged()V

    .line 1000
    return-void
.end method

.method private blacklist createWorkerHandler()V
    .registers 2

    .line 1050
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mWorkerHandler:Landroid/os/Handler;

    if-nez v0, :cond_c

    .line 1051
    new-instance v0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$3;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$3;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    .line 1059
    .local v0, "thread":Ljava/lang/Thread;
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1061
    .end local v0    # "thread":Ljava/lang/Thread;
    :cond_c
    return-void
.end method

.method private blacklist getMtuFromResource()V
    .registers 9

    .line 675
    const/4 v0, 0x0

    .line 676
    .local v0, "resource":Landroid/content/res/Resources;
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mtkGetOperatorNumeric()Ljava/lang/String;

    move-result-object v1

    .line 677
    .local v1, "operator":Ljava/lang/String;
    const/4 v2, 0x0

    .line 678
    .local v2, "mcc":I
    const/4 v3, 0x0

    .line 680
    .local v3, "mnc":I
    if-eqz v1, :cond_31

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    const/4 v5, 0x3

    if-le v4, v5, :cond_31

    .line 682
    const/4 v4, 0x0

    :try_start_11
    invoke-virtual {v1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    move v2, v4

    .line 683
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v1, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_26
    .catch Ljava/lang/NumberFormatException; {:try_start_11 .. :try_end_26} :catch_28

    move v3, v4

    .line 687
    goto :goto_31

    .line 684
    :catch_28
    move-exception v4

    .line 685
    .local v4, "e":Ljava/lang/NumberFormatException;
    invoke-virtual {v4}, Ljava/lang/NumberFormatException;->printStackTrace()V

    .line 686
    const-string v5, "operator numeric is invalid"

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->loge(Ljava/lang/String;)V

    .line 690
    .end local v4    # "e":Ljava/lang/NumberFormatException;
    :cond_31
    :goto_31
    new-instance v4, Landroid/content/res/Configuration;

    invoke-direct {v4}, Landroid/content/res/Configuration;-><init>()V

    .line 691
    .local v4, "configuration":Landroid/content/res/Configuration;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    .line 692
    iput v2, v4, Landroid/content/res/Configuration;->mcc:I

    .line 695
    if-nez v3, :cond_4c

    const v5, 0xffff

    goto :goto_4d

    :cond_4c
    move v5, v3

    :goto_4d
    iput v5, v4, Landroid/content/res/Configuration;->mnc:I

    .line 696
    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object v5

    .line 697
    .local v5, "resc":Landroid/content/Context;
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 699
    if-eqz v0, :cond_94

    .line 700
    const v6, 0x10e00c9

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v6

    iput v6, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mMtuFromResource:I

    .line 702
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getMtuFromResource: mcc = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", mnc = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", mtu = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mMtuFromResource:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 705
    :cond_94
    return-void
.end method

.method private blacklist isFrameworkApnQueryable()Z
    .registers 2

    .line 1091
    invoke-super {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->isApnQueryable()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->isMccMncLoaded()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private blacklist isMccMncLoaded()Z
    .registers 5

    .line 1079
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 1080
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 1081
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 1082
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;

    move-result-object v1

    .line 1083
    .local v1, "mccmnc":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isMccMncLoaded: getSimOperator="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 1084
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    return v2
.end method

.method private blacklist isMvnoMatches(ILjava/lang/String;)Z
    .registers 11
    .param p1, "mvnoType"    # I
    .param p2, "mvnoMatchData"    # Ljava/lang/String;

    .line 567
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mvnoMatchData="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 568
    const/4 v0, 0x2

    const/4 v1, 0x0

    const-string v2, ""

    const/4 v3, 0x1

    if-nez p1, :cond_168

    .line 569
    const/4 v4, 0x0

    .line 570
    .local v4, "strHexSpn":Ljava/lang/String;
    iget v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    if-ne v5, v3, :cond_2d

    .line 571
    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-eqz v5, :cond_2c

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmSpn()Ljava/lang/String;

    move-result-object v2

    .end local v4    # "strHexSpn":Ljava/lang/String;
    .local v2, "strHexSpn":Ljava/lang/String;
    :cond_2c
    goto :goto_37

    .line 573
    .end local v2    # "strHexSpn":Ljava/lang/String;
    .restart local v4    # "strHexSpn":Ljava/lang/String;
    :cond_2d
    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-eqz v5, :cond_37

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaSpn()Ljava/lang/String;

    move-result-object v2

    .line 576
    .end local v4    # "strHexSpn":Ljava/lang/String;
    .restart local v2    # "strHexSpn":Ljava/lang/String;
    :cond_37
    :goto_37
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "strHexSpn="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 577
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mtkGetOperatorNumeric()Ljava/lang/String;

    move-result-object v4

    .line 578
    .local v4, "operator":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    const-string v6, "Vodafone"

    if-nez v5, :cond_7b

    const-string v5, "23415"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7b

    .line 579
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7b

    .line 580
    invoke-virtual {p2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_75

    const-string v5, "vodafone UK"

    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7b

    .line 581
    :cond_75
    const-string v0, "adjust the spn for VDF UK"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 582
    return v3

    .line 585
    :cond_7b
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_82

    .line 586
    return v1

    .line 588
    :cond_82
    const/4 v5, 0x0

    .line 589
    .local v5, "strSpn":Ljava/lang/String;
    iget v7, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    if-ne v7, v3, :cond_91

    .line 590
    nop

    .line 591
    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v0

    .line 590
    invoke-static {v3, v0}, Lcom/mediatek/internal/telephony/uicc/MtkIccUtilsEx;->parseSpnToString(I[B)Ljava/lang/String;

    move-result-object v0

    .end local v5    # "strSpn":Ljava/lang/String;
    .local v0, "strSpn":Ljava/lang/String;
    goto :goto_9a

    .line 593
    .end local v0    # "strSpn":Ljava/lang/String;
    .restart local v5    # "strSpn":Ljava/lang/String;
    :cond_91
    nop

    .line 594
    invoke-static {v2}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v7

    .line 593
    invoke-static {v0, v7}, Lcom/mediatek/internal/telephony/uicc/MtkIccUtilsEx;->parseSpnToString(I[B)Ljava/lang/String;

    move-result-object v0

    .line 596
    .end local v5    # "strSpn":Ljava/lang/String;
    .restart local v0    # "strSpn":Ljava/lang/String;
    :goto_9a
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "strSpn="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 598
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_e2

    .line 599
    const-string v5, "26801"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e2

    .line 600
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_e2

    .line 601
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_e2

    .line 603
    invoke-virtual {p2, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d3

    .line 604
    const-string v0, "Vodafone"

    goto :goto_dd

    .line 605
    :cond_d3
    const-string v5, "vodafone P"

    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_dd

    .line 606
    const-string v0, "vodafone P"

    .line 608
    :cond_dd
    :goto_dd
    const-string v5, "adjust the spn for VDF PT"

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 613
    :cond_e2
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_10b

    .line 614
    const-string v5, "22601"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10b

    .line 615
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_10b

    .line 616
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_10b

    .line 617
    const-string v5, "Vodafone RO"

    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_10b

    .line 618
    const-string v0, "Vodafone RO"

    .line 619
    const-string v5, "adjust the spn for VDF RO"

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 624
    :cond_10b
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_134

    .line 625
    const-string v5, "20205"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_134

    .line 626
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_134

    .line 627
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_134

    .line 628
    const-string v5, "vodafone GR"

    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_134

    .line 629
    const-string v0, "vodafone GR"

    .line 630
    const-string v5, "adjust the spn for VDF GR"

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 635
    :cond_134
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_15d

    .line 636
    const-string v5, "21670"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15d

    .line 637
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_15d

    .line 638
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_15d

    .line 639
    const-string v5, "vodafone HU"

    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_15d

    .line 640
    const-string v0, "vodafone HU"

    .line 641
    const-string v5, "adjust the spn for VDF HU"

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 645
    :cond_15d
    if-eqz v0, :cond_166

    invoke-virtual {v0, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_166

    .line 646
    return v3

    .line 648
    .end local v0    # "strSpn":Ljava/lang/String;
    .end local v2    # "strHexSpn":Ljava/lang/String;
    .end local v4    # "operator":Ljava/lang/String;
    :cond_166
    goto/16 :goto_1d9

    :cond_168
    if-ne p1, v3, :cond_190

    .line 649
    const/4 v0, 0x0

    .line 650
    .local v0, "strImsi":Ljava/lang/String;
    iget v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    if-ne v4, v3, :cond_17b

    .line 651
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-eqz v4, :cond_179

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmImsi()Ljava/lang/String;

    move-result-object v2

    :cond_179
    move-object v0, v2

    goto :goto_186

    .line 653
    :cond_17b
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-eqz v4, :cond_185

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaImsi()Ljava/lang/String;

    move-result-object v2

    :cond_185
    move-object v0, v2

    .line 655
    :goto_186
    if-eqz v0, :cond_18f

    invoke-static {p2, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->imsiMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_18f

    .line 656
    return v3

    .line 658
    .end local v0    # "strImsi":Ljava/lang/String;
    :cond_18f
    goto :goto_1d9

    :cond_190
    if-ne p1, v0, :cond_1ca

    .line 659
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-eqz v0, :cond_19c

    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGid1()Ljava/lang/String;

    move-result-object v2

    :cond_19c
    move-object v0, v2

    .line 660
    .local v0, "gid1":Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "gid1="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 661
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v2

    .line 662
    .local v2, "mvno_match_data_length":I
    if-eqz v0, :cond_1d8

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v2, :cond_1d8

    .line 663
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1d8

    .line 664
    return v3

    .line 666
    .end local v0    # "gid1":Ljava/lang/String;
    .end local v2    # "mvno_match_data_length":I
    :cond_1ca
    const/4 v0, 0x3

    if-ne p1, v0, :cond_1d8

    .line 667
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->getIccid()Ljava/lang/String;

    move-result-object v0

    invoke-static {p2, v0}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->iccidMatches(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d9

    .line 668
    return v3

    .line 666
    :cond_1d8
    nop

    .line 671
    :cond_1d9
    :goto_1d9
    return v1
.end method

.method private blacklist isPlmnMvnoChanged(Lcom/mediatek/internal/telephony/data/PlmnMvnoData;Lcom/mediatek/internal/telephony/data/PlmnMvnoData;)Z
    .registers 6
    .param p1, "oldValue"    # Lcom/mediatek/internal/telephony/data/PlmnMvnoData;
    .param p2, "newValue"    # Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    .line 489
    const/4 v0, 0x1

    if-eqz p1, :cond_7c

    if-nez p2, :cond_7

    goto/16 :goto_7c

    .line 493
    :cond_7
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmNumeric()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmNumeric()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 494
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaNumeric()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaNumeric()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 495
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmSpn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmSpn()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 496
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaSpn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaSpn()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 497
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmImsi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmImsi()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 498
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaImsi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaImsi()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 499
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGid1()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGid1()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 500
    invoke-virtual {p1}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getImpi()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getImpi()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_78

    goto :goto_7a

    :cond_78
    const/4 v0, 0x0

    goto :goto_7b

    :cond_7a
    :goto_7a
    nop

    .line 493
    :goto_7b
    return v0

    .line 490
    :cond_7c
    :goto_7c
    return v0
.end method

.method static synthetic blacklist lambda$appendExtraDataProfiles$0(Landroid/telephony/data/DataProfile;)Z
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 444
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$appendExtraDataProfiles$1(Landroid/telephony/data/DataProfile;)Z
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 459
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    return v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$10(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 3
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 795
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v1

    xor-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$11(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 797
    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$12(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 799
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$13(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 801
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$14(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 802
    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic blacklist lambda$sortAndLimitDataProfiles$2(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 3
    .param p1, "dp"    # Landroid/telephony/data/DataProfile;

    .line 779
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    invoke-virtual {p1, v0}, Landroid/telephony/data/DataProfile;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$3(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 781
    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$4(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 783
    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$5(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 785
    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$6(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 787
    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$7(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 789
    const/16 v0, 0x1f

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$8(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 791
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist lambda$sortAndLimitDataProfiles$9(Landroid/telephony/data/DataProfile;)Ljava/lang/Boolean;
    .registers 2
    .param p0, "dp"    # Landroid/telephony/data/DataProfile;

    .line 793
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/telephony/data/DataProfile;->canSatisfy(I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1095
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkDPM"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1096
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1099
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkDPM"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1100
    return-void
.end method

.method private blacklist logw(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mLogTag:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkDPM"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1104
    return-void
.end method

.method private blacklist mtkGetOperatorNumeric()Ljava/lang/String;
    .registers 7

    .line 519
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 520
    .local v0, "aospNumeric":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    invoke-virtual {v1}, Lcom/android/internal/telephony/data/DataConfigManager;->isConfigCarrierSpecific()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2b

    .line 521
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mtkGetOperatorNumeric: carrier config is ready return "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 522
    return-object v0

    .line 526
    :cond_2b
    const/4 v1, 0x0

    .line 527
    .local v1, "operatorNumeric":Ljava/lang/String;
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    const/4 v3, 0x2

    const-string v4, ""

    if-ne v2, v3, :cond_41

    .line 528
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-eqz v2, :cond_3e

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaNumeric()Ljava/lang/String;

    move-result-object v2

    goto :goto_3f

    :cond_3e
    move-object v2, v4

    :goto_3f
    move-object v1, v2

    goto :goto_4e

    .line 530
    :cond_41
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-eqz v2, :cond_4c

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmNumeric()Ljava/lang/String;

    move-result-object v2

    goto :goto_4d

    :cond_4c
    move-object v2, v4

    :goto_4d
    move-object v1, v2

    .line 532
    :goto_4e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "mtkGetOperatorNumeric: phone type = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " [1:GSM,2:CDMA], operator from phone = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, ", operator from RIL = "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 536
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_ac

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_ac

    .line 537
    const-string v2, "mtkGetOperatorNumeric: maybe wrong phone type, update it"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 538
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->updatePhoneType()Z

    move-result v2

    if-eqz v2, :cond_ac

    .line 539
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    if-ne v2, v3, :cond_a1

    .line 541
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-eqz v2, :cond_9f

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaNumeric()Ljava/lang/String;

    move-result-object v4

    :cond_9f
    move-object v1, v4

    goto :goto_ac

    .line 544
    :cond_a1
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-eqz v2, :cond_ab

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v2}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmNumeric()Ljava/lang/String;

    move-result-object v4

    :cond_ab
    move-object v1, v4

    .line 548
    :cond_ac
    :goto_ac
    return-object v1
.end method

.method private blacklist onFdnChanged()V
    .registers 8

    .line 928
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getDataFdnSupported()Z

    move-result v0

    if-nez v0, :cond_10

    .line 929
    const-string v0, "onFdnChanged(), fdn config disabled, skip onFdnChanged"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 930
    return-void

    .line 933
    :cond_10
    const-string v0, "onFdnChanged()"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 934
    const/4 v0, 0x0

    .line 935
    .local v0, "bFdnEnabled":Z
    const/4 v1, 0x0

    .line 937
    .local v1, "bPhbReady":Z
    nop

    .line 938
    const-string v2, "phoneEx"

    invoke-static {v2}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    .line 937
    invoke-static {v2}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/IMtkTelephonyEx;

    move-result-object v2

    .line 939
    .local v2, "telephonyEx":Lcom/mediatek/internal/telephony/IMtkTelephonyEx;
    if-eqz v2, :cond_60

    .line 941
    :try_start_24
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx;->isFdnEnabled(I)Z

    move-result v3

    move v0, v3

    .line 942
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    invoke-interface {v2, v3}, Lcom/mediatek/internal/telephony/IMtkTelephonyEx;->isPhbReady(I)Z

    move-result v3

    move v1, v3

    .line 943
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "onFdnChanged(), bFdnEnabled = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", bPhbReady = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V
    :try_end_5a
    .catch Landroid/os/RemoteException; {:try_start_24 .. :try_end_5a} :catch_5b

    goto :goto_5f

    .line 945
    :catch_5b
    move-exception v3

    .line 946
    .local v3, "ex":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->printStackTrace()V

    .line 947
    .end local v3    # "ex":Landroid/os/RemoteException;
    :goto_5f
    goto :goto_65

    .line 949
    :cond_60
    const-string v3, "onFdnChanged(), get telephonyEx failed!!"

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->loge(Ljava/lang/String;)V

    .line 952
    :goto_65
    if-eqz v1, :cond_77

    .line 953
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mWorkerHandler:Landroid/os/Handler;

    const/16 v4, 0x69

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {p0, v4, v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_94

    .line 954
    :cond_77
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsPhbStateChangedIntentRegistered:Z

    if-nez v3, :cond_94

    .line 955
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 956
    .local v3, "filter":Landroid/content/IntentFilter;
    const-string v4, "mediatek.intent.action.PHB_STATE_CHANGED"

    invoke-virtual {v3, v4}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 957
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhbStateChangedIntentReceiver:Landroid/content/BroadcastReceiver;

    const/4 v6, 0x2

    invoke-virtual {v4, v5, v3, v6}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 959
    const/4 v4, 0x1

    iput-boolean v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsPhbStateChangedIntentRegistered:Z

    .line 961
    .end local v3    # "filter":Landroid/content/IntentFilter;
    :cond_94
    :goto_94
    return-void
.end method

.method private blacklist onSubIdReady()V
    .registers 8

    .line 712
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->updatePhoneType()Z

    .line 713
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onSubIdReady mPhoneType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " [1:GSM,2:CDMA]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 716
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mtkGetOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 717
    .local v0, "operatorNumeric":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_31

    .line 718
    const-string v1, "onSubIdReady: empty operator numeric, return"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 719
    return-void

    .line 723
    :cond_31
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isCdma3GDualModeCard(I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_81

    .line 724
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 725
    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 726
    .local v1, "mtkDnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    if-nez v1, :cond_4e

    .line 727
    const-string v2, "onSubIdReady: MtkDataNetworkController is null, return"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->loge(Ljava/lang/String;)V

    .line 728
    return-void

    .line 731
    :cond_4e
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->isAnyDataNetworkConnected()Z

    move-result v3

    .line 732
    .local v3, "isAnyConnected":Z
    if-eqz v3, :cond_81

    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eqz v4, :cond_81

    .line 733
    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/data/DataProfile;

    .line 734
    .local v4, "df":Landroid/telephony/data/DataProfile;
    invoke-virtual {v4}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v5

    invoke-virtual {v5}, Landroid/telephony/data/ApnSetting;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v5

    .line 735
    .local v5, "numeric":Ljava/lang/String;
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_81

    invoke-virtual {v5, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_81

    .line 736
    const-string v6, "CDMA 3G dual mode card numeric change, clean up."

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 738
    const/4 v6, 0x2

    invoke-virtual {v1, v6}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->tearDownAllDataNetworks(I)V

    .line 744
    .end local v1    # "mtkDnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    .end local v3    # "isAnyConnected":Z
    .end local v4    # "df":Landroid/telephony/data/DataProfile;
    .end local v5    # "numeric":Ljava/lang/String;
    :cond_81
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mFdnConstraint:Z

    .line 745
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->checkFdnState()V

    .line 747
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->getMtuFromResource()V

    .line 749
    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->updateDataProfiles(Z)V

    .line 750
    return-void
.end method

.method private blacklist registerFdnContentObserver()V
    .registers 4

    .line 870
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getDataFdnSupported()Z

    move-result v0

    if-nez v0, :cond_10

    .line 871
    const-string v0, "registerFdnContentObserver(), fdn config disabled, skip register"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 872
    return-void

    .line 874
    :cond_10
    const-string v0, "registerFdnContentObserver(), register for FDN content observer"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 876
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_3f

    .line 877
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "content://icc/fdn/subId/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .local v0, "fdnContentUri":Landroid/net/Uri;
    goto :goto_45

    .line 879
    .end local v0    # "fdnContentUri":Landroid/net/Uri;
    :cond_3f
    const-string v0, "content://icc/fdn"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 881
    .restart local v0    # "fdnContentUri":Landroid/net/Uri;
    :goto_45
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mSettingsObserver:Lcom/android/internal/telephony/SettingsObserver;

    const/16 v2, 0x67

    invoke-virtual {v1, v0, v2}, Lcom/android/internal/telephony/SettingsObserver;->observe(Landroid/net/Uri;I)V

    .line 882
    return-void
.end method

.method private blacklist registerForFdnEnableChanged()V
    .registers 4

    .line 840
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mDataConfigManager:Lcom/android/internal/telephony/data/DataConfigManager;

    check-cast v0, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/MtkDataConfigManager;->getDataFdnSupported()Z

    move-result v0

    if-nez v0, :cond_10

    .line 841
    const-string v0, "registerForFdnEnableChanged(), fdn config disabled, skip register"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 842
    return-void

    .line 844
    :cond_10
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsFdnEnableStateChangedRegistered:Z

    if-eqz v0, :cond_1a

    .line 845
    const-string v0, "registerForFdnEnableChanged(), already registered, skip register"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 846
    return-void

    .line 848
    :cond_1a
    const-string v0, "registerForFdnEnableChanged(), register for FDN enable changed"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 849
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    const/16 v1, 0x6a

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/IccCard;->registerForFdnChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 850
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsFdnEnableStateChangedRegistered:Z

    .line 851
    return-void
.end method

.method private blacklist sortAndLimitDataProfiles()V
    .registers 4

    .line 760
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x10

    if-gt v0, v1, :cond_b

    .line 761
    return-void

    .line 764
    :cond_b
    sget-boolean v0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mLimitDataProfilesCapability:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/Phone;->getHalVersion(I)Lcom/android/internal/telephony/HalVersion;

    move-result-object v0

    sget-object v2, Lcom/android/internal/telephony/RIL;->RADIO_HAL_VERSION_2_1:Lcom/android/internal/telephony/HalVersion;

    .line 765
    invoke-virtual {v0, v2}, Lcom/android/internal/telephony/HalVersion;->greaterOrEqual(Lcom/android/internal/telephony/HalVersion;)Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 766
    return-void

    .line 769
    :cond_1f
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "sortAndLimitDataProfiles Too many APNs("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "), it is recommended to remove some to ensure the count does not exceed "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->logw(Ljava/lang/String;)V

    .line 778
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda2;-><init>(Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;)V

    .line 779
    invoke-static {v1}, Ljava/util/Comparator;->comparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda6;-><init>()V

    .line 780
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda7;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda7;-><init>()V

    .line 782
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda8;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda8;-><init>()V

    .line 784
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda9;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda9;-><init>()V

    .line 786
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda10;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda10;-><init>()V

    .line 788
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda11;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda11;-><init>()V

    .line 790
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda12;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda12;-><init>()V

    .line 792
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda13;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda13;-><init>()V

    .line 794
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda14;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda14;-><init>()V

    .line 796
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda3;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda3;-><init>()V

    .line 798
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda4;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda4;-><init>()V

    .line 800
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda5;-><init>()V

    .line 802
    invoke-interface {v1, v2}, Ljava/util/Comparator;->thenComparing(Ljava/util/function/Function;)Ljava/util/Comparator;

    move-result-object v1

    .line 779
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->sorted(Ljava/util/Comparator;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 804
    const-wide/16 v1, 0x10

    invoke-interface {v0, v1, v2}, Ljava/util/stream/Stream;->limit(J)Ljava/util/stream/Stream;

    move-result-object v0

    .line 805
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    .line 807
    .local v0, "dps":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/data/DataProfile;>;"
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 808
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 809
    return-void
.end method

.method private blacklist unregisterForFdnEnableChanged()V
    .registers 2

    .line 860
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsFdnEnableStateChangedRegistered:Z

    if-nez v0, :cond_a

    .line 861
    const-string v0, "unregisterForFdnEnableChanged(), already unregistered, skip unregister"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 862
    return-void

    .line 864
    :cond_a
    const-string v0, "unregisterForFdnEnableChanged(), unregister for FDN enable changed"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 865
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/android/internal/telephony/IccCard;->unregisterForFdnChanged(Landroid/os/Handler;)V

    .line 866
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsFdnEnableStateChangedRegistered:Z

    .line 867
    return-void
.end method

.method private blacklist updatePhoneType()Z
    .registers 4

    .line 504
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    .line 505
    .local v0, "tempPhoneType":I
    const/4 v1, 0x1

    iput v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    .line 506
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isCdma3GCard(I)Z

    move-result v2

    if-eqz v2, :cond_14

    .line 507
    const/4 v2, 0x2

    iput v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    .line 510
    :cond_14
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/data/MtkDataHelper;->isCdma3GDualModeCard(I)Z

    move-result v2

    if-eqz v2, :cond_28

    .line 511
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneType()I

    move-result v2

    iput v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    .line 514
    :cond_28
    iget v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    if-eq v0, v2, :cond_2d

    goto :goto_2e

    :cond_2d
    const/4 v1, 0x0

    :goto_2e
    return v1
.end method


# virtual methods
.method protected blacklist appendExtraDataProfiles(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/data/DataProfile;",
            ">;)V"
        }
    .end annotation

    .line 425
    .local p1, "profiles":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/data/DataProfile;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/data/DataProfile;

    .line 426
    .local v1, "dp":Landroid/telephony/data/DataProfile;
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile;->getApnSetting()Landroid/telephony/data/ApnSetting;

    move-result-object v2

    .line 427
    .local v2, "apn":Landroid/telephony/data/ApnSetting;
    if-eqz v2, :cond_31

    .line 428
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/telephony/data/ApnSetting;->setPersistent(Z)V

    .line 430
    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/telephony/data/ApnSetting;->canHandleType(I)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 431
    invoke-static {}, Lcom/mediatek/telephony/internal/telephony/vsim/ExternalSimManager;->isNonDsdaRemoteSimSupport()Z

    move-result v3

    if-eqz v3, :cond_31

    .line 432
    invoke-virtual {v2}, Landroid/telephony/data/ApnSetting;->getApnTypeBitmask()I

    move-result v3

    or-int/lit16 v3, v3, 0x1000

    invoke-virtual {v2, v3}, Landroid/telephony/data/ApnSetting;->setApnTypeBitmask(I)V

    .line 436
    .end local v1    # "dp":Landroid/telephony/data/DataProfile;
    .end local v2    # "apn":Landroid/telephony/data/ApnSetting;
    :cond_31
    goto :goto_4

    .line 443
    :cond_32
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda0;-><init>()V

    .line 444
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 445
    invoke-interface {v0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v0

    .line 446
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/data/DataProfile;

    .line 447
    .local v0, "dataProfile":Landroid/telephony/data/DataProfile;
    if-nez v0, :cond_74

    .line 448
    new-instance v2, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v2}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 449
    const-string v3, "DEFAULT EIMS"

    const-string v4, ""

    const/16 v5, 0x200

    invoke-virtual {p0, v3, v4, v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->buildDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v2

    new-instance v3, Landroid/telephony/data/TrafficDescriptor;

    invoke-direct {v3, v4, v1}, Landroid/telephony/data/TrafficDescriptor;-><init>(Ljava/lang/String;[B)V

    .line 451
    invoke-virtual {v2, v3}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v2

    .line 452
    invoke-virtual {v2}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object v2

    .line 448
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 453
    const-string v2, "Added default EIMS data profile."

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 458
    :cond_74
    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager$$ExternalSyntheticLambda1;-><init>()V

    .line 459
    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v2

    .line 460
    invoke-interface {v2}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object v2

    .line 461
    invoke-virtual {v2, v1}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Landroid/telephony/data/DataProfile;

    .line 462
    if-nez v0, :cond_b6

    .line 463
    new-instance v2, Landroid/telephony/data/DataProfile$Builder;

    invoke-direct {v2}, Landroid/telephony/data/DataProfile$Builder;-><init>()V

    .line 464
    const-string v3, "DEFAULT IMS"

    const-string v4, "ims"

    const/16 v5, 0x40

    invoke-virtual {p0, v3, v4, v5}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->buildDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/telephony/data/DataProfile$Builder;->setApnSetting(Landroid/telephony/data/ApnSetting;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v2

    new-instance v3, Landroid/telephony/data/TrafficDescriptor;

    invoke-direct {v3, v4, v1}, Landroid/telephony/data/TrafficDescriptor;-><init>(Ljava/lang/String;[B)V

    .line 466
    invoke-virtual {v2, v3}, Landroid/telephony/data/DataProfile$Builder;->setTrafficDescriptor(Landroid/telephony/data/TrafficDescriptor;)Landroid/telephony/data/DataProfile$Builder;

    move-result-object v1

    .line 467
    invoke-virtual {v1}, Landroid/telephony/data/DataProfile$Builder;->build()Landroid/telephony/data/DataProfile;

    move-result-object v1

    .line 463
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 468
    const-string v1, "Added default IMS data profile."

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 472
    :cond_b6
    return-void
.end method

.method protected blacklist buildDefaultApnSetting(Ljava/lang/String;Ljava/lang/String;I)Landroid/telephony/data/ApnSetting;
    .registers 6
    .param p1, "entry"    # Ljava/lang/String;
    .param p2, "apn"    # Ljava/lang/String;
    .param p3, "apnTypeBitmask"    # I

    .line 477
    new-instance v0, Landroid/telephony/data/ApnSetting$Builder;

    invoke-direct {v0}, Landroid/telephony/data/ApnSetting$Builder;-><init>()V

    .line 478
    invoke-virtual {v0, p1}, Landroid/telephony/data/ApnSetting$Builder;->setEntryName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    .line 479
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    .line 480
    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setRoamingProtocol(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    .line 481
    invoke-virtual {v0, p2}, Landroid/telephony/data/ApnSetting$Builder;->setApnName(Ljava/lang/String;)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    .line 482
    invoke-virtual {v0, p3}, Landroid/telephony/data/ApnSetting$Builder;->setApnTypeBitmask(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    .line 483
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setCarrierEnabled(Z)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    .line 484
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/telephony/data/ApnSetting$Builder;->setApnSetId(I)Landroid/telephony/data/ApnSetting$Builder;

    move-result-object v0

    .line 485
    invoke-virtual {v0}, Landroid/telephony/data/ApnSetting$Builder;->buildWithoutCheck()Landroid/telephony/data/ApnSetting;

    move-result-object v0

    .line 477
    return-object v0
.end method

.method protected blacklist finalizeDataProfiles()V
    .registers 2

    .line 418
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mtkGetOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mCurrentOperatorNumeric:Ljava/lang/String;

    .line 419
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->sortAndLimitDataProfiles()V

    .line 420
    return-void
.end method

.method protected blacklist getApnListCursor()Landroid/database/Cursor;
    .registers 16

    .line 338
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->isFrameworkApnQueryable()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 339
    const-string v0, "getApnListCursor, carrier ok use original flow."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 340
    invoke-super {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->getApnListCursor()Landroid/database/Cursor;

    move-result-object v0

    return-object v0

    .line 343
    :cond_10
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mtkGetOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 344
    .local v0, "mccmnc":Ljava/lang/String;
    const/4 v1, 0x0

    if-nez v0, :cond_1d

    .line 345
    const-string v2, "getApnListCursor, mccmnc is null!"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 346
    return-object v1

    .line 348
    :cond_1d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "numeric = \'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\'"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 349
    .local v2, "selection":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getApnListCursor: selection="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 352
    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Landroid/provider/Telephony$Carriers;->CONTENT_URI:Landroid/net/Uri;

    .line 353
    const-string v5, "filtered"

    invoke-static {v4, v5}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    .line 352
    const/4 v5, 0x0

    const/4 v7, 0x0

    const-string v8, "_id"

    move-object v6, v2

    invoke-virtual/range {v3 .. v8}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    .line 355
    .local v3, "ret":Landroid/database/Cursor;
    if-nez v3, :cond_6f

    .line 356
    const-string v4, "getApnListCursor: cursor is null!"

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->loge(Ljava/lang/String;)V

    .line 357
    return-object v1

    .line 360
    :cond_6f
    invoke-interface {v3}, Landroid/database/Cursor;->getColumnNames()[Ljava/lang/String;

    move-result-object v1

    .line 361
    .local v1, "columnNames":[Ljava/lang/String;
    new-instance v4, Landroid/database/MatrixCursor;

    invoke-direct {v4, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 362
    .local v4, "mvnoCursor":Landroid/database/MatrixCursor;
    new-instance v5, Landroid/database/MatrixCursor;

    invoke-direct {v5, v1}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    .line 364
    .local v5, "mnoCursor":Landroid/database/MatrixCursor;
    const-string v6, "numeric"

    invoke-interface {v3, v6}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v6

    .line 365
    .local v6, "numericIndex":I
    const-string v7, "mvno_type"

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v7

    .line 366
    .local v7, "mvnoIndex":I
    const-string v8, "mvno_match_data"

    invoke-interface {v3, v8}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 369
    .local v8, "mvnoDataIndex":I
    :goto_8f
    invoke-interface {v3}, Landroid/database/Cursor;->moveToNext()Z

    move-result v9

    if-eqz v9, :cond_11e

    .line 370
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 371
    .local v9, "data":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    array-length v10, v1

    const/4 v11, 0x0

    move v12, v11

    :goto_9d
    if-ge v12, v10, :cond_af

    aget-object v13, v1, v12

    .line 372
    .local v13, "column":Ljava/lang/String;
    invoke-interface {v3, v13}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    invoke-interface {v3, v14}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-interface {v9, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 371
    .end local v13    # "column":Ljava/lang/String;
    add-int/lit8 v12, v12, 0x1

    goto :goto_9d

    .line 375
    :cond_af
    const/4 v10, 0x0

    .line 377
    .local v10, "isCurrentSimOperator":Z
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    const/4 v13, 0x1

    if-nez v12, :cond_ef

    .line 378
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_ef

    .line 379
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v12

    if-nez v12, :cond_ef

    .line 380
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_ed

    .line 381
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Landroid/telephony/data/ApnSetting;->getMvnoTypeIntFromString(Ljava/lang/String;)I

    move-result v12

    .line 382
    invoke-interface {v3, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    .line 381
    invoke-direct {p0, v12, v14}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->isMvnoMatches(ILjava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_ed

    move v12, v13

    goto :goto_ee

    :cond_ed
    move v12, v11

    :goto_ee
    move v10, v12

    .line 385
    :cond_ef
    move v12, v10

    .line 386
    .local v12, "isMVNOAPN":Z
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_110

    .line 387
    invoke-interface {v3, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_110

    .line 388
    invoke-interface {v3, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_110

    move v11, v13

    goto :goto_111

    :cond_110
    nop

    .line 390
    .local v11, "isMNOAPN":Z
    :goto_111
    if-eqz v12, :cond_117

    .line 392
    invoke-virtual {v4, v9}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    goto :goto_11c

    .line 393
    :cond_117
    if-eqz v11, :cond_11c

    .line 395
    invoke-virtual {v5, v9}, Landroid/database/MatrixCursor;->addRow(Ljava/lang/Iterable;)V

    .line 397
    .end local v9    # "data":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    .end local v10    # "isCurrentSimOperator":Z
    .end local v11    # "isMNOAPN":Z
    .end local v12    # "isMVNOAPN":Z
    :cond_11c
    :goto_11c
    goto/16 :goto_8f

    .line 398
    :cond_11e
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    .line 400
    invoke-virtual {v4}, Landroid/database/MatrixCursor;->getCount()I

    move-result v9

    if-lez v9, :cond_145

    .line 401
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "match MVNO APN: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v4}, Landroid/database/MatrixCursor;->getCount()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 402
    invoke-virtual {v5}, Landroid/database/MatrixCursor;->close()V

    .line 403
    return-object v4

    .line 404
    :cond_145
    invoke-virtual {v5}, Landroid/database/MatrixCursor;->getCount()I

    move-result v9

    if-lez v9, :cond_169

    .line 405
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "match MNO APN: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v5}, Landroid/database/MatrixCursor;->getCount()I

    move-result v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 406
    invoke-virtual {v4}, Landroid/database/MatrixCursor;->close()V

    .line 407
    return-object v5

    .line 411
    :cond_169
    invoke-virtual {v4}, Landroid/database/MatrixCursor;->close()V

    .line 412
    const-string v9, "getApnListCursor: filtered cursor is empty."

    invoke-direct {p0, v9}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 413
    return-object v5
.end method

.method public blacklist getIccid()Ljava/lang/String;
    .registers 3

    .line 562
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 563
    .local v0, "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    if-eqz v0, :cond_13

    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getIccid(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_15

    :cond_13
    const-string v1, ""

    :goto_15
    return-object v1
.end method

.method public blacklist getImsi()Ljava/lang/String;
    .registers 3

    .line 552
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsRecordsOverride:Z

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    if-nez v0, :cond_9

    goto :goto_1c

    .line 555
    :cond_9
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    .line 556
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getGsmImsi()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 558
    :cond_15
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;->getCdmaImsi()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 553
    :cond_1c
    :goto_1c
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist getMtu()I
    .registers 2

    .line 708
    iget v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mMtuFromResource:I

    return v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 7
    .param p1, "msg"    # Landroid/os/Message;

    .line 260
    sget-boolean v0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->VDBG:Z

    if-eqz v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "handleMessage msg="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 262
    :cond_1a
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    packed-switch v0, :pswitch_data_c8

    .line 311
    :pswitch_20
    invoke-super {p0, p1}, Lcom/android/internal/telephony/data/DataProfileManager;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_c6

    .line 307
    :pswitch_25
    const-string v0, "EVENT_RADIO_NOT_AVAILABLE"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 308
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->reset()V

    .line 309
    goto/16 :goto_c6

    .line 278
    :pswitch_2f
    const-string v0, "EVENT_FDN_ENABLE_CHANGED"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    goto :goto_3e

    .line 303
    :pswitch_35
    const-string v0, "EVENT_RECORDS_OVERRIDE"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 304
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsRecordsOverride:Z

    .line 305
    goto/16 :goto_c6

    .line 281
    :goto_3e
    :pswitch_3e
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->onFdnChanged()V

    .line 282
    goto/16 :goto_c6

    .line 264
    :pswitch_43
    const-string v0, "EVENT_PLMN_DATA"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 265
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 266
    .local v0, "ar":Landroid/os/AsyncResult;
    if-eqz v0, :cond_c6

    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v1, :cond_c6

    .line 267
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    .line 268
    .local v1, "tempPlmnMvnoData":Lcom/mediatek/internal/telephony/data/PlmnMvnoData;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-direct {p0, v2, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->isPlmnMvnoChanged(Lcom/mediatek/internal/telephony/data/PlmnMvnoData;Lcom/mediatek/internal/telephony/data/PlmnMvnoData;)Z

    move-result v2

    .line 269
    .local v2, "changed":Z
    iput-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    .line 270
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "mPlmnMvnoData = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " changed = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 271
    if-eqz v2, :cond_91

    iget-object v3, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v3

    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v3

    if-eqz v3, :cond_91

    .line 272
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->onSubIdReady()V

    .line 274
    .end local v1    # "tempPlmnMvnoData":Lcom/mediatek/internal/telephony/data/PlmnMvnoData;
    .end local v2    # "changed":Z
    :cond_91
    goto :goto_c6

    .line 285
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :pswitch_92
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    .line 286
    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    .line 285
    invoke-virtual {v0, v2, v1}, Lcom/android/internal/telephony/uicc/UiccController;->getIccRecords(II)Lcom/android/internal/telephony/uicc/IccRecords;

    move-result-object v0

    .line 287
    .local v0, "newIccRecords":Lcom/android/internal/telephony/uicc/IccRecords;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    if-eq v1, v0, :cond_c6

    .line 288
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    const/4 v2, 0x0

    if-eqz v1, :cond_b5

    .line 289
    const-string v1, "Removing stale icc objects."

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 290
    iget-object v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/uicc/IccRecords;->unregisterForRecordsOverride(Landroid/os/Handler;)V

    .line 291
    iput-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    .line 293
    :cond_b5
    if-eqz v0, :cond_c6

    .line 294
    const-string v1, "new Icc object"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 295
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIsRecordsOverride:Z

    .line 296
    const/16 v1, 0x68

    invoke-virtual {v0, p0, v1, v2}, Lcom/android/internal/telephony/uicc/IccRecords;->registerForRecordsOverride(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 298
    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    .line 314
    .end local v0    # "newIccRecords":Lcom/android/internal/telephony/uicc/IccRecords;
    :cond_c6
    :goto_c6
    return-void

    nop

    :pswitch_data_c8
    .packed-switch 0x65
        :pswitch_92
        :pswitch_43
        :pswitch_3e
        :pswitch_35
        :pswitch_20
        :pswitch_2f
        :pswitch_25
    .end packed-switch
.end method

.method public blacklist isApnLoaded()Z
    .registers 2

    .line 1030
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mCurrentOperatorNumeric:Ljava/lang/String;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method protected blacklist isApnQueryable()Z
    .registers 4

    .line 318
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->isFrameworkApnQueryable()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    .line 321
    :cond_8
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mtkGetOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    .line 322
    .local v0, "operator":Ljava/lang/String;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v2

    invoke-static {v2}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 323
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1f

    goto :goto_20

    .line 327
    :cond_1f
    return v1

    .line 324
    :cond_20
    :goto_20
    const-string v1, "isApnQueryable: ignore sim not ready no operator numeric"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 325
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist isFdnConstraint()Z
    .registers 2

    .line 1034
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mFdnConstraint:Z

    return v0
.end method

.method protected blacklist isUseDataService()Z
    .registers 2

    .line 1015
    const/4 v0, 0x0

    return v0
.end method

.method protected blacklist mtkOnDataServiceBound(I)V
    .registers 4
    .param p1, "transport"    # I

    .line 1023
    const/4 v0, 0x1

    if-ne p1, v0, :cond_b

    .line 1024
    const-string v1, "mtkOnDataServiceBound(), update data profiles"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->log(Ljava/lang/String;)V

    .line 1025
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->updateDataProfiles(Z)V

    .line 1027
    :cond_b
    return-void
.end method

.method protected blacklist registerAllEvents()V
    .registers 4

    .line 248
    invoke-super {p0}, Lcom/android/internal/telephony/data/DataProfileManager;->registerAllEvents()V

    .line 249
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v1, 0x66

    const/4 v2, 0x0

    invoke-virtual {v0, p0, v1, v2}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForPlmnData(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 255
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhone:Lcom/android/internal/telephony/Phone;

    iget-object v0, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v1, 0x6b

    invoke-interface {v0, p0, v1, v2}, Lcom/android/internal/telephony/CommandsInterface;->registerForNotAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 256
    return-void
.end method

.method public blacklist reset()V
    .registers 3

    .line 1038
    iget-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mAllDataProfiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1039
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPreferredDataProfile:Landroid/telephony/data/DataProfile;

    .line 1040
    const/4 v1, 0x0

    iput v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPreferredDataProfileSetId:I

    .line 1041
    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPlmnMvnoData:Lcom/mediatek/internal/telephony/data/PlmnMvnoData;

    .line 1042
    iput v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mMtuFromResource:I

    .line 1043
    iput v1, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mPhoneType:I

    .line 1044
    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mCurrentOperatorNumeric:Ljava/lang/String;

    .line 1045
    iput-object v0, p0, Lcom/mediatek/internal/telephony/data/MtkDataProfileManager;->mInitialAttachDataProfile:Landroid/telephony/data/DataProfile;

    .line 1046
    return-void
.end method
