.class public Lcom/mediatek/internal/telephony/datasub/DataSubSelector;
.super Ljava/lang/Object;
.source "DataSubSelector.java"


# static fields
.field private static blacklist ACTION_BOOT_COMPLETE:Ljava/lang/String; = null

.field private static final blacklist DBG:Z = true

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "DSSelector"

.field private static final blacklist USER_BUILD:Z

.field private static blacklist mOperatorSpec:Ljava/lang/String;


# instance fields
.field private blacklist mAirplaneModeOn:Z

.field protected final blacklist mBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mCapabilitySwitch:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

.field private blacklist mIntent:Landroid/content/Intent;

.field private blacklist mIsInRoaming:Z

.field private blacklist mIsNeedPreCheck:Z

.field private blacklist mIsNeedWaitAirplaneModeOff:Z

.field private blacklist mIsNeedWaitAirplaneModeOffRoaming:Z

.field private blacklist mIsWaitIccid:Z

.field private blacklist mPrefNetworkModeObserver:Landroid/database/ContentObserver;

.field private blacklist mProtocolHandler:Landroid/os/Handler;

.field private blacklist mSimSwitchForDSSExt:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

.field private blacklist mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmAirplaneModeOn(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mAirplaneModeOn:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsNeedWaitAirplaneModeOff(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsNeedWaitAirplaneModeOff:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsNeedWaitAirplaneModeOffRoaming(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsNeedWaitAirplaneModeOffRoaming:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmAirplaneModeOn(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mAirplaneModeOn:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsNeedWaitAirplaneModeOff(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsNeedWaitAirplaneModeOff:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsNeedWaitAirplaneModeOffRoaming(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsNeedWaitAirplaneModeOffRoaming:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleAirPlaneModeOff(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->handleAirPlaneModeOff(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleBootCompleteAction(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->handleBootCompleteAction()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleConnectivityAction(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->handleConnectivityAction()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleDefaultDataChanged(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->handleDefaultDataChanged(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandlePrefNetworkModeChanged(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->handlePrefNetworkModeChanged()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleSimStateChanged(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->handleSimStateChanged(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mhandleSubinfoRecordUpdated(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->handleSubinfoRecordUpdated(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateNetworkModeUtil(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;II)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->updateNetworkModeUtil(II)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetACTION_BOOT_COMPLETE()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->ACTION_BOOT_COMPLETE:Ljava/lang/String;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 36
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v1, "user"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->USER_BUILD:Z

    .line 59
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    sput-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->ACTION_BOOT_COMPLETE:Ljava/lang/String;

    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 40
    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    .line 41
    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mSimSwitchForDSSExt:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    .line 43
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsWaitIccid:Z

    .line 44
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsNeedPreCheck:Z

    .line 45
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsNeedWaitAirplaneModeOff:Z

    .line 46
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsNeedWaitAirplaneModeOffRoaming:Z

    .line 48
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mAirplaneModeOn:Z

    .line 52
    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mContext:Landroid/content/Context;

    .line 53
    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIntent:Landroid/content/Intent;

    .line 54
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsInRoaming:Z

    .line 57
    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mCapabilitySwitch:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    .line 62
    new-instance v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$1;-><init>(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 184
    new-instance v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$2;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    invoke-direct {v0, p0, v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$2;-><init>(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mPrefNetworkModeObserver:Landroid/database/ContentObserver;

    .line 114
    const-string v0, "DataSubSelector is created"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 115
    const-string v0, "persist.vendor.operator.optr"

    const-string v1, "OM"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mOperatorSpec:Ljava/lang/String;

    .line 117
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 118
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "android.telephony.action.SIM_APPLICATION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 119
    const-string v1, "com.mediatek.intent.action.LOCATED_PLMN_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 120
    const-string v1, "android.intent.action.ACTION_DEFAULT_DATA_SUBSCRIPTION_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 122
    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 123
    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 124
    sget-object v1, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->ACTION_BOOT_COMPLETE:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 127
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mBroadcastReceiver:Landroid/content/BroadcastReceiver;

    const/4 v2, 0x2

    invoke-virtual {p1, v1, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 128
    iput-object p1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mContext:Landroid/content/Context;

    .line 130
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->initOpDataSubSelector(Landroid/content/Context;)V

    .line 131
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    if-nez v1, :cond_79

    .line 132
    new-instance v1, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;

    invoke-direct {v1, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelectorOpExt;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    .line 135
    :cond_79
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->initSimSwitchForDSS(Landroid/content/Context;)V

    .line 136
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mSimSwitchForDSSExt:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    if-nez v1, :cond_87

    .line 137
    new-instance v1, Lcom/mediatek/internal/telephony/datasub/SimSwitchForDSSExt;

    invoke-direct {v1, p1}, Lcom/mediatek/internal/telephony/datasub/SimSwitchForDSSExt;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mSimSwitchForDSSExt:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    .line 140
    :cond_87
    invoke-static {p1, p0}, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->getInstance(Landroid/content/Context;Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mCapabilitySwitch:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    .line 142
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mSimSwitchForDSSExt:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    invoke-interface {v1, p0}, Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;->init(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;)V

    .line 143
    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mSimSwitchForDSSExt:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    invoke-interface {v1, p0, v2}, Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;->init(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;)V

    .line 145
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->registerPrefNetworkModeObserver()V

    .line 146
    return-void
.end method

.method private blacklist handleAirPlaneModeOff(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 216
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    invoke-interface {v0, p1}, Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;->handleAirPlaneModeOff(Landroid/content/Intent;)V

    .line 217
    return-void
.end method

.method private blacklist handleBootCompleteAction()V
    .registers 2

    .line 224
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    invoke-interface {v0}, Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;->handleBootCompleteAction()V

    .line 225
    return-void
.end method

.method private blacklist handleConnectivityAction()V
    .registers 2

    .line 220
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    invoke-interface {v0}, Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;->handleConnectivityAction()V

    .line 221
    return-void
.end method

.method private blacklist handleDefaultDataChanged(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 204
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    invoke-interface {v0, p1}, Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;->handleDefaultDataChanged(Landroid/content/Intent;)V

    .line 205
    return-void
.end method

.method private blacklist handlePrefNetworkModeChanged()V
    .registers 4

    .line 193
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v0

    .line 195
    .local v0, "defDataSubId":I
    const/4 v1, -0x1

    if-eq v0, v1, :cond_16

    .line 196
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v1

    .line 197
    .local v1, "defDataPhoneId":I
    if-ltz v1, :cond_16

    .line 198
    iget-object v2, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mCapabilitySwitch:Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;

    invoke-virtual {v2, v1}, Lcom/mediatek/internal/telephony/datasub/CapabilitySwitch;->setCapability(I)Z

    .line 201
    .end local v1    # "defDataPhoneId":I
    :cond_16
    return-void
.end method

.method private blacklist handleSimStateChanged(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 212
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    invoke-interface {v0, p1}, Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;->handleSimStateChanged(Landroid/content/Intent;)V

    .line 213
    return-void
.end method

.method private blacklist handleSubinfoRecordUpdated(Landroid/content/Intent;)V
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 208
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    invoke-interface {v0, p1}, Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;->handleSubinfoRecordUpdated(Landroid/content/Intent;)V

    .line 209
    return-void
.end method

.method private blacklist initOpDataSubSelector(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 150
    nop

    .line 151
    :try_start_1
    invoke-static {p1}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->getOpFactory(Landroid/content/Context;)Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 152
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 153
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;->makeDataSubSelectorOPExt(Landroid/content/Context;)Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_f} :catch_10

    .line 157
    goto :goto_19

    .line 154
    :catch_10
    move-exception v0

    .line 155
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "mDataSubSelectorOPExt init fail"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 156
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 158
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_19
    return-void
.end method

.method private blacklist initSimSwitchForDSS(Landroid/content/Context;)V
    .registers 4
    .param p1, "context"    # Landroid/content/Context;

    .line 162
    nop

    .line 163
    :try_start_1
    invoke-static {p1}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->getOpFactory(Landroid/content/Context;)Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 164
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 165
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;->makeSimSwitchForDSSOPExt(Landroid/content/Context;)Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mSimSwitchForDSSExt:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_f} :catch_10

    .line 169
    goto :goto_19

    .line 166
    :catch_10
    move-exception v0

    .line 167
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "mSimSwitchForDSSExt init fail"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 168
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 170
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_19
    return-void
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "txt"    # Ljava/lang/String;

    .line 340
    const-string v0, "DSSelector"

    invoke-static {v0, p1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    return-void
.end method

.method private static blacklist loge(Ljava/lang/String;)V
    .registers 2
    .param p0, "txt"    # Ljava/lang/String;

    .line 346
    const-string v0, "DSSelector"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 348
    return-void
.end method

.method private blacklist registerPrefNetworkModeObserver()V
    .registers 7

    .line 173
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->getPhoneNum()I

    move-result v1

    if-ge v0, v1, :cond_3b

    .line 174
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v1

    .line 175
    .local v1, "subId":I
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 176
    iget-object v2, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "preferred_network_mode"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 177
    invoke-static {v3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mPrefNetworkModeObserver:Landroid/database/ContentObserver;

    .line 176
    const/4 v5, 0x1

    invoke-virtual {v2, v3, v5, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 173
    .end local v1    # "subId":I
    :cond_38
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 182
    .end local v0    # "i":I
    :cond_3b
    return-void
.end method

.method private blacklist updateNetworkModeUtil(II)V
    .registers 7
    .param p1, "subId"    # I
    .param p2, "mode"    # I

    .line 329
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Updating network mode for subId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "mode "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 330
    new-instance v0, Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Landroid/telephony/TelephonyManager;-><init>(Landroid/content/Context;I)V

    .line 331
    .local v0, "telephony":Landroid/telephony/TelephonyManager;
    nop

    .line 332
    nop

    .line 334
    invoke-static {p2}, Landroid/telephony/RadioAccessFamily;->getRafFromNetworkType(I)I

    move-result v1

    int-to-long v1, v1

    .line 332
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/telephony/TelephonyManager;->setAllowedNetworkTypesForReason(IJ)V

    .line 336
    return-void
.end method


# virtual methods
.method public blacklist getAirPlaneModeOn()Z
    .registers 2

    .line 228
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mAirplaneModeOn:Z

    return v0
.end method

.method public blacklist getDataSubSelectorOpExt()Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;
    .registers 2

    .line 106
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mDataSubSelectorOPExt:Lcom/mediatek/internal/telephony/datasub/IDataSubSelectorOPExt;

    return-object v0
.end method

.method public blacklist getIsNeedPreCheck()Z
    .registers 2

    .line 240
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsNeedPreCheck:Z

    return v0
.end method

.method public blacklist getIsWaitIccid()Z
    .registers 2

    .line 232
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsWaitIccid:Z

    return v0
.end method

.method public blacklist getPhoneNum()I
    .registers 3

    .line 289
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mContext:Landroid/content/Context;

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 290
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v0

    .line 289
    return v0
.end method

.method public blacklist getSimSwitchForDSSExt()Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;
    .registers 2

    .line 110
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mSimSwitchForDSSExt:Lcom/mediatek/internal/telephony/datasub/ISimSwitchForDSSExt;

    return-object v0
.end method

.method public blacklist setDataEnabled(IZ)V
    .registers 10
    .param p1, "phoneId"    # I
    .param p2, "enable"    # Z

    .line 248
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setDataEnabled: phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", enable="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 250
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 251
    .local v0, "telephony":Landroid/telephony/TelephonyManager;
    if-eqz v0, :cond_a8

    .line 252
    const/4 v1, -0x1

    if-ne p1, v1, :cond_2e

    .line 253
    invoke-virtual {v0, p2}, Landroid/telephony/TelephonyManager;->setDataEnabled(Z)V

    goto/16 :goto_a8

    .line 255
    :cond_2e
    const/4 v1, 0x0

    .line 256
    .local v1, "phoneSubId":I
    const-string v2, " to disable"

    const-string v3, "Set Sub"

    if-nez p2, :cond_59

    .line 257
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 258
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 259
    invoke-virtual {v0, v1, p2}, Landroid/telephony/TelephonyManager;->setDataEnabled(IZ)V

    goto :goto_a8

    .line 261
    :cond_59
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_5a
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->getPhoneNum()I

    move-result v5

    if-ge v4, v5, :cond_a8

    .line 262
    invoke-static {v4}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v1

    .line 263
    if-eq v4, p1, :cond_87

    .line 264
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 265
    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5}, Landroid/telephony/TelephonyManager;->setDataEnabled(IZ)V

    goto :goto_a5

    .line 267
    :cond_87
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " to enable"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 268
    const/4 v5, 0x1

    invoke-virtual {v0, v1, v5}, Landroid/telephony/TelephonyManager;->setDataEnabled(IZ)V

    .line 261
    :goto_a5
    add-int/lit8 v4, v4, 0x1

    goto :goto_5a

    .line 274
    .end local v1    # "phoneSubId":I
    .end local v4    # "i":I
    :cond_a8
    :goto_a8
    return-void
.end method

.method public blacklist setDefaultData(I)V
    .registers 6
    .param p1, "phoneId"    # I

    .line 277
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getSubId(I)I

    move-result v0

    .line 278
    .local v0, "sub":I
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getDefaultDataSubId()I

    move-result v1

    .line 280
    .local v1, "currSub":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setDefaultDataSubId: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", current default sub:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 281
    if-eq v0, v1, :cond_3d

    const/4 v2, -0x1

    if-lt v0, v2, :cond_3d

    .line 282
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setDefaultDataSubId(I)V

    goto :goto_42

    .line 284
    :cond_3d
    const-string v2, "setDefaultDataSubId: default data unchanged"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 286
    :goto_42
    return-void
.end method

.method public blacklist setIsNeedPreCheck(Z)V
    .registers 2
    .param p1, "isNeedPreCheck"    # Z

    .line 244
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsNeedPreCheck:Z

    .line 245
    return-void
.end method

.method public blacklist setIsWaitIccid(Z)V
    .registers 2
    .param p1, "isWaitIccid"    # Z

    .line 236
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mIsWaitIccid:Z

    .line 237
    return-void
.end method

.method public blacklist updateNetworkMode(Landroid/content/Context;I)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "subId"    # I

    .line 296
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mContext:Landroid/content/Context;

    .line 297
    iget-object v0, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    .line 298
    .local v0, "subscriptionManager":Landroid/telephony/SubscriptionManager;
    nop

    .line 299
    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v1

    .line 300
    .local v1, "subInfoList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    if-nez v1, :cond_19

    .line 301
    const-string v2, "subInfoList null"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->log(Ljava/lang/String;)V

    .line 302
    return-void

    .line 305
    :cond_19
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mProtocolHandler:Landroid/os/Handler;

    .line 306
    new-instance v2, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$3;

    invoke-direct {v2, p0, v1, p2}, Lcom/mediatek/internal/telephony/datasub/DataSubSelector$3;-><init>(Lcom/mediatek/internal/telephony/datasub/DataSubSelector;Ljava/util/List;I)V

    .line 325
    .local v2, "r":Ljava/lang/Runnable;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/datasub/DataSubSelector;->mProtocolHandler:Landroid/os/Handler;

    const-wide/16 v4, 0x1388

    invoke-virtual {v3, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 326
    return-void
.end method
