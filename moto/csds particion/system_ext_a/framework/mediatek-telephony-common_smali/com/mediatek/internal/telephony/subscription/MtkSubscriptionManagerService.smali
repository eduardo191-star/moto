.class public Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;
.super Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
.source "MtkSubscriptionManagerService.java"


# static fields
.field private static final blacklist BASEBAND_PROPERTY_KEY:Ljava/lang/String; = "gsm.version.baseband"

.field private static final blacklist BOOTLOADER_PROPERTY_KEY:Ljava/lang/String; = "ro.bootloader"

.field private static final blacklist DBG:Z = false

.field private static final blacklist DTMF_TONE_SET_FLAG:Ljava/lang/String; = "dtmf_tone_set_flag"

.field private static final blacklist EVENT_MULTI_SIM_CONFIG_CHANGED:I = 0x67

.field private static final blacklist EVENT_RADIO_AVAILABLE:I = 0x65

.field private static final blacklist EVENT_RADIO_UNAVAILABLE:I = 0x66

.field private static final blacklist EVENT_SIM_MOUNT_CHANGED:I = 0x6a

.field private static final blacklist FINGERPRINT_PROPERTY_KEY:Ljava/lang/String; = "ro.build.fingerprint"

.field private static final blacklist HARDWARE_PROPERTY_KEY:Ljava/lang/String; = "ro.hardware"

.field private static final blacklist ICCID_STRING_FOR_NO_SIM:Ljava/lang/String; = "N/A"

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MTK_SMSVC"

.field private static final blacklist MDEE_PATH:Ljava/lang/String; = "/sys/kernel/md/mdee"

.field private static final blacklist MOCK_MODEM_BASEBAND:Ljava/lang/String; = "mock-modem-service"

.field private static final blacklist MODEM_PANIC_TAG:Ljava/lang/String; = "MODEM_SILENT_PANIC"

.field private static final blacklist MTK_SIM_ON_OFF:Ljava/lang/String; = "2"

.field private static final blacklist PROPERTY_SIM_CARD_ON_OFF:Ljava/lang/String; = "ro.vendor.mtk_sim_card_onoff"

.field private static final blacklist PROPERTY_SML_MODE:Ljava/lang/String; = "ro.vendor.sim_me_lock_mode"

.field private static final blacklist SUPPORTED_MODEM_COUNT:I

.field private static final blacklist sReadIccIdRetryTime:I = 0x3e8

.field private static blacklist sStickyIntent:Landroid/content/Intent;


# instance fields
.field private final blacklist mAppOpsManager:Landroid/app/AppOpsManager;

.field private final blacklist mContext:Landroid/content/Context;

.field private blacklist mDropBox:Landroid/os/DropBoxManager;

.field private blacklist mIsShutDown:Z

.field private blacklist mIsSmlLockMode:Z

.field private blacklist mIsUpdateAvailable:[Z

.field private final blacklist mLockUpdate:Ljava/lang/Object;

.field private blacklist mMtkHandler:Landroid/os/Handler;

.field private blacklist mMtkReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mReadCurrentIccIdRunnable:Ljava/lang/Runnable;

.field private blacklist mReadIccIdCount:I

.field private blacklist mSimOnOffMode:Ljava/lang/String;

.field private blacklist mSubscriptionDatabaseManagerInitialized:Z

.field private final blacklist mSubscriptionManager:Landroid/telephony/SubscriptionManager;

.field private final blacklist mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final blacklist mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

.field private final blacklist mccmncListForDisableDtmfTone:[Ljava/lang/String;

.field private blacklist newSmlDt:[I

.field private blacklist newSmlInfo:[I

.field private blacklist oldSmlDt:[I

.field private blacklist oldSmlInfo:[I


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsUpdateAvailable(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)[Z
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsUpdateAvailable:[Z

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmLockUpdate(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Ljava/lang/Object;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mLockUpdate:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmMtkHandler(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmReadCurrentIccIdRunnable(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Ljava/lang/Runnable;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mReadCurrentIccIdRunnable:Ljava/lang/Runnable;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmReadIccIdCount(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)I
    .registers 1

    iget p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mReadIccIdCount:I

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmSubscriptionManager(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Landroid/telephony/SubscriptionManager;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetnewSmlDt(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)[I
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlDt:[I

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetnewSmlInfo(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)[I
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsShutDown(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsShutDown:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmReadIccIdCount(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;I)V
    .registers 2

    iput p1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mReadIccIdCount:I

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mcheckAllIccIdReady(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)Z
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->checkAllIccIdReady()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$mdropBoxModemPanic(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->dropBoxModemPanic()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mgetCiIndex(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;Landroid/os/Message;)Ljava/lang/Integer;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getCiIndex(Landroid/os/Message;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mresetSimMountChangeState(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->resetSimMountChangeState(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateNewSmlInfo(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;III)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->updateNewSmlInfo(III)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateSubNameFogo(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;I)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->updateSubNameFogo(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateSubscriptionForRadioAvailable(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->updateSubscriptionForRadioAvailable()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateSubscriptionInfoIfNeed(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->updateSubscriptionInfoIfNeed()V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 1

    .line 143
    const/4 v0, 0x0

    sput-object v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->sStickyIntent:Landroid/content/Intent;

    .line 151
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    .line 152
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getSupportedModemCount()I

    move-result v0

    sput v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->SUPPORTED_MODEM_COUNT:I

    .line 151
    return-void
.end method

.method public constructor blacklist <init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 23
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 246
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 127
    new-instance v2, Ljava/lang/Object;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mLockUpdate:Ljava/lang/Object;

    .line 129
    const/4 v2, 0x6

    new-array v3, v2, [I

    fill-array-data v3, :array_118

    iput-object v3, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    .line 130
    new-array v2, v2, [I

    fill-array-data v2, :array_128

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlInfo:[I

    .line 132
    const/4 v2, 0x4

    filled-new-array {v2, v2, v2, v2}, [I

    move-result-object v3

    iput-object v3, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlDt:[I

    .line 133
    filled-new-array {v2, v2, v2, v2}, [I

    move-result-object v2

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlDt:[I

    .line 136
    const-string v2, "ro.vendor.sim_me_lock_mode"

    const-string v3, ""

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "3"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsSmlLockMode:Z

    .line 140
    sget v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->SUPPORTED_MODEM_COUNT:I

    new-array v2, v2, [Z

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsUpdateAvailable:[Z

    .line 141
    const/4 v2, 0x0

    iput v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mReadIccIdCount:I

    .line 148
    const-string v3, "ro.vendor.mtk_sim_card_onoff"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSimOnOffMode:Ljava/lang/String;

    .line 149
    iput-boolean v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionDatabaseManagerInitialized:Z

    .line 158
    const-string v17, "20601"

    const-string v18, "20612"

    const-string v4, "21670"

    const-string v5, "20810"

    const-string v6, "20815"

    const-string v7, "20816"

    const-string v8, "64703"

    const-string v9, "64702"

    const-string v10, "20828"

    const-string v11, "20820"

    const-string v12, "20826"

    const-string v13, "20838"

    const-string v14, "20810"

    const-string v15, "20605"

    const-string v16, "20620"

    filled-new-array/range {v4 .. v18}, [Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mccmncListForDisableDtmfTone:[Ljava/lang/String;

    .line 167
    iput-boolean v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsShutDown:Z

    .line 178
    new-instance v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;

    invoke-direct {v2, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$1;-><init>(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkHandler:Landroid/os/Handler;

    .line 316
    new-instance v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;

    invoke-direct {v2, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$2;-><init>(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mReadCurrentIccIdRunnable:Ljava/lang/Runnable;

    .line 412
    new-instance v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;

    invoke-direct {v2, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$3;-><init>(Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;)V

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkReceiver:Landroid/content/BroadcastReceiver;

    .line 247
    const-string v2, "MtkSubscriptionManagerService"

    invoke-direct {v0, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 248
    iput-object v1, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 249
    const-class v2, Landroid/telephony/TelephonyManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 250
    const-class v2, Landroid/telephony/SubscriptionManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/SubscriptionManager;

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    .line 251
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v2

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    .line 252
    const-class v2, Landroid/app/AppOpsManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AppOpsManager;

    iput-object v2, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 255
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.CONFIGURATION_CHANGED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 260
    .local v2, "intentFilter":Landroid/content/IntentFilter;
    sget-boolean v3, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_COMMON:Z

    if-nez v3, :cond_cc

    .line 261
    const-string v3, "persist.vendor.operator.optr"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "OP09"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_d6

    .line 262
    :cond_cc
    const-string v3, "android.intent.action.LOCALE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 263
    const-string v3, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 268
    :cond_d6
    const-string v3, "android.intent.action.ACTION_SHUTDOWN"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 270
    iget-object v3, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    iget-object v4, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 273
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getCommandsInterfaces()[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v3

    .line 274
    .local v3, "ci":[Lcom/android/internal/telephony/CommandsInterface;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_e7
    array-length v5, v3

    if-ge v4, v5, :cond_104

    .line 275
    new-instance v5, Ljava/lang/Integer;

    invoke-direct {v5, v4}, Ljava/lang/Integer;-><init>(I)V

    .line 276
    .local v5, "index":Ljava/lang/Integer;
    aget-object v6, v3, v4

    iget-object v7, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkHandler:Landroid/os/Handler;

    const/16 v8, 0x66

    invoke-interface {v6, v7, v8, v5}, Lcom/android/internal/telephony/CommandsInterface;->registerForNotAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 277
    aget-object v6, v3, v4

    iget-object v7, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkHandler:Landroid/os/Handler;

    const/16 v8, 0x65

    invoke-interface {v6, v7, v8, v5}, Lcom/android/internal/telephony/CommandsInterface;->registerForAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 274
    .end local v5    # "index":Ljava/lang/Integer;
    add-int/lit8 v4, v4, 0x1

    goto :goto_e7

    .line 279
    .end local v4    # "i":I
    :cond_104
    iget-object v4, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkHandler:Landroid/os/Handler;

    const/16 v5, 0x67

    const/4 v6, 0x0

    invoke-static {v4, v5, v6}, Lcom/android/internal/telephony/PhoneConfigurationManager;->registerForMultiSimConfigChange(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 283
    const-string v4, "dropbox"

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/DropBoxManager;

    iput-object v4, v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mDropBox:Landroid/os/DropBoxManager;

    .line 285
    return-void

    nop

    :array_118
    .array-data 4
        0x4
        0x0
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_128
    .array-data 4
        0x4
        0x0
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data
.end method

.method private blacklist broadcastSimInfoContentChanged(Landroid/content/Intent;)V
    .registers 10
    .param p1, "intentExt"    # Landroid/content/Intent;

    .line 884
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_CONTENT_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 885
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 886
    new-instance v3, Landroid/content/Intent;

    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-direct {v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 889
    .end local v0    # "intent":Landroid/content/Intent;
    .local v3, "intent":Landroid/content/Intent;
    const/4 v0, 0x0

    if-nez p1, :cond_37

    .line 890
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 891
    invoke-virtual {v1}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v2

    .line 890
    const/4 v4, 0x1

    invoke-virtual {p0, v1, v2, v4}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getActiveSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v1

    .line 892
    .local v1, "subInfoList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    if-nez v1, :cond_2b

    move v6, v0

    goto :goto_30

    :cond_2b
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    move v6, v2

    .line 893
    .local v6, "subCount":I
    :goto_30
    const/4 v5, 0x4

    const/4 v7, 0x0

    const/4 v4, -0x1

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->putSubinfoRecordUpdatedExtra(Landroid/content/Intent;IIILjava/lang/String;)V

    .line 897
    .end local v1    # "subInfoList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    .end local v6    # "subCount":I
    :cond_37
    const-class v1, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    monitor-enter v1

    .line 898
    if-nez p1, :cond_3e

    move-object v2, v3

    goto :goto_3f

    :cond_3e
    move-object v2, p1

    :goto_3f
    :try_start_3f
    sput-object v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->sStickyIntent:Landroid/content/Intent;

    .line 899
    sget-object v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->sStickyIntent:Landroid/content/Intent;

    const-string v4, "simDetectStatus"

    invoke-virtual {v2, v4, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 901
    .local v0, "detectedType":I
    sget-object v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->sStickyIntent:Landroid/content/Intent;

    const-string v4, "phone"

    const/4 v5, -0x1

    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 906
    .local v2, "phoneId":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    sget-object v5, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->sStickyIntent:Landroid/content/Intent;

    invoke-virtual {v4, v5}, Landroid/content/Context;->sendStickyBroadcast(Landroid/content/Intent;)V

    .line 907
    .end local v0    # "detectedType":I
    .end local v2    # "phoneId":I
    monitor-exit v1

    .line 908
    return-void

    .line 907
    :catchall_5b
    move-exception v0

    monitor-exit v1
    :try_end_5d
    .catchall {:try_start_3f .. :try_end_5d} :catchall_5b

    throw v0
.end method

.method private blacklist checkAllIccIdReady()Z
    .registers 5

    .line 302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkAllIccIdReady +, retry_count = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mReadIccIdCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 303
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_19
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v1

    if-ge v0, v1, :cond_75

    .line 304
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getIccId(I)Ljava/lang/String;

    move-result-object v1

    .line 305
    .local v1, "iccId":Ljava/lang/String;
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x3

    if-ne v2, v3, :cond_44

    .line 306
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "No SIM insert :"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 308
    :cond_44
    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4e

    .line 309
    const/4 v2, 0x0

    return v2

    .line 311
    :cond_4e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "iccId["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v1}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 303
    .end local v1    # "iccId":Ljava/lang/String;
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    .line 313
    .end local v0    # "i":I
    :cond_75
    const/4 v0, 0x1

    return v0
.end method

.method private blacklist checkIsAvailable()Z
    .registers 5

    .line 361
    const/4 v0, 0x1

    .line 362
    .local v0, "result":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v2

    if-ge v1, v2, :cond_3b

    .line 363
    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsUpdateAvailable:[Z

    aget-boolean v2, v2, v1

    if-nez v2, :cond_38

    .line 364
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mIsUpdateAvailable["

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "] = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsUpdateAvailable:[Z

    aget-boolean v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 365
    const/4 v0, 0x0

    .line 366
    goto :goto_3b

    .line 362
    :cond_38
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 369
    .end local v1    # "i":I
    :cond_3b
    :goto_3b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "checkIsAvailable result = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 370
    return v0
.end method

.method private blacklist disableDtmfToneDefault(Ljava/lang/String;)V
    .registers 10
    .param p1, "operator"    # Ljava/lang/String;

    .line 1059
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    if-eqz v0, :cond_c5

    .line 1060
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[disableDtmfToneDefault] operator: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1061
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mccmncListForDisableDtmfTone:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "[disableDtmfToneDefault] flagHasSet: "

    const-string v2, "dtmf_tone"

    const/4 v3, 0x0

    const-string v4, "dtmf_tone_set_flag"

    const/4 v5, 0x1

    if-eqz v0, :cond_8e

    .line 1062
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 1063
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1062
    invoke-static {v0, v4, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 1064
    .local v0, "flagHasSet":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1066
    if-nez v0, :cond_88

    .line 1067
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 1068
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v2, v5}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 1070
    .local v1, "dtmfToneSwitchEnabled":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[disableDtmfToneDefault] dtmfToneSwitchEnabled : "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1072
    if-ne v1, v5, :cond_87

    .line 1073
    iget-object v6, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-static {v6, v2, v3}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1075
    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-static {v2, v4, v5}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1077
    const-string v2, "[disableDtmfToneDefault] disable DTMF tone for default"

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1079
    .end local v1    # "dtmfToneSwitchEnabled":I
    :cond_87
    goto :goto_8d

    .line 1080
    :cond_88
    const-string v1, "[disableDtmfToneDefault] no need anymore"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1082
    .end local v0    # "flagHasSet":I
    :goto_8d
    goto :goto_c5

    .line 1083
    :cond_8e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 1084
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 1083
    invoke-static {v0, v4, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    .line 1085
    .restart local v0    # "flagHasSet":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1086
    if-ne v0, v5, :cond_c5

    .line 1087
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v2, v5}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1089
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-static {v1, v4, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1091
    const-string v1, "[disableDtmfToneDefault] restore default DTMF tone for sim change"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1095
    .end local v0    # "flagHasSet":I
    :cond_c5
    :goto_c5
    return-void
.end method

.method private blacklist dropBoxModemPanic()V
    .registers 7

    .line 1100
    const-string v0, ""

    .line 1101
    .local v0, "panicInfo":Ljava/lang/String;
    const-string v1, ""

    .line 1104
    .local v1, "line":Ljava/lang/String;
    :try_start_4
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    const-string v4, "/sys/kernel/md/mdee"

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 1105
    .local v2, "reader":Ljava/io/BufferedReader;
    :goto_10
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    move-object v1, v3

    if-eqz v3, :cond_30

    .line 1106
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v0, v3

    goto :goto_10

    .line 1108
    :cond_30
    const-string v3, "MTK_SMSVC"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "dropBoxModemPanic panicInfo: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1109
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V

    .line 1111
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->writeToDropBox(Ljava/lang/String;)V
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4e} :catch_4f

    .line 1114
    .end local v2    # "reader":Ljava/io/BufferedReader;
    goto :goto_53

    .line 1112
    :catch_4f
    move-exception v2

    .line 1113
    .local v2, "e":Ljava/lang/Exception;
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 1115
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_53
    return-void
.end method

.method private blacklist getCiIndex(Landroid/os/Message;)Ljava/lang/Integer;
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 340
    new-instance v0, Ljava/lang/Integer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 347
    .local v0, "index":Ljava/lang/Integer;
    if-eqz p1, :cond_35

    .line 348
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_18

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v1, v1, Ljava/lang/Integer;

    if-eqz v1, :cond_18

    .line 349
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v0, v1

    check-cast v0, Ljava/lang/Integer;

    goto :goto_35

    .line 350
    :cond_18
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_35

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v1, v1, Landroid/os/AsyncResult;

    if-eqz v1, :cond_35

    .line 351
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 352
    .local v1, "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    if-eqz v2, :cond_35

    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    instance-of v2, v2, Ljava/lang/Integer;

    if-eqz v2, :cond_35

    .line 353
    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, Ljava/lang/Integer;

    .line 357
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :cond_35
    :goto_35
    return-object v0
.end method

.method public static blacklist getInstance()Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;
    .registers 1

    .line 289
    invoke-static {}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getInstance()Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;

    return-object v0
.end method

.method private blacklist getSpnByNumericFogo(Landroid/content/Context;Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;
    .registers 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "info"    # Landroid/telephony/SubscriptionInfo;

    .line 509
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo;->getMcc()I

    move-result v0

    .line 510
    .local v0, "subMcc":I
    invoke-virtual {p2}, Landroid/telephony/SubscriptionInfo;->getMnc()I

    move-result v1

    .line 511
    .local v1, "subMnc":I
    const-string v2, ""

    .line 512
    .local v2, "displayName":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "resetState() - subId =subMcc"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "subMnc"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 515
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 516
    .local v3, "mcc":Ljava/lang/String;
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    .line 517
    .local v4, "mnc":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "resetState() - subId =mcc"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "mnc"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 520
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 521
    .local v5, "numeric":Ljava/lang/String;
    const-string v6, "460"

    invoke-virtual {v3, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_106

    .line 523
    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fb

    .line 524
    const-string v6, "0"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fb

    .line 525
    const-string v6, "2"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fb

    .line 526
    const-string v6, "4"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fb

    .line 527
    const-string v6, "7"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fb

    .line 528
    const-string v6, "8"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_fb

    .line 529
    const-string v6, "13"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a2

    goto :goto_fb

    .line 532
    :cond_a2
    const-string v6, "1"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ef

    .line 533
    const-string v6, "6"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_ef

    .line 534
    const-string v6, "9"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_bb

    goto :goto_ef

    .line 537
    :cond_bb
    const-string v6, "3"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_e3

    .line 538
    const-string v6, "11"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_cc

    goto :goto_e3

    .line 542
    :cond_cc
    const-string v6, "15"

    invoke-virtual {v4, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_e0

    .line 544
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x805002b

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_106

    .line 548
    :cond_e0
    const-string v2, "CARD"

    goto :goto_106

    .line 539
    :cond_e3
    :goto_e3
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x8050063

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_106

    .line 535
    :cond_ef
    :goto_ef
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x805001e

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_106

    .line 530
    :cond_fb
    :goto_fb
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x805001d

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 551
    :cond_106
    :goto_106
    return-object v2
.end method

.method private blacklist isMockModemBinded()Z
    .registers 3

    .line 398
    invoke-static {}, Landroid/os/Build;->getRadioVersion()Ljava/lang/String;

    move-result-object v0

    .line 399
    .local v0, "modem":Ljava/lang/String;
    if-eqz v0, :cond_d

    const-string v1, "mock-modem-service"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    .line 400
    .local v1, "isMockModem":Z
    :goto_e
    return v1
.end method

.method private blacklist isNewSim(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 7
    .param p1, "iccId"    # Ljava/lang/String;
    .param p2, "decIccId"    # Ljava/lang/String;
    .param p3, "oldIccId"    # Ljava/lang/String;

    .line 912
    const/4 v0, 0x1

    .line 913
    .local v0, "newSim":Z
    if-eqz p1, :cond_17

    if-eqz p3, :cond_17

    invoke-virtual {p3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_15

    .line 914
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_17

    .line 916
    :cond_15
    const/4 v0, 0x0

    goto :goto_20

    .line 917
    :cond_17
    if-eqz p2, :cond_20

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20

    .line 918
    const/4 v0, 0x0

    .line 920
    :cond_20
    :goto_20
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isNewSim newSim = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 922
    return v0
.end method

.method static synthetic blacklist lambda$getSubInfoUsingSlotIndexPrivileged$0(ILcom/android/internal/telephony/subscription/SubscriptionInfoInternal;)Z
    .registers 3
    .param p0, "i"    # I
    .param p1, "subInfo"    # Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    .line 984
    invoke-virtual {p1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSimSlotIndex()I

    move-result v0

    if-ne v0, p0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 1160
    const-string v0, "MTK_SMSVC"

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1161
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 3
    .param p1, "s"    # Ljava/lang/String;

    .line 1169
    const-string v0, "MTK_SMSVC"

    invoke-static {v0, p1}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1170
    return-void
.end method

.method private blacklist resetSimMountChangeState(I)V
    .registers 20
    .param p1, "slotId"    # I

    .line 996
    move-object/from16 v8, p0

    move/from16 v9, p1

    const/4 v0, 0x0

    .line 997
    .local v0, "needReport":Z
    iget-object v1, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    iget-object v2, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlDt:[I

    aget v2, v2, v9

    const/4 v3, 0x0

    aput v2, v1, v3

    .line 998
    iget-object v1, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlInfo:[I

    iget-object v2, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlDt:[I

    aget v2, v2, v9

    aput v2, v1, v3

    .line 999
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_17
    const/4 v2, 0x6

    if-ge v1, v2, :cond_2a

    .line 1000
    iget-object v2, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    aget v2, v2, v1

    iget-object v4, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlInfo:[I

    aget v4, v4, v1

    if-eq v2, v4, :cond_27

    .line 1001
    const/4 v0, 0x1

    .line 1002
    move v10, v0

    goto :goto_2b

    .line 999
    :cond_27
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_2a
    move v10, v0

    .line 1005
    .end local v0    # "needReport":Z
    .end local v1    # "i":I
    .local v10, "needReport":Z
    :goto_2b
    if-eqz v10, :cond_ed

    .line 1006
    iget-object v0, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    aget v11, v0, v3

    .line 1007
    .local v11, "newDetectedType":I
    iget-object v0, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    const/4 v1, 0x1

    aget v12, v0, v1

    .line 1008
    .local v12, "newSimCount":I
    iget-object v0, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    const/4 v1, 0x2

    aget v13, v0, v1

    .line 1009
    .local v13, "newValid1":I
    iget-object v0, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    const/4 v1, 0x3

    aget v14, v0, v1

    .line 1010
    .local v14, "newValid2":I
    iget-object v0, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    const/4 v1, 0x4

    aget v15, v0, v1

    .line 1011
    .local v15, "newValid3":I
    iget-object v0, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    const/4 v1, 0x5

    aget v7, v0, v1

    .line 1012
    .local v7, "newValid4":I
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mediatek.phone.ACTION_SIM_SLOT_SIM_MOUNT_CHANGE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v6, v0

    .line 1013
    .local v6, "intent":Landroid/content/Intent;
    const-string v0, "DETECTED_TYPE"

    invoke-virtual {v6, v0, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1014
    const-string v0, "SML_SIM_COUNT"

    invoke-virtual {v6, v0, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1015
    const-string v0, "SML_SIM1_VALID"

    invoke-virtual {v6, v0, v13}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1016
    const-string v0, "SML_SIM2_VALID"

    invoke-virtual {v6, v0, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1017
    const-string v0, "SML_SIM3_VALID"

    invoke-virtual {v6, v0, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1018
    const-string v0, "SML_SIM4_VALID"

    invoke-virtual {v6, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1019
    const-string v0, "phone"

    invoke-virtual {v6, v0, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1020
    const-string v0, "slot"

    invoke-virtual {v6, v0, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1021
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Broadcasting ACTION_SIM_SLOT_SIM_MOUNT_CHANGE,  ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlDt:[I

    aget v2, v2, v9

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v8, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1024
    iget-object v0, v8, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v0, v6, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 1025
    move-object/from16 v0, p0

    move v1, v11

    move v2, v12

    move v3, v13

    move v4, v14

    move v5, v15

    move-object/from16 v16, v6

    .end local v6    # "intent":Landroid/content/Intent;
    .local v16, "intent":Landroid/content/Intent;
    move v6, v7

    move/from16 v17, v7

    .end local v7    # "newValid4":I
    .local v17, "newValid4":I
    move/from16 v7, p1

    invoke-direct/range {v0 .. v7}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->updateOldSmlInfo(IIIIIII)V

    .line 1027
    .end local v11    # "newDetectedType":I
    .end local v12    # "newSimCount":I
    .end local v13    # "newValid1":I
    .end local v14    # "newValid2":I
    .end local v15    # "newValid3":I
    .end local v16    # "intent":Landroid/content/Intent;
    .end local v17    # "newValid4":I
    goto :goto_f2

    .line 1028
    :cond_ed
    const-string v0, "resetSimMountChangeState no  need report "

    invoke-direct {v8, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1030
    :goto_f2
    return-void
.end method

.method private blacklist setDisplayName(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 10
    .param p1, "phoneId"    # I
    .param p2, "simMvnoName"    # Ljava/lang/String;
    .param p3, "simCarrierName"    # Ljava/lang/String;
    .param p4, "simNumeric"    # Ljava/lang/String;

    .line 580
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 581
    move-object v0, p2

    .local v0, "nameToSet":Ljava/lang/String;
    goto :goto_2e

    .line 582
    .end local v0    # "nameToSet":Ljava/lang/String;
    :cond_8
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    .line 583
    move-object v0, p3

    .restart local v0    # "nameToSet":Ljava/lang/String;
    goto :goto_2e

    .line 585
    .end local v0    # "nameToSet":Ljava/lang/String;
    :cond_10
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    .line 587
    .local v0, "r":Landroid/content/res/Resources;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CARD "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    add-int/lit8 v2, p1, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v0, v1

    .line 591
    .local v0, "nameToSet":Ljava/lang/String;
    :goto_2e
    invoke-static {}, Lcom/moto/feature/Carrier;->isLATAM()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3b

    .line 592
    move-object v0, p3

    .line 597
    :cond_3b
    const-string v1, "40107"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4b

    const-string v1, "40177"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    .line 598
    :cond_4b
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_52

    .line 599
    move-object v0, p3

    .line 601
    :cond_52
    const-string v1, "21404"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7f

    const-string v1, "YOIGO"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7f

    .line 602
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_69

    .line 603
    move-object v0, p3

    .line 605
    :cond_69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "21404 nameToSet:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 610
    :cond_7f
    const-string v1, "44010"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a4

    .line 611
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8e

    .line 612
    move-object v0, p3

    .line 614
    :cond_8e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "44010 nameToSet:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 617
    :cond_a4
    const-string v1, "44051"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c9

    .line 618
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b3

    .line 619
    move-object v0, p3

    .line 621
    :cond_b3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "44051 nameToSet:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 625
    :cond_c9
    const-string v1, "50501"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f3

    const-string v1, "BOOST"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f3

    .line 626
    const-string v0, "Boost"

    .line 627
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "For MVNO Boost,  the nameToSet is : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    goto/16 :goto_16d

    .line 628
    :cond_f3
    const-string v1, "50503"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11c

    const-string v1, "Lebara"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_11c

    .line 629
    const-string v0, "Lebara"

    .line 630
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "For MVNO Lebara,  the nameToSet is : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    goto :goto_16d

    .line 631
    :cond_11c
    const-string v1, "50519"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_145

    const-string v1, "Lycamobile"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_145

    .line 632
    const-string v0, "Lycamobile"

    .line 633
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "For MVNO Lycamobile,  the nameToSet is : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    goto :goto_16d

    .line 634
    :cond_145
    const-string v1, "50502"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16d

    const-string v1, "Amaysim"

    invoke-virtual {v1, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_16d

    .line 635
    const-string v0, "Amaysim"

    .line 636
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "For MVNO Amaysim,  the nameToSet is : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 640
    :cond_16d
    :goto_16d
    const-string v1, "20416"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_195

    const-string v1, "Simpel"

    invoke-virtual {v1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_195

    .line 641
    const-string v0, "Simpel"

    .line 642
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "For 20416  MVNO Simpel,  the nameToSet is : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 646
    :cond_195
    const-string v1, "26207"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1ba

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1ba

    .line 647
    move-object v0, p3

    .line 648
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "For 26207, the nameToSet is : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 653
    :cond_1ba
    sget-boolean v1, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_COMMON:Z

    if-eqz v1, :cond_1de

    .line 654
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubId(I)I

    move-result v1

    .line 655
    .local v1, "subId":I
    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v2, v1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v2

    .line 656
    .local v2, "subInfoFogo":Landroid/telephony/SubscriptionInfo;
    invoke-virtual {v2}, Landroid/telephony/SubscriptionInfo;->getMcc()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "460"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1de

    .line 657
    iget-object v3, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v3, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSpnByNumericFogo(Landroid/content/Context;Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;

    move-result-object v0

    .line 662
    .end local v1    # "subId":I
    .end local v2    # "subInfoFogo":Landroid/telephony/SubscriptionInfo;
    :cond_1de
    const-string v1, "53005"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20c

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_20c

    const-string v1, "Skinny"

    invoke-virtual {v1, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_20c

    .line 663
    const-string v0, "Skinny NZ"

    .line 664
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "For 53005, the nameToSet for Skinny is : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 668
    :cond_20c
    const-string v1, "20810"

    invoke-virtual {v1, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_231

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_231

    .line 669
    move-object v0, p3

    .line 670
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "For 20810, the nameToSet is : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 674
    :cond_231
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubId(I)I

    move-result v1

    .line 675
    .restart local v1    # "subId":I
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v2

    .line 676
    .local v2, "subInfo":Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    if-eqz v2, :cond_246

    .line 677
    invoke-virtual {v2}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getDisplayNameSource()I

    move-result v3

    .line 681
    .local v3, "source":I
    const/4 v4, -0x1

    if-ne v3, v4, :cond_243

    .line 682
    const/4 v3, 0x0

    .line 684
    :cond_243
    invoke-virtual {p0, v0, v1, v3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->setDisplayNameUsingSrc(Ljava/lang/String;II)I

    .line 687
    .end local v3    # "source":I
    :cond_246
    sget-boolean v3, Lcom/moto/feature/GeneralFeature;->MOTO_GENERAL_COMMON:Z

    if-eqz v3, :cond_253

    .line 688
    iget-object v3, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v3, v1}, Landroid/telephony/TelephonyManager;->getSimOperatorNumeric(I)Ljava/lang/String;

    move-result-object v3

    .line 689
    .local v3, "operator":Ljava/lang/String;
    invoke-direct {p0, v3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->disableDtmfToneDefault(Ljava/lang/String;)V

    .line 692
    .end local v3    # "operator":Ljava/lang/String;
    :cond_253
    return-void
.end method

.method private blacklist updateNewSmlInfo(III)V
    .registers 12
    .param p1, "detectedType"    # I
    .param p2, "simCount"    # I
    .param p3, "slotId"    # I

    .line 1033
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlDt:[I

    aput p1, v0, p3

    .line 1034
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 1035
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    const/4 v2, 0x1

    aput p2, v0, v2

    .line 1036
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->checkValidCard(I)I

    move-result v3

    const/4 v4, 0x2

    aput v3, v0, v4

    .line 1037
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->checkValidCard(I)I

    move-result v3

    const/4 v5, 0x3

    aput v3, v0, v5

    .line 1038
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v3

    invoke-virtual {v3, v4}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->checkValidCard(I)I

    move-result v3

    const/4 v6, 0x4

    aput v3, v0, v6

    .line 1039
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v3

    invoke-virtual {v3, v5}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->checkValidCard(I)I

    move-result v3

    const/4 v7, 0x5

    aput v3, v0, v7

    .line 1040
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[updateNewSmlInfo]- ["

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    aget v1, v3, v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    aget v2, v3, v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    aget v2, v2, v4

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    aget v2, v2, v5

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    aget v2, v2, v6

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlInfo:[I

    aget v2, v2, v7

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->newSmlDt:[I

    aget v2, v2, p3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 1043
    return-void
.end method

.method private blacklist updateOldSmlInfo(IIIIIII)V
    .registers 10
    .param p1, "detectedType"    # I
    .param p2, "simCount"    # I
    .param p3, "valid1"    # I
    .param p4, "valid2"    # I
    .param p5, "valid3"    # I
    .param p6, "valid4"    # I
    .param p7, "slotId"    # I

    .line 1047
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlDt:[I

    aput p1, v0, p7

    .line 1048
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlInfo:[I

    const/4 v1, 0x0

    aput p1, v0, v1

    .line 1049
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlInfo:[I

    const/4 v1, 0x1

    aput p2, v0, v1

    .line 1050
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlInfo:[I

    const/4 v1, 0x2

    aput p3, v0, v1

    .line 1051
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlInfo:[I

    const/4 v1, 0x3

    aput p4, v0, v1

    .line 1052
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlInfo:[I

    const/4 v1, 0x4

    aput p5, v0, v1

    .line 1053
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->oldSmlInfo:[I

    const/4 v1, 0x5

    aput p6, v0, v1

    .line 1054
    return-void
.end method

.method private blacklist updateSubName(I)V
    .registers 9
    .param p1, "subId"    # I

    .line 454
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, p1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v0

    .line 455
    .local v0, "subInfo":Landroid/telephony/SubscriptionInfo;
    if-eqz v0, :cond_9c

    .line 456
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getDisplayNameSource()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_9c

    .line 457
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v1

    .line 459
    .local v1, "spnOverride":Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/telephony/TelephonyManager;->getSimOperator(I)Ljava/lang/String;

    move-result-object v2

    .line 460
    .local v2, "carrierName":Ljava/lang/String;
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v3

    .line 461
    .local v3, "slotId":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateSubName, carrierName = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", subId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 462
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v4

    if-eqz v4, :cond_9c

    .line 463
    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->containsCarrierEx(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_69

    .line 464
    iget-object v4, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    const/4 v5, 0x1

    invoke-virtual {v1, p1, v2, v5, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->lookupOperatorName(ILjava/lang/String;ZLandroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 466
    .local v4, "nameToSet":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SPN found, name = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    goto :goto_98

    .line 468
    .end local v4    # "nameToSet":Ljava/lang/String;
    :cond_69
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CARD "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v5, v3, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 469
    .restart local v4    # "nameToSet":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SPN not found, set name to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 471
    :goto_98
    const/4 v5, 0x0

    invoke-virtual {p0, v4, p1, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->setDisplayNameUsingSrc(Ljava/lang/String;II)I

    .line 475
    .end local v1    # "spnOverride":Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;
    .end local v2    # "carrierName":Ljava/lang/String;
    .end local v3    # "slotId":I
    .end local v4    # "nameToSet":Ljava/lang/String;
    :cond_9c
    return-void
.end method

.method private blacklist updateSubNameFogo(I)V
    .registers 9
    .param p1, "subId"    # I

    .line 480
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionManager:Landroid/telephony/SubscriptionManager;

    invoke-virtual {v0, p1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v0

    .line 481
    .local v0, "subInfo":Landroid/telephony/SubscriptionInfo;
    if-eqz v0, :cond_c9

    .line 482
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getDisplayNameSource()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_c9

    .line 483
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v1

    .line 485
    .local v1, "spnOverride":Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/telephony/TelephonyManager;->getSimOperator(I)Ljava/lang/String;

    move-result-object v2

    .line 486
    .local v2, "carrierName":Ljava/lang/String;
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getSlotIndex(I)I

    move-result v3

    .line 487
    .local v3, "slotId":I
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateSubNameFogo updateSubName, carrierName = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", subId = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 488
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v4

    if-eqz v4, :cond_c9

    .line 489
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getMcc()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "460"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5c

    .line 490
    iget-object v4, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-direct {p0, v4, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSpnByNumericFogo(Landroid/content/Context;Landroid/telephony/SubscriptionInfo;)Ljava/lang/String;

    move-result-object v4

    .local v4, "nameToSet":Ljava/lang/String;
    goto :goto_af

    .line 491
    .end local v4    # "nameToSet":Ljava/lang/String;
    :cond_5c
    invoke-virtual {v1, v2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->containsCarrierEx(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_80

    .line 492
    iget-object v4, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    const/4 v5, 0x1

    invoke-virtual {v1, p1, v2, v5, v4}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->lookupOperatorName(ILjava/lang/String;ZLandroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 493
    .restart local v4    # "nameToSet":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SPN found, name = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    goto :goto_af

    .line 495
    .end local v4    # "nameToSet":Ljava/lang/String;
    :cond_80
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "CARD "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    add-int/lit8 v5, v3, 0x1

    invoke-static {v5}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 496
    .restart local v4    # "nameToSet":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "SPN not found, set name to "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 499
    :goto_af
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateSubNameFogo SPN found, name = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 501
    const/4 v5, 0x0

    invoke-virtual {p0, v4, p1, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->setDisplayNameUsingSrc(Ljava/lang/String;II)I

    .line 505
    .end local v1    # "spnOverride":Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;
    .end local v2    # "carrierName":Ljava/lang/String;
    .end local v3    # "slotId":I
    .end local v4    # "nameToSet":Ljava/lang/String;
    :cond_c9
    return-void
.end method

.method private blacklist updateSubscriptionForRadioAvailable()V
    .registers 5

    .line 228
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionDatabaseManagerInitialized:Z

    if-eqz v0, :cond_20

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->checkIsAvailable()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 229
    const/4 v0, 0x0

    iput v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mReadIccIdCount:I

    .line 230
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->checkAllIccIdReady()Z

    move-result v0

    if-nez v0, :cond_1d

    .line 231
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mReadCurrentIccIdRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_20

    .line 233
    :cond_1d
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->updateSubscriptionInfoIfNeed()V

    .line 236
    :cond_20
    :goto_20
    return-void
.end method

.method private blacklist updateSubscriptionInfoIfNeed()V
    .registers 4

    .line 330
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v1

    if-ge v0, v1, :cond_23

    .line 331
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getIccId(I)Ljava/lang/String;

    move-result-object v1

    .line 332
    .local v1, "iccId":Ljava/lang/String;
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_20

    const-string v2, "N/A"

    invoke-static {v1, v2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_20

    .line 333
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->updateSubscription(I)V

    .line 330
    .end local v1    # "iccId":Ljava/lang/String;
    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 336
    .end local v0    # "i":I
    :cond_23
    return-void
.end method

.method private blacklist writeToDropBox(Ljava/lang/String;)V
    .registers 11
    .param p1, "panicInfo"    # Ljava/lang/String;

    .line 1118
    const-string v0, ""

    .line 1120
    .local v0, "dropBoxText":Ljava/lang/String;
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_f2

    const-string v1, "\n"

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f2

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsShutDown:Z

    if-nez v2, :cond_f2

    .line 1121
    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mDropBox:Landroid/os/DropBoxManager;

    const-string v3, "MTK_SMSVC"

    if-eqz v2, :cond_ed

    .line 1122
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "Error message:\n"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1124
    const-string v2, "ro.hardware"

    const-string v4, ""

    invoke-static {v2, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1125
    .local v2, "hardware":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_5a

    .line 1126
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "hardware:\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1129
    :cond_5a
    const-string v5, "ro.bootloader"

    invoke-static {v5, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1130
    .local v5, "bootloader":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_81

    .line 1131
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "bootloader:\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1134
    :cond_81
    const-string v6, "gsm.version.baseband"

    invoke-static {v6, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1135
    .local v6, "baseband":Ljava/lang/String;
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_a8

    .line 1136
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "baseband:\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1139
    :cond_a8
    const-string v7, "ro.build.fingerprint"

    invoke-static {v7, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1140
    .local v4, "fingerprint":Ljava/lang/String;
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_cf

    .line 1141
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "fingerprint:\n"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1144
    :cond_cf
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "dropBoxModemPanic dropBoxText: "

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1146
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mDropBox:Landroid/os/DropBoxManager;

    const-string v3, "MODEM_SILENT_PANIC"

    invoke-virtual {v1, v3, v0}, Landroid/os/DropBoxManager;->addText(Ljava/lang/String;Ljava/lang/String;)V

    .line 1147
    .end local v2    # "hardware":Ljava/lang/String;
    .end local v4    # "fingerprint":Ljava/lang/String;
    .end local v5    # "bootloader":Ljava/lang/String;
    .end local v6    # "baseband":Ljava/lang/String;
    goto :goto_f2

    .line 1148
    :cond_ed
    const-string v1, "dropBoxModemPanic mDropBox is null."

    invoke-static {v3, v1}, Lcom/android/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1151
    :cond_f2
    :goto_f2
    return-void
.end method


# virtual methods
.method protected blacklist getIccId(I)Ljava/lang/String;
    .registers 4
    .param p1, "phoneId"    # I

    .line 388
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->isMockModemBinded()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 389
    invoke-super {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->getIccId(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 392
    :cond_b
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v0

    check-cast v0, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 393
    .local v0, "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    if-nez v0, :cond_16

    const-string v1, ""

    goto :goto_22

    .line 394
    :cond_16
    invoke-virtual {v0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getIccid(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 393
    invoke-static {v1}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_22
    return-object v1
.end method

.method public blacklist getSubInfoForIccId(Ljava/lang/String;)Landroid/telephony/SubscriptionInfo;
    .registers 4
    .param p1, "iccId"    # Ljava/lang/String;

    .line 966
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 967
    invoke-static {p1}, Lcom/android/internal/telephony/uicc/IccUtils;->stripTrailingFs(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v0

    .line 968
    .local v0, "subInfo":Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->toSubscriptionInfo()Landroid/telephony/SubscriptionInfo;

    move-result-object v1

    goto :goto_12

    :cond_11
    const/4 v1, 0x0

    :goto_12
    return-object v1
.end method

.method public blacklist getSubInfoUsingSlotIndexPrivileged(I)Ljava/util/List;
    .registers 5
    .param p1, "slotIndex"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/telephony/SubscriptionInfo;",
            ">;"
        }
    .end annotation

    .line 973
    const v0, 0x7fffffff

    if-ne p1, v0, :cond_d

    .line 974
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getDefaultSubId()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSlotIndex(I)I

    move-result p1

    .line 977
    :cond_d
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidSlotIndex(I)Z

    move-result v0

    if-nez v0, :cond_15

    .line 979
    const/4 v0, 0x0

    return-object v0

    .line 982
    :cond_15
    move v0, p1

    .line 983
    .local v0, "i":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getAllSubscriptions()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$$ExternalSyntheticLambda0;-><init>(I)V

    .line 984
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService$$ExternalSyntheticLambda1;-><init>()V

    .line 985
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 986
    invoke-static {}, Ljava/util/stream/Collectors;->toList()Ljava/util/stream/Collector;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    .line 983
    return-object v1
.end method

.method protected blacklist isValidIccId(Ljava/lang/String;)Z
    .registers 3
    .param p1, "iccId"    # Ljava/lang/String;

    .line 962
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    const-string v0, "N/A"

    invoke-static {p1, v0}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method

.method protected blacklist needSkipUpdateSubscription(I)Z
    .registers 4
    .param p1, "simState"    # I

    .line 845
    const/4 v0, 0x6

    if-ne p1, v0, :cond_14

    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSimOnOffMode:Ljava/lang/String;

    .line 846
    const-string v1, "2"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 847
    const-string v0, "SIM state is NOT_READY but MTK SIM on-off is enabled."

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 848
    const/4 v0, 0x0

    return v0

    .line 850
    :cond_14
    invoke-super {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->needSkipUpdateSubscription(I)Z

    move-result v0

    return v0
.end method

.method protected blacklist onCheckGetSubscriptionPropertyColumnName(Ljava/lang/String;)V
    .registers 3
    .param p1, "columnName"    # Ljava/lang/String;

    .line 928
    const-string v0, "vonr_ui_enabled"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 929
    invoke-super {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->onCheckGetSubscriptionPropertyColumnName(Ljava/lang/String;)V

    .line 931
    :cond_b
    return-void
.end method

.method protected blacklist onCheckIfSubscriptionLoaded(I)Z
    .registers 4
    .param p1, "phoneId"    # I

    .line 407
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubId(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_16

    .line 408
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getIccId(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "N/A"

    invoke-static {v0, v1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_16

    :cond_14
    const/4 v0, 0x0

    goto :goto_17

    :cond_16
    :goto_16
    const/4 v0, 0x1

    .line 407
    :goto_17
    return v0
.end method

.method protected blacklist onCheckSetSubscriptionPropertyColumnName(Ljava/lang/String;)V
    .registers 3
    .param p1, "columnName"    # Ljava/lang/String;

    .line 935
    const-string v0, "vonr_ui_enabled"

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 936
    invoke-super {p0, p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->onCheckSetSubscriptionPropertyColumnName(Ljava/lang/String;)V

    .line 938
    :cond_b
    return-void
.end method

.method protected blacklist onCreateSubscriptionDatabaseManager(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;
    .registers 6
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "looper"    # Landroid/os/Looper;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;
    .param p4, "callback"    # Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;

    .line 296
    const-string v0, "create MtkSubscriptionDatabaseManager"

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 297
    new-instance v0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionDatabaseManager;-><init>(Landroid/content/Context;Landroid/os/Looper;Lcom/android/internal/telephony/flags/FeatureFlags;Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager$SubscriptionDatabaseManagerCallback;)V

    return-object v0
.end method

.method protected blacklist onGetIccId(I)Ljava/lang/String;
    .registers 6
    .param p1, "phoneId"    # I

    .line 699
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getIccId(I)Ljava/lang/String;

    move-result-object v0

    .line 700
    .local v0, "iccId":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "[areUiccAppsDisabledOnCard] iccid["

    if-eqz v1, :cond_28

    .line 701
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "] is empty."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 702
    return-object v2

    .line 704
    :cond_28
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "]: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 705
    invoke-static {v0}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 704
    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 710
    const-string v1, "N/A"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    .line 711
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccPort(I)Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object v1

    .line 712
    .local v1, "port":Lcom/android/internal/telephony/uicc/UiccPort;
    if-nez v1, :cond_5d

    goto :goto_61

    :cond_5d
    invoke-virtual {v1}, Lcom/android/internal/telephony/uicc/UiccPort;->getIccId()Ljava/lang/String;

    move-result-object v2

    :goto_61
    move-object v0, v2

    .line 715
    .end local v1    # "port":Lcom/android/internal/telephony/uicc/UiccPort;
    :cond_62
    return-object v0
.end method

.method protected blacklist onHandleSimLoaded(I)V
    .registers 9
    .param p1, "phoneId"    # I

    .line 558
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubId(I)I

    move-result v0

    .line 559
    .local v0, "subId":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_1e

    .line 560
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateDisplayNameForMvno: No subscription for phone "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 561
    return-void

    .line 563
    :cond_1e
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v1

    .line 564
    .local v1, "subInfo":Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v0}, Landroid/telephony/TelephonyManager;->getSimOperatorName(I)Ljava/lang/String;

    move-result-object v2

    .line 566
    .local v2, "simCarrierName":Ljava/lang/String;
    if-eqz v1, :cond_6f

    .line 567
    invoke-virtual {v1}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getDisplayNameSource()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_6f

    .line 568
    iget-object v3, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v3, v0}, Landroid/telephony/TelephonyManager;->getSimOperatorNumeric(I)Ljava/lang/String;

    move-result-object v3

    .line 569
    .local v3, "simNumeric":Ljava/lang/String;
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 570
    const/4 v6, 0x1

    invoke-virtual {v4, v0, v3, v6, v5}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->lookupOperatorNameForDisplayName(ILjava/lang/String;ZLandroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    .line 571
    .local v4, "simMvnoName":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[handleSimLoaded]- simNumeric: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", simMvnoName: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", simCarrierName: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 574
    invoke-direct {p0, p1, v4, v2, v3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->setDisplayName(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 576
    .end local v3    # "simNumeric":Ljava/lang/String;
    .end local v4    # "simMvnoName":Ljava/lang/String;
    :cond_6f
    return-void
.end method

.method protected blacklist onMultiSimConfigChanged()V
    .registers 5

    .line 374
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 375
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v0

    .line 376
    .local v0, "activeModemCount":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onMultiSimConfigChangedcase activeModemCount="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", SUPPORTED_MODEM_COUNT="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->SUPPORTED_MODEM_COUNT:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->loge(Ljava/lang/String;)V

    .line 379
    move v1, v0

    .local v1, "phoneId":I
    :goto_31
    sget v2, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->SUPPORTED_MODEM_COUNT:I

    if-ge v1, v2, :cond_3d

    .line 380
    iget-object v2, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsUpdateAvailable:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v1

    .line 379
    add-int/lit8 v1, v1, 0x1

    goto :goto_31

    .line 382
    .end local v1    # "phoneId":I
    :cond_3d
    return-void
.end method

.method protected blacklist onSubscriptionDatabaseManagerInitialized()V
    .registers 2

    .line 223
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionDatabaseManagerInitialized:Z

    .line 224
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->updateSubscriptionForRadioAvailable()V

    .line 225
    return-void
.end method

.method public blacklist putSubinfoRecordUpdatedExtra(Landroid/content/Intent;IIILjava/lang/String;)V
    .registers 9
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "phoneId"    # I
    .param p3, "detectedType"    # I
    .param p4, "subCount"    # I
    .param p5, "propKey"    # Ljava/lang/String;

    .line 856
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "putSubinfoRecordUpdatedExtra: phoneId = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " detectedType = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " subCount = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " propKey = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 860
    invoke-static {p2}, Landroid/telephony/SubscriptionManager;->getSubId(I)[I

    move-result-object v0

    .line 861
    .local v0, "subIds":[I
    if-eqz v0, :cond_44

    array-length v1, v0

    if-lez v1, :cond_44

    .line 862
    const/4 v1, 0x0

    aget v1, v0, v1

    invoke-static {p1, p2, v1}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;II)V

    goto :goto_53

    .line 864
    :cond_44
    const-string v1, "putSubinfoRecordUpdatedExtra: no valid subs"

    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 865
    const-string v1, "phone"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 866
    const-string v1, "slot"

    invoke-virtual {p1, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 870
    :goto_53
    const-string v1, "simDetectStatus"

    invoke-virtual {p1, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 873
    const-string v1, "simCount"

    invoke-virtual {p1, v1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 876
    const-string v1, "simPropKey"

    if-eqz p5, :cond_65

    .line 877
    invoke-virtual {p1, v1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_6a

    .line 879
    :cond_65
    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 881
    :goto_6a
    return-void
.end method

.method public blacklist setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V
    .registers 12
    .param p1, "subId"    # I
    .param p2, "columnName"    # Ljava/lang/String;
    .param p3, "value"    # Ljava/lang/String;

    .line 943
    invoke-super {p0, p1, p2, p3}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 948
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 949
    .local v0, "intent":Landroid/content/Intent;
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getPhoneId(I)I

    move-result v4

    .line 951
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getActiveSubIdList(Z)[I

    move-result-object v1

    array-length v6, v1

    .line 949
    const/4 v5, 0x4

    move-object v2, p0

    move-object v3, v0

    move-object v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->putSubinfoRecordUpdatedExtra(Landroid/content/Intent;IIILjava/lang/String;)V

    .line 953
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->broadcastSimInfoContentChanged(Landroid/content/Intent;)V

    .line 954
    return-void
.end method

.method public blacklist triggerUpdateInternalSimMountState(I)V
    .registers 6
    .param p1, "slotId"    # I

    .line 991
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "triggerUpdateInternalSimMountState slotId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 992
    iget-object v0, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mMtkHandler:Landroid/os/Handler;

    const/16 v2, 0x6a

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 993
    return-void
.end method

.method protected blacklist updateSubscription(I)V
    .registers 22
    .param p1, "phoneId"    # I

    .line 720
    move-object/from16 v7, p0

    move/from16 v8, p1

    iget-object v0, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSimState:[I

    aget v9, v0, v8

    .line 721
    .local v9, "simState":I
    const/4 v0, 0x6

    if-ne v9, v0, :cond_25

    .line 724
    invoke-static/range {p1 .. p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v1

    .line 725
    .local v1, "iccCard":Lcom/android/internal/telephony/IccCard;
    invoke-virtual {v1}, Lcom/android/internal/telephony/IccCard;->isEmptyProfile()Z

    move-result v2

    if-nez v2, :cond_25

    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->areUiccAppsEnabledOnCard(I)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 726
    const-string v0, "updateSubscriptions: SIM_STATE_NOT_READY is not a final state. Will update subscription later."

    invoke-direct {v7, v0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 728
    return-void

    .line 733
    .end local v1    # "iccCard":Lcom/android/internal/telephony/IccCard;
    :cond_25
    iget-object v1, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 734
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubId(I)I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternal(I)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v10

    .line 737
    .local v10, "oldSubInfo":Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq v9, v2, :cond_41

    iget-object v3, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSubscriptionDatabaseManager:Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;

    .line 739
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getIccId(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/subscription/SubscriptionDatabaseManager;->getSubscriptionInfoInternalByIccId(Ljava/lang/String;)Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;

    move-result-object v3

    if-nez v3, :cond_41

    move v3, v2

    goto :goto_42

    :cond_41
    move v3, v1

    :goto_42
    move v11, v3

    .line 741
    .local v11, "isNewSimCard":Z
    invoke-super/range {p0 .. p1}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->updateSubscription(I)V

    .line 744
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubId(I)I

    move-result v12

    .line 746
    .local v12, "subId":I
    const/4 v3, -0x1

    if-eqz v11, :cond_79

    if-eq v12, v3, :cond_79

    .line 747
    iget-object v4, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v4, v12}, Landroid/telephony/TelephonyManager;->getSimOperatorName(I)Ljava/lang/String;

    move-result-object v4

    .line 748
    .local v4, "simCarrierName":Ljava/lang/String;
    iget-object v5, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    invoke-virtual {v5, v12}, Landroid/telephony/TelephonyManager;->getSimOperatorNumeric(I)Ljava/lang/String;

    move-result-object v5

    .line 752
    .local v5, "simNumeric":Ljava/lang/String;
    const-string v6, "20404"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6c

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6c

    .line 753
    const-string v6, ""

    .local v6, "simMvnoName":Ljava/lang/String;
    goto :goto_76

    .line 755
    .end local v6    # "simMvnoName":Ljava/lang/String;
    :cond_6c
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v6

    iget-object v13, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v6, v12, v5, v2, v13}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->lookupOperatorNameForDisplayName(ILjava/lang/String;ZLandroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    .line 763
    .restart local v6    # "simMvnoName":Ljava/lang/String;
    :goto_76
    invoke-direct {v7, v8, v6, v4, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->setDisplayName(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 768
    .end local v4    # "simCarrierName":Ljava/lang/String;
    .end local v5    # "simNumeric":Ljava/lang/String;
    .end local v6    # "simMvnoName":Ljava/lang/String;
    :cond_79
    iget-object v4, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    .line 769
    invoke-virtual {v4}, Landroid/content/Context;->getOpPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getAttributionTag()Ljava/lang/String;

    move-result-object v5

    .line 768
    invoke-virtual {v7, v4, v5, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getActiveSubscriptionInfoList(Ljava/lang/String;Ljava/lang/String;Z)Ljava/util/List;

    move-result-object v13

    .line 772
    .local v13, "subInfoList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->areAllSubscriptionsLoaded()Z

    move-result v4

    if-eqz v4, :cond_c3

    .line 775
    iget-object v4, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mContext:Landroid/content/Context;

    invoke-static {v13, v4}, Lcom/mediatek/internal/telephony/MtkDefaultSmsSimSettings;->setSmsTalkDefaultSim(Ljava/util/List;Landroid/content/Context;)V

    .line 779
    const-string v4, "ro.vendor.mtk_external_sim_support"

    invoke-static {v4, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v2, :cond_c3

    const-string v4, "ro.vendor.mtk_non_dsda_rsim_support"

    .line 780
    invoke-static {v4, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v2, :cond_c3

    .line 782
    const-string v2, "vendor.gsm.prefered.rsim.slot"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 784
    .local v2, "rsimPhoneId":I
    invoke-virtual {v7, v2}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getSubId(I)I

    move-result v3

    .line 785
    .local v3, "rsimSubId":I
    if-ltz v2, :cond_c3

    .line 786
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getActiveModemCount()I

    move-result v4

    if-ge v2, v4, :cond_c3

    .line 787
    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v4

    if-eqz v4, :cond_c3

    .line 788
    invoke-virtual {v7, v3}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->setDefaultDataSubId(I)V

    .line 795
    .end local v2    # "rsimPhoneId":I
    .end local v3    # "rsimSubId":I
    :cond_c3
    const/4 v2, -0x1

    .line 796
    .local v2, "detectedType":I
    const/4 v3, 0x0

    .line 797
    .local v3, "decIccId":Ljava/lang/String;
    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->getIccId(I)Ljava/lang/String;

    move-result-object v4

    .line 798
    .local v4, "iccId":Ljava/lang/String;
    const-string v5, "N/A"

    .line 799
    .local v5, "oldIccId":Ljava/lang/String;
    if-eqz v10, :cond_d9

    invoke-virtual {v10}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getSimSlotIndex()I

    move-result v6

    if-ne v6, v8, :cond_d9

    .line 800
    invoke-virtual {v10}, Lcom/android/internal/telephony/subscription/SubscriptionInfoInternal;->getIccId()Ljava/lang/String;

    move-result-object v5

    move-object v14, v5

    goto :goto_da

    .line 802
    :cond_d9
    move-object v14, v5

    .end local v5    # "oldIccId":Ljava/lang/String;
    .local v14, "oldIccId":Ljava/lang/String;
    :goto_da
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "updateSubscriptions, phoneId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " oldIccId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 803
    invoke-static {v14}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 802
    invoke-direct {v7, v5}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->log(Ljava/lang/String;)V

    .line 805
    iget-object v5, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mSimState:[I

    aget v5, v5, v8

    if-ne v5, v0, :cond_11c

    .line 806
    invoke-static/range {p1 .. p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getIccCard()Lcom/android/internal/telephony/IccCard;

    move-result-object v0

    .line 807
    .local v0, "iccCard":Lcom/android/internal/telephony/IccCard;
    invoke-virtual {v0}, Lcom/android/internal/telephony/IccCard;->isEmptyProfile()Z

    move-result v5

    if-nez v5, :cond_118

    invoke-virtual/range {p0 .. p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->areUiccAppsEnabledOnCard(I)Z

    move-result v5

    if-nez v5, :cond_11c

    .line 808
    :cond_118
    const-string v4, "N/A"

    move-object v15, v4

    goto :goto_11d

    .line 811
    .end local v0    # "iccCard":Lcom/android/internal/telephony/IccCard;
    :cond_11c
    move-object v15, v4

    .end local v4    # "iccId":Ljava/lang/String;
    .local v15, "iccId":Ljava/lang/String;
    :goto_11d
    if-eqz v15, :cond_125

    .line 812
    invoke-static {v15}, Lcom/android/internal/telephony/uicc/IccUtils;->getDecimalSubstring(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v6, v3

    goto :goto_126

    .line 811
    :cond_125
    move-object v6, v3

    .line 815
    .end local v3    # "decIccId":Ljava/lang/String;
    .local v6, "decIccId":Ljava/lang/String;
    :goto_126
    if-eqz v15, :cond_13b

    const-string v0, "N/A"

    invoke-virtual {v15, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13b

    const-string v0, "N/A"

    .line 816
    invoke-virtual {v14, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13b

    .line 817
    const/4 v0, 0x2

    move v5, v0

    .end local v2    # "detectedType":I
    .local v0, "detectedType":I
    goto :goto_146

    .line 818
    .end local v0    # "detectedType":I
    .restart local v2    # "detectedType":I
    :cond_13b
    invoke-direct {v7, v15, v6, v14}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->isNewSim(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_144

    .line 819
    const/4 v0, 0x1

    move v5, v0

    .end local v2    # "detectedType":I
    .restart local v0    # "detectedType":I
    goto :goto_146

    .line 821
    .end local v0    # "detectedType":I
    .restart local v2    # "detectedType":I
    :cond_144
    const/4 v0, 0x4

    move v5, v0

    .line 824
    .end local v2    # "detectedType":I
    .local v5, "detectedType":I
    :goto_146
    if-nez v13, :cond_149

    goto :goto_14d

    :cond_149
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v1

    :goto_14d
    move v4, v1

    .line 826
    .local v4, "subCount":I
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.mediatek.intent.action.ACTION_SUBINFO_RECORD_UPDATED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v3, v0

    .line 827
    .local v3, "intent":Landroid/content/Intent;
    const/4 v0, 0x0

    move-object/from16 v1, p0

    move-object v2, v3

    move-object/from16 v16, v3

    .end local v3    # "intent":Landroid/content/Intent;
    .local v16, "intent":Landroid/content/Intent;
    move/from16 v3, p1

    move/from16 v17, v4

    .end local v4    # "subCount":I
    .local v17, "subCount":I
    move v4, v5

    move/from16 v18, v9

    move v9, v5

    .end local v5    # "detectedType":I
    .local v9, "detectedType":I
    .local v18, "simState":I
    move/from16 v5, v17

    move-object/from16 v19, v6

    .end local v6    # "decIccId":Ljava/lang/String;
    .local v19, "decIccId":Ljava/lang/String;
    move-object v6, v0

    invoke-virtual/range {v1 .. v6}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->putSubinfoRecordUpdatedExtra(Landroid/content/Intent;IIILjava/lang/String;)V

    .line 828
    move-object/from16 v1, v16

    .end local v16    # "intent":Landroid/content/Intent;
    .local v1, "intent":Landroid/content/Intent;
    invoke-direct {v7, v1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->broadcastSimInfoContentChanged(Landroid/content/Intent;)V

    .line 832
    iget-boolean v0, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mIsSmlLockMode:Z

    if-eqz v0, :cond_185

    .line 833
    iget-object v2, v7, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->mLockUpdate:Ljava/lang/Object;

    monitor-enter v2

    .line 834
    move/from16 v3, v17

    .end local v17    # "subCount":I
    .local v3, "subCount":I
    :try_start_17a
    invoke-direct {v7, v9, v3, v8}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->updateNewSmlInfo(III)V

    .line 835
    invoke-direct/range {p0 .. p1}, Lcom/mediatek/internal/telephony/subscription/MtkSubscriptionManagerService;->resetSimMountChangeState(I)V

    .line 836
    monitor-exit v2

    goto :goto_187

    :catchall_182
    move-exception v0

    monitor-exit v2
    :try_end_184
    .catchall {:try_start_17a .. :try_end_184} :catchall_182

    throw v0

    .line 832
    .end local v3    # "subCount":I
    .restart local v17    # "subCount":I
    :cond_185
    move/from16 v3, v17

    .line 839
    .end local v17    # "subCount":I
    .restart local v3    # "subCount":I
    :goto_187
    return-void
.end method
