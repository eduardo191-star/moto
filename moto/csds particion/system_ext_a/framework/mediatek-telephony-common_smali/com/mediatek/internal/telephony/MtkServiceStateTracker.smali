.class public Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
.super Lcom/android/internal/telephony/ServiceStateTracker;
.source "MtkServiceStateTracker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;,
        Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;
    }
.end annotation


# static fields
.field private static final blacklist CN_OP_ID_CBN:I = 0x4

.field private static final blacklist CN_OP_ID_CMCC:I = 0x1

.field private static final blacklist CN_OP_ID_CT:I = 0x3

.field private static final blacklist CN_OP_ID_CU:I = 0x2

.field private static final blacklist CN_OP_ID_UNKNOWN:I = 0x0

.field private static final blacklist DBG:Z = true

.field protected static final blacklist EVENT_FEMTO_CELL_INFO:I = 0x66

.field protected static final blacklist EVENT_GET_SIGNAL_STRENGTH:I = 0x7c

.field protected static final blacklist EVENT_IWLAN_PREFERRED_CHANGED:I = 0x7d

.field protected static final blacklist EVENT_MODULATION_INFO:I = 0x69

.field protected static final blacklist EVENT_NETWORK_EVENT:I = 0x68

.field protected static final blacklist EVENT_PS_NETWORK_STATE_CHANGED:I = 0x67

.field protected static final blacklist EVENT_RECHECK_NRM_STATUS:I = 0x7b

.field protected static final blacklist EVENT_RESTART_TURBO:I = 0x7a

.field protected static final blacklist EVENT_RIL_READY:I = 0x78

.field protected static final blacklist EVENT_SIM_OPL_LOADED:I = 0x77

.field protected static final blacklist EVENT_UPDATE_PLMN:I = 0x79

.field private static final blacklist LOG_TAG:Ljava/lang/String; = "MTKSST"

.field protected static final blacklist PROP_IWLAN_STATE:Ljava/lang/String; = "persist.vendor.radio.wfc_state"

.field private static final blacklist VDBG:Z = true

.field private static final blacklist mCheckNrmPeriod:J = 0x3e8L


# instance fields
.field private blacklist hasPendingPollState:Z

.field private blacklist mCnShareNwConfig:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "[I>;"
        }
    .end annotation
.end field

.field private blacklist mCsgId:Ljava/lang/String;

.field private blacklist mDataRoamingTypeChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

.field private blacklist mEnableERI:Z

.field private blacklist mFemtoAct:Ljava/lang/String;

.field private blacklist mFemtoPlmn:Ljava/lang/String;

.field private blacklist mFemtocellDomain:I

.field private blacklist mHhbName:Ljava/lang/String;

.field private blacklist mIsFemtocell:I

.field private blacklist mIsTurboSSAlive:Z

.field private blacklist mLocatedPlmn:Ljava/lang/String;

.field private blacklist mMtkIntentReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mOldSS:Landroid/telephony/ServiceState;

.field private blacklist mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

.field private blacklist mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

.field private blacklist mtkHandler:Landroid/os/Handler;

.field private blacklist mtkHandlerThread:Landroid/os/HandlerThread;

.field protected blacklist nm:Lcom/mediatek/internal/telephony/NrMap;

.field protected blacklist once_pollState_done:Z

.field private blacklist turboSS:Landroid/telephony/ServiceState;

.field private blacklist turboSig:Landroid/telephony/SignalStrength;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmTelephonyCustomizationFactory(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmtkHandler(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/Handler;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetturboSS(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/ServiceState;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSS:Landroid/telephony/ServiceState;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetturboSig(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/telephony/SignalStrength;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSig:Landroid/telephony/SignalStrength;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmServiceStateTrackerExt(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmTelephonyCustomizationFactory(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputturboSig(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Landroid/telephony/SignalStrength;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSig:Landroid/telephony/SignalStrength;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mbroadcastLocatedPlmnChanged(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->broadcastLocatedPlmnChanged(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mupdateTurboPLMN(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->updateTurboPLMN()V

    return-void
.end method

.method public constructor blacklist <init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/flags/FeatureFlags;)V
    .registers 10
    .param p1, "phone"    # Lcom/android/internal/telephony/GsmCdmaPhone;
    .param p2, "ci"    # Lcom/android/internal/telephony/CommandsInterface;
    .param p3, "featureFlags"    # Lcom/android/internal/telephony/flags/FeatureFlags;

    .line 619
    invoke-direct {p0, p1, p2, p3}, Lcom/android/internal/telephony/ServiceStateTracker;-><init>(Lcom/android/internal/telephony/GsmCdmaPhone;Lcom/android/internal/telephony/CommandsInterface;Lcom/android/internal/telephony/flags/FeatureFlags;)V

    .line 174
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mEnableERI:Z

    .line 175
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 176
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    .line 178
    new-instance v2, Lcom/android/internal/telephony/RegistrantList;

    invoke-direct {v2}, Lcom/android/internal/telephony/RegistrantList;-><init>()V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDataRoamingTypeChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    .line 201
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    .line 202
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    .line 203
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCsgId:Ljava/lang/String;

    .line 204
    iput v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtocellDomain:I

    .line 205
    iput v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIsFemtocell:I

    .line 206
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtoPlmn:Ljava/lang/String;

    .line 207
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtoAct:Ljava/lang/String;

    .line 209
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hasPendingPollState:Z

    .line 211
    new-instance v2, Landroid/telephony/ServiceState;

    invoke-direct {v2}, Landroid/telephony/ServiceState;-><init>()V

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSS:Landroid/telephony/ServiceState;

    .line 212
    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIsTurboSSAlive:Z

    .line 213
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSig:Landroid/telephony/SignalStrength;

    .line 215
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->once_pollState_done:Z

    .line 220
    new-instance v0, Landroid/util/SparseArray;

    const/4 v2, 0x4

    invoke-direct {v0, v2}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCnShareNwConfig:Landroid/util/SparseArray;

    .line 223
    new-instance v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;

    invoke-direct {v0, p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$1;-><init>(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mMtkIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 621
    new-instance v0, Landroid/os/HandlerThread;

    const-string v2, "MtkHandlerThread"

    invoke-direct {v0, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandlerThread:Landroid/os/HandlerThread;

    .line 622
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 624
    new-instance v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkHandler;-><init>(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandler:Landroid/os/Handler;

    .line 627
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 628
    .local v0, "context":Landroid/content/Context;
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 629
    .local v2, "filter":Landroid/content/IntentFilter;
    const-string v3, "com.mediatek.common.carrierexpress.operator_config_changed"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 630
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mMtkIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v3, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 633
    :try_start_6f
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 634
    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationUtils;->getOpFactory(Landroid/content/Context;)Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    .line 635
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mTelephonyCustomizationFactory:Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 636
    invoke-virtual {v4}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/mediatek/internal/telephony/OpTelephonyCustomizationFactoryBase;->makeServiceStateTrackerExt(Landroid/content/Context;)Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    move-result-object v3

    iput-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_89} :catch_8a

    .line 640
    goto :goto_93

    .line 637
    :catch_8a
    move-exception v3

    .line 638
    .local v3, "e":Ljava/lang/Exception;
    const-string v4, "mServiceStateTrackerExt init fail"

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 639
    invoke-virtual {v3}, Ljava/lang/Exception;->printStackTrace()V

    .line 641
    .end local v3    # "e":Ljava/lang/Exception;
    :goto_93
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v4, 0x67

    invoke-virtual {v3, p0, v4, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForPsNetworkStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 643
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandler:Landroid/os/Handler;

    const/16 v5, 0x78

    invoke-interface {v3, v4, v5, v1}, Lcom/android/internal/telephony/CommandsInterface;->registerForRilConnected(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 647
    const-string v3, "ro.vendor.mtk_femto_cell_support"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "1"

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_bc

    .line 648
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v4, 0x66

    invoke-virtual {v3, p0, v4, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForFemtoCellInfo(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 650
    :cond_bc
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v4, 0x68

    invoke-virtual {v3, p0, v4, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForNetworkEvent(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 651
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    const/16 v4, 0x69

    invoke-virtual {v3, p0, v4, v1}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForModulation(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 652
    return-void
.end method

.method static synthetic blacklist access$000(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    return-object v0
.end method

.method static synthetic blacklist access$100(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    return-object v0
.end method

.method static synthetic blacklist access$1000(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/util/SparseArray;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRegStateManagers:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic blacklist access$1100(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    return-object v0
.end method

.method static synthetic blacklist access$1200(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;I)I
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
    .param p1, "x1"    # I

    .line 169
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->regCodeToServiceState(I)I

    move-result v0

    return v0
.end method

.method static synthetic blacklist access$1300(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    return-object v0
.end method

.method static synthetic blacklist access$1400(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method static synthetic blacklist access$1500(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;I)I
    .registers 3
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
    .param p1, "x1"    # I

    .line 169
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->regCodeToServiceState(I)I

    move-result v0

    return v0
.end method

.method static synthetic blacklist access$1600(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/os/PersistableBundle;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCarrierConfig:Landroid/os/PersistableBundle;

    return-object v0
.end method

.method static synthetic blacklist access$1700(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    return-object v0
.end method

.method static synthetic blacklist access$1800(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    return-object v0
.end method

.method static synthetic blacklist access$1900(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/util/SparseArray;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRegStateManagers:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic blacklist access$200(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method static synthetic blacklist access$2000(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
    .param p1, "x1"    # Z
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Z
    .param p4, "x4"    # Ljava/lang/String;

    .line 169
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCarrierName(ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$2100(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    return-object v0
.end method

.method static synthetic blacklist access$2200(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
    .param p1, "x1"    # Z
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Z
    .param p4, "x4"    # Ljava/lang/String;

    .line 169
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCarrierName(ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$2300(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    return-object v0
.end method

.method static synthetic blacklist access$2400(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    return-object v0
.end method

.method static synthetic blacklist access$2500(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/GsmCdmaPhone;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    return-object v0
.end method

.method static synthetic blacklist access$2600(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;
    .param p1, "x1"    # Z
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Z
    .param p4, "x4"    # Ljava/lang/String;

    .line 169
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCarrierName(ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic blacklist access$2700(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/subscription/SubscriptionManagerService;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    return-object v0
.end method

.method static synthetic blacklist access$300(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Landroid/util/SparseArray;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRegStateManagers:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic blacklist access$400(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method static synthetic blacklist access$500(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method static synthetic blacklist access$600(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method static synthetic blacklist access$700(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method static synthetic blacklist access$800(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method static synthetic blacklist access$900(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;)Lcom/android/internal/telephony/CommandsInterface;
    .registers 2
    .param p0, "x0"    # Lcom/mediatek/internal/telephony/MtkServiceStateTracker;

    .line 169
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    return-object v0
.end method

.method private blacklist broadcastLocatedPlmnChanged(Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p1, "old_Plmn"    # Ljava/lang/String;
    .param p2, "plmn"    # Ljava/lang/String;

    .line 1270
    const-string v0, "updateLocatedPlmn: countryCodeForMcc error"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "updateLocatedPlmn(),previous plmn= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " ,update to: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1271
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.mediatek.intent.action.LOCATED_PLMN_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1272
    .local v1, "intent":Landroid/content/Intent;
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_39

    .line 1273
    const/high16 v2, 0x20000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1275
    :cond_39
    const-string v2, "android.telephony.extra.PLMN"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1277
    const-string v2, ""

    const-string v3, "iso"

    if-eqz p2, :cond_88

    .line 1280
    const/4 v4, 0x0

    const/4 v5, 0x3

    :try_start_46
    invoke-virtual {p2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 1281
    .local v4, "mcc":I
    invoke-static {v4}, Lcom/android/internal/telephony/MccTable;->countryCodeForMcc(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    :try_end_55
    .catch Ljava/lang/NumberFormatException; {:try_start_46 .. :try_end_55} :catch_6f
    .catch Ljava/lang/StringIndexOutOfBoundsException; {:try_start_46 .. :try_end_55} :catch_56

    .line 1288
    goto :goto_8b

    .line 1285
    .end local v4    # "mcc":I
    :catch_56
    move-exception v4

    .line 1286
    .local v4, "ex":Ljava/lang/StringIndexOutOfBoundsException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 1287
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1288
    .end local v4    # "ex":Ljava/lang/StringIndexOutOfBoundsException;
    goto :goto_8b

    .line 1282
    :catch_6f
    move-exception v4

    .line 1283
    .local v4, "ex":Ljava/lang/NumberFormatException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 1284
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1288
    .end local v4    # "ex":Ljava/lang/NumberFormatException;
    goto :goto_8b

    .line 1290
    :cond_88
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1293
    :goto_8b
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v0

    invoke-static {v1, v0}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 1294
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 1295
    return-void
.end method

.method private static blacklist getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "id"    # I
    .param p2, "desireLongName"    # Z

    .line 2145
    packed-switch p1, :pswitch_data_6e

    .line 2172
    const-string v0, ""

    return-object v0

    .line 2166
    :pswitch_6
    if-eqz p2, :cond_14

    .line 2167
    const v0, 0x805002b

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2169
    :cond_14
    const v0, 0x805002c

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2160
    :pswitch_20
    if-eqz p2, :cond_2e

    .line 2161
    const v0, 0x8050063

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2163
    :cond_2e
    const v0, 0x8050064

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2153
    :pswitch_3a
    if-eqz p2, :cond_48

    .line 2154
    const v0, 0x805001e

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2156
    :cond_48
    const v0, 0x8050025

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2147
    :pswitch_54
    if-eqz p2, :cond_62

    .line 2148
    const v0, 0x805001d

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 2150
    :cond_62
    const v0, 0x8050024

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_data_6e
    .packed-switch 0x1
        :pswitch_54
        :pswitch_3a
        :pswitch_20
        :pswitch_6
    .end packed-switch
.end method

.method private final blacklist getImsServiceState()I
    .registers 3

    .line 1716
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1717
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_11

    .line 1718
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    return v1

    .line 1720
    :cond_11
    const/4 v1, 0x1

    return v1
.end method

.method private static final blacklist isChinaTelecomMvno(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Z
    .registers 9
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "subId"    # I
    .param p2, "numeric"    # Ljava/lang/String;
    .param p3, "mvnoOperName"    # Ljava/lang/String;

    .line 1920
    const/4 v0, 0x0

    .line 1921
    .local v0, "isChinaTelecomMvno":Z
    const-string v1, ""

    .line 1923
    .local v1, "ctName":Ljava/lang/String;
    invoke-static {p0}, Landroid/telephony/TelephonyManager;->from(Landroid/content/Context;)Landroid/telephony/TelephonyManager;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/telephony/TelephonyManager;->getSimOperatorName(I)Ljava/lang/String;

    move-result-object v2

    .line 1924
    .local v2, "simCarrierName":Ljava/lang/String;
    const-string v3, ""

    invoke-virtual {v3, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15

    .line 1925
    const/4 v0, 0x1

    goto :goto_2c

    .line 1926
    :cond_15
    const-string v4, "20404"

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_25

    const-string v4, "45403"

    invoke-virtual {v4, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2c

    .line 1927
    :cond_25
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2c

    .line 1928
    const/4 v0, 0x1

    .line 1930
    :cond_2c
    :goto_2c
    return v0
.end method

.method private static final blacklist isCnSharedPlmn(Ljava/lang/String;)Z
    .registers 11
    .param p0, "numeric"    # Ljava/lang/String;

    .line 2209
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_36

    const-string v0, "460"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_10

    goto :goto_36

    .line 2212
    :cond_10
    const-string v8, "46060"

    const-string v9, "46061"

    const-string v2, "46021"

    const-string v3, "46022"

    const-string v4, "46031"

    const-string v5, "46032"

    const-string v6, "46050"

    const-string v7, "46051"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v0

    .line 2213
    .local v0, "cnSharePlmns":[Ljava/lang/String;
    array-length v2, v0

    move v3, v1

    :goto_26
    if-ge v3, v2, :cond_35

    aget-object v4, v0, v3

    .line 2214
    .local v4, "item":Ljava/lang/String;
    invoke-virtual {v4, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_32

    .line 2215
    const/4 v1, 0x1

    return v1

    .line 2213
    .end local v4    # "item":Ljava/lang/String;
    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_26

    .line 2218
    :cond_35
    return v1

    .line 2210
    .end local v0    # "cnSharePlmns":[Ljava/lang/String;
    :cond_36
    :goto_36
    return v1
.end method

.method private final blacklist isConcurrentVoiceAndDataAllowedForIwlan()Z
    .registers 3

    .line 1216
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1217
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getRilDataRadioTechnology()I

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_1a

    .line 1218
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getImsServiceState()I

    move-result v0

    if-nez v0, :cond_1a

    .line 1219
    const/4 v0, 0x1

    return v0

    .line 1221
    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method private final blacklist isConcurrentVoiceAndDataAllowedForVolte()Z
    .registers 2

    .line 1706
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1707
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getRilDataRadioTechnology()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/ServiceState;->isPsOnlyTech(I)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1708
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getImsServiceState()I

    move-result v0

    if-nez v0, :cond_1c

    .line 1709
    const/4 v0, 0x1

    return v0

    .line 1711
    :cond_1c
    const/4 v0, 0x0

    return v0
.end method

.method protected static final blacklist lookupCnSharingOperatorName(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "plmn"    # Ljava/lang/String;
    .param p2, "desireLongName"    # Z

    .line 2178
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_148

    const-string v0, "460"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_148

    .line 2181
    :cond_11
    const-string v0, "46050"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x3

    const/4 v3, 0x1

    const-string v4, "-"

    if-eqz v0, :cond_3b

    .line 2182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v3, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2183
    invoke-static {p0, v2, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2182
    return-object v0

    .line 2184
    :cond_3b
    const-string v0, "46051"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v5, 0x4

    if-eqz v0, :cond_62

    .line 2185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v5, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2186
    invoke-static {p0, v2, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2185
    return-object v0

    .line 2187
    :cond_62
    const-string v0, "46021"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_88

    .line 2188
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v2, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2189
    invoke-static {p0, v3, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2188
    return-object v0

    .line 2190
    :cond_88
    const-string v0, "46022"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v6, 0x2

    if-eqz v0, :cond_af

    .line 2191
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v6, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2192
    invoke-static {p0, v3, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2191
    return-object v0

    .line 2193
    :cond_af
    const-string v0, "46031"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 2194
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v3, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2195
    invoke-static {p0, v6, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2194
    return-object v0

    .line 2196
    :cond_d5
    const-string v0, "46032"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_fb

    .line 2197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v5, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2198
    invoke-static {p0, v6, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2197
    return-object v0

    .line 2199
    :cond_fb
    const-string v0, "46060"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_121

    .line 2200
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v2, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2201
    invoke-static {p0, v5, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2200
    return-object v0

    .line 2202
    :cond_121
    const-string v0, "46061"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_147

    .line 2203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0, v6, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2204
    invoke-static {p0, v5, p2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCnOpName(Landroid/content/Context;IZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2203
    return-object v0

    .line 2206
    :cond_147
    return-object v1

    .line 2179
    :cond_148
    :goto_148
    return-object v1
.end method

.method protected static final blacklist lookupOperatorName(Landroid/content/Context;ILjava/lang/String;Z)Ljava/lang/String;
    .registers 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "subId"    # I
    .param p2, "numeric"    # Ljava/lang/String;
    .param p3, "desireLongName"    # Z

    .line 1878
    move-object v0, p2

    .line 1879
    .local v0, "defaultName":Ljava/lang/String;
    const/4 v1, 0x0

    .line 1880
    .local v1, "operName":Ljava/lang/String;
    const/4 v2, 0x0

    .line 1883
    .local v2, "isChinaTelecomMvno":Z
    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v3

    invoke-static {v3}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v3

    .line 1884
    .local v3, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v3, :cond_1a

    .line 1886
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByPattern(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1889
    invoke-static {p0, p1, p2, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isChinaTelecomMvno(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)Z

    move-result v2

    goto :goto_32

    .line 1891
    :cond_1a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "lookupOperatorName getPhone null subid="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "MTKSST"

    invoke-static {v5, v4}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1895
    :goto_32
    if-nez v1, :cond_38

    .line 1896
    invoke-static {p0, p2, p3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->lookupCnSharingOperatorName(Landroid/content/Context;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    .line 1900
    :cond_38
    if-eqz v1, :cond_3c

    if-eqz v2, :cond_44

    .line 1901
    :cond_3c
    invoke-static {}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getInstance()Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;

    move-result-object v4

    invoke-virtual {v4, p2, p3, p0, p1}, Lcom/mediatek/internal/telephony/uicc/MtkSpnOverride;->getSpnByNumeric(Ljava/lang/String;ZLandroid/content/Context;I)Ljava/lang/String;

    move-result-object v1

    .line 1906
    :cond_44
    if-nez v1, :cond_48

    move-object v4, v0

    goto :goto_49

    :cond_48
    move-object v4, v1

    :goto_49
    return-object v4
.end method

.method private blacklist onFemtoCellInfoResult(Landroid/os/AsyncResult;)V
    .registers 12
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 1480
    const/4 v0, 0x0

    .line 1482
    .local v0, "isCsgCell":I
    iget-object v1, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_227

    iget-object v1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v1, :cond_b

    goto/16 :goto_227

    .line 1485
    :cond_b
    iget-object v1, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, [Ljava/lang/String;

    .line 1487
    .local v1, "info":[Ljava/lang/String;
    array-length v2, v1

    if-lez v2, :cond_22c

    .line 1488
    const/4 v2, 0x0

    aget-object v3, v1, v2

    if-eqz v3, :cond_3f

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_3f

    .line 1489
    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtocellDomain:I

    .line 1490
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onFemtoCellInfo: mFemtocellDomain set to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtocellDomain:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1493
    :cond_3f
    const/4 v2, 0x3

    aget-object v3, v1, v2

    if-eqz v3, :cond_68

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_68

    .line 1494
    aget-object v2, v1, v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtoPlmn:Ljava/lang/String;

    .line 1495
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onFemtoCellInfo: mFemtoPlmn set to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtoPlmn:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1498
    :cond_68
    const/4 v2, 0x4

    aget-object v3, v1, v2

    if-eqz v3, :cond_91

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_91

    .line 1499
    aget-object v2, v1, v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtoAct:Ljava/lang/String;

    .line 1500
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onFemtoCellInfo: mFemtoAct set to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtoAct:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1503
    :cond_91
    const/4 v2, 0x5

    aget-object v3, v1, v2

    if-eqz v3, :cond_a4

    aget-object v3, v1, v2

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_a4

    .line 1504
    aget-object v2, v1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1506
    :cond_a4
    iput v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIsFemtocell:I

    .line 1507
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onFemtoCellInfo: domain= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtocellDomain:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ",isCsgCell= "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1509
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v2, :cond_13d

    .line 1510
    const/4 v4, 0x6

    aget-object v5, v1, v4

    if-eqz v5, :cond_f5

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_f5

    .line 1511
    aget-object v4, v1, v4

    iput-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCsgId:Ljava/lang/String;

    .line 1512
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onFemtoCellInfo: mCsgId set to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCsgId:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1515
    :cond_f5
    const/16 v4, 0x8

    aget-object v5, v1, v4

    if-eqz v5, :cond_135

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_135

    .line 1516
    new-instance v3, Ljava/lang/String;

    aget-object v5, v1, v4

    invoke-static {v5}, Lcom/android/internal/telephony/uicc/IccUtils;->hexStringToBytes(Ljava/lang/String;)[B

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/lang/String;-><init>([B)V

    iput-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    .line 1517
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "onFemtoCellInfo: mHhbName set from "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-object v4, v1, v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    goto :goto_146

    .line 1519
    :cond_135
    iput-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    .line 1520
    const-string v3, "onFemtoCellInfo: mHhbName is not available ,set to null"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    goto :goto_146

    .line 1523
    :cond_13d
    iput-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCsgId:Ljava/lang/String;

    .line 1524
    iput-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    .line 1525
    const-string v3, "onFemtoCellInfo: csgId and hnbName are cleared"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1528
    :goto_146
    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.telephony.action.SERVICE_PROVIDERS_UPDATED"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1529
    .local v3, "intent":Landroid/content/Intent;
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v4

    invoke-static {v3, v4}, Landroid/telephony/SubscriptionManager;->putPhoneIdAndSubIdExtra(Landroid/content/Intent;I)V

    .line 1531
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v4

    invoke-virtual {v4}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v4

    if-ne v4, v2, :cond_165

    .line 1532
    const/high16 v2, 0x20000000

    invoke-virtual {v3, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1535
    :cond_165
    const-string v2, "android.telephony.extra.SHOW_SPN"

    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCurShowSpn:Z

    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1536
    const-string v2, "android.telephony.extra.SPN"

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCurSpn:Ljava/lang/String;

    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1537
    const-string v2, "android.telephony.extra.SHOW_PLMN"

    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCurShowPlmn:Z

    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1538
    const-string v2, "android.telephony.extra.PLMN"

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCurPlmn:Ljava/lang/String;

    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1540
    const-string v2, "hnbName"

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1541
    const-string v2, "csgId"

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCsgId:Ljava/lang/String;

    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1542
    const-string v2, "domain"

    iget v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtocellDomain:I

    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1544
    const-string v2, "femtocell"

    iget v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIsFemtocell:I

    invoke-virtual {v3, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1546
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v4, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 1548
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v2

    .line 1549
    .local v2, "phoneId":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCurPlmn:Ljava/lang/String;

    .line 1550
    .local v4, "plmn":Ljava/lang/String;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    const-string v6, " - "

    if-nez v5, :cond_1df

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCsgId:Ljava/lang/String;

    if-eqz v5, :cond_1df

    .line 1551
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1552
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCsgId:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_207

    .line 1553
    :cond_1df
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    if-eqz v5, :cond_207

    .line 1554
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1555
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1557
    :cond_207
    :goto_207
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v5

    .line 1558
    .local v5, "subId":I
    invoke-static {v5}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v6

    if-eqz v6, :cond_22c

    .line 1559
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSubscriptionManagerService:Lcom/android/internal/telephony/subscription/SubscriptionManagerService;

    iget-boolean v7, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCurShowPlmn:Z

    iget-boolean v8, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCurShowSpn:Z

    iget-object v9, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCurSpn:Ljava/lang/String;

    .line 1560
    invoke-virtual {p0, v7, v4, v8, v9}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCarrierName(ZLjava/lang/String;ZLjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Landroid/text/TextUtils;->emptyIfNull(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1559
    invoke-virtual {v6, v5, v7}, Lcom/android/internal/telephony/subscription/SubscriptionManagerService;->setCarrierName(ILjava/lang/String;)V

    goto :goto_22c

    .line 1483
    .end local v1    # "info":[Ljava/lang/String;
    .end local v2    # "phoneId":I
    .end local v3    # "intent":Landroid/content/Intent;
    .end local v4    # "plmn":Ljava/lang/String;
    .end local v5    # "subId":I
    :cond_227
    :goto_227
    const-string v1, "onFemtoCellInfo exception"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 1565
    :cond_22c
    :goto_22c
    return-void
.end method

.method private blacklist onModulationInfoReceived(Landroid/os/AsyncResult;)V
    .registers 7
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 1585
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_43

    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v0, :cond_9

    goto :goto_43

    .line 1590
    :cond_9
    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, [I

    .line 1591
    .local v0, "info":[I
    const/4 v1, 0x0

    aget v1, v0, v1

    .line 1592
    .local v1, "modulation":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[onModulationInfoReceived] modulation:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1594
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.mediatek.intent.action.ACTION_NOTIFY_MODULATION_INFO"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1595
    .local v2, "intent":Landroid/content/Intent;
    const/high16 v3, 0x20000000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1596
    const-string v3, "modulation_info"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1598
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v3

    sget-object v4, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v3, v2, v4}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    goto :goto_48

    .line 1586
    .end local v0    # "info":[I
    .end local v1    # "modulation":I
    .end local v2    # "intent":Landroid/content/Intent;
    :cond_43
    :goto_43
    const-string v0, "onModulationInfoReceived exception"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 1600
    :goto_48
    return-void
.end method

.method private blacklist onNetworkEventReceived(Landroid/os/AsyncResult;)V
    .registers 6
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 1568
    iget-object v0, p1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_45

    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v0, :cond_9

    goto :goto_45

    .line 1573
    :cond_9
    iget-object v0, p1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, [I

    const/4 v1, 0x1

    aget v0, v0, v1

    .line 1574
    .local v0, "nwEventType":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[onNetworkEventReceived] event_type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1576
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.mediatek.intent.action.ACTION_NETWORK_EVENT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1577
    .local v1, "intent":Landroid/content/Intent;
    const/high16 v2, 0x20000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1578
    add-int/lit8 v2, v0, 0x1

    const-string v3, "eventType"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1580
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v2, v1, v3}, Landroid/content/Context;->sendStickyBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    goto :goto_4a

    .line 1569
    .end local v0    # "nwEventType":I
    .end local v1    # "intent":Landroid/content/Intent;
    :cond_45
    :goto_45
    const-string v0, "onNetworkEventReceived exception"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 1582
    :goto_4a
    return-void
.end method

.method private blacklist onPsNetworkStateChangeResult(Landroid/os/AsyncResult;)V
    .registers 32
    .param p1, "ar"    # Landroid/os/AsyncResult;

    .line 1009
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    .line 1011
    .local v2, "operator_plmn":Ljava/lang/String;
    iget-object v3, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v3, :cond_15b

    iget-object v3, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v3, :cond_f

    goto/16 :goto_15b

    .line 1014
    :cond_f
    iget-object v3, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v3, [I

    .line 1015
    .local v3, "info":[I
    array-length v4, v3

    const/4 v5, 0x5

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v8, 0x1

    if-ge v4, v6, :cond_32

    .line 1018
    aget v4, v3, v8

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    .line 1019
    if-eqz v2, :cond_2d

    .line 1020
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v4, v5, :cond_2d

    .line 1021
    invoke-direct {v0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->updateLocatedPlmn(Ljava/lang/String;)V

    goto/16 :goto_160

    .line 1023
    :cond_2d
    invoke-direct {v0, v7}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->updateLocatedPlmn(Ljava/lang/String;)V

    goto/16 :goto_160

    .line 1025
    :cond_32
    array-length v4, v3

    const/4 v9, 0x7

    if-ne v4, v9, :cond_155

    .line 1036
    const/4 v4, 0x0

    aget v9, v3, v4

    const/4 v10, 0x4

    if-ne v9, v10, :cond_45

    .line 1039
    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    check-cast v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v4, v7}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyMtkFakeServiceStateChanged(Landroid/telephony/ServiceState;)V

    goto/16 :goto_160

    .line 1040
    :cond_45
    aget v9, v3, v4

    if-eq v9, v8, :cond_5d

    .line 1042
    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    check-cast v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v4, v7}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyMtkFakeServiceStateChanged(Landroid/telephony/ServiceState;)V

    .line 1043
    iget-object v4, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    iget-object v5, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/GsmCdmaPhone;->getServiceState()Landroid/telephony/ServiceState;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/internal/telephony/GsmCdmaPhone;->notifyServiceStateChanged(Landroid/telephony/ServiceState;)V

    goto/16 :goto_160

    .line 1045
    :cond_5d
    const/4 v7, 0x0

    .line 1046
    .local v7, "isCs":Z
    new-instance v9, Landroid/telephony/ServiceState;

    invoke-direct {v9}, Landroid/telephony/ServiceState;-><init>()V

    .line 1047
    .local v9, "fakeSS":Landroid/telephony/ServiceState;
    aget v11, v3, v8

    .line 1048
    invoke-static {v11}, Landroid/telephony/ServiceState;->rilRadioTechnologyToNetworkType(I)I

    move-result v11

    .line 1049
    .local v11, "networkType":I
    aget v12, v3, v8

    const/4 v13, 0x3

    if-eq v12, v13, :cond_74

    aget v12, v3, v8

    const/16 v13, 0x10

    if-ne v12, v13, :cond_75

    .line 1051
    :cond_74
    const/4 v7, 0x1

    .line 1053
    :cond_75
    const/16 v12, 0x13

    if-ne v11, v12, :cond_7b

    .line 1054
    const/16 v11, 0xd

    .line 1057
    :cond_7b
    new-instance v26, Landroid/telephony/NetworkRegistrationInfo;

    .line 1060
    if-eqz v7, :cond_83

    aget v12, v3, v4

    move v15, v12

    goto :goto_84

    :cond_83
    move v15, v4

    .line 1061
    :goto_84
    if-eqz v7, :cond_89

    move/from16 v16, v11

    goto :goto_8b

    :cond_89
    move/from16 v16, v4

    :goto_8b
    const/16 v24, 0x0

    const/16 v25, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x1

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const-string v21, ""

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v12, v26

    invoke-direct/range {v12 .. v25}, Landroid/telephony/NetworkRegistrationInfo;-><init>(IIIIIZLjava/util/List;Landroid/telephony/CellIdentity;Ljava/lang/String;ZIII)V

    .line 1071
    .local v12, "networkVoiceRegState":Landroid/telephony/NetworkRegistrationInfo;
    invoke-virtual {v12}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v13

    .line 1072
    .local v13, "voiceRegistrationState":I
    invoke-virtual {v0, v13}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->regCodeToServiceState(I)I

    move-result v14

    invoke-virtual {v9, v14}, Landroid/telephony/ServiceState;->setVoiceRegState(I)V

    .line 1073
    invoke-virtual {v9, v12}, Landroid/telephony/ServiceState;->addNetworkRegistrationInfo(Landroid/telephony/NetworkRegistrationInfo;)V

    .line 1075
    new-instance v14, Landroid/telephony/NetworkRegistrationInfo;

    .line 1079
    if-nez v7, :cond_bb

    aget v15, v3, v4

    move/from16 v18, v15

    goto :goto_bd

    :cond_bb
    move/from16 v18, v4

    .line 1080
    :goto_bd
    if-nez v7, :cond_c2

    move/from16 v19, v11

    goto :goto_c4

    :cond_c2
    move/from16 v19, v4

    .line 1087
    :goto_c4
    aget v10, v3, v10

    if-ne v10, v8, :cond_cb

    move/from16 v26, v8

    goto :goto_cd

    :cond_cb
    move/from16 v26, v4

    .line 1088
    :goto_cd
    aget v5, v3, v5

    const/4 v10, 0x2

    if-ne v5, v10, :cond_d5

    move/from16 v27, v8

    goto :goto_d7

    :cond_d5
    move/from16 v27, v4

    .line 1089
    :goto_d7
    aget v5, v3, v6

    if-ne v5, v8, :cond_de

    move/from16 v28, v8

    goto :goto_e0

    :cond_de
    move/from16 v28, v4

    :goto_e0
    new-instance v5, Landroid/telephony/LteVopsSupportInfo;

    invoke-direct {v5, v8, v8}, Landroid/telephony/LteVopsSupportInfo;-><init>(II)V

    const/16 v16, 0x2

    const/16 v17, 0x1

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const-string v24, ""

    const/16 v25, 0x0

    move-object v15, v14

    move-object/from16 v29, v5

    invoke-direct/range {v15 .. v29}, Landroid/telephony/NetworkRegistrationInfo;-><init>(IIIIIZLjava/util/List;Landroid/telephony/CellIdentity;Ljava/lang/String;IZZZLandroid/telephony/VopsSupportInfo;)V

    move-object v5, v14

    .line 1092
    .local v5, "networkDataRegState":Landroid/telephony/NetworkRegistrationInfo;
    invoke-virtual {v5}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v6

    .line 1093
    .local v6, "dataRegistrationState":I
    invoke-virtual {v0, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->regCodeToServiceState(I)I

    move-result v8

    .line 1094
    .local v8, "serviceState":I
    invoke-virtual {v9, v8}, Landroid/telephony/ServiceState;->setDataRegState(I)V

    .line 1095
    invoke-virtual {v9, v5}, Landroid/telephony/ServiceState;->addNetworkRegistrationInfo(Landroid/telephony/NetworkRegistrationInfo;)V

    .line 1096
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "broadcast fakeSS:"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1097
    iget-object v10, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    check-cast v10, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v10, v9}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyMtkFakeServiceStateChanged(Landroid/telephony/ServiceState;)V

    .line 1098
    invoke-virtual {v9}, Landroid/telephony/ServiceState;->getDataNetworkType()I

    move-result v10

    .line 1099
    .local v10, "display_type":I
    if-nez v10, :cond_131

    invoke-virtual {v9}, Landroid/telephony/ServiceState;->getVoiceNetworkType()I

    move-result v10

    .line 1100
    :cond_131
    new-instance v14, Landroid/telephony/TelephonyDisplayInfo;

    invoke-direct {v14, v10, v4}, Landroid/telephony/TelephonyDisplayInfo;-><init>(II)V

    move-object v4, v14

    .line 1103
    .local v4, "displayInfo":Landroid/telephony/TelephonyDisplayInfo;
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "broadcast fakeSS: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1104
    iget-object v14, v0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    check-cast v14, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v14, v4}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->notifyDisplayInfoChanged(Landroid/telephony/TelephonyDisplayInfo;)V

    .line 1105
    .end local v4    # "displayInfo":Landroid/telephony/TelephonyDisplayInfo;
    .end local v5    # "networkDataRegState":Landroid/telephony/NetworkRegistrationInfo;
    .end local v6    # "dataRegistrationState":I
    .end local v7    # "isCs":Z
    .end local v8    # "serviceState":I
    .end local v9    # "fakeSS":Landroid/telephony/ServiceState;
    .end local v10    # "display_type":I
    .end local v11    # "networkType":I
    .end local v12    # "networkVoiceRegState":Landroid/telephony/NetworkRegistrationInfo;
    .end local v13    # "voiceRegistrationState":I
    goto :goto_160

    .line 1107
    :cond_155
    const-string v4, "onPsNetworkStateChangeResult wrong size"

    invoke-virtual {v0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    goto :goto_160

    .line 1012
    .end local v3    # "info":[I
    :cond_15b
    :goto_15b
    const-string v3, "onPsNetworkStateChangeResult exception"

    invoke-virtual {v0, v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 1110
    :goto_160
    return-void
.end method

.method private blacklist updateLocatedPlmn(Ljava/lang/String;)V
    .registers 6
    .param p1, "plmn"    # Ljava/lang/String;

    .line 1298
    const/4 v0, 0x0

    .line 1299
    .local v0, "subT":Ljava/lang/Thread;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    if-nez v1, :cond_7

    if-nez p1, :cond_1b

    :cond_7
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    if-eqz v1, :cond_d

    if-eqz p1, :cond_1b

    :cond_d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    if-eqz v1, :cond_28

    if-eqz p1, :cond_28

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    .line 1301
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    .line 1303
    :cond_1b
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    .line 1304
    .local v1, "old_plmn":Ljava/lang/String;
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$2;

    invoke-direct {v3, p0, v1, p1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$2;-><init>(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    move-object v0, v2

    .line 1310
    .end local v1    # "old_plmn":Ljava/lang/String;
    :cond_28
    iput-object p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    .line 1312
    if-eqz v0, :cond_2f

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1313
    :cond_2f
    return-void
.end method

.method private blacklist updatePLMN(ZLjava/lang/String;ZLjava/lang/String;)V
    .registers 12
    .param p1, "showPlmn"    # Z
    .param p2, "plmn"    # Ljava/lang/String;
    .param p3, "showSpn"    # Z
    .param p4, "spn"    # Ljava/lang/String;

    .line 269
    new-instance v6, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;-><init>(Lcom/mediatek/internal/telephony/MtkServiceStateTracker;ZLjava/lang/String;ZLjava/lang/String;)V

    .line 270
    .local v0, "mtkplmn":Lcom/mediatek/internal/telephony/MtkServiceStateTracker$MtkPlmn;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandler:Landroid/os/Handler;

    const/16 v2, 0x79

    invoke-virtual {p0, v2, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 271
    return-void
.end method

.method private blacklist updateSsOperatorName(Landroid/telephony/ServiceState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p1, "ss"    # Landroid/telephony/ServiceState;
    .param p2, "strOperatorLong"    # Ljava/lang/String;
    .param p3, "strOperatorShort"    # Ljava/lang/String;
    .param p4, "operatorNumeric"    # Ljava/lang/String;

    .line 1317
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, p3, v0}, Landroid/telephony/ServiceState;->setOperatorName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1318
    const/4 v0, 0x2

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v0

    .line 1321
    .local v0, "nri_ps":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v0, :cond_27

    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v2

    if-eqz v2, :cond_27

    .line 1322
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v2

    .line 1323
    .local v2, "ps_cell":Landroid/telephony/CellIdentity;
    invoke-virtual {v2, p2}, Landroid/telephony/CellIdentity;->setOperatorAlphaLong(Ljava/lang/String;)V

    .line 1324
    invoke-virtual {v2, p3}, Landroid/telephony/CellIdentity;->setOperatorAlphaShort(Ljava/lang/String;)V

    .line 1325
    new-instance v3, Landroid/telephony/NetworkRegistrationInfo;

    invoke-direct {v3, v0}, Landroid/telephony/NetworkRegistrationInfo;-><init>(Landroid/telephony/NetworkRegistrationInfo;)V

    .line 1326
    .local v3, "new_nri_ps":Landroid/telephony/NetworkRegistrationInfo;
    invoke-virtual {p1, v3}, Landroid/telephony/ServiceState;->addNetworkRegistrationInfo(Landroid/telephony/NetworkRegistrationInfo;)V

    .line 1328
    .end local v2    # "ps_cell":Landroid/telephony/CellIdentity;
    .end local v3    # "new_nri_ps":Landroid/telephony/NetworkRegistrationInfo;
    :cond_27
    invoke-virtual {p1, v1, v1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v1

    .line 1331
    .local v1, "nri_cs":Landroid/telephony/NetworkRegistrationInfo;
    if-eqz v1, :cond_45

    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v2

    if-eqz v2, :cond_45

    .line 1332
    invoke-virtual {v1}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v2

    .line 1333
    .local v2, "cs_cell":Landroid/telephony/CellIdentity;
    invoke-virtual {v2, p2}, Landroid/telephony/CellIdentity;->setOperatorAlphaLong(Ljava/lang/String;)V

    .line 1334
    invoke-virtual {v2, p3}, Landroid/telephony/CellIdentity;->setOperatorAlphaShort(Ljava/lang/String;)V

    .line 1335
    new-instance v3, Landroid/telephony/NetworkRegistrationInfo;

    invoke-direct {v3, v1}, Landroid/telephony/NetworkRegistrationInfo;-><init>(Landroid/telephony/NetworkRegistrationInfo;)V

    .line 1336
    .local v3, "new_nri_cs":Landroid/telephony/NetworkRegistrationInfo;
    invoke-virtual {p1, v3}, Landroid/telephony/ServiceState;->addNetworkRegistrationInfo(Landroid/telephony/NetworkRegistrationInfo;)V

    .line 1338
    .end local v2    # "cs_cell":Landroid/telephony/CellIdentity;
    .end local v3    # "new_nri_cs":Landroid/telephony/NetworkRegistrationInfo;
    :cond_45
    return-void
.end method

.method private blacklist updateTurboPLMN()V
    .registers 3

    .line 264
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->updatePLMN(ZLjava/lang/String;ZLjava/lang/String;)V

    .line 265
    return-void
.end method


# virtual methods
.method protected final blacklist IsInternationalRoamingException(Ljava/lang/String;)Z
    .registers 11
    .param p1, "operatorNumeric"    # Ljava/lang/String;

    .line 1603
    const-string v0, "mtk_carrier_international_roaming_exception_list_strings"

    .line 1606
    .local v0, "carrierConfig":Ljava/lang/String;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1607
    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "carrier_config"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CarrierConfigManager;

    .line 1608
    .local v1, "configManager":Landroid/telephony/CarrierConfigManager;
    const/4 v2, 0x0

    const-string v3, "MTKSST"

    if-nez v1, :cond_1b

    .line 1609
    const-string v4, "Carrier config service is not available"

    invoke-static {v3, v4}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1610
    return v2

    .line 1613
    :cond_1b
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v4

    .line 1614
    .local v4, "b":Landroid/os/PersistableBundle;
    if-nez v4, :cond_44

    .line 1615
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Can\'t get the config. subId = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v6}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1616
    return v2

    .line 1619
    :cond_44
    invoke-virtual {v4, v0}, Landroid/os/PersistableBundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    .line 1620
    .local v5, "operatorRoamingException":[Ljava/lang/String;
    if-nez v5, :cond_6b

    .line 1621
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " is not available. subId = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1622
    invoke-virtual {v7}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 1621
    invoke-static {v3, v6}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1623
    return v2

    .line 1626
    :cond_6b
    new-instance v6, Ljava/util/HashSet;

    .line 1627
    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 1629
    .local v6, "internationalRoamingSet":Ljava/util/HashSet;, "Ljava/util/HashSet<Ljava/lang/String;>;"
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "For subId = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v8}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", international roaming exceptions are "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 1631
    invoke-virtual {v6}, Ljava/util/HashSet;->toArray()[Ljava/lang/Object;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", operatorNumeric = "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1629
    invoke-static {v3, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1636
    invoke-virtual {v6, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ca

    .line 1637
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " in list."

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1638
    const/4 v2, 0x1

    return v2

    .line 1641
    :cond_ca
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " is not in list."

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1642
    return v2
.end method

.method public blacklist dispose()V
    .registers 3

    .line 693
    invoke-super {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->dispose()V

    .line 695
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mMtkIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 696
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForPsNetworkStateChanged(Landroid/os/Handler;)V

    .line 697
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandlerThread:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 698
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForNetworkEvent(Landroid/os/Handler;)V

    .line 699
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForModulation(Landroid/os/Handler;)V

    .line 700
    const-string v0, "ro.vendor.mtk_femto_cell_support"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 701
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForFemtoCellInfo(Landroid/os/Handler;)V

    .line 703
    :cond_3d
    return-void
.end method

.method protected blacklist extendShowSpn(Z)Z
    .registers 4
    .param p1, "origin"    # Z

    .line 1788
    move v0, p1

    .line 1791
    .local v0, "showSpn":Z
    if-eqz v0, :cond_12

    :try_start_3
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    invoke-interface {v1}, Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;->allowSpnDisplayed()Z

    move-result v1
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_9} :catch_d

    if-eqz v1, :cond_12

    const/4 v1, 0x1

    goto :goto_13

    .line 1792
    :catch_d
    move-exception v1

    .line 1793
    .local v1, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v1}, Ljava/lang/RuntimeException;->printStackTrace()V

    goto :goto_15

    .line 1791
    .end local v1    # "e":Ljava/lang/RuntimeException;
    :cond_12
    const/4 v1, 0x0

    :goto_13
    move v0, v1

    .line 1794
    nop

    .line 1796
    :goto_15
    return v0
.end method

.method protected blacklist extendSpnDisplayIntent(Landroid/content/Intent;)V
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;

    .line 2085
    const-string v0, "hnbName"

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mHhbName:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2086
    const-string v0, "csgId"

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCsgId:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2087
    const-string v0, "domain"

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtocellDomain:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2089
    const-string v0, "femtocell"

    iget v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIsFemtocell:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2092
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2c

    .line 2093
    const/high16 v0, 0x20000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2095
    :cond_2c
    return-void
.end method

.method protected blacklist extendSpnDisplayNameData(Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;)Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;
    .registers 13
    .param p1, "origin"    # Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;

    .line 1984
    invoke-virtual {p1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;->getSpn()Ljava/lang/String;

    move-result-object v0

    .line 1985
    .local v0, "spn":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;->getDataSpn()Ljava/lang/String;

    move-result-object v1

    .line 1986
    .local v1, "dataSpn":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;->shouldShowSpn()Z

    move-result v2

    .line 1987
    .local v2, "showSpn":Z
    invoke-virtual {p1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;->getPlmn()Ljava/lang/String;

    move-result-object v3

    .line 1988
    .local v3, "plmn":Ljava/lang/String;
    invoke-virtual {p1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;->shouldShowPlmn()Z

    move-result v4

    .line 1989
    .local v4, "showPlmn":Z
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v5}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v5

    if-eqz v5, :cond_64

    .line 1991
    :try_start_1c
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1992
    invoke-virtual {v7}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v7

    .line 1991
    invoke-interface {v5, v3, v6, v7}, Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;->onUpdateSpnDisplay(Ljava/lang/String;Landroid/telephony/ServiceState;I)Ljava/lang/String;

    move-result-object v5
    :try_end_2a
    .catch Ljava/lang/RuntimeException; {:try_start_1c .. :try_end_2a} :catch_2c

    move-object v3, v5

    .line 1995
    goto :goto_30

    .line 1993
    :catch_2c
    move-exception v5

    .line 1994
    .local v5, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v5}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 1997
    .end local v5    # "e":Ljava/lang/RuntimeException;
    :goto_30
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v5

    if-eqz v5, :cond_42

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1998
    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v5

    if-eqz v5, :cond_42

    .line 1999
    const/4 v0, 0x0

    .line 2000
    const/4 v2, 0x0

    .line 2005
    :cond_42
    :try_start_42
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    invoke-interface {v5}, Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;->allowSpnDisplayed()Z

    move-result v5

    if-nez v5, :cond_52

    .line 2006
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_4e
    .catch Ljava/lang/RuntimeException; {:try_start_42 .. :try_end_4e} :catch_53

    if-nez v5, :cond_52

    .line 2007
    const/4 v2, 0x0

    .line 2008
    const/4 v0, 0x0

    .line 2013
    :cond_52
    goto :goto_57

    .line 2011
    :catch_53
    move-exception v5

    .line 2012
    .restart local v5    # "e":Ljava/lang/RuntimeException;
    invoke-virtual {v5}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 2017
    .end local v5    # "e":Ljava/lang/RuntimeException;
    :goto_57
    if-nez v4, :cond_11e

    if-nez v2, :cond_11e

    .line 2018
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_11e

    .line 2019
    const/4 v4, 0x1

    goto/16 :goto_11e

    .line 2024
    :cond_64
    iget-boolean v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mEmergencyOnly:Z

    const/4 v6, 0x1

    if-eqz v5, :cond_85

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v5}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v5

    if-ne v5, v6, :cond_85

    .line 2025
    const-string v5, "updateSpnDisplay:phone show emergency call only, mEmergencyOnly = true"

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->logv(Ljava/lang/String;)V

    .line 2026
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v5

    .line 2027
    const v7, 0x1040379

    invoke-virtual {v5, v7}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2031
    :cond_85
    const-string v0, ""

    .line 2032
    const/4 v2, 0x0

    .line 2035
    :try_start_88
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    invoke-interface {v5}, Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;->allowSpnDisplayed()Z

    move-result v5

    const/4 v7, 0x3

    const/4 v8, 0x0

    if-eqz v5, :cond_e5

    .line 2036
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getCarrierNameDisplayBitmask(Landroid/telephony/ServiceState;)I

    move-result v5

    .line 2037
    .local v5, "rule":I
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getServiceProviderName()Ljava/lang/String;

    move-result-object v9

    move-object v0, v9

    .line 2038
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_b9

    and-int/lit8 v9, v5, 0x1

    if-ne v9, v6, :cond_b9

    iget-object v9, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 2041
    invoke-virtual {v9}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v9

    if-eq v9, v7, :cond_b9

    iget-object v9, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 2042
    invoke-virtual {v9}, Landroid/telephony/ServiceState;->getRoaming()Z

    move-result v9

    if-nez v9, :cond_b9

    move v9, v6

    goto :goto_ba

    :cond_b9
    move v9, v8

    :goto_ba
    move v2, v9

    .line 2043
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[CDMA]updateSpnDisplay: rule="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", spn="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", showSpn="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p0, v9}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->logv(Ljava/lang/String;)V

    .line 2049
    .end local v5    # "rule":I
    :cond_e5
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_ec

    move v8, v6

    :cond_ec
    move v4, v8

    .line 2052
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    invoke-interface {v5}, Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;->allowSpnDisplayed()Z

    move-result v5

    if-eqz v5, :cond_119

    .line 2053
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v5

    if-eq v5, v7, :cond_117

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 2054
    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v5

    if-eq v5, v6, :cond_117

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 2055
    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getRoaming()Z

    move-result v5

    if-nez v5, :cond_117

    .line 2056
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5
    :try_end_111
    .catch Ljava/lang/RuntimeException; {:try_start_88 .. :try_end_111} :catch_11a

    if-eqz v5, :cond_114

    goto :goto_117

    .line 2060
    :cond_114
    const/4 v2, 0x1

    .line 2061
    const/4 v4, 0x0

    goto :goto_119

    .line 2057
    :cond_117
    :goto_117
    const/4 v2, 0x0

    .line 2058
    const/4 v4, 0x1

    .line 2067
    :cond_119
    :goto_119
    goto :goto_11e

    .line 2065
    :catch_11a
    move-exception v5

    .line 2066
    .local v5, "e":Ljava/lang/RuntimeException;
    invoke-virtual {v5}, Ljava/lang/RuntimeException;->printStackTrace()V

    .line 2069
    .end local v5    # "e":Ljava/lang/RuntimeException;
    :cond_11e
    :goto_11e
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v5}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isCnSharedPlmn(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_12d

    if-eqz v4, :cond_12d

    .line 2070
    const/4 v2, 0x0

    .line 2073
    :cond_12d
    new-instance v5, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;

    invoke-direct {v5}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;-><init>()V

    .line 2074
    invoke-virtual {v5, v0}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;->setSpn(Ljava/lang/String;)Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;

    move-result-object v5

    .line 2075
    invoke-virtual {v5, v1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;->setDataSpn(Ljava/lang/String;)Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;

    move-result-object v5

    .line 2076
    invoke-virtual {v5, v2}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;->setShowSpn(Z)Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;

    move-result-object v5

    .line 2077
    invoke-virtual {v5, v3}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;->setPlmn(Ljava/lang/String;)Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;

    move-result-object v5

    .line 2078
    invoke-virtual {v5, v4}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;->setShowPlmn(Z)Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;

    move-result-object v5

    .line 2079
    invoke-virtual {v5}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData$Builder;->build()Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;

    move-result-object v5

    .line 2073
    return-object v5
.end method

.method public blacklist getFemtoAct()Ljava/lang/String;
    .registers 2

    .line 1475
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtoAct:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getFemtoCsgId()Ljava/lang/String;
    .registers 2

    .line 1465
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCsgId:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getFemtoPlmn()Ljava/lang/String;
    .registers 2

    .line 1470
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mFemtoPlmn:Ljava/lang/String;

    return-object v0
.end method

.method public blacklist getLac()I
    .registers 2

    .line 1979
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getLacFromServiceState(Landroid/telephony/ServiceState;)I

    move-result v0

    return v0
.end method

.method public blacklist getLacFromServiceState(Landroid/telephony/ServiceState;)I
    .registers 6
    .param p1, "ss"    # Landroid/telephony/ServiceState;

    .line 1960
    invoke-static {p1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getPrioritizedCellIdentities(Landroid/telephony/ServiceState;)Ljava/util/List;

    move-result-object v0

    .line 1961
    .local v0, "prioritizedCids":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/CellIdentity;>;"
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1962
    const/4 v1, 0x0

    goto :goto_13

    :cond_c
    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/CellIdentity;

    .line 1963
    .local v1, "id":Landroid/telephony/CellIdentity;
    :goto_13
    if-nez v1, :cond_17

    const/4 v2, -0x1

    return v2

    .line 1964
    :cond_17
    const/4 v2, -0x1

    .line 1965
    .local v2, "lac":I
    invoke-virtual {v1}, Landroid/telephony/CellIdentity;->getType()I

    move-result v3

    packed-switch v3, :pswitch_data_4e

    :pswitch_1f
    goto :goto_47

    .line 1970
    :pswitch_20
    move-object v3, v1

    check-cast v3, Landroid/telephony/CellIdentityNr;

    invoke-virtual {v3}, Landroid/telephony/CellIdentityNr;->getTac()I

    move-result v2

    goto :goto_47

    .line 1968
    :pswitch_28
    move-object v3, v1

    check-cast v3, Landroid/telephony/CellIdentityTdscdma;

    invoke-virtual {v3}, Landroid/telephony/CellIdentityTdscdma;->getLac()I

    move-result v2

    goto :goto_47

    .line 1967
    :pswitch_30
    move-object v3, v1

    check-cast v3, Landroid/telephony/CellIdentityWcdma;

    invoke-virtual {v3}, Landroid/telephony/CellIdentityWcdma;->getLac()I

    move-result v2

    goto :goto_47

    .line 1969
    :pswitch_38
    move-object v3, v1

    check-cast v3, Landroid/telephony/CellIdentityLte;

    invoke-virtual {v3}, Landroid/telephony/CellIdentityLte;->getTac()I

    move-result v2

    goto :goto_47

    .line 1966
    :pswitch_40
    move-object v3, v1

    check-cast v3, Landroid/telephony/CellIdentityGsm;

    invoke-virtual {v3}, Landroid/telephony/CellIdentityGsm;->getLac()I

    move-result v2

    .line 1973
    :goto_47
    const v3, 0x7fffffff

    if-ne v2, v3, :cond_4d

    const/4 v2, -0x1

    .line 1975
    :cond_4d
    return v2

    :pswitch_data_4e
    .packed-switch 0x1
        :pswitch_40
        :pswitch_1f
        :pswitch_38
        :pswitch_30
        :pswitch_28
        :pswitch_20
    .end packed-switch
.end method

.method public blacklist getLocatedPlmn()Ljava/lang/String;
    .registers 2

    .line 1265
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    return-object v0
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 11
    .param p1, "msg"    # Landroid/os/Message;

    .line 711
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "received event "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->logv(Ljava/lang/String;)V

    .line 712
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_1bc

    .line 857
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_1bb

    .line 820
    :sswitch_24
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mAccessNetworksManager:Lcom/android/internal/telephony/data/AccessNetworksManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/data/AccessNetworksManager;->isAnyApnOnIwlan()Z

    move-result v0

    .line 821
    .local v0, "isIwlanPreferred":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "EVENT_IWLAN_PREFERRED_CHANGED: isIwlanPreferred = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 822
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    if-eqz v1, :cond_1bb

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->isIwlanPreferred()Z

    move-result v1

    if-eq v0, v1, :cond_1bb

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    aget v1, v1, v2

    if-nez v1, :cond_1bb

    .line 825
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->pollStateInternal(Z)V

    goto/16 :goto_1bb

    .line 714
    .end local v0    # "isIwlanPreferred":Z
    :sswitch_57
    const-string v0, "EVENT_RECHECK_NRM_STATUS trigger pollState"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 715
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->pollStateInternal(Z)V

    .line 716
    goto/16 :goto_1bb

    .line 766
    :sswitch_61
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 767
    .local v0, "ar":Landroid/os/AsyncResult;
    if-eqz v0, :cond_97

    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v1, :cond_97

    .line 768
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 769
    .local v1, "id":Ljava/lang/Integer;
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/16 v4, 0x67

    if-ne v3, v4, :cond_95

    .line 770
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v3

    if-eqz v3, :cond_90

    .line 771
    const-string v3, "EVENT_SIM_OPL_LOADED: EVENT_OPL5G"

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 772
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {p0, v3, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->refreshSpn(Landroid/telephony/ServiceState;Z)Z

    move-result v2

    if-eqz v2, :cond_95

    .line 773
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->pollState()V

    goto :goto_95

    .line 776
    :cond_90
    const-string v2, "EVENT_SIM_OPL_LOADED should not be here"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 779
    .end local v1    # "id":Ljava/lang/Integer;
    :cond_95
    :goto_95
    goto/16 :goto_1bb

    .line 780
    :cond_97
    const-string v1, "EVENT_SIM_OPL_LOADED obj is null"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 782
    goto/16 :goto_1bb

    .line 738
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_9e
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_1bb

    .line 739
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 740
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->onModulationInfoReceived(Landroid/os/AsyncResult;)V

    goto/16 :goto_1bb

    .line 732
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_af
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_1bb

    .line 733
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 734
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->onNetworkEventReceived(Landroid/os/AsyncResult;)V

    goto/16 :goto_1bb

    .line 727
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_c0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 728
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->onPsNetworkStateChangeResult(Landroid/os/AsyncResult;)V

    .line 729
    goto/16 :goto_1bb

    .line 745
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_c9
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 746
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->onFemtoCellInfoResult(Landroid/os/AsyncResult;)V

    .line 747
    goto/16 :goto_1bb

    .line 785
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_d2
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/AsyncResult;

    .line 786
    .restart local v0    # "ar":Landroid/os/AsyncResult;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isTurboSSAlive()Z

    move-result v1

    if-eqz v1, :cond_f1

    .line 787
    const-string v1, "Skip PHYSICAL_CHANNEL_CONFIG Because Turbo SS Alive"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 788
    iget-object v1, v0, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v1, :cond_f0

    .line 789
    iget-object v1, v0, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    .line 790
    .local v1, "list":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/PhysicalChannelConfig;>;"
    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLastPhysicalChannelConfigList:Ljava/util/List;

    .line 791
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v2, v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->notifyPhysicalChannelConfig(Ljava/util/List;)V

    .line 793
    .end local v1    # "list":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/PhysicalChannelConfig;>;"
    :cond_f0
    return-void

    .line 795
    :cond_f1
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->handleMessage(Landroid/os/Message;)V

    .line 796
    goto/16 :goto_1bb

    .line 830
    .end local v0    # "ar":Landroid/os/AsyncResult;
    :sswitch_f6
    const-string v0, "EVENT_ALL_DATA_DISCONNECTED"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 831
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPendingRadioPowerOffAfterDataOff:Z

    if-nez v0, :cond_100

    return-void

    .line 832
    :cond_100
    const/4 v0, 0x1

    .line 833
    .local v0, "areAllDataDisconnectedOnAllPhones":Z
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v1

    array-length v3, v1

    move v4, v2

    :goto_107
    if-ge v4, v3, :cond_140

    aget-object v5, v1, v4

    .line 834
    .local v5, "phone":Lcom/android/internal/telephony/Phone;
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 835
    invoke-virtual {v6}, Lcom/android/internal/telephony/GsmCdmaPhone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v6

    check-cast v6, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 836
    .local v6, "mtkDnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    if-nez v6, :cond_116

    .line 837
    return-void

    .line 839
    :cond_116
    invoke-virtual {v6}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->areAllDataDisconnectedExceptIms()Z

    move-result v7

    if-eqz v7, :cond_122

    .line 840
    iget-object v7, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDataDisconnectedCallback:Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;

    invoke-virtual {v6, v7}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->unregisterDataNetworkControllerCallback(Lcom/android/internal/telephony/data/DataNetworkController$DataNetworkControllerCallback;)V

    goto :goto_13d

    .line 842
    :cond_122
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Still waiting for all data disconnected on phone: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 843
    invoke-virtual {v5}, Lcom/android/internal/telephony/Phone;->getSubId()I

    move-result v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 842
    invoke-virtual {p0, v7}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 844
    const/4 v0, 0x0

    .line 833
    .end local v5    # "phone":Lcom/android/internal/telephony/Phone;
    .end local v6    # "mtkDnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    :goto_13d
    add-int/lit8 v4, v4, 0x1

    goto :goto_107

    .line 847
    :cond_140
    if-eqz v0, :cond_1bb

    .line 848
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPendingRadioPowerOffAfterDataOff:Z

    .line 849
    const/16 v1, 0x26

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->removeMessages(I)V

    .line 850
    const-string v1, "Data disconnected for all phones, turn radio off now."

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 851
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hangupAndPowerOff()V

    goto :goto_1bb

    .line 816
    .end local v0    # "areAllDataDisconnectedOnAllPhones":Z
    :sswitch_152
    const-string v0, "EVENT_CHANGE_IMS_STATE: no action"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 817
    goto :goto_1bb

    .line 800
    :sswitch_158
    const/4 v0, 0x0

    .line 801
    .local v0, "cellInfo":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/CellInfo;>;"
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_16f

    .line 802
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 805
    .local v1, "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    const/4 v3, 0x0

    if-eqz v2, :cond_169

    .line 806
    iput-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLastCellInfoList:Ljava/util/List;

    goto :goto_16f

    .line 807
    :cond_169
    iget-object v2, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-nez v2, :cond_16f

    .line 808
    iput-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLastCellInfoList:Ljava/util/List;

    .line 812
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :cond_16f
    :goto_16f
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->handleMessage(Landroid/os/Message;)V

    .line 814
    .end local v0    # "cellInfo":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/CellInfo;>;"
    goto :goto_1bb

    .line 718
    :sswitch_173
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_186

    .line 719
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {p0, v0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->refreshSpn(Landroid/telephony/ServiceState;Z)Z

    move-result v0

    if-eqz v0, :cond_186

    .line 720
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->pollState()V

    .line 723
    :cond_186
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->handleMessage(Landroid/os/Message;)V

    .line 724
    goto :goto_1bb

    .line 751
    :sswitch_18a
    const-string v0, "handle EVENT_RADIO_STATE_CHANGED"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 752
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_1a8

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 753
    invoke-interface {v0}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v0

    if-ne v0, v1, :cond_1a8

    .line 754
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCdmaSSM:Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;

    invoke-virtual {v0}, Lcom/android/internal/telephony/cdma/CdmaSubscriptionSourceManager;->getCdmaSubscriptionSource()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->handleCdmaSubscriptionSource(I)V

    .line 759
    :cond_1a8
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    move-result-object v0

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDesiredPowerState:Z

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    .line 761
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->pollStateInternal(Z)V

    .line 762
    nop

    .line 860
    :cond_1bb
    :goto_1bb
    return-void

    :sswitch_data_1bc
    .sparse-switch
        0x1 -> :sswitch_18a
        0x10 -> :sswitch_173
        0x2b -> :sswitch_158
        0x2c -> :sswitch_158
        0x2d -> :sswitch_152
        0x31 -> :sswitch_f6
        0x32 -> :sswitch_18a
        0x37 -> :sswitch_d2
        0x66 -> :sswitch_c9
        0x67 -> :sswitch_c0
        0x68 -> :sswitch_af
        0x69 -> :sswitch_9e
        0x77 -> :sswitch_61
        0x7b -> :sswitch_57
        0x7d -> :sswitch_24
    .end sparse-switch
.end method

.method protected blacklist handlePollStateResultMessage(ILandroid/os/AsyncResult;)V
    .registers 8
    .param p1, "what"    # I
    .param p2, "ar"    # Landroid/os/AsyncResult;

    .line 864
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/ServiceStateTracker;->handlePollStateResultMessage(ILandroid/os/AsyncResult;)V

    .line 865
    packed-switch p1, :pswitch_data_c0

    goto/16 :goto_be

    .line 879
    :pswitch_8
    iget-object v0, p2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Landroid/telephony/NetworkRegistrationInfo;

    .line 880
    .local v0, "networkRegState":Landroid/telephony/NetworkRegistrationInfo;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mServiceStateTrackerExt:Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 882
    invoke-virtual {v0}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v3

    invoke-virtual {v3}, Landroid/telephony/CellIdentity;->getType()I

    move-result v3

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    .line 883
    invoke-virtual {v4}, Landroid/telephony/ServiceState;->getArfcnRsrpBoost()I

    move-result v4

    .line 880
    invoke-interface {v1, v2, v3, v4}, Lcom/mediatek/internal/telephony/IServiceStateTrackerExt;->modifyRsrpThresholdsForRsrpBoost(Landroid/os/PersistableBundle;II)Z

    move-result v1

    if-eqz v1, :cond_be

    .line 884
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "need update signal strength\'s level after the rsrpBoost changed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    .line 885
    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getArfcnRsrpBoost()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 884
    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 886
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSignalStrengthController()Lcom/android/internal/telephony/SignalStrengthController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/internal/telephony/SignalStrengthController;->getSignalStrength()Landroid/telephony/SignalStrength;

    move-result-object v1

    .line 887
    .local v1, "ss":Landroid/telephony/SignalStrength;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "old:{level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", raw:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Landroid/telephony/SignalStrength;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "}"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 888
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCarrierConfig:Landroid/os/PersistableBundle;

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    invoke-virtual {v1, v2, v4}, Landroid/telephony/SignalStrength;->updateLevel(Landroid/os/PersistableBundle;Landroid/telephony/ServiceState;)V

    .line 889
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "new:{level: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Landroid/telephony/SignalStrength;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 890
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSignalStrengthController()Lcom/android/internal/telephony/SignalStrengthController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/SignalStrengthController;->notifySignalStrength()V

    .line 891
    .end local v1    # "ss":Landroid/telephony/SignalStrength;
    goto :goto_be

    .line 872
    .end local v0    # "networkRegState":Landroid/telephony/NetworkRegistrationInfo;
    :pswitch_a7
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-nez v0, :cond_be

    iget v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRoamingIndicator:I

    if-nez v0, :cond_be

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    .line 873
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v0

    if-eqz v0, :cond_be

    .line 874
    const/4 v0, 0x1

    iput v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRoamingIndicator:I

    .line 897
    :cond_be
    :goto_be
    return-void

    nop

    :pswitch_data_c0
    .packed-switch 0x4
        :pswitch_a7
        :pswitch_8
    .end packed-switch
.end method

.method protected blacklist hangupAndPowerOff()V
    .registers 4

    .line 1449
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isInCall()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1450
    :cond_10
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaPhone;->mCT:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCallTracker;->mRingingCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->hangupIfAlive()V

    .line 1451
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaPhone;->mCT:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCallTracker;->mBackgroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->hangupIfAlive()V

    .line 1452
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaPhone;->mCT:Lcom/android/internal/telephony/GsmCdmaCallTracker;

    iget-object v0, v0, Lcom/android/internal/telephony/GsmCdmaCallTracker;->mForegroundCall:Lcom/android/internal/telephony/GsmCdmaCall;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaCall;->hangupIfAlive()V

    .line 1456
    :cond_2b
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHangupAllImsCall()V

    .line 1458
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lcom/mediatek/internal/telephony/RadioManager;->sendRequestBeforeSetRadioPower(ZI)V

    .line 1460
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    const/16 v2, 0x36

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lcom/android/internal/telephony/CommandsInterface;->setRadioPower(ZLandroid/os/Message;)V

    .line 1461
    return-void
.end method

.method public blacklist hasPendingRadioPowerOff()Z
    .registers 2

    .line 1864
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPendingRadioPowerOffAfterDataOff:Z

    return v0
.end method

.method protected blacklist hasSetRoamingType(Landroid/telephony/ServiceState;)Z
    .registers 3
    .param p1, "currentServiceState"    # Landroid/telephony/ServiceState;

    .line 1185
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->setRoamingType(Landroid/telephony/ServiceState;)V

    .line 1186
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist isConcurrentVoiceAndDataAllowed()Z
    .registers 5

    .line 1227
    invoke-super {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->isConcurrentVoiceAndDataAllowed()Z

    move-result v0

    .line 1228
    .local v0, "allowed":Z
    if-nez v0, :cond_40

    .line 1229
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1d

    .line 1231
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isConcurrentVoiceAndDataAllowedForVolte()Z

    move-result v1

    if-eqz v1, :cond_16

    .line 1232
    return v2

    .line 1236
    :cond_16
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isConcurrentVoiceAndDataAllowedForIwlan()Z

    move-result v1

    if-eqz v1, :cond_40

    .line 1237
    return v2

    .line 1239
    :cond_1d
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeCdma()Z

    move-result v1

    if-nez v1, :cond_40

    .line 1244
    const-string v1, "ro.vendor.mtk_c2k_lte_mode"

    const/4 v3, 0x0

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_39

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1245
    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getRilDataRadioTechnology()I

    move-result v1

    const/16 v3, 0xe

    if-ne v1, v3, :cond_39

    .line 1246
    return v2

    .line 1250
    :cond_39
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isConcurrentVoiceAndDataAllowedForVolte()Z

    move-result v1

    if-eqz v1, :cond_40

    .line 1251
    return v2

    .line 1256
    :cond_40
    return v0
.end method

.method protected blacklist isEriEnabledForCdmaLtePhone(Z)Z
    .registers 3
    .param p1, "isSubscriptionFromRuim"    # Z

    .line 1783
    xor-int/lit8 v0, p1, 0x1

    return v0
.end method

.method protected blacklist isOperatorConsideredNonRoaming(Landroid/telephony/ServiceState;)Z
    .registers 4
    .param p1, "s"    # Landroid/telephony/ServiceState;

    .line 1727
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->isOperatorConsideredNonRoaming(Landroid/telephony/ServiceState;)Z

    move-result v0

    .line 1728
    .local v0, "result":Z
    if-eqz v0, :cond_b

    .line 1729
    const-string v1, "isOperatorConsideredNonRoaming true"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1731
    :cond_b
    return v0
.end method

.method protected blacklist isOperatorConsideredRoaming(Landroid/telephony/ServiceState;)Z
    .registers 11
    .param p1, "s"    # Landroid/telephony/ServiceState;

    .line 1736
    const/4 v0, 0x0

    .line 1739
    .local v0, "result":Z
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getSimOperatorNumericForPhoneEx(I)[Ljava/lang/String;

    move-result-object v1

    .line 1740
    .local v1, "opeartors":[Ljava/lang/String;
    const/4 v2, 0x0

    if-eqz v1, :cond_15

    aget-object v3, v1, v2

    goto :goto_17

    :cond_15
    const-string v3, ""

    .line 1741
    .local v3, "simNumeric":Ljava/lang/String;
    :goto_17
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isOperatorConsideredRoaming simNumeric  = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1743
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v4

    .line 1745
    .local v4, "operatorNumeric":Ljava/lang/String;
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_6c

    .line 1746
    const/4 v5, 0x3

    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const-string v7, "404"

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    const-string v8, "405"

    if-nez v6, :cond_50

    .line 1747
    invoke-virtual {v3, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6c

    .line 1748
    :cond_50
    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_6c

    .line 1749
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6a

    .line 1750
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6c

    .line 1751
    :cond_6a
    const/4 v0, 0x1

    goto :goto_70

    .line 1753
    :cond_6c
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->isOperatorConsideredRoaming(Landroid/telephony/ServiceState;)Z

    move-result v0

    .line 1755
    :goto_70
    if-eqz v0, :cond_77

    .line 1756
    const-string v2, "isOperatorConsideredRoaming true"

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1758
    :cond_77
    return v0
.end method

.method public blacklist isTurboSSAlive()Z
    .registers 2

    .line 655
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIsTurboSSAlive:Z

    return v0
.end method

.method protected blacklist log(Ljava/lang/String;)V
    .registers 6
    .param p1, "s"    # Ljava/lang/String;

    .line 975
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    const-string v1, "] "

    const-string v2, "MTKSST"

    if-eqz v0, :cond_31

    .line 976
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[GsmSST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_82

    .line 977
    :cond_31
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeCdma()Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 978
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[CdmaSST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_82

    .line 980
    :cond_5e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[CdmaLteSST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 982
    :goto_82
    return-void
.end method

.method protected blacklist loge(Ljava/lang/String;)V
    .registers 6
    .param p1, "s"    # Ljava/lang/String;

    .line 986
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    const-string v1, "] "

    const-string v2, "MTKSST"

    if-eqz v0, :cond_31

    .line 987
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[GsmSST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_82

    .line 988
    :cond_31
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeCdma()Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 989
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[CdmaSST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_82

    .line 991
    :cond_5e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[CdmaLteSST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 993
    :goto_82
    return-void
.end method

.method protected blacklist logv(Ljava/lang/String;)V
    .registers 6
    .param p1, "s"    # Ljava/lang/String;

    .line 997
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v0

    const-string v1, "] "

    const-string v2, "MTKSST"

    if-eqz v0, :cond_31

    .line 998
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[GsmSST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_82

    .line 999
    :cond_31
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeCdma()Z

    move-result v0

    if-eqz v0, :cond_5e

    .line 1000
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[CdmaSST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_82

    .line 1002
    :cond_5e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[CdmaLteSST"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/android/telephony/Rlog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1004
    :goto_82
    return-void
.end method

.method protected blacklist mtkAreAllDataDisconnected(Lcom/android/internal/telephony/Phone;)Z
    .registers 6
    .param p1, "phone"    # Lcom/android/internal/telephony/Phone;

    .line 1801
    const/4 v0, 0x1

    .line 1802
    .local v0, "ret":Z
    nop

    .line 1803
    invoke-virtual {p1}, Lcom/android/internal/telephony/Phone;->getDataNetworkController()Lcom/android/internal/telephony/data/DataNetworkController;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;

    .line 1804
    .local v1, "mtkDnc":Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;
    if-eqz v1, :cond_e

    .line 1805
    invoke-virtual {v1}, Lcom/mediatek/internal/telephony/data/MtkDataNetworkController;->areAllDataDisconnectedExceptIms()Z

    move-result v0

    .line 1807
    :cond_e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mtkAreAllDataDisconnected: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1809
    return v0
.end method

.method protected blacklist mtkHangupAllImsCall()V
    .registers 5

    .line 1935
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getImsPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1936
    .local v0, "imsPhone":Lcom/android/internal/telephony/Phone;
    if-eqz v0, :cond_70

    .line 1937
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isWifiCallingEnabled()Z

    move-result v1

    if-eqz v1, :cond_12

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDeviceShuttingDown:Z

    if-eqz v1, :cond_70

    .line 1938
    :cond_12
    const/4 v1, 0x0

    .line 1939
    .local v1, "sendNetworkCoverage":Z
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCarrierConfig:Landroid/os/PersistableBundle;

    .line 1940
    const-string v3, "mtk_send_network_coverage_lost"

    invoke-virtual {v2, v3}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    .line 1941
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "hangupAndPowerOff: sendNetworkCoverage = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1942
    if-eqz v1, :cond_56

    .line 1943
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;

    const/16 v3, 0x3f1

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;->hangupIfAlive(I)V

    .line 1945
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;->hangupIfAlive(I)V

    .line 1947
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v2

    check-cast v2, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;

    invoke-virtual {v2, v3}, Lcom/mediatek/internal/telephony/imsphone/MtkImsPhoneCall;->hangupIfAlive(I)V

    .line 1949
    const-string v2, "hangupAndPowerOff: RJIO: hangup VoLTE call."

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    goto :goto_70

    .line 1951
    :cond_56
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getForegroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Call;->hangupIfAlive()V

    .line 1952
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getBackgroundCall()Lcom/android/internal/telephony/Call;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Call;->hangupIfAlive()V

    .line 1953
    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getRingingCall()Lcom/android/internal/telephony/Call;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/internal/telephony/Call;->hangupIfAlive()V

    .line 1954
    const-string v2, "hangupAndPowerOff: hangup VoLTE call."

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1957
    .end local v1    # "sendNetworkCoverage":Z
    :cond_70
    :goto_70
    return-void
.end method

.method protected blacklist needDiscardCurrentPollStateResult(Landroid/telephony/ServiceState;)Z
    .registers 9
    .param p1, "currentServiceState"    # Landroid/telephony/ServiceState;

    .line 923
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_11

    .line 924
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v0

    if-nez v0, :cond_f

    goto :goto_11

    :cond_f
    move v0, v1

    goto :goto_12

    :cond_11
    :goto_11
    move v0, v2

    .line 925
    .local v0, "in_service":Z
    :goto_12
    nop

    .line 926
    const/4 v3, 0x2

    invoke-virtual {p1, v3, v3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v3

    .line 928
    .local v3, "wlanPsNri":Landroid/telephony/NetworkRegistrationInfo;
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 929
    invoke-interface {v4}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v4

    if-nez v4, :cond_32

    .line 930
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getRilDataRadioTechnology()I

    move-result v4

    const/16 v5, 0x12

    if-eq v4, v5, :cond_30

    if-eqz v3, :cond_32

    .line 932
    invoke-virtual {v3}, Landroid/telephony/NetworkRegistrationInfo;->isInService()Z

    move-result v4

    if-eqz v4, :cond_32

    :cond_30
    move v4, v2

    goto :goto_33

    :cond_32
    move v4, v1

    .line 933
    .local v4, "radioOffwithIwlan":Z
    :goto_33
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v5

    .line 934
    .local v5, "oper":Ljava/lang/String;
    if-nez v0, :cond_3f

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_47

    :cond_3f
    if-ne v0, v2, :cond_5b

    .line 935
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_5b

    :cond_47
    if-nez v4, :cond_5b

    iget-boolean v6, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hasPendingPollState:Z

    if-eqz v6, :cond_5b

    .line 938
    const-string v6, "Temporary service state, need restart PollState"

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 939
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hasPendingPollState:Z

    .line 940
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->cancelPollState()V

    .line 941
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->pollState()V

    .line 942
    return v2

    .line 944
    :cond_5b
    return v1
.end method

.method protected blacklist needSkipDetachNotifyWhenUpdatingPhoneType()Z
    .registers 5

    .line 660
    const/4 v0, 0x0

    .line 661
    .local v0, "skipDetachNotify":Z
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    if-eqz v1, :cond_27

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    if-eqz v1, :cond_27

    .line 663
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 664
    invoke-virtual {v1}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v1

    const-string v2, "vendor.ril.mtk_hvolte_indicator"

    const-string v3, "0"

    invoke-static {v1, v2, v3}, Landroid/telephony/TelephonyManager;->getTelephonyProperty(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 666
    if-eqz v0, :cond_27

    .line 667
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->once_pollState_done:Z

    .line 668
    const-string v1, "hvolte register, skip notify detach registrants and don\'t reset mSS"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 671
    :cond_27
    return v0
.end method

.method protected blacklist onPollStateResultError(Lcom/android/internal/telephony/CommandException$Error;)V
    .registers 3
    .param p1, "error"    # Lcom/android/internal/telephony/CommandException$Error;

    .line 911
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hasPendingPollState:Z

    if-eqz v0, :cond_f

    .line 912
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hasPendingPollState:Z

    .line 913
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->pollState()V

    .line 914
    const-string v0, "handlePollStateResult trigger pending pollState()"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->loge(Ljava/lang/String;)V

    .line 916
    :cond_f
    return-void
.end method

.method protected blacklist onServiceStateChangeNotified(Landroid/telephony/ServiceState;ZZ)V
    .registers 16
    .param p1, "newSS"    # Landroid/telephony/ServiceState;
    .param p2, "hasVoiceRegStateChanged"    # Z
    .param p3, "anyDataRegChanged"    # Z

    .line 1192
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mOldSS:Landroid/telephony/ServiceState;

    .line 1193
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getVoiceRoamingType()I

    move-result v0

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceRoamingType()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_10

    move v0, v3

    goto :goto_11

    :cond_10
    move v0, v2

    .line 1194
    .local v0, "hasVoiceRoamingTypeChanged":Z
    :goto_11
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mOldSS:Landroid/telephony/ServiceState;

    .line 1195
    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getDataRoamingType()I

    move-result v1

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getDataRoamingType()I

    move-result v4

    if-eq v1, v4, :cond_1e

    move v2, v3

    :cond_1e
    move v1, v2

    .line 1197
    .local v1, "hasDataRoamingTypeChanged":Z
    if-nez p2, :cond_27

    if-nez p3, :cond_27

    if-nez v0, :cond_27

    if-eqz v1, :cond_5d

    .line 1199
    :cond_27
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    move-object v4, v2

    check-cast v4, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1200
    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v5

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v6

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1201
    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getVoiceRoamingType()I

    move-result v7

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getDataRoamingType()I

    move-result v8

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1202
    invoke-virtual {v2, v3, v3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v2

    .line 1204
    invoke-virtual {v2}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v9

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1205
    const/4 v10, 0x2

    invoke-virtual {v2, v10, v3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v2

    .line 1207
    invoke-virtual {v2}, Landroid/telephony/NetworkRegistrationInfo;->getNetworkRegistrationState()I

    move-result v10

    .line 1199
    const/4 v11, 0x0

    invoke-virtual/range {v4 .. v11}, Lcom/mediatek/internal/telephony/MtkRIL;->setServiceStateToModem(IIIIIILandroid/os/Message;)V

    .line 1210
    :cond_5d
    return-void
.end method

.method protected blacklist onUpdateIccAvailability()V
    .registers 7

    .line 1763
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 1764
    .local v0, "oldUiccApplication":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    .line 1766
    .local v1, "oldRecords":Lcom/android/internal/telephony/uicc/IccRecords;
    invoke-super {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->onUpdateIccAvailability()V

    .line 1769
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mUiccApplication:Lcom/android/internal/telephony/uicc/UiccCardApplication;

    .line 1770
    .local v2, "newUiccApplication":Lcom/android/internal/telephony/uicc/UiccCardApplication;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIccRecords:Lcom/android/internal/telephony/uicc/IccRecords;

    .line 1771
    .local v3, "newRecords":Lcom/android/internal/telephony/uicc/IccRecords;
    if-eq v0, v2, :cond_22

    .line 1772
    if-eqz v1, :cond_12

    .line 1773
    invoke-virtual {v1, p0}, Lcom/android/internal/telephony/uicc/IccRecords;->unregisterForRecordsEvents(Landroid/os/Handler;)V

    .line 1775
    :cond_12
    if-eqz v3, :cond_22

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v4

    if-eqz v4, :cond_22

    .line 1776
    const/16 v4, 0x77

    const/4 v5, 0x0

    invoke-virtual {v3, p0, v4, v5}, Lcom/android/internal/telephony/uicc/IccRecords;->registerForRecordsEvents(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1779
    :cond_22
    return-void
.end method

.method protected blacklist pollStateDone()V
    .registers 6

    .line 1152
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    iput-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mOldSS:Landroid/telephony/ServiceState;

    .line 1153
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->once_pollState_done:Z

    .line 1155
    invoke-super {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->pollStateDone()V

    .line 1158
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIsTurboSSAlive:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_18

    .line 1159
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mIsTurboSSAlive:Z

    .line 1160
    new-instance v1, Landroid/telephony/ServiceState;

    invoke-direct {v1}, Landroid/telephony/ServiceState;-><init>()V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSS:Landroid/telephony/ServiceState;

    .line 1164
    :cond_18
    const/4 v1, 0x0

    .line 1165
    .local v1, "isMtkSSInService":Z
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v3, v0}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfoListForTransportType(I)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_23
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/NetworkRegistrationInfo;

    .line 1167
    .local v3, "nri":Landroid/telephony/NetworkRegistrationInfo;
    invoke-virtual {v3}, Landroid/telephony/NetworkRegistrationInfo;->isRegistered()Z

    move-result v4

    or-int/2addr v1, v4

    .line 1168
    .end local v3    # "nri":Landroid/telephony/NetworkRegistrationInfo;
    goto :goto_23

    .line 1169
    :cond_35
    if-eqz v1, :cond_52

    .line 1170
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mLocatedPlmn:Ljava/lang/String;

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    .line 1171
    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_52

    .line 1172
    :cond_49
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mSS:Landroid/telephony/ServiceState;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->updateLocatedPlmn(Ljava/lang/String;)V

    .line 1175
    :cond_52
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hasPendingPollState:Z

    if-eqz v0, :cond_5b

    .line 1176
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hasPendingPollState:Z

    .line 1177
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->pollState()V

    .line 1180
    :cond_5b
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSignalStrengthController()Lcom/android/internal/telephony/SignalStrengthController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/SignalStrengthController;->notifySignalStrength()V

    .line 1181
    return-void
.end method

.method protected blacklist pollStateInternal(Z)V
    .registers 8
    .param p1, "modemTriggered"    # Z

    .line 1114
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRegStateManagers:Landroid/util/SparseArray;

    .line 1115
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/telephony/NetworkRegistrationManager;

    .line 1116
    invoke-virtual {v0}, Lcom/android/internal/telephony/NetworkRegistrationManager;->isServiceConnected()Z

    move-result v0

    .line 1118
    .local v0, "connected":Z
    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRegStateManagers:Landroid/util/SparseArray;

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v2, :cond_19

    move v2, v1

    goto :goto_1a

    :cond_19
    move v2, v3

    .line 1119
    .local v2, "support_ap_iwlan":I
    :goto_1a
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "pollState: modemTriggered="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", mPollingContext="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1120
    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    if-eqz v5, :cond_38

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    aget v5, v5, v3

    goto :goto_39

    :cond_38
    const/4 v5, -0x1

    :goto_39
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", RadioState="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 1121
    invoke-interface {v5}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", connected="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", support_ap_iwlan="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1119
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1125
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    if-eqz v4, :cond_97

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 1126
    invoke-interface {v4}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v4

    if-ne v4, v1, :cond_97

    .line 1128
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v4}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v4

    if-eqz v4, :cond_84

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    aget v4, v4, v3

    add-int/lit8 v5, v2, 0x4

    if-eq v4, v5, :cond_94

    :cond_84
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1129
    invoke-virtual {v4}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v4

    if-nez v4, :cond_97

    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    aget v3, v4, v3

    add-int/lit8 v4, v2, 0x3

    if-ne v3, v4, :cond_97

    .line 1130
    :cond_94
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hasPendingPollState:Z

    .line 1131
    return-void

    .line 1135
    :cond_97
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v3}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v3

    if-ne v3, v1, :cond_b9

    .line 1136
    new-array v1, v1, [I

    iput-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPollingContext:[I

    .line 1138
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandler:Landroid/os/Handler;

    const/16 v3, 0x7b

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 1140
    if-nez v0, :cond_b9

    .line 1141
    const-string v1, "Skip pollState due to disconnection of service"

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1143
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mtkHandler:Landroid/os/Handler;

    const-wide/16 v4, 0x3e8

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->sendEmptyMessageDelayed(IJ)Z

    .line 1144
    return-void

    .line 1147
    :cond_b9
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->pollStateInternal(Z)V

    .line 1148
    return-void
.end method

.method protected blacklist refreshSpn(Landroid/telephony/ServiceState;Z)Z
    .registers 14
    .param p1, "ss"    # Landroid/telephony/ServiceState;
    .param p2, "fromPollState"    # Z

    .line 1347
    const/4 v0, 0x0

    .line 1348
    .local v0, "needPollState":Z
    const-string v1, ""

    .line 1349
    .local v1, "strOperatorLong":Ljava/lang/String;
    const-string v2, ""

    .line 1350
    .local v2, "strOperatorShort":Ljava/lang/String;
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccPort(I)Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object v3

    if-eqz v3, :cond_20

    .line 1351
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mUiccController:Lcom/android/internal/telephony/uicc/UiccController;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getPhoneId()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/internal/telephony/uicc/UiccController;->getUiccPort(I)Lcom/android/internal/telephony/uicc/UiccPort;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/uicc/UiccPort;->getOperatorBrandOverride()Ljava/lang/String;

    move-result-object v3

    goto :goto_21

    :cond_20
    const/4 v3, 0x0

    .line 1352
    .local v3, "brandOverride":Ljava/lang/String;
    :goto_21
    if-eqz v3, :cond_3c

    .line 1353
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "refreshSpn: use brandOverride"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1354
    move-object v1, v3

    .line 1355
    move-object v2, v3

    goto :goto_68

    .line 1357
    :cond_3c
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getLacFromServiceState(Landroid/telephony/ServiceState;)I

    move-result v10

    .line 1358
    .local v10, "lac":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v4, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1359
    invoke-virtual {v5}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v5

    .line 1360
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v6

    .line 1358
    const/4 v7, 0x1

    move v8, v10

    move-object v9, p1

    invoke-virtual/range {v4 .. v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorName(ILjava/lang/String;ZILandroid/telephony/ServiceState;)Ljava/lang/String;

    move-result-object v1

    .line 1361
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    check-cast v4, Lcom/mediatek/internal/telephony/MtkRIL;

    iget-object v5, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1362
    invoke-virtual {v5}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v5

    .line 1363
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v6

    .line 1361
    const/4 v7, 0x0

    invoke-virtual/range {v4 .. v9}, Lcom/mediatek/internal/telephony/MtkRIL;->lookupOperatorName(ILjava/lang/String;ZILandroid/telephony/ServiceState;)Ljava/lang/String;

    move-result-object v2

    .line 1366
    .end local v10    # "lac":I
    :goto_68
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getOperatorAlphaLong()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_7c

    .line 1367
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getOperatorAlphaShort()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_86

    .line 1368
    :cond_7c
    const/4 v0, 0x1

    .line 1371
    if-eqz p2, :cond_86

    .line 1372
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getOperatorNumeric()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1, v1, v2, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->updateSsOperatorName(Landroid/telephony/ServiceState;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1375
    :cond_86
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "refreshSpn: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", fromPollState="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", needPollState="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1379
    return v0
.end method

.method public blacklist registerForDataRoamingTypeChange(Landroid/os/Handler;ILjava/lang/Object;)V
    .registers 6
    .param p1, "h"    # Landroid/os/Handler;
    .param p2, "what"    # I
    .param p3, "obj"    # Ljava/lang/Object;

    .line 683
    new-instance v0, Lcom/android/internal/telephony/Registrant;

    invoke-direct {v0, p1, p2, p3}, Lcom/android/internal/telephony/Registrant;-><init>(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 684
    .local v0, "r":Lcom/android/internal/telephony/Registrant;
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDataRoamingTypeChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/RegistrantList;->add(Lcom/android/internal/telephony/Registrant;)V

    .line 685
    return-void
.end method

.method protected blacklist setCarrierNameAsync(Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;)Z
    .registers 6
    .param p1, "data"    # Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;

    .line 2100
    invoke-virtual {p1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;->shouldShowPlmn()Z

    move-result v0

    invoke-virtual {p1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;->getPlmn()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;->shouldShowSpn()Z

    move-result v2

    invoke-virtual {p1}, Lcom/android/internal/telephony/cdnr/CarrierDisplayNameData;->getSpn()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->updatePLMN(ZLjava/lang/String;ZLjava/lang/String;)V

    .line 2101
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist setPowerStateToDesired(ZZZ)V
    .registers 14
    .param p1, "forEmergencyCall"    # Z
    .param p2, "isSelectedPhoneForEmergencyCall"    # Z
    .param p3, "forceApply"    # Z

    .line 1386
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setPowerStateToDesired: mDeviceShuttingDown="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDeviceShuttingDown:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mDesiredPowerState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDesiredPowerState:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", getRadioState="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 1388
    invoke-interface {v1}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mRadioPowerOffReasons="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRadioPowerOffReasons:Ljava/util/Set;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", IMS reg state="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mImsRegistrationOnOff:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", pending radio off="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 1391
    const/16 v1, 0x3e

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->hasMessages(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1392
    .local v0, "tmpLog":Ljava/lang/String;
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1393
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRadioPowerLog:Lcom/android/internal/telephony/LocalLog;

    invoke-virtual {v1, v0}, Lcom/android/internal/telephony/LocalLog;->log(Ljava/lang/String;)V

    .line 1395
    .end local v0    # "tmpLog":Ljava/lang/String;
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDesiredPowerState:Z

    if-eqz v0, :cond_6f

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDeviceShuttingDown:Z

    if-eqz v0, :cond_6f

    .line 1396
    const-string v0, "setPowerStateToDesired powering on of radio failed because the device is powering off"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1398
    return-void

    .line 1401
    :cond_6f
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDesiredPowerState:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_117

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRadioPowerOffReasons:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_117

    if-nez p3, :cond_87

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 1402
    invoke-interface {v0}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v0

    if-nez v0, :cond_117

    .line 1403
    :cond_87
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v0

    invoke-static {v2, v0}, Lcom/mediatek/internal/telephony/RadioManager;->sendRequestBeforeSetRadioPower(ZI)V

    .line 1405
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    instance-of v0, v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    if-eqz v0, :cond_111

    .line 1406
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    check-cast v0, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v0}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->getEccRadioOnStatus()Z

    move-result v0

    .line 1407
    .local v0, "currEccRadioOnStatus":Z
    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    check-cast v3, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->isEccSelectedPhone()Z

    move-result v3

    .line 1408
    .local v3, "currEccSelectedPhone":Z
    if-nez v0, :cond_b5

    if-eqz p1, :cond_b5

    .line 1409
    iget-object v4, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    check-cast v4, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v4, p1, p2}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setEccRadioOnStatus(ZZ)V

    goto :goto_111

    .line 1411
    :cond_b5
    if-eqz v0, :cond_da

    if-nez p1, :cond_da

    if-eqz p3, :cond_da

    .line 1412
    const-string v4, "reset all phone radio ecc adjusts to false"

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1413
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getPhones()[Lcom/android/internal/telephony/Phone;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_c7
    if-ge v7, v5, :cond_111

    aget-object v8, v4, v7

    .line 1414
    .local v8, "phone":Lcom/android/internal/telephony/Phone;
    if-eqz v8, :cond_d7

    instance-of v9, v8, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    if-eqz v9, :cond_d7

    .line 1415
    move-object v9, v8

    check-cast v9, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;

    invoke-virtual {v9, v6, v6}, Lcom/mediatek/internal/telephony/MtkGsmCdmaPhone;->setEccRadioOnStatus(ZZ)V

    .line 1413
    .end local v8    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_d7
    add-int/lit8 v7, v7, 0x1

    goto :goto_c7

    .line 1418
    :cond_da
    if-eq v0, p1, :cond_111

    .line 1419
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "adjust forEcc, preEcc ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1420
    const-string v5, "t"

    const-string v6, "f"

    if-eqz v0, :cond_ef

    move-object v7, v5

    goto :goto_f0

    :cond_ef
    move-object v7, v6

    :goto_f0
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, ","

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 1421
    if-eqz v0, :cond_fd

    goto :goto_fe

    :cond_fd
    move-object v5, v6

    :goto_fe
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1419
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1422
    move p1, v0

    .line 1423
    move p2, v3

    .line 1427
    .end local v0    # "currEccRadioOnStatus":Z
    .end local v3    # "currEccSelectedPhone":Z
    :cond_111
    :goto_111
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0, v2, p1, p2, v1}, Lcom/android/internal/telephony/CommandsInterface;->setRadioPower(ZZZLandroid/os/Message;)V

    goto :goto_146

    .line 1428
    :cond_117
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDesiredPowerState:Z

    if-eqz v0, :cond_123

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRadioPowerOffReasons:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_134

    :cond_123
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v0

    if-ne v0, v2, :cond_134

    .line 1430
    const-string v0, "setPowerStateToDesired: powerOffRadioSafely()"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1431
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->powerOffRadioSafely()V

    goto :goto_146

    .line 1432
    :cond_134
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDeviceShuttingDown:Z

    if-eqz v0, :cond_146

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 1433
    invoke-interface {v0}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_146

    .line 1437
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0, v1}, Lcom/android/internal/telephony/CommandsInterface;->requestShutdown(Landroid/os/Message;)V

    .line 1440
    :cond_146
    :goto_146
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->cancelDelayRadioOffWaitingForImsDeregTimeout()V

    .line 1441
    return-void
.end method

.method public blacklist setRadioPowerForReason(ZZZZI)V
    .registers 9
    .param p1, "power"    # Z
    .param p2, "forEmergencyCall"    # Z
    .param p3, "isSelectedPhoneForEmergencyCall"    # Z
    .param p4, "forceApply"    # Z
    .param p5, "reason"    # I

    .line 1820
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v0}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v0

    .line 1821
    .local v0, "radioState":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRadioPowerForReason power:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mDesiredPowerState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDesiredPowerState:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", forEmergencyCall:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", isSelectedPhoneForEmergencyCall:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", forceApply:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", radioState:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", reason:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1829
    if-eqz p1, :cond_6e

    .line 1830
    if-eqz p2, :cond_64

    .line 1831
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRadioPowerOffReasons:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    goto :goto_77

    .line 1833
    :cond_64
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRadioPowerOffReasons:Ljava/util/Set;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_77

    .line 1836
    :cond_6e
    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRadioPowerOffReasons:Ljava/util/Set;

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1839
    :goto_77
    const/4 v1, 0x1

    if-ne p1, v1, :cond_7c

    if-eq v0, v1, :cond_84

    :cond_7c
    if-nez p1, :cond_a5

    if-nez v0, :cond_a5

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDeviceShuttingDown:Z

    if-nez v2, :cond_a5

    :cond_84
    if-nez p4, :cond_a5

    .line 1842
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDesiredPowerState:Z

    .line 1843
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRadioPowerForReason mDesiredPowerState is already "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Do nothing."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1844
    return-void

    .line 1846
    :cond_a5
    if-eqz p1, :cond_100

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRadioPowerOffReasons:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_100

    .line 1847
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setRadioPowerForReason power: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " forEmergencyCall= "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " isSelectedPhoneForEmergencyCall: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " forceApply "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "reason:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " will not power on the radio as it is powered off for the following reasons: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mRadioPowerOffReasons:Ljava/util/Set;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1852
    return-void

    .line 1855
    :cond_100
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDesiredPowerState:Z

    .line 1856
    invoke-virtual {p0, p2, p3, p4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->setPowerStateToDesired(ZZZ)V

    .line 1857
    if-ne p2, v1, :cond_114

    .line 1858
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v2}, Lcom/android/internal/telephony/GsmCdmaPhone;->getPhoneId()I

    move-result v2

    invoke-virtual {v1, p1, v2}, Lcom/mediatek/internal/telephony/RadioManager;->forceRefreshSimState(ZI)V

    .line 1860
    :cond_114
    return-void
.end method

.method protected blacklist setRoamingType(Landroid/telephony/ServiceState;)V
    .registers 10
    .param p1, "currentServiceState"    # Landroid/telephony/ServiceState;

    .line 1647
    invoke-super {p0, p1}, Lcom/android/internal/telephony/ServiceStateTracker;->setRoamingType(Landroid/telephony/ServiceState;)V

    .line 1650
    const/4 v0, 0x0

    .line 1651
    .local v0, "isInternationalRoaming":Z
    nop

    .line 1652
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_f

    move v1, v2

    goto :goto_10

    :cond_f
    move v1, v3

    .line 1653
    .local v1, "isVoiceInService":Z
    :goto_10
    const-string v4, " is in operator defined international roaming list"

    const/4 v5, 0x3

    if-eqz v1, :cond_49

    .line 1654
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceRoaming()Z

    move-result v6

    if-eqz v6, :cond_49

    .line 1655
    iget-object v6, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    invoke-virtual {v6}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v6

    if-eqz v6, :cond_49

    .line 1657
    nop

    .line 1658
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceOperatorNumeric()Ljava/lang/String;

    move-result-object v6

    .line 1657
    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->IsInternationalRoamingException(Ljava/lang/String;)Z

    move-result v0

    .line 1660
    if-eqz v0, :cond_49

    .line 1661
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceOperatorNumeric()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1663
    invoke-virtual {p1, v5}, Landroid/telephony/ServiceState;->setVoiceRoamingType(I)V

    .line 1669
    :cond_49
    nop

    .line 1670
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getDataRegistrationState()I

    move-result v6

    if-nez v6, :cond_51

    goto :goto_52

    :cond_51
    move v2, v3

    .line 1671
    .local v2, "isDataInService":Z
    :goto_52
    if-eqz v2, :cond_af

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v3

    if-eqz v3, :cond_af

    iget-object v3, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 1672
    invoke-virtual {v3}, Lcom/android/internal/telephony/GsmCdmaPhone;->isPhoneTypeGsm()Z

    move-result v3

    if-eqz v3, :cond_af

    .line 1673
    invoke-static {p1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->getRilDataRadioTechnologyForWwan(Landroid/telephony/ServiceState;)I

    move-result v3

    .line 1674
    .local v3, "dataRegType":I
    invoke-static {v3}, Landroid/telephony/ServiceState;->isGsm(I)Z

    move-result v6

    if-eqz v6, :cond_af

    .line 1675
    if-eqz v1, :cond_77

    .line 1677
    nop

    .line 1678
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceRoamingType()I

    move-result v4

    .line 1677
    invoke-virtual {p1, v4}, Landroid/telephony/ServiceState;->setDataRoamingType(I)V

    goto :goto_af

    .line 1683
    :cond_77
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceOperatorNumeric()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->inSameCountry(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_86

    .line 1684
    const/4 v6, 0x2

    invoke-virtual {p1, v6}, Landroid/telephony/ServiceState;->setDataRoamingType(I)V

    goto :goto_89

    .line 1687
    :cond_86
    invoke-virtual {p1, v5}, Landroid/telephony/ServiceState;->setDataRoamingType(I)V

    .line 1691
    :goto_89
    nop

    .line 1692
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceOperatorNumeric()Ljava/lang/String;

    move-result-object v6

    .line 1691
    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->IsInternationalRoamingException(Ljava/lang/String;)Z

    move-result v0

    .line 1693
    if-eqz v0, :cond_af

    .line 1694
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getVoiceOperatorNumeric()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 1696
    invoke-virtual {p1, v5}, Landroid/telephony/ServiceState;->setDataRoamingType(I)V

    .line 1702
    .end local v3    # "dataRegType":I
    :cond_af
    :goto_af
    return-void
.end method

.method public blacklist unregisterForDataRoamingTypeChange(Landroid/os/Handler;)V
    .registers 3
    .param p1, "h"    # Landroid/os/Handler;

    .line 688
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mDataRoamingTypeChangedRegistrants:Lcom/android/internal/telephony/RegistrantList;

    invoke-virtual {v0, p1}, Lcom/android/internal/telephony/RegistrantList;->remove(Landroid/os/Handler;)V

    .line 689
    return-void
.end method

.method protected blacklist updateCdmaEriIconIndexAndMode()V
    .registers 3

    .line 949
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getCdmaRoamingIndicator()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isRoamIndForHomeSystem(I)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 951
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "roaming indicator: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    invoke-virtual {v1}, Landroid/telephony/ServiceState;->getCdmaRoamingIndicator()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is home, set to ROAMING_INDICATOR_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 953
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/telephony/ServiceState;->setCdmaEriIconIndex(I)V

    .line 954
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/telephony/ServiceState;->setCdmaEriIconMode(I)V

    .line 956
    :cond_3a
    return-void
.end method

.method protected blacklist updateNrFrequencyRangeFromPhysicalChannelConfigs(Ljava/util/List;Landroid/telephony/ServiceState;)Z
    .registers 15
    .param p2, "ss"    # Landroid/telephony/ServiceState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/telephony/PhysicalChannelConfig;",
            ">;",
            "Landroid/telephony/ServiceState;",
            ")Z"
        }
    .end annotation

    .line 2107
    .local p1, "physicalChannelConfigs":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/PhysicalChannelConfig;>;"
    const/4 v0, 0x0

    .line 2108
    .local v0, "hasChanged":Z
    if-eqz p1, :cond_9

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8e

    .line 2109
    :cond_9
    invoke-virtual {p2}, Landroid/telephony/ServiceState;->getDataNetworkType()I

    move-result v1

    const/16 v2, 0x14

    if-ne v1, v2, :cond_8e

    .line 2110
    const/4 v1, 0x0

    .line 2111
    .local v1, "newFrequencyRange":I
    const/4 v2, 0x2

    const/4 v3, 0x1

    invoke-virtual {p2, v2, v3}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfo(II)Landroid/telephony/NetworkRegistrationInfo;

    move-result-object v2

    .line 2114
    .local v2, "nri":Landroid/telephony/NetworkRegistrationInfo;
    const/4 v4, 0x0

    if-eqz v2, :cond_65

    invoke-virtual {v2}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v5

    if-eqz v5, :cond_65

    .line 2115
    invoke-virtual {v2}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v5

    .line 2116
    .local v5, "cellIdentity":Landroid/telephony/CellIdentity;
    invoke-virtual {v5}, Landroid/telephony/CellIdentity;->getType()I

    move-result v6

    const/4 v7, 0x6

    if-ne v6, v7, :cond_65

    .line 2117
    move-object v6, v5

    check-cast v6, Landroid/telephony/CellIdentityNr;

    invoke-virtual {v6}, Landroid/telephony/CellIdentityNr;->getBands()[I

    move-result-object v6

    .line 2118
    .local v6, "bands":[I
    array-length v7, v6

    move v8, v4

    :goto_35
    if-ge v8, v7, :cond_65

    aget v9, v6, v8

    .line 2119
    .local v9, "band":I
    nop

    .line 2120
    invoke-static {v9}, Landroid/telephony/AccessNetworkUtils;->getFrequencyRangeGroupFromNrBand(I)I

    move-result v10

    .line 2119
    invoke-static {v1, v10}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 2121
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "NR IDLE state, use ps band["

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, "] update FrequencyRange to "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p0, v10}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 2118
    .end local v9    # "band":I
    add-int/lit8 v8, v8, 0x1

    goto :goto_35

    .line 2125
    .end local v5    # "cellIdentity":Landroid/telephony/CellIdentity;
    .end local v6    # "bands":[I
    :cond_65
    invoke-virtual {p2}, Landroid/telephony/ServiceState;->getNrFrequencyRange()I

    move-result v5

    if-eq v1, v5, :cond_6c

    goto :goto_6d

    :cond_6c
    move v3, v4

    :goto_6d
    move v0, v3

    .line 2126
    if-eqz v0, :cond_8a

    .line 2127
    nop

    .line 2128
    invoke-virtual {p2}, Landroid/telephony/ServiceState;->getNrFrequencyRange()I

    move-result v3

    invoke-static {v3}, Landroid/telephony/ServiceState;->frequencyRangeToString(I)Ljava/lang/String;

    move-result-object v3

    .line 2129
    invoke-static {v1}, Landroid/telephony/ServiceState;->frequencyRangeToString(I)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    .line 2127
    const-string v4, "NR frequency range changed from %s to %s."

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->log(Ljava/lang/String;)V

    .line 2131
    :cond_8a
    invoke-virtual {p2, v1}, Landroid/telephony/ServiceState;->setNrFrequencyRange(I)V

    .line 2132
    .end local v1    # "newFrequencyRange":I
    .end local v2    # "nri":Landroid/telephony/NetworkRegistrationInfo;
    goto :goto_92

    .line 2133
    :cond_8e
    invoke-super {p0, p1, p2}, Lcom/android/internal/telephony/ServiceStateTracker;->updateNrFrequencyRangeFromPhysicalChannelConfigs(Ljava/util/List;Landroid/telephony/ServiceState;)Z

    move-result v0

    .line 2135
    :goto_92
    return v0
.end method

.method protected blacklist updateRoamingState()V
    .registers 3

    .line 904
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mNewSS:Landroid/telephony/ServiceState;

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->refreshSpn(Landroid/telephony/ServiceState;Z)Z

    .line 905
    invoke-super {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->updateRoamingState()V

    .line 906
    return-void
.end method

.method protected blacklist updateSpnDisplayLegacy()V
    .registers 3

    .line 960
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->isTurboSSAlive()Z

    move-result v0

    if-eqz v0, :cond_3b

    iget v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPrevSubId:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_3b

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->mPhone:Lcom/android/internal/telephony/GsmCdmaPhone;

    .line 962
    invoke-virtual {v0}, Lcom/android/internal/telephony/GsmCdmaPhone;->getSubId()I

    move-result v0

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->isValidSubscriptionId(I)Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSS:Landroid/telephony/ServiceState;

    .line 963
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getVoiceRegState()I

    move-result v0

    if-nez v0, :cond_27

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSS:Landroid/telephony/ServiceState;

    .line 964
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getVoiceRoaming()Z

    move-result v0

    if-eqz v0, :cond_37

    :cond_27
    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSS:Landroid/telephony/ServiceState;

    .line 965
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRegState()I

    move-result v0

    if-nez v0, :cond_3b

    iget-object v0, p0, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->turboSS:Landroid/telephony/ServiceState;

    .line 966
    invoke-virtual {v0}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v0

    if-nez v0, :cond_3b

    .line 967
    :cond_37
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/MtkServiceStateTracker;->updateTurboPLMN()V

    .line 968
    return-void

    .line 970
    :cond_3b
    invoke-super {p0}, Lcom/android/internal/telephony/ServiceStateTracker;->updateSpnDisplayLegacy()V

    .line 971
    return-void
.end method
