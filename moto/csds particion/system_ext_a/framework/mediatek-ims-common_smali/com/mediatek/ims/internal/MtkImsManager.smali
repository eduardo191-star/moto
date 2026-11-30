.class public Lcom/mediatek/ims/internal/MtkImsManager;
.super Lcom/android/ims/ImsManager;
.source "MtkImsManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;
    }
.end annotation


# static fields
.field public static final blacklist ACTION_IMS_INCOMING_CALL_INDICATION:Ljava/lang/String; = "com.android.ims.IMS_INCOMING_CALL_INDICATION"

.field public static final blacklist ACTION_IMS_NOT_RINGING_INCOMING_CALL:Ljava/lang/String; = "com.mediatek.ims.NOT_RINGING_INCOMING_CALL"

.field public static final blacklist ACTION_IMS_RADIO_STATE_CHANGED:Ljava/lang/String; = "com.android.ims.IMS_RADIO_STATE_CHANGED"

.field public static final blacklist ACTION_IMS_RTP_INFO:Ljava/lang/String; = "com.android.ims.IMS_RTP_INFO"

.field public static final blacklist ACTION_IMS_SERVICE_DEREGISTERED:Ljava/lang/String; = "com.android.ims.IMS_SERVICE_DEREGISTERED"

.field public static final blacklist DATA_ROAMING_SETTING_PROP:Ljava/lang/String; = "net.lte.data.roaming.setting"

.field private static final blacklist DBG:Z = true

.field public static final blacklist ENHANCED_VONR_SHOW_UI_ENABLED:Ljava/lang/String; = "vonr_ui_enabled"

.field public static final blacklist EXTRA_CALL_MODE:Ljava/lang/String; = "android:imsCallMode"

.field public static final blacklist EXTRA_DIAL_STRING:Ljava/lang/String; = "android:imsDialString"

.field public static final blacklist EXTRA_IMS_DISABLE_CAP_KEY:Ljava/lang/String; = "android:disablecap"

.field public static final blacklist EXTRA_IMS_ENABLE_CAP_KEY:Ljava/lang/String; = "android:enablecap"

.field public static final blacklist EXTRA_IMS_RADIO_STATE:Ljava/lang/String; = "android:imsRadioState"

.field public static final blacklist EXTRA_IMS_REG_ERROR_KEY:Ljava/lang/String; = "android:regError"

.field public static final blacklist EXTRA_IMS_REG_STATE_KEY:Ljava/lang/String; = "android:regState"

.field public static final blacklist EXTRA_MT_TO_NUMBER:Ljava/lang/String; = "mediatek:mtToNumber"

.field public static final blacklist EXTRA_PHONE_ID:Ljava/lang/String; = "android:phoneId"

.field public static final blacklist EXTRA_RTP_NETWORK_ID:Ljava/lang/String; = "android:rtpNetworkId"

.field public static final blacklist EXTRA_RTP_PDN_ID:Ljava/lang/String; = "android:rtpPdnId"

.field public static final blacklist EXTRA_RTP_RECV_PKT_LOST:Ljava/lang/String; = "android:rtpRecvPktLost"

.field public static final blacklist EXTRA_RTP_SEND_PKT_LOST:Ljava/lang/String; = "android:rtpSendPktLost"

.field public static final blacklist EXTRA_RTP_TIMER:Ljava/lang/String; = "android:rtpTimer"

.field public static final blacklist EXTRA_RTT_INCOMING_CALL:Ljava/lang/String; = "rtt_feature:rtt_incoming_call"

.field public static final blacklist EXTRA_SEQ_NUM:Ljava/lang/String; = "android:imsSeqNum"

.field public static final blacklist IMS_REGISTERED:I = 0x1

.field public static final blacklist IMS_REGISTERING:I = 0x0

.field public static final blacklist IMS_REGISTER_FAIL:I = 0x2

.field public static final blacklist MTK_IMS_SERVICE:Ljava/lang/String; = "mtkIms"

.field private static final blacklist MULTI_IMS_SUPPORT:Ljava/lang/String; = "persist.vendor.mims_support"

.field public static final blacklist OOS_END_WITH_DISCONN:I = 0x0

.field public static final blacklist OOS_END_WITH_RESUME:I = 0x2

.field public static final blacklist OOS_START:I = 0x1

.field private static final blacklist PROPERTY_C2K_LTE_MODE:Ljava/lang/String; = "ro.vendor.mtk_c2k_lte_mode"

.field private static final blacklist PROPERTY_CAPABILITY_SWITCH:Ljava/lang/String; = "persist.vendor.radio.simswitch"

.field private static final blacklist PROPERTY_CT_VOLTE_SUPPORT:Ljava/lang/String; = "persist.vendor.mtk_ct_volte_support"

.field public static final blacklist PROPERTY_DBG_VODATA_AVAIL_OVERRIDE:Ljava/lang/String; = "persist.vendor.dbg.vodata_avail_ovr"

.field public static final blacklist PROPERTY_DBG_VONR_SHOW_UI_OVERRIDE:Ljava/lang/String; = "persist.vendor.dbg.vonr_ui_ovr"

.field private static final blacklist PROPERTY_DYNAMIC_IMS_SWITCH:Ljava/lang/String; = "persist.vendor.mtk_dynamic_ims_switch"

.field private static final blacklist PROPERTY_IMSCONFIG_FORCE_NOTIFY:Ljava/lang/String; = "vendor.ril.imsconfig.force.notify"

.field private static final blacklist PROPERTY_IMS_SUPPORT:Ljava/lang/String; = "persist.vendor.ims_support"

.field private static final blacklist PROPERTY_MTK_VILTE_SUPPORT:Ljava/lang/String; = "persist.vendor.vilte_support"

.field private static final blacklist PROPERTY_MTK_VOLTE_SUPPORT:Ljava/lang/String; = "persist.vendor.volte_support"

.field private static final blacklist PROPERTY_MTK_WFC_SUPPORT:Ljava/lang/String; = "persist.vendor.mtk_wfc_support"

.field private static final blacklist PROPERTY_SYS_VODATA_SUPPORT:Ljava/lang/String; = "ro.vendor.vodata_support"

.field private static final blacklist PROPERTY_TEST_SIM1:Ljava/lang/String; = "vendor.gsm.sim.ril.testsim"

.field private static final blacklist PROPERTY_TEST_SIM2:Ljava/lang/String; = "vendor.gsm.sim.ril.testsim.2"

.field private static final blacklist PROPERTY_TEST_SIM3:Ljava/lang/String; = "vendor.gsm.sim.ril.testsim.3"

.field private static final blacklist PROPERTY_TEST_SIM4:Ljava/lang/String; = "vendor.gsm.sim.ril.testsim.4"

.field private static final blacklist PROPERTY_VILTE_ENALBE:Ljava/lang/String; = "persist.vendor.mtk.vilte.enable"

.field private static final blacklist PROPERTY_VIWIFI_ENALBE:Ljava/lang/String; = "persist.vendor.mtk.viwifi.enable"

.field private static final blacklist PROPERTY_VOLTE_ENALBE:Ljava/lang/String; = "persist.vendor.mtk.volte.enable"

.field private static final blacklist PROPERTY_WFC_ENALBE:Ljava/lang/String; = "persist.vendor.mtk.wfc.enable"

.field public static final blacklist SERVICE_REG_CAPABILITY_EVENT_ADDED:I = 0x1

.field public static final blacklist SERVICE_REG_CAPABILITY_EVENT_ECC_NOT_SUPPORT:I = 0x4

.field public static final blacklist SERVICE_REG_CAPABILITY_EVENT_ECC_SUPPORT:I = 0x2

.field public static final blacklist SERVICE_REG_CAPABILITY_EVENT_REMOVED:I = 0x0

.field public static final blacklist SERVICE_REG_EVENT_WIFI_PDN_OOS_END_WITH_DISCONN:I = 0x6

.field public static final blacklist SERVICE_REG_EVENT_WIFI_PDN_OOS_END_WITH_RESUME:I = 0x7

.field public static final blacklist SERVICE_REG_EVENT_WIFI_PDN_OOS_START:I = 0x5

.field protected static final blacklist SIM_ID_1:I = 0x0

.field protected static final blacklist SIM_ID_2:I = 0x1

.field protected static final blacklist SIM_ID_3:I = 0x2

.field protected static final blacklist SIM_ID_4:I = 0x3

.field private static final blacklist TAG:Ljava/lang/String; = "MtkImsManager"

.field private static final blacklist mSupportImsiSwitch:Z


# instance fields
.field private blacklist mCallbacks:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/telephony/ims/RegistrationManager$RegistrationCallback;",
            ">;"
        }
    .end annotation
.end field

.field protected blacklist mListener:Lcom/android/ims/internal/IImsRegistrationListener;

.field private blacklist mMtkDeathRecipient:Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;

.field protected blacklist mMtkImsListener:Lcom/mediatek/ims/internal/IMtkImsRegistrationListener;

.field private blacklist mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

.field private blacklist mMtkUt:Lcom/mediatek/ims/MtkImsUt;

.field private blacklist mNotifyOnly:Z

.field private final blacklist mccmncListForXcapUA:[Ljava/lang/String;


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmCallbacks(Lcom/mediatek/ims/internal/MtkImsManager;)Ljava/util/ArrayList;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmMtkImsService(Lcom/mediatek/ims/internal/MtkImsManager;Lcom/mediatek/ims/internal/IMtkImsService;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmMtkUt(Lcom/mediatek/ims/internal/MtkImsManager;Lcom/mediatek/ims/MtkImsUt;)V
    .registers 2

    iput-object p1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkUt:Lcom/mediatek/ims/MtkImsUt;

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$fputmNotifyOnly(Lcom/mediatek/ims/internal/MtkImsManager;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mNotifyOnly:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mconvertCapabilities(Lcom/mediatek/ims/internal/MtkImsManager;[I)Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/ims/internal/MtkImsManager;->convertCapabilities([I)Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$mlog(Lcom/mediatek/ims/internal/MtkImsManager;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mloge(Lcom/mediatek/ims/internal/MtkImsManager;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 2

    .line 299
    nop

    .line 300
    const-string v0, "ro.vendor.mtk_imsi_switch_support"

    const-string v1, "0"

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/ims/internal/MtkImsManager;->mSupportImsiSwitch:Z

    .line 299
    return-void
.end method

.method private constructor blacklist <init>(Landroid/content/Context;I)V
    .registers 12
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneId"    # I

    .line 739
    invoke-direct {p0, p1, p2}, Lcom/android/ims/ImsManager;-><init>(Landroid/content/Context;I)V

    .line 287
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    .line 288
    new-instance v1, Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;

    invoke-direct {v1, p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;-><init>(Lcom/mediatek/ims/internal/MtkImsManager;Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient-IA;)V

    iput-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkDeathRecipient:Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;

    .line 290
    iput-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkUt:Lcom/mediatek/ims/MtkImsUt;

    .line 292
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    .line 303
    const-string v7, "26006"

    const-string v8, "26098"

    const-string v2, "2602"

    const-string v3, "26002"

    const-string v4, "2603"

    const-string v5, "26003"

    const-string v6, "2606"

    filled-new-array/range {v2 .. v8}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mccmncListForXcapUA:[Ljava/lang/String;

    .line 1900
    iput-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mListener:Lcom/android/ims/internal/IImsRegistrationListener;

    .line 1901
    iput-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsListener:Lcom/mediatek/ims/internal/IMtkImsRegistrationListener;

    .line 1902
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mNotifyOnly:Z

    .line 740
    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->createMtkImsService(Z)V

    .line 741
    return-void
.end method

.method private blacklist convertCapabilities([I)Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    .registers 8
    .param p1, "enabledFeatures"    # [I

    .line 2080
    array-length v0, p1

    new-array v0, v0, [Z

    .line 2081
    .local v0, "featuresEnabled":[Z
    const/4 v1, 0x0

    .line 2083
    .local v1, "i":I
    :goto_4
    const/4 v2, 0x0

    const/4 v3, 0x5

    const/4 v4, 0x1

    if-gt v1, v3, :cond_1d

    array-length v5, p1

    if-ge v1, v5, :cond_1d

    .line 2084
    aget v3, p1, v1

    if-ne v3, v1, :cond_13

    .line 2085
    aput-boolean v4, v0, v1

    goto :goto_1a

    .line 2086
    :cond_13
    aget v3, p1, v1

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1a

    .line 2088
    aput-boolean v2, v0, v1

    .line 2083
    :cond_1a
    :goto_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 2091
    .end local v1    # "i":I
    :cond_1d
    new-instance v1, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    invoke-direct {v1}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;-><init>()V

    .line 2092
    .local v1, "capabilities":Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    aget-boolean v2, v0, v2

    const/4 v5, 0x2

    if-nez v2, :cond_2b

    aget-boolean v2, v0, v5

    if-eqz v2, :cond_33

    .line 2095
    :cond_2b
    invoke-virtual {v1, v4}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;->addCapabilities(I)V

    .line 2096
    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;->addCapabilities(I)V

    .line 2098
    :cond_33
    aget-boolean v2, v0, v4

    if-nez v2, :cond_3c

    const/4 v2, 0x3

    aget-boolean v2, v0, v2

    if-eqz v2, :cond_3f

    .line 2101
    :cond_3c
    invoke-virtual {v1, v5}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;->addCapabilities(I)V

    .line 2103
    :cond_3f
    const/4 v2, 0x4

    aget-boolean v4, v0, v2

    if-nez v4, :cond_48

    aget-boolean v3, v0, v3

    if-eqz v3, :cond_4b

    .line 2106
    :cond_48
    invoke-virtual {v1, v2}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;->addCapabilities(I)V

    .line 2108
    :cond_4b
    return-object v1
.end method

.method private blacklist createMtkImsService(Z)V
    .registers 5
    .param p1, "checkService"    # Z

    .line 1056
    if-eqz p1, :cond_14

    .line 1057
    iget v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    .line 1058
    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->getMtkImsServiceName(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1060
    .local v0, "binder":Landroid/os/IBinder;
    if-nez v0, :cond_14

    .line 1063
    const-string v1, "createMtkImsService binder is null"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1065
    return-void

    .line 1069
    .end local v0    # "binder":Landroid/os/IBinder;
    :cond_14
    iget v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->getMtkImsServiceName(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 1071
    .local v0, "b":Landroid/os/IBinder;
    if-eqz v0, :cond_28

    .line 1073
    :try_start_20
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkDeathRecipient:Lcom/mediatek/ims/internal/MtkImsManager$MtkImsServiceDeathRecipient;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_20 .. :try_end_26} :catch_27

    .line 1075
    goto :goto_28

    .line 1074
    :catch_27
    move-exception v1

    .line 1078
    :cond_28
    :goto_28
    invoke-static {v0}, Lcom/mediatek/ims/internal/IMtkImsService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/ims/internal/IMtkImsService;

    move-result-object v1

    iput-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    .line 1081
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "mMtkImsService = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1083
    return-void
.end method

.method private blacklist getAirplaneModeFromSettings()Z
    .registers 5

    .line 723
    const/4 v0, 0x0

    .line 726
    .local v0, "value":Z
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "airplane_mode_on"

    .line 725
    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1
    :try_end_d
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_1 .. :try_end_d} :catch_14

    const/4 v2, 0x1

    if-ne v1, v2, :cond_11

    .line 727
    goto :goto_12

    :cond_11
    const/4 v2, 0x0

    :goto_12
    move v0, v2

    .line 730
    goto :goto_1c

    .line 728
    :catch_14
    move-exception v1

    .line 729
    .local v1, "e":Landroid/provider/Settings$SettingNotFoundException;
    const-string v2, "MtkImsManager"

    const-string v3, "Can not get AIRPLANE_MODE_ON from provider."

    invoke-static {v2, v3}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 731
    .end local v1    # "e":Landroid/provider/Settings$SettingNotFoundException;
    :goto_1c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getAirplaneModeFromSettings: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 732
    return v0
.end method

.method private static blacklist getAppropriateManagerForPlugin(Landroid/content/Context;I)Lcom/mediatek/ims/internal/MtkImsManager;
    .registers 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 1572
    invoke-static {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getImsManagerPluginInstance(Landroid/content/Context;)Lcom/mediatek/ims/internal/ext/IImsManagerExt;

    move-result-object v0

    .line 1574
    .local v0, "imsMgrExt":Lcom/mediatek/ims/internal/ext/IImsManagerExt;
    if-eqz v0, :cond_a

    .line 1575
    invoke-interface {v0, p0, p1}, Lcom/mediatek/ims/internal/ext/IImsManagerExt;->getImsPhoneId(Landroid/content/Context;I)I

    move-result p1

    .line 1577
    :cond_a
    invoke-static {p0, p1}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ims/internal/MtkImsManager;

    return-object v1
.end method

.method private static blacklist getCallId(Landroid/os/Bundle;)Ljava/lang/String;
    .registers 2
    .param p0, "incomingCallExtras"    # Landroid/os/Bundle;

    .line 2297
    if-nez p0, :cond_4

    .line 2298
    const/4 v0, 0x0

    return-object v0

    .line 2301
    :cond_4
    const-string v0, "android:imsCallID"

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getCallNum(Landroid/content/Intent;)Ljava/lang/String;
    .registers 3
    .param p1, "incomingCallIntent"    # Landroid/content/Intent;

    .line 1132
    if-nez p1, :cond_4

    .line 1133
    const/4 v0, 0x0

    return-object v0

    .line 1136
    :cond_4
    const-string v0, "android:imsDialString"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getFeaturePropValue(Ljava/lang/String;I)I
    .registers 7
    .param p0, "propName"    # Ljava/lang/String;
    .param p1, "phoneId"    # I

    .line 1644
    const/4 v0, 0x0

    .line 1646
    .local v0, "defaultPropValue":I
    invoke-static {p0, v0}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 1648
    .local v1, "featureValue":I
    invoke-static {}, Lcom/mediatek/ims/internal/MtkImsManager;->isSupportMims()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_15

    .line 1649
    shl-int v2, v4, p1

    and-int/2addr v2, v1

    if-lez v2, :cond_13

    move v3, v4

    :cond_13
    move v2, v3

    .local v2, "propResult":I
    goto :goto_1b

    .line 1652
    .end local v2    # "propResult":I
    :cond_15
    and-int/lit8 v2, v1, 0x1

    if-lez v2, :cond_1a

    move v3, v4

    :cond_1a
    move v2, v3

    .line 1654
    .restart local v2    # "propResult":I
    :goto_1b
    return v2
.end method

.method private static blacklist getImsManagerPluginInstance(Landroid/content/Context;)Lcom/mediatek/ims/internal/ext/IImsManagerExt;
    .registers 3
    .param p0, "context"    # Landroid/content/Context;

    .line 1473
    const-string v0, "getImsManagerPluginInstance"

    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->logd(Ljava/lang/String;)V

    .line 1475
    invoke-static {p0}, Lcom/mediatek/ims/internal/ext/OpImsCustomizationUtils;->getOpFactory(Landroid/content/Context;)Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;

    move-result-object v0

    .line 1476
    invoke-virtual {v0, p0}, Lcom/mediatek/ims/internal/ext/OpImsCustomizationFactoryBase;->makeImsManagerExt(Landroid/content/Context;)Lcom/mediatek/ims/internal/ext/IImsManagerExt;

    move-result-object v0

    .line 1477
    .local v0, "imsMgrExt":Lcom/mediatek/ims/internal/ext/IImsManagerExt;
    if-nez v0, :cond_14

    .line 1478
    const-string v1, "Unable to create ImsManagerPluginInstane"

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->logd(Ljava/lang/String;)V

    .line 1480
    :cond_14
    return-object v0
.end method

.method private blacklist getIsimImpi(I)Ljava/lang/String;
    .registers 4
    .param p1, "subId"    # I

    .line 1862
    const/4 v0, -0x1

    const/4 v1, 0x0

    if-ne p1, v0, :cond_a

    .line 1863
    const-string v0, "[IR] getIsimImpi: Invalid subId so return"

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1864
    return-object v1

    .line 1867
    :cond_a
    :try_start_a
    invoke-direct {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getMtkSubscriberInfoEx()Lcom/mediatek/internal/telephony/IMtkPhoneSubInfoEx;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/mediatek/internal/telephony/IMtkPhoneSubInfoEx;->getIsimImpiForSubscriber(I)Ljava/lang/String;

    move-result-object v0
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_12} :catch_15
    .catch Ljava/lang/NullPointerException; {:try_start_a .. :try_end_12} :catch_13

    return-object v0

    .line 1870
    :catch_13
    move-exception v0

    .line 1872
    .local v0, "ex":Ljava/lang/NullPointerException;
    return-object v1

    .line 1868
    .end local v0    # "ex":Ljava/lang/NullPointerException;
    :catch_15
    move-exception v0

    .line 1869
    .local v0, "ex":Landroid/os/RemoteException;
    return-object v1
.end method

.method public static blacklist getMainPhoneIdForSingleIms(Landroid/content/Context;)I
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .line 313
    const/4 v0, 0x0

    .line 314
    .local v0, "phoneId":I
    const-string v1, "persist.vendor.radio.simswitch"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    sub-int/2addr v1, v2

    .line 315
    .end local v0    # "phoneId":I
    .local v1, "phoneId":I
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[getMainPhoneIdForSingleIms] : "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->logd(Ljava/lang/String;)V

    .line 316
    return v1
.end method

.method private static blacklist getMccMncForSubId(ILandroid/telephony/SubscriptionManager;)Ljava/lang/String;
    .registers 9
    .param p0, "subId"    # I
    .param p1, "subsMgr"    # Landroid/telephony/SubscriptionManager;

    .line 1877
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/telephony/TelephonyManager;->getSimOperator(I)Ljava/lang/String;

    move-result-object v0

    .line 1878
    .local v0, "mccMnc":Ljava/lang/String;
    if-eqz v0, :cond_16

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_16

    .line 1879
    const-string v1, "[IR] Getting mcc mnc from TelephonyManager.getSimOperator"

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->logd(Ljava/lang/String;)V

    .line 1880
    return-object v0

    .line 1882
    :cond_16
    invoke-virtual {p1}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v1

    .line 1883
    .local v1, "sil":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/SubscriptionInfo;>;"
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[IR] Getting mcc mnc from from subinfo for subId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/ims/internal/MtkImsManager;->logd(Ljava/lang/String;)V

    .line 1884
    if-eqz v1, :cond_87

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_87

    .line 1885
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_87

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/SubscriptionInfo;

    .line 1886
    .local v3, "subInfo":Landroid/telephony/SubscriptionInfo;
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getSubscriptionId()I

    move-result v4

    if-ne v4, p0, :cond_86

    .line 1887
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getMcc()I

    move-result v2

    .line 1888
    .local v2, "mcc":I
    invoke-virtual {v3}, Landroid/telephony/SubscriptionInfo;->getMnc()I

    move-result v4

    .line 1889
    .local v4, "mnc":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1890
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "[IR] getMccMncForSubId from subInfo = "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/ims/internal/MtkImsManager;->logd(Ljava/lang/String;)V

    .line 1891
    return-object v0

    .line 1893
    .end local v2    # "mcc":I
    .end local v3    # "subInfo":Landroid/telephony/SubscriptionInfo;
    .end local v4    # "mnc":I
    :cond_86
    goto :goto_3c

    .line 1895
    :cond_87
    return-object v0
.end method

.method private blacklist getMtToNumber(Landroid/content/Intent;)Ljava/lang/String;
    .registers 3
    .param p1, "incomingCallIntent"    # Landroid/content/Intent;

    .line 1155
    if-nez p1, :cond_4

    .line 1156
    const/4 v0, 0x0

    return-object v0

    .line 1159
    :cond_4
    const-string v0, "mediatek:mtToNumber"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static blacklist getMtkImsServiceName(I)Ljava/lang/String;
    .registers 2
    .param p0, "phoneId"    # I

    .line 1049
    const-string v0, "mtkIms"

    return-object v0
.end method

.method private blacklist getMtkSubscriberInfoEx()Lcom/mediatek/internal/telephony/IMtkPhoneSubInfoEx;
    .registers 2

    .line 1858
    const-string v0, "iphonesubinfoEx"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/IMtkPhoneSubInfoEx$Stub;->asInterface(Landroid/os/IBinder;)Lcom/mediatek/internal/telephony/IMtkPhoneSubInfoEx;

    move-result-object v0

    return-object v0
.end method

.method private blacklist getOperatorNumericFromImpi(Ljava/lang/String;)Ljava/lang/String;
    .registers 26
    .param p1, "defaultValue"    # Ljava/lang/String;

    .line 1810
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-string v22, "405873"

    const-string v23, "405874"

    const-string v2, "405840"

    const-string v3, "405854"

    const-string v4, "405855"

    const-string v5, "405856"

    const-string v6, "405857"

    const-string v7, "405858"

    const-string v8, "405859"

    const-string v9, "405860"

    const-string v10, "405861"

    const-string v11, "405862"

    const-string v12, "405863"

    const-string v13, "405864"

    const-string v14, "405865"

    const-string v15, "405866"

    const-string v16, "405867"

    const-string v17, "405868"

    const-string v18, "405869"

    const-string v19, "405870"

    const-string v20, "405871"

    const-string v21, "405872"

    filled-new-array/range {v2 .. v23}, [Ljava/lang/String;

    move-result-object v2

    .line 1814
    .local v2, "mImsMccMncList":[Ljava/lang/String;
    const-string v3, "mcc"

    .line 1815
    .local v3, "mccTag":Ljava/lang/String;
    const-string v4, "mnc"

    .line 1816
    .local v4, "mncTag":Ljava/lang/String;
    const/4 v5, 0x3

    .line 1817
    .local v5, "mccLength":I
    const/4 v6, 0x3

    .line 1819
    .local v6, "mncLength":I
    array-length v7, v2

    if-nez v7, :cond_43

    .line 1820
    const-string v7, "[IR] mImsMccMncList is null, returning default mccmnc"

    invoke-direct {v0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1821
    return-object v1

    .line 1823
    :cond_43
    const/4 v7, 0x0

    .line 1824
    .local v7, "impi":Ljava/lang/String;
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[IR] IMPI requested by phoneId: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget v9, v0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1825
    iget v8, v0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v8}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v8

    invoke-direct {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->getIsimImpi(I)Ljava/lang/String;

    move-result-object v7

    .line 1826
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "[IR] IMPI : "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1828
    if-eqz v7, :cond_134

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_88

    goto/16 :goto_134

    .line 1832
    :cond_88
    const-string v9, "mcc"

    invoke-virtual {v7, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v10

    .line 1833
    .local v10, "mccPosition":I
    const-string v11, "mnc"

    invoke-virtual {v7, v11}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v12

    .line 1834
    .local v12, "mncPosition":I
    const/4 v13, -0x1

    if-eq v10, v13, :cond_12e

    if-ne v12, v13, :cond_9b

    goto/16 :goto_12e

    .line 1838
    :cond_9b
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v14

    add-int/2addr v14, v10

    .line 1839
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    add-int/2addr v9, v10

    add-int/lit8 v9, v9, 0x3

    .line 1838
    invoke-virtual {v7, v14, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 1839
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v13

    add-int/2addr v13, v12

    .line 1840
    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v11

    add-int/2addr v11, v12

    add-int/lit8 v11, v11, 0x3

    .line 1839
    invoke-virtual {v7, v13, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1841
    .local v9, "masterMccMnc":Ljava/lang/String;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[IR] MccMnc fetched from IMPI: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v0, v11}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1842
    if-eqz v9, :cond_117

    invoke-virtual {v9, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_eb

    goto :goto_117

    .line 1846
    :cond_eb
    array-length v8, v2

    const/4 v11, 0x0

    :goto_ed
    if-ge v11, v8, :cond_111

    aget-object v13, v2, v11

    .line 1847
    .local v13, "mccMnc":Ljava/lang/String;
    invoke-virtual {v9, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_10e

    .line 1848
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[IR] mccMnc matched, Returning mccmnc from IMPI: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1849
    return-object v9

    .line 1846
    .end local v13    # "mccMnc":Ljava/lang/String;
    :cond_10e
    add-int/lit8 v11, v11, 0x1

    goto :goto_ed

    .line 1852
    :cond_111
    const-string v8, "[IR] IMPI mcc/mnc not matched, returning default mccmnc"

    invoke-direct {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1853
    return-object v1

    .line 1843
    :cond_117
    :goto_117
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "[IR] IMPI MccMnc is null/empty, Returning default mccmnc: "

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1844
    return-object v1

    .line 1835
    .end local v9    # "masterMccMnc":Ljava/lang/String;
    :cond_12e
    :goto_12e
    const-string v8, "[IR] mcc/mnc position -1, returning default mccmnc"

    invoke-direct {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1836
    return-object v1

    .line 1829
    .end local v10    # "mccPosition":I
    .end local v12    # "mncPosition":I
    :cond_134
    :goto_134
    const-string v8, "[IR] impi is null/empty, returning default mccmnc"

    invoke-direct {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1830
    return-object v1
.end method

.method private static blacklist getPhoneId(Landroid/content/Intent;)I
    .registers 3
    .param p0, "incomingCallIntent"    # Landroid/content/Intent;

    .line 1257
    const/4 v0, -0x1

    if-nez p0, :cond_4

    .line 1258
    return v0

    .line 1261
    :cond_4
    const-string v1, "android:phoneId"

    invoke-virtual {p0, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private blacklist getSeqNum(Landroid/content/Intent;)I
    .registers 4
    .param p1, "incomingCallIntent"    # Landroid/content/Intent;

    .line 1147
    const/4 v0, -0x1

    if-nez p1, :cond_4

    .line 1148
    return v0

    .line 1151
    :cond_4
    const-string v1, "android:imsSeqNum"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private blacklist hookProprietaryImsListener()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1905
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    const/4 v1, 0x1

    if-nez v0, :cond_d

    .line 1906
    const-string v0, "hookProprietaryImsListener get NULL mMtkImsService so create it"

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1907
    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->createMtkImsService(Z)V

    .line 1910
    :cond_d
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mListener:Lcom/android/ims/internal/IImsRegistrationListener;

    if-nez v0, :cond_3a

    .line 1911
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "] hook proprietary IMS listener"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1912
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mNotifyOnly:Z

    .line 1913
    new-instance v0, Lcom/mediatek/ims/internal/MtkImsManager$1;

    invoke-direct {v0, p0}, Lcom/mediatek/ims/internal/MtkImsManager$1;-><init>(Lcom/mediatek/ims/internal/MtkImsManager;)V

    iput-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mListener:Lcom/android/ims/internal/IImsRegistrationListener;

    goto :goto_3f

    .line 2011
    :cond_3a
    const-string v0, "mListener was created"

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2014
    :goto_3f
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsListener:Lcom/mediatek/ims/internal/IMtkImsRegistrationListener;

    if-nez v0, :cond_4b

    .line 2015
    new-instance v0, Lcom/mediatek/ims/internal/MtkImsManager$2;

    invoke-direct {v0, p0}, Lcom/mediatek/ims/internal/MtkImsManager$2;-><init>(Lcom/mediatek/ims/internal/MtkImsManager;)V

    iput-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsListener:Lcom/mediatek/ims/internal/IMtkImsRegistrationListener;

    goto :goto_50

    .line 2060
    :cond_4b
    const-string v0, "mMtkListener was created"

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2064
    :goto_50
    const/16 v0, 0x6a

    :try_start_52
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    if-eqz v2, :cond_67

    .line 2065
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    iget-object v4, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mListener:Lcom/android/ims/internal/IImsRegistrationListener;

    iget-object v5, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsListener:Lcom/mediatek/ims/internal/IMtkImsRegistrationListener;

    iget-boolean v6, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mNotifyOnly:Z

    invoke-interface {v2, v3, v4, v5, v6}, Lcom/mediatek/ims/internal/IMtkImsService;->registerProprietaryImsListener(ILcom/android/ims/internal/IImsRegistrationListener;Lcom/mediatek/ims/internal/IMtkImsRegistrationListener;Z)V

    .line 2067
    iput-boolean v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mNotifyOnly:Z

    .line 2076
    nop

    .line 2077
    return-void

    .line 2069
    :cond_67
    const-string v1, "mMtkImsService is not ready yet"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2070
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "hookProprietaryImsListener()"

    invoke-direct {v1, v2, v0}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    throw v1
    :try_end_74
    .catch Landroid/os/RemoteException; {:try_start_52 .. :try_end_74} :catch_74

    .line 2073
    .restart local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    :catch_74
    move-exception v1

    .line 2074
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "registerProprietaryImsListener(listener)"

    invoke-direct {v2, v3, v1, v0}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method private blacklist is5gSupported()Z
    .registers 3

    .line 2550
    const-string v0, "ro.vendor.mtk_ps1_rat"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2551
    .local v0, "ps1Rat":Ljava/lang/String;
    const-string v1, "N"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    return v1
.end method

.method private blacklist isConvertRoamingStateForSpecificOP()Z
    .registers 9

    .line 619
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    .line 620
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 622
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    const-string v1, "mtk_carrier_wfc_mode_domestic_roaming_to_home"

    invoke-virtual {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    .line 624
    .local v1, "isWfcModeHomeForDomRoaming":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isWfcModeHomeForDomRoaming:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 626
    const/4 v2, 0x0

    .line 628
    .local v2, "ret":Z
    if-eqz v1, :cond_6f

    .line 629
    if-eqz v0, :cond_6a

    .line 630
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/telephony/TelephonyManager;->getServiceStateForSubscriber(I)Landroid/telephony/ServiceState;

    move-result-object v3

    .line 631
    .local v3, "ss":Landroid/telephony/ServiceState;
    if-eqz v3, :cond_64

    .line 632
    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getVoiceRoamingType()I

    move-result v4

    .line 633
    .local v4, "voiceRoamingType":I
    invoke-virtual {v3}, Landroid/telephony/ServiceState;->getDataRoamingType()I

    move-result v5

    .line 635
    .local v5, "dataRoamingType":I
    const/4 v6, 0x2

    if-eq v4, v6, :cond_42

    if-ne v5, v6, :cond_63

    .line 637
    :cond_42
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Convert roaming to HOME if it\'s domestic roaming,  voiceRoamingType: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, " dataRoamingType: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 640
    const/4 v2, 0x1

    .line 642
    .end local v4    # "voiceRoamingType":I
    .end local v5    # "dataRoamingType":I
    :cond_63
    goto :goto_69

    .line 643
    :cond_64
    const-string v4, "isConvertRoamingStateForSpecificOP(): ServiceState null"

    invoke-direct {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 645
    .end local v3    # "ss":Landroid/telephony/ServiceState;
    :goto_69
    goto :goto_6f

    .line 646
    :cond_6a
    const-string v3, "isConvertRoamingStateForSpecificOP(): TelephonyManager null"

    invoke-direct {p0, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 650
    :cond_6f
    :goto_6f
    return v2
.end method

.method private blacklist isFeatureEnabledByPlatformExt(I)Z
    .registers 7
    .param p1, "feature"    # I

    .line 1450
    const/4 v0, 0x1

    .line 1451
    .local v0, "isEnabled":Z
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    const-string v2, ", return "

    if-nez v1, :cond_28

    .line 1452
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid: context="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->logw(Ljava/lang/String;)V

    .line 1453
    return v0

    .line 1455
    :cond_28
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->getImsManagerPluginInstance(Landroid/content/Context;)Lcom/mediatek/ims/internal/ext/IImsManagerExt;

    move-result-object v1

    .line 1456
    .local v1, "imsMgrExt":Lcom/mediatek/ims/internal/ext/IImsManagerExt;
    if-nez v1, :cond_4f

    .line 1457
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "plugin null="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->logw(Ljava/lang/String;)V

    .line 1458
    return v0

    .line 1460
    :cond_4f
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    iget v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v1, v2, p1, v3}, Lcom/mediatek/ims/internal/ext/IImsManagerExt;->isFeatureEnabledByPlatform(Landroid/content/Context;II)Z

    move-result v0

    .line 1462
    return v0
.end method

.method private blacklist isLteSupported()Z
    .registers 3

    .line 1639
    const-string v0, "ro.vendor.mtk_ps1_rat"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1640
    .local v0, "ps1Rat":Ljava/lang/String;
    const-string v1, "L"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    return v1
.end method

.method public static blacklist isNonTtyOrTtyOnVolteEnabled(Landroid/content/Context;I)Z
    .registers 3
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneId"    # I

    .line 386
    invoke-static {}, Lcom/mediatek/ims/internal/MtkImsManager;->isSupportMims()Z

    move-result v0

    if-nez v0, :cond_a

    .line 387
    invoke-static {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getMainPhoneIdForSingleIms(Landroid/content/Context;)I

    move-result p1

    .line 389
    :cond_a
    invoke-static {p0, p1}, Lcom/mediatek/ims/internal/MtkImsManager;->getAppropriateManagerForPlugin(Landroid/content/Context;I)Lcom/mediatek/ims/internal/MtkImsManager;

    move-result-object v0

    .line 390
    invoke-virtual {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->isNonTtyOrTtyOnVolteEnabled()Z

    move-result v0

    .line 389
    return v0
.end method

.method private blacklist isOp09SimCard(Ljava/lang/String;)Z
    .registers 7
    .param p1, "iccId"    # Ljava/lang/String;

    .line 1541
    const/4 v0, 0x0

    .line 1542
    .local v0, "isOp09Card":Z
    const-string v1, "898603"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_84

    const-string v1, "898611"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_84

    .line 1543
    const-string v1, "8985302"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_84

    const-string v1, "8985307"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_84

    .line 1544
    const-string v1, "8985231"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2a

    goto :goto_84

    .line 1546
    :cond_2a
    const-string v1, "894900"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_85

    .line 1547
    const-string v1, ""

    .line 1548
    .local v1, "currentMccMnc":Ljava/lang/String;
    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    const-string v3, ""

    if-nez v2, :cond_41

    .line 1549
    const-string v2, "vendor.gsm.ril.uicc.mccmnc"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_5a

    .line 1551
    :cond_41
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "vendor.gsm.ril.uicc.mccmnc."

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1552
    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1554
    :goto_5a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isOp09SimCard, currentMccMnc:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1555
    if-eqz v1, :cond_85

    .line 1556
    const-string v2, "46011"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_82

    const-string v2, "46003"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_85

    .line 1557
    :cond_82
    const/4 v0, 0x1

    goto :goto_85

    .line 1545
    .end local v1    # "currentMccMnc":Ljava/lang/String;
    :cond_84
    :goto_84
    const/4 v0, 0x1

    .line 1560
    :cond_85
    :goto_85
    return v0
.end method

.method private blacklist isPhoneIdSupportIms(I)Z
    .registers 9
    .param p1, "phoneId"    # I

    .line 2149
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getMultiSimConfiguration()Landroid/telephony/TelephonyManager$MultiSimVariants;

    move-result-object v0

    .line 2150
    .local v0, "config":Landroid/telephony/TelephonyManager$MultiSimVariants;
    sget-object v1, Landroid/telephony/TelephonyManager$MultiSimVariants;->TSTS:Landroid/telephony/TelephonyManager$MultiSimVariants;

    const/4 v2, 0x1

    if-eq v0, v1, :cond_e

    .line 2151
    return v2

    .line 2154
    :cond_e
    const-string v1, "persist.vendor.ims_support"

    const/4 v3, 0x0

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 2155
    .local v1, "isImsSupport":I
    const-string v3, "persist.vendor.mims_support"

    invoke-static {v3, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 2156
    .local v3, "mimsCount":I
    const/4 v4, 0x0

    .line 2158
    .local v4, "result":Z
    if-eqz v1, :cond_77

    invoke-static {p1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v5

    if-nez v5, :cond_25

    goto :goto_77

    .line 2163
    :cond_25
    if-ne v3, v2, :cond_31

    .line 2164
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->getMainCapabilityPhoneId(Landroid/content/Context;)I

    move-result v2

    if-ne v2, p1, :cond_76

    .line 2165
    const/4 v4, 0x1

    goto :goto_76

    .line 2168
    :cond_31
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getProtocolStackId(I)I

    move-result v2

    .line 2169
    .local v2, "protocalStackId":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isPhoneIdSupportIms(), mimsCount:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", phoneId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", protocalStackId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", MainCapabilityPhoneId:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    .line 2171
    invoke-virtual {p0, v6}, Lcom/mediatek/ims/internal/MtkImsManager;->getMainCapabilityPhoneId(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2169
    invoke-direct {p0, v5}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2172
    if-gt v2, v3, :cond_76

    .line 2173
    const/4 v4, 0x1

    .line 2176
    .end local v2    # "protocalStackId":I
    :cond_76
    :goto_76
    return v4

    .line 2159
    :cond_77
    :goto_77
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "["

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "] isPhoneIdSupportIms, not support IMS"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2160
    return v4
.end method

.method public static blacklist isSupportMims()Z
    .registers 2

    .line 308
    const-string v0, "persist.vendor.mims_support"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-le v0, v1, :cond_a

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    return v1
.end method

.method static synthetic blacklist lambda$isImsOverNrEnabledByPlatform$0(I)Z
    .registers 2
    .param p0, "cap"    # I

    .line 2410
    const/4 v0, 0x2

    if-ne p0, v0, :cond_5

    const/4 v0, 0x1

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    return v0
.end method

.method private blacklist log(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1090
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1091
    return-void
.end method

.method private static blacklist logd(Ljava/lang/String;)V
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 1086
    const-string v0, "MtkImsManager"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1087
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1098
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1099
    return-void
.end method

.method private blacklist loge(Ljava/lang/String;Ljava/lang/Throwable;)V
    .registers 5
    .param p1, "s"    # Ljava/lang/String;
    .param p2, "t"    # Ljava/lang/Throwable;

    .line 1102
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsManager"

    invoke-static {v1, v0, p2}, Landroid/telephony/Rlog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1103
    return-void
.end method

.method private blacklist logi(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1107
    return-void
.end method

.method private blacklist logw(Ljava/lang/String;)V
    .registers 4
    .param p1, "s"    # Ljava/lang/String;

    .line 1094
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mLogTagPostfix:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "MtkImsManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1095
    return-void
.end method

.method private static blacklist sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .param p0, "s"    # Ljava/lang/String;

    .line 1110
    const-string v0, "MtkImsManager"

    invoke-static {v0, p0}, Landroid/telephony/Rlog;->pii(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private blacklist setComboFeatureValue(III)V
    .registers 20
    .param p1, "volte_en"    # I
    .param p2, "vt_en"    # I
    .param p3, "wfc_en"    # I

    .line 1659
    move-object/from16 v1, p0

    move/from16 v2, p2

    const/4 v0, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x2

    filled-new-array {v0, v3, v4, v5}, [I

    move-result-object v6

    .line 1663
    .local v6, "features":[I
    const/16 v7, 0xd

    const/16 v8, 0x12

    filled-new-array {v7, v7, v8, v8}, [I

    move-result-object v7

    .line 1665
    .local v7, "networks":[I
    filled-new-array {v0, v0, v0, v0}, [I

    move-result-object v8

    .line 1667
    .local v8, "setvalues":[I
    const-string v9, "persist.vendor.mtk.volte.enable"

    iget v10, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v9, v10}, Lcom/mediatek/ims/internal/MtkImsManager;->getFeaturePropValue(Ljava/lang/String;I)I

    move-result v9

    .line 1668
    .local v9, "oldvolteValue":I
    const-string v10, "persist.vendor.mtk.vilte.enable"

    iget v11, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v10, v11}, Lcom/mediatek/ims/internal/MtkImsManager;->getFeaturePropValue(Ljava/lang/String;I)I

    move-result v10

    .line 1669
    .local v10, "oldvilteValue":I
    const-string v11, "persist.vendor.mtk.viwifi.enable"

    iget v12, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v11, v12}, Lcom/mediatek/ims/internal/MtkImsManager;->getFeaturePropValue(Ljava/lang/String;I)I

    move-result v11

    .line 1670
    .local v11, "oldviwifiValue":I
    const-string v12, "persist.vendor.mtk.wfc.enable"

    iget v13, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v12, v13}, Lcom/mediatek/ims/internal/MtkImsManager;->getFeaturePropValue(Ljava/lang/String;I)I

    move-result v12

    .line 1672
    .local v12, "oldWfcValue":I
    const/4 v13, -0x1

    move/from16 v14, p1

    if-eq v14, v13, :cond_3f

    move v15, v14

    goto :goto_40

    :cond_3f
    move v15, v9

    :goto_40
    aput v15, v8, v0

    .line 1673
    if-eq v2, v13, :cond_46

    move v0, v2

    goto :goto_47

    :cond_46
    move v0, v10

    :goto_47
    aput v0, v8, v3

    .line 1674
    if-eq v2, v13, :cond_4d

    move v0, v2

    goto :goto_4e

    :cond_4d
    move v0, v11

    :goto_4e
    aput v0, v8, v5

    .line 1675
    move/from16 v3, p3

    if-eq v3, v13, :cond_56

    move v0, v3

    goto :goto_57

    :cond_56
    move v0, v12

    :goto_57
    aput v0, v8, v4

    .line 1677
    iget-object v0, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    iget v4, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v0, v4}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v4

    .line 1679
    .local v4, "imsManager":Lcom/android/ims/ImsManager;
    :try_start_61
    move-object v0, v4

    check-cast v0, Lcom/mediatek/ims/internal/MtkImsManager;

    invoke-virtual {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->getConfigInterfaceEx()Lcom/mediatek/ims/internal/MtkImsConfig;

    move-result-object v0

    .line 1680
    .local v0, "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    if-eqz v0, :cond_6f

    .line 1681
    iget-object v5, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mImsConfigListener:Lcom/android/ims/ImsConfigListener;

    invoke-virtual {v0, v6, v7, v8, v5}, Lcom/mediatek/ims/internal/MtkImsConfig;->setMultiFeatureValues([I[I[ILcom/android/ims/ImsConfigListener;)V
    :try_end_6f
    .catch Lcom/android/ims/ImsException; {:try_start_61 .. :try_end_6f} :catch_70

    .line 1686
    .end local v0    # "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    :cond_6f
    goto :goto_87

    .line 1684
    :catch_70
    move-exception v0

    .line 1685
    .local v0, "e":Lcom/android/ims/ImsException;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "setComboFeatureValue(): "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 1687
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_87
    return-void
.end method

.method private blacklist setWfcModeConfigEx(I)V
    .registers 4
    .param p1, "wfcMode"    # I

    .line 592
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setWfcModeConfigEx wfcMode:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 596
    :try_start_16
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getConfigInterfaceEx()Lcom/mediatek/ims/internal/MtkImsConfig;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/mediatek/ims/internal/MtkImsConfig;->setWfcMode(I)V
    :try_end_1d
    .catch Lcom/android/ims/ImsException; {:try_start_16 .. :try_end_1d} :catch_1e

    .line 599
    goto :goto_1f

    .line 597
    :catch_1e
    move-exception v0

    .line 600
    :goto_1f
    return-void
.end method

.method private blacklist supportMdAutoSetupIms()Z
    .registers 4

    .line 603
    const/4 v0, 0x0

    .line 604
    .local v0, "r":Z
    const-string v1, "ro.vendor.md_auto_setup_ims"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 605
    const/4 v0, 0x1

    .line 607
    :cond_10
    return v0
.end method


# virtual methods
.method protected blacklist ConvertRoamingStateForSpecificOP(Z)Z
    .registers 3
    .param p1, "isRoaming"    # Z

    .line 612
    if-eqz p1, :cond_9

    invoke-direct {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isConvertRoamingStateForSpecificOP()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 613
    const/4 p1, 0x0

    .line 615
    :cond_9
    return p1
.end method

.method public blacklist addImsConnectionStateListener(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2115
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    monitor-enter v0

    .line 2116
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ImsConnectionStateListener added: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2117
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2118
    invoke-direct {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->hookProprietaryImsListener()V

    .line 2119
    monitor-exit v0

    .line 2120
    return-void

    .line 2119
    :catchall_23
    move-exception v1

    monitor-exit v0
    :try_end_25
    .catchall {:try_start_3 .. :try_end_25} :catchall_23

    throw v1
.end method

.method protected blacklist changeMmTelCapabilityInternally(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V
    .registers 5
    .param p1, "r"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;

    .line 2281
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    if-eqz v0, :cond_2d

    .line 2282
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] changeMmTelCapabilityInternally "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2283
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v0, v1, p1}, Lcom/mediatek/ims/internal/IMtkImsService;->changeEnabledCapabilities(ILandroid/telephony/ims/feature/CapabilityChangeRequest;)V
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_2d} :catch_2e

    .line 2287
    :cond_2d
    goto :goto_45

    .line 2285
    :catch_2e
    move-exception v0

    .line 2286
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Fail to changeMmTelCapabilityInternally "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 2288
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_45
    return-void
.end method

.method public blacklist close()V
    .registers 2

    .line 765
    const-string v0, "close"

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 768
    invoke-super {p0}, Lcom/android/ims/ImsManager;->close()V

    .line 769
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkUt:Lcom/mediatek/ims/MtkImsUt;

    .line 770
    return-void
.end method

.method public blacklist createCallSession(II)Landroid/telephony/ims/ImsCallSession;
    .registers 9
    .param p1, "serviceType"    # I
    .param p2, "callType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2260
    :try_start_0
    new-instance v0, Landroid/telephony/ims/ImsCallProfile;

    invoke-direct {v0, p1, p2}, Landroid/telephony/ims/ImsCallProfile;-><init>(II)V

    .line 2261
    .local v0, "profile":Landroid/telephony/ims/ImsCallProfile;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createCallSession: profile = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2262
    invoke-super {p0, v0}, Lcom/android/ims/ImsManager;->createCallSession(Landroid/telephony/ims/ImsCallProfile;)Landroid/telephony/ims/ImsCallSession;

    move-result-object v1

    .line 2263
    .local v1, "imsCallSession":Landroid/telephony/ims/ImsCallSession;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "createCallSession: imsCallSession = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2264
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "createCallSession: imsCallSession.getSession() = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->getSession()Lcom/android/ims/internal/IImsCallSession;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2265
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    .line 2266
    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->getSession()Lcom/android/ims/internal/IImsCallSession;

    move-result-object v4

    .line 2265
    const/4 v5, 0x0

    invoke-interface {v2, v3, v0, v5, v4}, Lcom/mediatek/ims/internal/IMtkImsService;->createMtkCallSession(ILandroid/telephony/ims/ImsCallProfile;Landroid/telephony/ims/aidl/IImsCallSessionListener;Lcom/android/ims/internal/IImsCallSession;)Lcom/mediatek/ims/internal/IMtkImsCallSession;

    move-result-object v2

    .line 2268
    .local v2, "mtkImsCallSessionImpl":Lcom/mediatek/ims/internal/IMtkImsCallSession;
    new-instance v3, Lcom/mediatek/ims/internal/MtkImsCallSession;

    invoke-virtual {v1}, Landroid/telephony/ims/ImsCallSession;->getSession()Lcom/android/ims/internal/IImsCallSession;

    move-result-object v4

    invoke-direct {v3, v4, v2}, Lcom/mediatek/ims/internal/MtkImsCallSession;-><init>(Lcom/android/ims/internal/IImsCallSession;Lcom/mediatek/ims/internal/IMtkImsCallSession;)V
    :try_end_65
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_65} :catch_66

    return-object v3

    .line 2270
    .end local v0    # "profile":Landroid/telephony/ims/ImsCallProfile;
    .end local v1    # "imsCallSession":Landroid/telephony/ims/ImsCallSession;
    .end local v2    # "mtkImsCallSessionImpl":Lcom/mediatek/ims/internal/IMtkImsCallSession;
    :catch_66
    move-exception v0

    .line 2271
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CreateCallSession: Error, remote exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2273
    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2271
    const-string v2, "MtkImsManager"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2274
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "createCallSession()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method protected blacklist createCallSession(Landroid/telephony/ims/ImsCallProfile;)Landroid/telephony/ims/ImsCallSession;
    .registers 7
    .param p1, "profile"    # Landroid/telephony/ims/ImsCallProfile;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1423
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "createCallSession: profile = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1424
    invoke-super {p0, p1}, Lcom/android/ims/ImsManager;->createCallSession(Landroid/telephony/ims/ImsCallProfile;)Landroid/telephony/ims/ImsCallSession;

    move-result-object v0

    .line 1425
    .local v0, "imsCallSession":Landroid/telephony/ims/ImsCallSession;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createCallSession: imsCallSession = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1426
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createCallSession: imsCallSession.getSession() = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/telephony/ims/ImsCallSession;->getSession()Lcom/android/ims/internal/IImsCallSession;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1427
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0}, Landroid/telephony/ims/ImsCallSession;->getSession()Lcom/android/ims/internal/IImsCallSession;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v1, v2, p1, v4, v3}, Lcom/mediatek/ims/internal/IMtkImsService;->createMtkCallSession(ILandroid/telephony/ims/ImsCallProfile;Landroid/telephony/ims/aidl/IImsCallSessionListener;Lcom/android/ims/internal/IImsCallSession;)Lcom/mediatek/ims/internal/IMtkImsCallSession;

    move-result-object v1

    .line 1428
    .local v1, "mtkImsCallSessionImpl":Lcom/mediatek/ims/internal/IMtkImsCallSession;
    if-nez v1, :cond_5f

    .line 1429
    const-string v2, "createCallSession: mtkImsCallSessionImpl is null, so return imsCallSession"

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1430
    return-object v0

    .line 1432
    :cond_5f
    new-instance v2, Lcom/mediatek/ims/internal/MtkImsCallSession;

    invoke-virtual {v0}, Landroid/telephony/ims/ImsCallSession;->getSession()Lcom/android/ims/internal/IImsCallSession;

    move-result-object v3

    invoke-direct {v2, v3, v1}, Lcom/mediatek/ims/internal/MtkImsCallSession;-><init>(Lcom/android/ims/internal/IImsCallSession;Lcom/mediatek/ims/internal/IMtkImsCallSession;)V
    :try_end_68
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_68} :catch_69

    return-object v2

    .line 1434
    .end local v0    # "imsCallSession":Landroid/telephony/ims/ImsCallSession;
    .end local v1    # "mtkImsCallSessionImpl":Lcom/mediatek/ims/internal/IMtkImsCallSession;
    :catch_69
    move-exception v0

    .line 1435
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CreateCallSession: Error, remote exception: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1437
    invoke-virtual {v0}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1435
    const-string v2, "MtkImsManager"

    invoke-static {v2, v1}, Landroid/telephony/Rlog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1438
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "createCallSession()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist factoryReset()V
    .registers 5

    .line 1299
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v0

    .line 1300
    .local v0, "subId":I
    invoke-virtual {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->isSubIdValid(I)Z

    move-result v1

    if-nez v1, :cond_21

    .line 1301
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "factoryReset: invalid sub id, can not reset siminfo db settings; subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 1303
    return-void

    .line 1307
    :cond_21
    invoke-direct {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->is5gSupported()Z

    move-result v1

    if-eqz v1, :cond_38

    .line 1308
    const-string v1, "factoryReset: reset VoNR Setting"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1309
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1311
    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 1309
    const-string v3, "nr_advanced_calling_enabled"

    invoke-interface {v1, v0, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 1314
    :cond_38
    invoke-super {p0}, Lcom/android/ims/ImsManager;->factoryReset()V

    .line 1315
    return-void
.end method

.method public blacklist fallBackAospMTFlow()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2196
    const-string v0, "fallBackAospMTFlow"

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2199
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 2202
    :try_start_8
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v0, v1}, Lcom/mediatek/ims/internal/IMtkImsService;->fallBackAospMTFlow(I)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_8 .. :try_end_f} :catch_11

    .line 2206
    nop

    .line 2207
    return-void

    .line 2203
    :catch_11
    move-exception v0

    .line 2204
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "fallBackAospMTFlow()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist getConfigInterfaceEx()Lcom/mediatek/ims/internal/MtkImsConfig;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1321
    const-string v0, "getConfigInterfaceEx()"

    const/4 v1, 0x0

    .line 1324
    .local v1, "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 1327
    :try_start_6
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    .line 1328
    invoke-interface {v2, v3}, Lcom/mediatek/ims/internal/IMtkImsService;->getConfigInterfaceEx(I)Lcom/mediatek/ims/internal/IMtkImsConfig;

    move-result-object v2

    .line 1329
    .local v2, "binder":Lcom/mediatek/ims/internal/IMtkImsConfig;
    if-eqz v2, :cond_1a

    .line 1333
    new-instance v3, Lcom/mediatek/ims/internal/MtkImsConfig;

    iget-object v4, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-direct {v3, v2, v4}, Lcom/mediatek/ims/internal/MtkImsConfig;-><init>(Lcom/mediatek/ims/internal/IMtkImsConfig;Landroid/content/Context;)V

    move-object v0, v3

    .line 1337
    .end local v1    # "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    .end local v2    # "binder":Lcom/mediatek/ims/internal/IMtkImsConfig;
    .local v0, "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    nop

    .line 1338
    return-object v0

    .line 1330
    .end local v0    # "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    .restart local v1    # "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    .restart local v2    # "binder":Lcom/mediatek/ims/internal/IMtkImsConfig;
    :cond_1a
    new-instance v3, Lcom/android/ims/ImsException;

    const/16 v4, 0x83

    invoke-direct {v3, v0, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local v1    # "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    .end local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    throw v3
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_6 .. :try_end_22} :catch_22

    .line 1334
    .end local v2    # "binder":Lcom/mediatek/ims/internal/IMtkImsConfig;
    .restart local v1    # "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    .restart local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    :catch_22
    move-exception v2

    .line 1335
    .local v2, "e":Landroid/os/RemoteException;
    new-instance v3, Lcom/android/ims/ImsException;

    const/16 v4, 0x6a

    invoke-direct {v3, v0, v2, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v3
.end method

.method public blacklist getImsPdnStatus(I)I
    .registers 7
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2383
    const/4 v0, -0x1

    .line 2386
    .local v0, "status":I
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 2389
    :try_start_4
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    if-eqz v1, :cond_f

    .line 2390
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    invoke-interface {v1, p1}, Lcom/mediatek/ims/internal/IMtkImsService;->getImsPdnStatus(I)I

    move-result v1
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_e} :catch_11

    move v0, v1

    .line 2397
    :cond_f
    nop

    .line 2398
    return v0

    .line 2392
    :catch_11
    move-exception v1

    .line 2393
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fail to getImsPdnStatus "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 2394
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "getImsPdnStatus()"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v1, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2
.end method

.method protected blacklist getMainCapabilityPhoneId(Landroid/content/Context;)I
    .registers 3
    .param p1, "context"    # Landroid/content/Context;

    .line 1469
    invoke-static {p1}, Lcom/mediatek/ims/internal/MtkImsManager;->getMainPhoneIdForSingleIms(Landroid/content/Context;)I

    move-result v0

    return v0
.end method

.method protected blacklist getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1021
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/mediatek/ims/internal/MtkImsManager;->isImsSupportedOnDevice(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_72

    .line 1025
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/ims/MmTelFeatureConnection;

    .line 1026
    .local v0, "c":Lcom/android/ims/MmTelFeatureConnection;
    const/16 v1, 0x6a

    if-eqz v0, :cond_6a

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->isBinderAlive()Z

    move-result v2

    if-eqz v2, :cond_6a

    .line 1030
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getSubId()I

    move-result v3

    if-ne v2, v3, :cond_3a

    .line 1037
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    if-nez v2, :cond_39

    .line 1038
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->createMtkImsService(Z)V

    .line 1040
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    if-eqz v2, :cond_31

    goto :goto_39

    .line 1041
    :cond_31
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "MtkImsService is unavailable"

    invoke-direct {v2, v3, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2

    .line 1045
    :cond_39
    :goto_39
    return-object v0

    .line 1031
    :cond_3a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trying to get MmTelFeature when it is still setting up, curr subId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", target subId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 1032
    invoke-virtual {v0}, Lcom/android/ims/MmTelFeatureConnection;->getSubId()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1031
    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->logi(Ljava/lang/String;)V

    .line 1033
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Service is still initializing"

    invoke-direct {v2, v3, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2

    .line 1027
    :cond_6a
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Service is unavailable"

    invoke-direct {v2, v3, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2

    .line 1022
    .end local v0    # "c":Lcom/android/ims/MmTelFeatureConnection;
    :cond_72
    new-instance v0, Lcom/android/ims/ImsException;

    const-string v1, "IMS not supported on device."

    const/16 v2, 0x96

    invoke-direct {v0, v1, v2}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method public blacklist getPendingMtkCallSession(Ljava/lang/String;)Lcom/mediatek/ims/internal/IMtkImsCallSession;
    .registers 6
    .param p1, "callId"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2244
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "getPendingMtkCallSession callId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2247
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 2250
    :try_start_19
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v0, v1, p1}, Lcom/mediatek/ims/internal/IMtkImsService;->getPendingMtkCallSession(ILjava/lang/String;)Lcom/mediatek/ims/internal/IMtkImsCallSession;

    move-result-object v0
    :try_end_21
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_21} :catch_22

    return-object v0

    .line 2251
    :catch_22
    move-exception v0

    .line 2252
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "getPendingMtkCallSession()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist getSupplementaryServiceConfiguration()Lcom/android/ims/ImsUtInterface;
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 782
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkUt:Lcom/mediatek/ims/MtkImsUt;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkUt:Lcom/mediatek/ims/MtkImsUt;

    invoke-virtual {v0}, Lcom/mediatek/ims/MtkImsUt;->isBinderAlive()Z

    move-result v0

    if-nez v0, :cond_120

    .line 784
    :cond_c
    const/4 v0, 0x0

    :try_start_d
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;
    :try_end_10
    .catch Lcom/android/ims/ImsException; {:try_start_d .. :try_end_10} :catch_13e

    .line 788
    nop

    .line 791
    :try_start_11
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v1, v2}, Lcom/mediatek/ims/internal/IMtkImsService;->getMtkUtInterface(I)Lcom/mediatek/ims/internal/IMtkImsUt;

    move-result-object v1

    .line 793
    .local v1, "iMtkUt":Lcom/mediatek/ims/internal/IMtkImsUt;
    const/16 v2, 0x321

    if-eqz v1, :cond_12b

    .line 799
    iget v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v1, v3}, Lcom/mediatek/ims/internal/IMtkImsUt;->getUtInterface(I)Lcom/android/ims/internal/IImsUt;

    move-result-object v3

    .line 800
    .local v3, "iUt":Lcom/android/ims/internal/IImsUt;
    const-string v4, "iMtkUt.getUtInterface"

    invoke-direct {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 801
    if-eqz v3, :cond_123

    .line 808
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 809
    .local v2, "xcapUABuilder":Ljava/lang/StringBuilder;
    iget v4, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v4

    .line 810
    .local v4, "subId":I
    iget-object v5, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-static {v5}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/mediatek/ims/internal/MtkImsManager;->getMccMncForSubId(ILandroid/telephony/SubscriptionManager;)Ljava/lang/String;

    move-result-object v5

    .line 811
    .local v5, "currentMccmnc":Ljava/lang/String;
    const-string v6, "ro.boot.hardware.sku"

    invoke-static {v6}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 812
    .local v6, "modelNumber":Ljava/lang/String;
    const-string v7, "ro.build.id"

    invoke-static {v7, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 813
    .local v0, "softwareVersion":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "currentMccmnc: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", modelNumber: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", softwareVersion: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 816
    new-instance v7, Lcom/mediatek/ims/MtkImsUt;

    iget-object v8, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v8

    invoke-direct {v7, v3, v1, v8}, Lcom/mediatek/ims/MtkImsUt;-><init>(Lcom/android/ims/internal/IImsUt;Lcom/mediatek/ims/internal/IMtkImsUt;Ljava/util/concurrent/Executor;)V

    iput-object v7, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkUt:Lcom/mediatek/ims/MtkImsUt;

    .line 818
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_11f

    iget-object v7, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mccmncListForXcapUA:[Ljava/lang/String;

    .line 819
    invoke-static {v7}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_11f

    .line 820
    const-string v7, "PRD-IR92/11 term-Motorola/"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 821
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "-"

    .line 822
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 823
    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 825
    const-string v7, "26003"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_f2

    const-string v7, "2603"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b8

    goto :goto_f2

    .line 827
    :cond_b8
    const-string v7, "26002"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_ec

    const-string v7, "2602"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c9

    goto :goto_ec

    .line 830
    :cond_c9
    const-string v7, "26006"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_cf
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_cf} :catch_133

    const-string v8, " device-type/smart-phone 3gpp-gba"

    if-nez v7, :cond_e8

    :try_start_d3
    const-string v7, "2606"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_dc

    goto :goto_e8

    .line 833
    :cond_dc
    const-string v7, "26098"

    invoke-virtual {v5, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_f7

    .line 834
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_f7

    .line 832
    :cond_e8
    :goto_e8
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_f7

    .line 829
    :cond_ec
    :goto_ec
    const-string v7, " device-type/smart-phone mno-custom/none 3gpp-gba 3gpp-gba"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_f7

    .line 826
    :cond_f2
    :goto_f2
    const-string v7, " device-type/smart-phone mno-custom/260003 3gpp-gba"

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 837
    :cond_f7
    :goto_f7
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "xcapUABuilder.toString: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 839
    iget-object v7, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkUt:Lcom/mediatek/ims/MtkImsUt;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Lcom/mediatek/ims/MtkImsUt;->setupXcapUserAgentString(Ljava/lang/String;)V

    .line 840
    const-string v7, "setupXcapUserAgentString"

    invoke-direct {p0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V
    :try_end_11f
    .catch Landroid/os/RemoteException; {:try_start_d3 .. :try_end_11f} :catch_133

    .line 847
    .end local v0    # "softwareVersion":Ljava/lang/String;
    .end local v1    # "iMtkUt":Lcom/mediatek/ims/internal/IMtkImsUt;
    .end local v2    # "xcapUABuilder":Ljava/lang/StringBuilder;
    .end local v3    # "iUt":Lcom/android/ims/internal/IImsUt;
    .end local v4    # "subId":I
    .end local v5    # "currentMccmnc":Ljava/lang/String;
    .end local v6    # "modelNumber":Ljava/lang/String;
    :cond_11f
    nop

    .line 850
    :cond_120
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkUt:Lcom/mediatek/ims/MtkImsUt;

    return-object v0

    .line 802
    .restart local v1    # "iMtkUt":Lcom/mediatek/ims/internal/IMtkImsUt;
    .restart local v3    # "iUt":Lcom/android/ims/internal/IImsUt;
    :cond_123
    :try_start_123
    new-instance v0, Lcom/android/ims/ImsException;

    const-string v4, "getSupplementaryServiceConfiguration() - getUtInterface"

    invoke-direct {v0, v4, v2}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    throw v0

    .line 794
    .end local v3    # "iUt":Lcom/android/ims/internal/IImsUt;
    .restart local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    :cond_12b
    new-instance v0, Lcom/android/ims/ImsException;

    const-string v3, "getSupplementaryServiceConfiguration() - getMtkUtInterface"

    invoke-direct {v0, v3, v2}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    throw v0
    :try_end_133
    .catch Landroid/os/RemoteException; {:try_start_123 .. :try_end_133} :catch_133

    .line 843
    .end local v1    # "iMtkUt":Lcom/mediatek/ims/internal/IMtkImsUt;
    .restart local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    :catch_133
    move-exception v0

    .line 844
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "getSupplementaryServiceConfiguration()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1

    .line 785
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_13e
    move-exception v1

    .line 786
    .local v1, "e":Lcom/android/ims/ImsException;
    const-string v2, "getSupplementaryServiceConfiguration(): "

    invoke-direct {p0, v2, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 787
    return-object v0
.end method

.method protected blacklist getVonrSetting()Z
    .registers 2

    .line 2530
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isVonrEnabledByUser()Z

    move-result v0

    return v0
.end method

.method public blacklist getWfcRegErrorCode()I
    .registers 5

    .line 2327
    const/4 v0, 0x0

    .line 2329
    .local v0, "errorCode":I
    :try_start_1
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    if-eqz v1, :cond_30

    .line 2330
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v1, v2}, Lcom/mediatek/ims/internal/IMtkImsService;->getWfcRegErrorCode(I)I

    move-result v1

    move v0, v1

    .line 2331
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] getWfcRegErrorCode: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_30} :catch_31

    .line 2335
    :cond_30
    goto :goto_48

    .line 2333
    :catch_31
    move-exception v1

    .line 2334
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Fail to getWfcRegErrorCode "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 2336
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_48
    return v0
.end method

.method public blacklist hangupAllCall(I)V
    .registers 6
    .param p1, "phoneId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1240
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 1243
    :try_start_3
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    invoke-interface {v0, p1}, Lcom/mediatek/ims/internal/IMtkImsService;->hangupAllCall(I)V
    :try_end_8
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_8} :catch_a

    .line 1247
    nop

    .line 1248
    return-void

    .line 1244
    :catch_a
    move-exception v0

    .line 1245
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "hangupAll()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist isCrossSimEnabledByPlatform()Z
    .registers 5

    .line 708
    const-string v0, "ro.vendor.vodata_support"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    if-eq v0, v2, :cond_b

    .line 709
    return v1

    .line 712
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.vendor.dbg.vodata_avail_ovr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    .line 713
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 712
    const/4 v3, -0x1

    invoke-static {v0, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v2, :cond_37

    .line 714
    invoke-static {v1, v3}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v2, :cond_32

    goto :goto_37

    .line 719
    :cond_32
    invoke-super {p0}, Lcom/android/ims/ImsManager;->isCrossSimEnabledByPlatform()Z

    move-result v0

    return v0

    .line 716
    :cond_37
    :goto_37
    return v2
.end method

.method protected blacklist isDataRoaming()Z
    .registers 5

    .line 471
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    .line 472
    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 474
    .local v0, "tm":Landroid/telephony/TelephonyManager;
    const/4 v1, 0x0

    if-nez v0, :cond_13

    .line 475
    const-string v2, "isDataRoaming(): TelephonyManager null"

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 476
    return v1

    .line 479
    :cond_13
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/telephony/TelephonyManager;->getServiceStateForSubscriber(I)Landroid/telephony/ServiceState;

    move-result-object v2

    .line 480
    .local v2, "ss":Landroid/telephony/ServiceState;
    if-nez v2, :cond_23

    .line 481
    const-string v3, "isDataRoaming(): ServiceState null"

    invoke-direct {p0, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 482
    return v1

    .line 485
    :cond_23
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[SubId="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "] isDataRoaming(): "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 487
    invoke-virtual {v2}, Landroid/telephony/ServiceState;->getDataRoaming()Z

    move-result v1

    return v1
.end method

.method protected blacklist isDataRoamingSettingsEnabled()Z
    .registers 4

    .line 495
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "net.lte.data.roaming.setting"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 496
    .local v0, "isDataRoamingSettingsEnabled":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[SubId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "] isDataRoamingSettingsEnabled(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 497
    return v0
.end method

.method public blacklist isEnhanced4gLteModeSettingEnabledByUser()Z
    .registers 12

    .line 322
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v0

    .line 323
    .local v0, "sub":I
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    const-string v2, "volte_vt_enabled"

    const/4 v3, -0x1

    invoke-interface {v1, v0, v2, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v1

    .line 326
    .local v1, "setting":I
    const-string v2, "enhanced_4g_lte_on_by_default_bool"

    invoke-virtual {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v2

    .line 328
    .local v2, "onByDefault":Z
    nop

    .line 329
    const-string v4, "editable_enhanced_4g_lte_bool"

    invoke-virtual {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v4, :cond_29

    .line 330
    const-string v4, "hide_enhanced_4g_lte_bool"

    invoke-virtual {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_27

    goto :goto_29

    :cond_27
    move v4, v5

    goto :goto_2a

    :cond_29
    :goto_29
    move v4, v6

    .line 331
    .local v4, "isUiUnEditable":Z
    :goto_2a
    if-ne v1, v3, :cond_2e

    move v7, v6

    goto :goto_2f

    :cond_2e
    move v7, v5

    .line 332
    .local v7, "isSettingNotInitialized":Z
    :goto_2f
    iget v8, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-direct {p0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->isPhoneIdSupportIms(I)Z

    move-result v8

    .line 335
    .local v8, "isPSsupport":Z
    if-ne v0, v3, :cond_50

    .line 336
    iget-object v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    const-string v9, "phone"

    invoke-virtual {v3, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/TelephonyManager;

    .line 338
    .local v3, "manager":Landroid/telephony/TelephonyManager;
    iget v9, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v3, v9}, Landroid/telephony/TelephonyManager;->getSimState(I)I

    move-result v9

    .line 339
    .local v9, "cardState":I
    if-eq v9, v6, :cond_4b

    .line 340
    const/4 v2, 0x0

    goto :goto_50

    .line 342
    :cond_4b
    const-string v10, "isEnhanced4gLteModeSettingEnabledByUser, sim absent"

    invoke-direct {p0, v10}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 348
    .end local v3    # "manager":Landroid/telephony/TelephonyManager;
    .end local v9    # "cardState":I
    :cond_50
    :goto_50
    if-nez v4, :cond_54

    if-eqz v7, :cond_a2

    :cond_54
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isVoImsOptInEnabled()Z

    move-result v3

    if-nez v3, :cond_a2

    .line 349
    if-eqz v2, :cond_a1

    const-string v3, "ro.vendor.mtk_c2k_lte_mode"

    invoke-static {v3, v5}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v3

    if-eqz v3, :cond_a1

    .line 352
    iget-object v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v3

    .line 353
    .local v3, "subMgr":Landroid/telephony/SubscriptionManager;
    const/4 v5, 0x0

    .line 354
    .local v5, "subInfo":Landroid/telephony/SubscriptionInfo;
    if-eqz v3, :cond_71

    .line 355
    invoke-virtual {v3, v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v5

    .line 357
    :cond_71
    if-eqz v5, :cond_78

    invoke-virtual {v5}, Landroid/telephony/SubscriptionInfo;->getIccId()Ljava/lang/String;

    move-result-object v6

    goto :goto_79

    :cond_78
    const/4 v6, 0x0

    .line 358
    .local v6, "iccid":Ljava/lang/String;
    :goto_79
    invoke-static {v6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_a1

    invoke-direct {p0, v6}, Lcom/mediatek/ims/internal/MtkImsManager;->isOp09SimCard(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_a1

    .line 360
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v9

    iget v10, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v9, v10}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getCdmaCardType(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    move-result-object v9

    .line 361
    .local v9, "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    if-eqz v9, :cond_a1

    invoke-virtual {v9}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->is4GCard()Z

    move-result v10

    if-nez v10, :cond_a1

    sget-object v10, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-eq v9, v10, :cond_a1

    .line 363
    const-string v10, "isEnhanced4gLteModeSettingEnabledByUser, CT 3G card case"

    invoke-direct {p0, v10}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 364
    const/4 v2, 0x0

    .line 368
    .end local v3    # "subMgr":Landroid/telephony/SubscriptionManager;
    .end local v5    # "subInfo":Landroid/telephony/SubscriptionInfo;
    .end local v6    # "iccid":Ljava/lang/String;
    .end local v9    # "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    :cond_a1
    return v2

    .line 370
    :cond_a2
    if-ne v1, v6, :cond_a7

    if-eqz v8, :cond_a7

    move v5, v6

    :cond_a7
    return v5
.end method

.method public blacklist isImsOverNrEnabledByPlatform()Z
    .registers 5

    .line 2406
    const-string v0, "carrier_nr_availabilities_int_array"

    invoke-virtual {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->getIntArrayCarrierConfig(Ljava/lang/String;)[I

    move-result-object v0

    .line 2408
    .local v0, "nrCarrierCaps":[I
    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 2409
    :cond_a
    invoke-static {v0}, Ljava/util/Arrays;->stream([I)Ljava/util/stream/IntStream;

    move-result-object v2

    new-instance v3, Lcom/mediatek/ims/internal/MtkImsManager$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lcom/mediatek/ims/internal/MtkImsManager$$ExternalSyntheticLambda0;-><init>()V

    .line 2410
    invoke-interface {v2, v3}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result v2

    .line 2411
    .local v2, "voNrCarrierSupported":Z
    if-nez v2, :cond_1a

    return v1

    .line 2415
    :cond_1a
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isVonrEnabledByPlatform()Z

    move-result v1

    return v1
.end method

.method protected blacklist isImsResourceSupport(I)Z
    .registers 6
    .param p1, "feature"    # I

    .line 1271
    const/4 v0, 0x1

    .line 1272
    .local v0, "support":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isImsResourceSupport, feature:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1273
    const-string v1, "persist.vendor.mtk_dynamic_ims_switch"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_95

    .line 1275
    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v1

    if-nez v1, :cond_4c

    .line 1276
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid main phone "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", return true as don\'t care"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 1278
    return v0

    .line 1281
    :cond_4c
    :try_start_4c
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getConfigInterfaceEx()Lcom/mediatek/ims/internal/MtkImsConfig;

    move-result-object v1

    .line 1282
    .local v1, "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    if-eqz v1, :cond_5d

    .line 1283
    invoke-virtual {v1, p1}, Lcom/mediatek/ims/internal/MtkImsConfig;->getImsResCapability(I)I

    move-result v2
    :try_end_56
    .catch Lcom/android/ims/ImsException; {:try_start_4c .. :try_end_56} :catch_5e

    const/4 v3, 0x1

    if-eq v2, v3, :cond_5b

    .line 1284
    const/4 v3, 0x0

    goto :goto_5c

    :cond_5b
    nop

    :goto_5c
    move v0, v3

    .line 1288
    .end local v1    # "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    :cond_5d
    goto :goto_75

    .line 1286
    :catch_5e
    move-exception v1

    .line 1287
    .local v1, "e":Lcom/android/ims/ImsException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isImsResourceSupport() failed!"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 1290
    .end local v1    # "e":Lcom/android/ims/ImsException;
    :goto_75
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isImsResourceSupport("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") return "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1294
    :cond_95
    return v0
.end method

.method public blacklist isServiceAvailable()Z
    .registers 4

    .line 747
    const/4 v0, 0x1

    .line 748
    .local v0, "available":Z
    invoke-super {p0}, Lcom/android/ims/ImsManager;->isServiceAvailable()Z

    move-result v1

    if-nez v1, :cond_c

    .line 749
    const-string v1, "ImsService binder is not available and rebind again"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->logw(Ljava/lang/String;)V

    .line 752
    :cond_c
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    const/4 v2, 0x1

    if-nez v1, :cond_14

    .line 753
    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->createMtkImsService(Z)V

    .line 756
    :cond_14
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    if-eqz v1, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    move v0, v2

    .line 757
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "isServiceAvailable="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 758
    return v0
.end method

.method public blacklist isShowVonrSettingUI()Z
    .registers 9

    .line 2556
    const-string v0, "persist.vendor.dbg.vonr_ui_ovr"

    const/4 v1, -0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 2557
    .local v0, "dbg":I
    const/4 v2, 0x1

    if-ne v0, v2, :cond_10

    .line 2558
    const-string v1, "isShowVonrSettingUI: force show VoNR Setting UI"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->logi(Ljava/lang/String;)V

    .line 2559
    return v2

    .line 2560
    :cond_10
    const/4 v3, 0x0

    if-nez v0, :cond_19

    .line 2561
    const-string v1, "isShowVonrSettingUI: force hide VoNR Setting UI"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->logi(Ljava/lang/String;)V

    .line 2562
    return v3

    .line 2564
    :cond_19
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v4

    .line 2565
    .local v4, "sub":I
    iget-object v5, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    const-string v6, "vonr_ui_enabled"

    invoke-interface {v5, v4, v6, v1}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v5

    .line 2570
    .local v5, "setting":I
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "isShowVonrSettingUI: subId:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", set:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2571
    if-ne v5, v1, :cond_48

    .line 2572
    return v2

    .line 2574
    :cond_48
    if-ne v5, v2, :cond_4b

    goto :goto_4c

    :cond_4b
    move v2, v3

    :goto_4c
    return v2
.end method

.method protected blacklist isTestSim()Z
    .registers 7

    .line 1498
    iget v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    .line 1499
    .local v0, "phoneId":I
    const-string v1, "persist.vendor.mims_support"

    const/4 v2, 0x1

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v2, :cond_11

    .line 1500
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->getMainCapabilityPhoneId(Landroid/content/Context;)I

    move-result v0

    .line 1502
    :cond_11
    const/4 v1, 0x0

    .line 1503
    .local v1, "isTestSim":Z
    const-string v2, "0"

    const-string v3, "1"

    packed-switch v0, :pswitch_data_90

    goto :goto_46

    .line 1517
    :pswitch_1a
    const-string v4, "vendor.gsm.sim.ril.testsim.4"

    invoke-static {v4, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_46

    .line 1513
    :pswitch_25
    const-string v4, "vendor.gsm.sim.ril.testsim.3"

    invoke-static {v4, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1515
    goto :goto_46

    .line 1509
    :pswitch_30
    const-string v4, "vendor.gsm.sim.ril.testsim.2"

    invoke-static {v4, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1511
    goto :goto_46

    .line 1505
    :pswitch_3b
    const-string v4, "vendor.gsm.sim.ril.testsim"

    invoke-static {v4, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1507
    nop

    .line 1522
    :goto_46
    if-eqz v1, :cond_8f

    .line 1523
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    .line 1524
    const-string v3, "phone"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 1525
    .local v2, "tm":Landroid/telephony/TelephonyManager;
    invoke-virtual {v2, v0}, Landroid/telephony/TelephonyManager;->getSimOperatorNumericForPhone(I)Ljava/lang/String;

    move-result-object v3

    .line 1526
    .local v3, "currentMccMnc":Ljava/lang/String;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "isTestSim, currentMccMnc:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1527
    if-eqz v3, :cond_8f

    .line 1528
    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8f

    .line 1529
    const-string v4, "00101"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8f

    .line 1530
    const-string v4, "11111"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8f

    .line 1531
    const-string v4, "46011"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8f

    .line 1532
    const/4 v1, 0x0

    .line 1535
    .end local v2    # "tm":Landroid/telephony/TelephonyManager;
    .end local v3    # "currentMccMnc":Ljava/lang/String;
    :cond_8f
    return v1

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_30
        :pswitch_25
        :pswitch_1a
    .end packed-switch
.end method

.method protected blacklist isVTIgnoreDataChangedByOpid(Ljava/lang/String;)Z
    .registers 4
    .param p1, "optr"    # Ljava/lang/String;

    .line 1486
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

    .line 1487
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

    .line 1488
    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_37

    goto :goto_39

    .line 1492
    :cond_37
    const/4 v0, 0x0

    return v0

    .line 1489
    :cond_39
    :goto_39
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist isVolteEnabledByPlatform()Z
    .registers 12

    .line 402
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.dbg.volte_avail_ovr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    .line 403
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 402
    const/4 v2, -0x1

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_cc

    .line 405
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_29

    goto/16 :goto_cc

    .line 411
    :cond_29
    const/4 v0, 0x1

    .line 412
    .local v0, "isVolteResourceSupport":Z
    const/4 v1, 0x1

    .line 413
    .local v1, "isVonrResourceSupport":Z
    const/4 v2, 0x1

    .line 414
    .local v2, "isCarrierConfigSupport":Z
    const/4 v4, 0x1

    .line 415
    .local v4, "isGbaValidSupport":Z
    const/4 v5, 0x1

    .line 416
    .local v5, "isFeatureEnableByPlatformExt":Z
    const/4 v6, 0x1

    .line 417
    .local v6, "isPSsupport":Z
    const/16 v7, 0x44

    invoke-virtual {p0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->getLocalImsConfigKeyInt(I)I

    move-result v7

    const/4 v8, 0x0

    if-ne v7, v3, :cond_3a

    move v7, v3

    goto :goto_3b

    :cond_3a
    move v7, v8

    .line 420
    .local v7, "isOptInEnabled":Z
    :goto_3b
    invoke-virtual {p0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->isImsResourceSupport(I)Z

    move-result v0

    .line 425
    const/4 v9, 0x6

    invoke-virtual {p0, v9}, Lcom/mediatek/ims/internal/MtkImsManager;->isImsResourceSupport(I)Z

    move-result v1

    .line 427
    const-string v9, "carrier_volte_available_bool"

    invoke-virtual {p0, v9}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v2

    .line 429
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isGbaValid()Z

    move-result v4

    .line 430
    invoke-direct {p0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->isFeatureEnabledByPlatformExt(I)Z

    move-result v5

    .line 432
    iget v9, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-direct {p0, v9}, Lcom/mediatek/ims/internal/MtkImsManager;->isPhoneIdSupportIms(I)Z

    move-result v6

    .line 434
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Volte, isVolteResourceSupport:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", isVonrResourceSupport:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", isCarrierConfigSupport:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", isGbaValidSupport:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", isFeatureEnableByPlatformExt:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ", isPSsupport:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "isOptInEnabled:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {p0, v9}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 440
    if-eqz v7, :cond_af

    if-eqz v6, :cond_af

    .line 441
    return v3

    .line 444
    :cond_af
    const-string v9, "persist.vendor.volte_support"

    invoke-static {v9, v8}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v9

    if-ne v9, v3, :cond_ca

    .line 445
    invoke-direct {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isLteSupported()Z

    move-result v9

    if-eqz v9, :cond_ca

    if-nez v0, :cond_c1

    if-eqz v1, :cond_ca

    :cond_c1
    if-eqz v2, :cond_ca

    if-eqz v4, :cond_ca

    if-eqz v5, :cond_ca

    if-eqz v6, :cond_ca

    goto :goto_cb

    :cond_ca
    move v3, v8

    .line 444
    :goto_cb
    return v3

    .line 407
    .end local v0    # "isVolteResourceSupport":Z
    .end local v1    # "isVonrResourceSupport":Z
    .end local v2    # "isCarrierConfigSupport":Z
    .end local v4    # "isGbaValidSupport":Z
    .end local v5    # "isFeatureEnableByPlatformExt":Z
    .end local v6    # "isPSsupport":Z
    .end local v7    # "isOptInEnabled":Z
    :cond_cc
    :goto_cc
    return v3
.end method

.method public blacklist isVonrEnabledByPlatform()Z
    .registers 11

    .line 2425
    invoke-direct {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->is5gSupported()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 2426
    return v1

    .line 2428
    :cond_8
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->isImsResourceSupport(I)Z

    move-result v0

    .line 2430
    .local v0, "isVonrResourceSupport":Z
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isGbaValid()Z

    move-result v2

    .line 2431
    .local v2, "isGbaValidSupport":Z
    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->isFeatureEnabledByPlatformExt(I)Z

    move-result v3

    .line 2433
    .local v3, "isFeatureEnableByPlatformExt":Z
    iget v4, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-direct {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->isPhoneIdSupportIms(I)Z

    move-result v4

    .line 2435
    .local v4, "isPSsupport":Z
    if-eqz v0, :cond_66

    const-string v5, "ro.vendor.mtk_c2k_lte_mode"

    invoke-static {v5, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v5

    if-eqz v5, :cond_66

    .line 2437
    iget-object v5, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-static {v5}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v5

    .line 2438
    .local v5, "subMgr":Landroid/telephony/SubscriptionManager;
    const/4 v6, 0x0

    .line 2439
    .local v6, "subInfo":Landroid/telephony/SubscriptionInfo;
    if-eqz v5, :cond_36

    .line 2440
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfo(I)Landroid/telephony/SubscriptionInfo;

    move-result-object v6

    .line 2442
    :cond_36
    if-eqz v6, :cond_3d

    invoke-virtual {v6}, Landroid/telephony/SubscriptionInfo;->getIccId()Ljava/lang/String;

    move-result-object v7

    goto :goto_3e

    :cond_3d
    const/4 v7, 0x0

    .line 2443
    .local v7, "iccid":Ljava/lang/String;
    :goto_3e
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_66

    invoke-direct {p0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->isOp09SimCard(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_66

    .line 2445
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v8

    iget v9, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v8, v9}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getCdmaCardType(I)Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    move-result-object v8

    .line 2446
    .local v8, "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    if-eqz v8, :cond_66

    invoke-virtual {v8}, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->is4GCard()Z

    move-result v9

    if-nez v9, :cond_66

    sget-object v9, Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;->SIM_CARD:Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;

    if-eq v8, v9, :cond_66

    .line 2448
    const-string v9, "VoNR, isVonrEnabledByPlatform, CT 3G card case"

    invoke-direct {p0, v9}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2449
    const/4 v0, 0x0

    .line 2454
    .end local v5    # "subMgr":Landroid/telephony/SubscriptionManager;
    .end local v6    # "subInfo":Landroid/telephony/SubscriptionInfo;
    .end local v7    # "iccid":Ljava/lang/String;
    .end local v8    # "cardType":Lcom/mediatek/internal/telephony/MtkIccCardConstants$CardType;
    :cond_66
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "VoNR,  isVonrEnabledByPlatform, isVonrResourceSupport:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isGbaValidSupport:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isFeatureEnableByPlatformExt:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", isPSsupport:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2459
    const-string v5, "persist.vendor.volte_support"

    invoke-static {v5, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_ac

    if-eqz v0, :cond_ac

    if-eqz v2, :cond_ac

    if-eqz v3, :cond_ac

    if-eqz v4, :cond_ac

    move v1, v6

    :cond_ac
    return v1
.end method

.method public blacklist isVonrEnabledByUser()Z
    .registers 8

    .line 2535
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v0

    .line 2536
    .local v0, "sub":I
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    const-string v2, "nr_advanced_calling_enabled"

    const/4 v3, -0x1

    invoke-interface {v1, v0, v2, v3}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v1

    .line 2539
    .local v1, "setting":I
    const-string v2, "vonr_enabled_bool"

    invoke-virtual {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v2

    .line 2541
    .local v2, "onByDefault":Z
    iget v4, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-direct {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->isPhoneIdSupportIms(I)Z

    move-result v4

    .line 2542
    .local v4, "isPSsupport":Z
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "isVonrEnabledByUser, onByDefault: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ", setting: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/mediatek/ims/internal/MtkImsManager;->logd(Ljava/lang/String;)V

    .line 2543
    const/4 v5, 0x0

    const/4 v6, 0x1

    if-ne v1, v3, :cond_43

    .line 2544
    if-eqz v2, :cond_42

    if-eqz v4, :cond_42

    move v5, v6

    :cond_42
    return v5

    .line 2546
    :cond_43
    if-ne v1, v6, :cond_48

    if-eqz v4, :cond_48

    move v5, v6

    :cond_48
    return v5
.end method

.method public blacklist isVtEnabledByPlatform()Z
    .registers 9

    .line 521
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.dbg.vt_avail_ovr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    .line 522
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 521
    const/4 v2, -0x1

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_a5

    .line 524
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_29

    goto/16 :goto_a5

    .line 530
    :cond_29
    const/4 v0, 0x1

    .line 531
    .local v0, "isVilteResourceSupport":Z
    const/4 v1, 0x1

    .line 532
    .local v1, "isVinrResourceSupport":Z
    const/4 v2, 0x1

    .line 533
    .local v2, "isCarrierConfigSupport":Z
    const/4 v4, 0x1

    .line 534
    .local v4, "isGbaValidSupport":Z
    const/4 v5, 0x1

    .line 541
    .local v5, "isFeatureEnableByPlatformExt":Z
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isTestSim()Z

    move-result v6

    if-nez v6, :cond_3d

    .line 542
    invoke-virtual {p0, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->isImsResourceSupport(I)Z

    move-result v0

    .line 547
    const/4 v6, 0x7

    invoke-virtual {p0, v6}, Lcom/mediatek/ims/internal/MtkImsManager;->isImsResourceSupport(I)Z

    move-result v1

    .line 550
    :cond_3d
    const-string v6, "carrier_vt_available_bool"

    invoke-virtual {p0, v6}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v2

    .line 552
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isGbaValid()Z

    move-result v4

    .line 553
    invoke-direct {p0, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->isFeatureEnabledByPlatformExt(I)Z

    move-result v5

    .line 556
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Vt, isVilteResourceSupport:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", isVinrResourceSupport:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", isCarrierConfigSupport:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", isGbaValidSupport:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ", isFeatureEnableByPlatformExt:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 563
    const-string v6, "persist.vendor.vilte_support"

    const/4 v7, 0x0

    invoke-static {v6, v7}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v6

    if-ne v6, v3, :cond_a3

    .line 564
    invoke-direct {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isLteSupported()Z

    move-result v6

    if-eqz v6, :cond_a3

    if-nez v0, :cond_9c

    if-eqz v1, :cond_a3

    :cond_9c
    if-eqz v2, :cond_a3

    if-eqz v4, :cond_a3

    if-eqz v5, :cond_a3

    goto :goto_a4

    :cond_a3
    move v3, v7

    .line 563
    :goto_a4
    return v3

    .line 526
    .end local v0    # "isVilteResourceSupport":Z
    .end local v1    # "isVinrResourceSupport":Z
    .end local v2    # "isCarrierConfigSupport":Z
    .end local v4    # "isGbaValidSupport":Z
    .end local v5    # "isFeatureEnableByPlatformExt":Z
    :cond_a5
    :goto_a5
    return v3
.end method

.method public blacklist isWfcEnabledByPlatform()Z
    .registers 10

    .line 658
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "persist.dbg.wfc_avail_ovr"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    .line 659
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 658
    const/4 v2, -0x1

    invoke-static {v0, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_b2

    .line 661
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v3, :cond_29

    goto/16 :goto_b2

    .line 667
    :cond_29
    const/4 v0, 0x1

    .line 668
    .local v0, "isResourceSupport":Z
    const/4 v1, 0x1

    .line 669
    .local v1, "isCarrierConfigSupport":Z
    const/4 v2, 0x1

    .line 670
    .local v2, "isGbaValidSupport":Z
    const/4 v4, 0x1

    .line 671
    .local v4, "isFeatureEnableByPlatformExt":Z
    const/4 v5, 0x1

    .line 672
    .local v5, "wfcSupportAirplaneMode":Z
    const/4 v6, 0x0

    .line 674
    .local v6, "isAirplaneModeON":Z
    const/4 v7, 0x2

    invoke-virtual {p0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->isImsResourceSupport(I)Z

    move-result v0

    .line 676
    const-string v8, "carrier_wfc_ims_available_bool"

    invoke-virtual {p0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v1

    .line 678
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isGbaValid()Z

    move-result v2

    .line 679
    invoke-direct {p0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->isFeatureEnabledByPlatformExt(I)Z

    move-result v4

    .line 681
    const-string v7, "mtk_wos_flight_mode_support_bool"

    invoke-virtual {p0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v5

    .line 683
    invoke-direct {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getAirplaneModeFromSettings()Z

    move-result v6

    .line 685
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Wfc, isResourceSupport:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", isCarrierConfigSupport:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", isGbaValidSupport:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", isFeatureEnableByPlatformExt:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", wfcSupportAirplaneMode:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ", isAirplaneModeON:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 693
    const-string v7, "persist.vendor.mtk_wfc_support"

    const/4 v8, 0x0

    invoke-static {v7, v8}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v3, :cond_b0

    .line 694
    invoke-direct {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isLteSupported()Z

    move-result v7

    if-eqz v7, :cond_b0

    if-eqz v0, :cond_b0

    if-eqz v1, :cond_b0

    if-eqz v2, :cond_b0

    if-eqz v4, :cond_b0

    if-nez v5, :cond_af

    if-nez v6, :cond_b0

    :cond_af
    goto :goto_b1

    :cond_b0
    move v3, v8

    .line 693
    :goto_b1
    return v3

    .line 663
    .end local v0    # "isResourceSupport":Z
    .end local v1    # "isCarrierConfigSupport":Z
    .end local v2    # "isGbaValidSupport":Z
    .end local v4    # "isFeatureEnableByPlatformExt":Z
    .end local v5    # "wfcSupportAirplaneMode":Z
    .end local v6    # "isAirplaneModeON":Z
    :cond_b2
    :goto_b2
    return v3
.end method

.method public blacklist makeCall(Landroid/telephony/ims/ImsCallProfile;[Ljava/lang/String;Lcom/android/ims/ImsCall$Listener;)Lcom/android/ims/ImsCall;
    .registers 8
    .param p1, "profile"    # Landroid/telephony/ims/ImsCallProfile;
    .param p2, "callees"    # [Ljava/lang/String;
    .param p3, "listener"    # Lcom/android/ims/ImsCall$Listener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 866
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "makeCall :: profile="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", callees="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 867
    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 866
    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 871
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 873
    new-instance v0, Lcom/mediatek/ims/MtkImsCall;

    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/mediatek/ims/MtkImsCall;-><init>(Landroid/content/Context;Landroid/telephony/ims/ImsCallProfile;)V

    .line 875
    .local v0, "call":Lcom/android/ims/ImsCall;
    invoke-virtual {v0, p3}, Lcom/android/ims/ImsCall;->setListener(Lcom/android/ims/ImsCall$Listener;)V

    .line 876
    invoke-virtual {p0, p1}, Lcom/mediatek/ims/internal/MtkImsManager;->createCallSession(Landroid/telephony/ims/ImsCallProfile;)Landroid/telephony/ims/ImsCallSession;

    move-result-object v1

    .line 878
    .local v1, "session":Landroid/telephony/ims/ImsCallSession;
    if-eqz p2, :cond_4e

    array-length v2, p2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_4e

    .line 880
    const-string v2, "android.telephony.ims.extra.CONFERENCE"

    invoke-virtual {p1, v2}, Landroid/telephony/ims/ImsCallProfile;->getCallExtraBoolean(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4e

    .line 882
    const/4 v2, 0x0

    aget-object v2, p2, v2

    invoke-virtual {v0, v1, v2}, Lcom/android/ims/ImsCall;->start(Landroid/telephony/ims/ImsCallSession;Ljava/lang/String;)V

    goto :goto_51

    .line 884
    :cond_4e
    invoke-virtual {v0, v1, p2}, Lcom/android/ims/ImsCall;->start(Landroid/telephony/ims/ImsCallSession;[Ljava/lang/String;)V

    .line 887
    :goto_51
    return-object v0
.end method

.method public blacklist notifyRegServiceCapabilityChangedEvent(I)V
    .registers 7
    .param p1, "event"    # I

    .line 1582
    const/4 v0, 0x0

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_c4

    :pswitch_5
    goto/16 :goto_c3

    .line 1624
    :pswitch_7
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    monitor-enter v1

    .line 1625
    :try_start_a
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 1626
    .local v2, "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v3, v2, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v3, :cond_27

    .line 1627
    move-object v3, v2

    check-cast v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 1628
    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onWifiPdnOOSStateChanged(I)V

    .line 1630
    .end local v2    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_27
    goto :goto_10

    .line 1631
    :cond_28
    monitor-exit v1

    .line 1632
    goto/16 :goto_c3

    .line 1631
    :catchall_2b
    move-exception v0

    monitor-exit v1
    :try_end_2d
    .catchall {:try_start_a .. :try_end_2d} :catchall_2b

    throw v0

    .line 1614
    :pswitch_2e
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    monitor-enter v2

    .line 1615
    :try_start_31
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_37
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 1616
    .local v3, "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v4, v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v4, :cond_4d

    .line 1617
    move-object v4, v3

    check-cast v4, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 1618
    invoke-virtual {v4, v0}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onWifiPdnOOSStateChanged(I)V

    .line 1620
    .end local v3    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_4d
    goto :goto_37

    .line 1621
    :cond_4e
    monitor-exit v2

    .line 1622
    goto/16 :goto_c3

    .line 1621
    :catchall_51
    move-exception v0

    monitor-exit v2
    :try_end_53
    .catchall {:try_start_31 .. :try_end_53} :catchall_51

    throw v0

    .line 1604
    :pswitch_54
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    monitor-enter v2

    .line 1605
    :try_start_57
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_74

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 1606
    .restart local v3    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v4, v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v4, :cond_73

    .line 1607
    move-object v4, v3

    check-cast v4, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 1608
    invoke-virtual {v4, v1}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onWifiPdnOOSStateChanged(I)V

    .line 1610
    .end local v3    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_73
    goto :goto_5d

    .line 1611
    :cond_74
    monitor-exit v2

    .line 1612
    goto :goto_c3

    .line 1611
    :catchall_76
    move-exception v0

    monitor-exit v2
    :try_end_78
    .catchall {:try_start_57 .. :try_end_78} :catchall_76

    throw v0

    .line 1594
    :pswitch_79
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    monitor-enter v2

    .line 1595
    :try_start_7c
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_82
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_99

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 1596
    .restart local v3    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v4, v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v4, :cond_98

    .line 1597
    move-object v4, v3

    check-cast v4, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 1598
    invoke-virtual {v4, v0}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onImsEmergencyCapabilityChanged(Z)V

    .line 1600
    .end local v3    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_98
    goto :goto_82

    .line 1601
    :cond_99
    monitor-exit v2

    .line 1602
    goto :goto_c3

    .line 1601
    :catchall_9b
    move-exception v0

    monitor-exit v2
    :try_end_9d
    .catchall {:try_start_7c .. :try_end_9d} :catchall_9b

    throw v0

    .line 1584
    :pswitch_9e
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    monitor-enter v0

    .line 1585
    :try_start_a1
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_be

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/telephony/ims/RegistrationManager$RegistrationCallback;

    .line 1586
    .restart local v3    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    instance-of v4, v3, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    if-eqz v4, :cond_bd

    .line 1587
    move-object v4, v3

    check-cast v4, Lcom/mediatek/ims/MtkImsConnectionStateListener;

    .line 1588
    invoke-virtual {v4, v1}, Lcom/mediatek/ims/MtkImsConnectionStateListener;->onImsEmergencyCapabilityChanged(Z)V

    .line 1590
    .end local v3    # "callback":Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    :cond_bd
    goto :goto_a7

    .line 1591
    :cond_be
    monitor-exit v0

    .line 1592
    goto :goto_c3

    .line 1591
    :catchall_c0
    move-exception v1

    monitor-exit v0
    :try_end_c2
    .catchall {:try_start_a1 .. :try_end_c2} :catchall_c0

    throw v1

    .line 1636
    :goto_c3
    return-void

    :pswitch_data_c4
    .packed-switch 0x2
        :pswitch_9e
        :pswitch_5
        :pswitch_79
        :pswitch_54
        :pswitch_2e
        :pswitch_7
    .end packed-switch
.end method

.method public blacklist queryCapabilityStatus()Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    .registers 6

    .line 1769
    const-string v0, "queryCapabilityStatus = "

    const/4 v1, 0x0

    .line 1771
    .local v1, "capabilities":Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;
    :try_start_3
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMmTelConnectionRef:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/ims/MmTelFeatureConnection;

    invoke-virtual {v2}, Lcom/android/ims/MmTelFeatureConnection;->queryCapabilityStatus()Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    move-result-object v2
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_3 .. :try_end_f} :catch_27
    .catchall {:try_start_3 .. :try_end_f} :catchall_25

    move-object v1, v2

    .line 1777
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :goto_15
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1779
    return-object v1

    .line 1776
    :catchall_25
    move-exception v2

    goto :goto_4e

    .line 1772
    :catch_27
    move-exception v2

    .line 1773
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_28
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Fail to queryCapabilityStatus "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 1774
    new-instance v3, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;

    invoke-direct {v3}, Landroid/telephony/ims/feature/MmTelFeature$MmTelCapabilities;-><init>()V
    :try_end_47
    .catchall {:try_start_28 .. :try_end_47} :catchall_25

    move-object v1, v3

    .line 1777
    .end local v2    # "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_15

    :goto_4e
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto :goto_15
.end method

.method public blacklist removeImsConnectionStateListener(Landroid/telephony/ims/RegistrationManager$RegistrationCallback;)V
    .registers 5
    .param p1, "callback"    # Landroid/telephony/ims/RegistrationManager$RegistrationCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2126
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    monitor-enter v0

    .line 2127
    :try_start_3
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 2128
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ImsConnectionStateListener removed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mCallbacks:Ljava/util/ArrayList;

    .line 2129
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2128
    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2130
    monitor-exit v0

    .line 2131
    return-void

    .line 2130
    :catchall_30
    move-exception v1

    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_30

    throw v1
.end method

.method public blacklist setCallIndication(ILandroid/content/Intent;ZI)V
    .registers 24
    .param p1, "phoneId"    # I
    .param p2, "incomingCallIndication"    # Landroid/content/Intent;
    .param p3, "isAllow"    # Z
    .param p4, "cause"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1175
    move-object/from16 v1, p0

    move/from16 v10, p1

    move-object/from16 v11, p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setCallIndication :: phoneId="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", incomingCallIndication="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", isAllow="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v12, p3

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", cause="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move/from16 v13, p4

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1182
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 1184
    const/16 v0, 0x65

    if-eqz v11, :cond_aa

    .line 1189
    invoke-static/range {p2 .. p2}, Lcom/mediatek/ims/internal/MtkImsManager;->getPhoneId(Landroid/content/Intent;)I

    move-result v14

    .line 1191
    .local v14, "incomingPhoneId":I
    if-ne v10, v14, :cond_a2

    .line 1197
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/ims/internal/MtkImsManager;->getCallId(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v15

    .line 1199
    .local v15, "callId":Ljava/lang/String;
    if-eqz v15, :cond_9a

    .line 1205
    invoke-direct {v1, v11}, Lcom/mediatek/ims/internal/MtkImsManager;->getCallNum(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v16

    .line 1207
    .local v16, "callNum":Ljava/lang/String;
    if-eqz v16, :cond_92

    .line 1213
    invoke-direct {v1, v11}, Lcom/mediatek/ims/internal/MtkImsManager;->getSeqNum(Landroid/content/Intent;)I

    move-result v9

    .line 1215
    .local v9, "seqNum":I
    const/4 v2, -0x1

    if-eq v9, v2, :cond_8a

    .line 1221
    invoke-direct {v1, v11}, Lcom/mediatek/ims/internal/MtkImsManager;->getMtToNumber(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v17

    .line 1224
    .local v17, "toNumber":Ljava/lang/String;
    :try_start_66
    iget-object v2, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;
    :try_end_68
    .catch Landroid/os/RemoteException; {:try_start_66 .. :try_end_68} :catch_7d

    move/from16 v3, p1

    move-object v4, v15

    move-object/from16 v5, v16

    move v6, v9

    move-object/from16 v7, v17

    move/from16 v8, p3

    move/from16 v18, v9

    .end local v9    # "seqNum":I
    .local v18, "seqNum":I
    move/from16 v9, p4

    :try_start_76
    invoke-interface/range {v2 .. v9}, Lcom/mediatek/ims/internal/IMtkImsService;->setCallIndication(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;ZI)V
    :try_end_79
    .catch Landroid/os/RemoteException; {:try_start_76 .. :try_end_79} :catch_7b

    .line 1229
    nop

    .line 1230
    return-void

    .line 1226
    :catch_7b
    move-exception v0

    goto :goto_80

    .end local v18    # "seqNum":I
    .restart local v9    # "seqNum":I
    :catch_7d
    move-exception v0

    move/from16 v18, v9

    .line 1227
    .end local v9    # "seqNum":I
    .local v0, "e":Landroid/os/RemoteException;
    .restart local v18    # "seqNum":I
    :goto_80
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "setCallIndication()"

    const/16 v4, 0x6a

    invoke-direct {v2, v3, v0, v4}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v2

    .line 1216
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v17    # "toNumber":Ljava/lang/String;
    .end local v18    # "seqNum":I
    .restart local v9    # "seqNum":I
    :cond_8a
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "seqNum missing in the incoming call intent"

    invoke-direct {v2, v3, v0}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2

    .line 1208
    .end local v9    # "seqNum":I
    :cond_92
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Call Num missing in the incoming call intent"

    invoke-direct {v2, v3, v0}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2

    .line 1200
    .end local v16    # "callNum":Ljava/lang/String;
    :cond_9a
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Call ID missing in the incoming call intent"

    invoke-direct {v2, v3, v0}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2

    .line 1192
    .end local v15    # "callId":Ljava/lang/String;
    :cond_a2
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Service id is mismatched in the incoming call intent"

    invoke-direct {v2, v3, v0}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2

    .line 1185
    .end local v14    # "incomingPhoneId":I
    :cond_aa
    new-instance v2, Lcom/android/ims/ImsException;

    const-string v3, "Can\'t retrieve session with null intent"

    invoke-direct {v2, v3, v0}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v2
.end method

.method public blacklist setCallIndication(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)V
    .registers 16
    .param p1, "phoneId"    # I
    .param p2, "callId"    # Ljava/lang/String;
    .param p3, "callNum"    # Ljava/lang/String;
    .param p4, "seqNum"    # I
    .param p5, "toNumber"    # Ljava/lang/String;
    .param p6, "isAllow"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2226
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setCallIndication phoneId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", callId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",callNum:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2227
    invoke-static {p3}, Lcom/mediatek/ims/internal/MtkImsManager;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",seqNum:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",toNumber:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2228
    invoke-static {p5}, Lcom/mediatek/ims/internal/MtkImsManager;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ",isAllow:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2226
    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2231
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 2234
    :try_start_53
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    const/4 v8, -0x1

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    move v7, p6

    invoke-interface/range {v1 .. v8}, Lcom/mediatek/ims/internal/IMtkImsService;->setCallIndication(ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;ZI)V
    :try_end_5f
    .catch Landroid/os/RemoteException; {:try_start_53 .. :try_end_5f} :catch_61

    .line 2239
    nop

    .line 2240
    return-void

    .line 2236
    :catch_61
    move-exception v0

    .line 2237
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "setCallIndication()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist setDataRoamingSettingsEnabled(Z)V
    .registers 4
    .param p1, "enabled"    # Z

    .line 505
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SubId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] setDataRoamingSettingsEnabled(): "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "net.lte.data.roaming.setting"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_44

    const-string v1, "true"

    goto :goto_46

    :cond_44
    const-string v1, "false"

    :goto_46
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 507
    return-void
.end method

.method public blacklist setEnhanced4gLteModeVtSetting(Landroid/content/Context;ZZ)V
    .registers 20
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "e4genabled"    # Z
    .param p3, "vtenabled"    # Z

    .line 1692
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v3, p2

    .line 1693
    .local v3, "volte_value":I
    move/from16 v4, p3

    .line 1695
    .local v4, "vt_value":I
    const/4 v5, 0x0

    .line 1698
    .local v5, "enableViLte":Z
    iget v0, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v2, v0}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v6

    .line 1699
    .local v6, "imsManager":Lcom/android/ims/ImsManager;
    const-string v7, "setEnhanced4gLteModeVtSetting error"

    if-eqz v6, :cond_10d

    .line 1701
    :try_start_13
    invoke-virtual {v6}, Lcom/android/ims/ImsManager;->getConfigInterface()Lcom/android/ims/ImsConfig;

    move-result-object v0

    .line 1702
    .local v0, "config":Lcom/android/ims/ImsConfig;
    invoke-static {}, Lcom/mediatek/ims/internal/MtkImsManager;->isSupportMims()Z

    move-result v8
    :try_end_1b
    .catch Lcom/android/ims/ImsException; {:try_start_13 .. :try_end_1b} :catch_108

    const/4 v9, -0x1

    const-string v10, "volte_vt_enabled"

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-nez v8, :cond_41

    .line 1703
    :try_start_22
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v8

    if-eqz v8, :cond_2a

    move v8, v12

    goto :goto_2b

    :cond_2a
    move v8, v11

    .line 1704
    .local v8, "prevSetting":I
    :goto_2b
    iget-object v13, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v14

    .line 1706
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v15

    .line 1704
    invoke-interface {v13, v14, v10, v15}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 1707
    if-ne v4, v12, :cond_3c

    move v10, v12

    goto :goto_3d

    :cond_3c
    move v10, v11

    :goto_3d
    invoke-virtual {v1, v10}, Lcom/mediatek/ims/internal/MtkImsManager;->setVtSettingOnly(Z)V

    goto :goto_85

    .line 1709
    .end local v8    # "prevSetting":I
    :cond_41
    const-string v8, "editable_enhanced_4g_lte_bool"

    invoke-virtual {v1, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4b

    .line 1710
    move v8, v3

    goto :goto_4c

    :cond_4b
    move v8, v12

    .line 1711
    .local v8, "value":I
    :goto_4c
    iget-object v13, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 1712
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v14

    .line 1711
    invoke-interface {v13, v14, v10, v9}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->getIntegerSubscriptionProperty(ILjava/lang/String;I)I

    move-result v13

    .line 1715
    .local v13, "prevSetting":I
    if-ne v13, v8, :cond_62

    const-string v14, "vendor.ril.imsconfig.force.notify"

    .line 1716
    invoke-static {v14, v11}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v14

    if-nez v14, :cond_62

    .line 1717
    move v3, v13

    goto :goto_6f

    .line 1720
    :cond_62
    iget-object v14, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v15

    .line 1722
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    .line 1720
    invoke-interface {v14, v15, v10, v11}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 1724
    :goto_6f
    iget-object v11, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v14

    .line 1726
    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v15

    .line 1724
    invoke-interface {v11, v14, v10, v15}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 1728
    if-ne v4, v12, :cond_80

    move v10, v12

    goto :goto_81

    :cond_80
    const/4 v10, 0x0

    :goto_81
    invoke-virtual {v1, v10}, Lcom/mediatek/ims/internal/MtkImsManager;->setVtSettingOnly(Z)V

    move v8, v13

    .line 1731
    .end local v13    # "prevSetting":I
    .local v8, "prevSetting":I
    :goto_85
    iget v10, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v2, v10}, Lcom/mediatek/ims/internal/MtkImsManager;->isNonTtyOrTtyOnVolteEnabled(Landroid/content/Context;I)Z

    move-result v10

    if-eqz v10, :cond_c8

    .line 1732
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isVolteEnabledByPlatform()Z

    move-result v10

    if-eqz v10, :cond_c9

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isVtEnabledByPlatform()Z

    move-result v10

    if-eqz v10, :cond_c9

    .line 1733
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isTestSim()Z

    move-result v10

    if-eqz v10, :cond_ac

    .line 1734
    const-string v10, "persist.vendor.operator.optr"

    const-string v11, "OM"

    invoke-static {v10, v11}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Lcom/mediatek/ims/internal/MtkImsManager;->isVTIgnoreDataChangedByOpid(Ljava/lang/String;)Z

    move-result v10

    goto :goto_b2

    .line 1735
    :cond_ac
    const-string v10, "ignore_data_enabled_changed_for_video_calls"

    invoke-virtual {v1, v10}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v10

    :goto_b2
    nop

    .line 1737
    .local v10, "ignoreDataEnabledChanged":Z
    if-eqz p2, :cond_c5

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isVtEnabledByUser()Z

    move-result v11

    if-eqz v11, :cond_c5

    if-nez v10, :cond_c3

    .line 1738
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isDataEnabled()Z

    move-result v11

    if-eqz v11, :cond_c5

    :cond_c3
    move v11, v12

    goto :goto_c6

    :cond_c5
    const/4 v11, 0x0

    :goto_c6
    move v5, v11

    goto :goto_c9

    .line 1743
    .end local v10    # "ignoreDataEnabledChanged":Z
    :cond_c8
    move v3, v8

    .line 1746
    :cond_c9
    :goto_c9
    if-eqz p3, :cond_cf

    if-eqz v5, :cond_cf

    move v11, v12

    goto :goto_d0

    :cond_cf
    const/4 v11, 0x0

    :goto_d0
    invoke-direct {v1, v3, v11, v9}, Lcom/mediatek/ims/internal/MtkImsManager;->setComboFeatureValue(III)V

    .line 1748
    if-nez p2, :cond_ff

    if-eqz p3, :cond_d8

    goto :goto_ff

    .line 1751
    :cond_d8
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isTurnOffImsAllowedByPlatform()Z

    move-result v9

    if-eqz v9, :cond_107

    .line 1752
    invoke-virtual {v6}, Lcom/android/ims/ImsManager;->isVolteEnabledByPlatform()Z

    move-result v9

    if-eqz v9, :cond_ea

    .line 1753
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v9

    if-nez v9, :cond_107

    .line 1754
    :cond_ea
    invoke-virtual {v6}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatform()Z

    move-result v9

    if-eqz v9, :cond_f6

    .line 1755
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isWfcEnabledByUser()Z

    move-result v9

    if-nez v9, :cond_107

    .line 1756
    :cond_f6
    const-string v9, "setEnhanced4gLteModeVtSetting() : imsServiceAllowTurnOff -> turnOffIms"

    invoke-direct {v1, v9}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1757
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->turnOffIms()V

    goto :goto_107

    .line 1749
    :cond_ff
    :goto_ff
    const-string v9, "setEnhanced4gLteModeVtSetting() : turnOnIms"

    invoke-direct {v1, v9}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1750
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->turnOnIms()V
    :try_end_107
    .catch Lcom/android/ims/ImsException; {:try_start_22 .. :try_end_107} :catch_108

    .line 1761
    .end local v0    # "config":Lcom/android/ims/ImsConfig;
    :cond_107
    :goto_107
    goto :goto_128

    .line 1759
    .end local v8    # "prevSetting":I
    :catch_108
    move-exception v0

    .line 1760
    .local v0, "e":Lcom/android/ims/ImsException;
    invoke-direct {v1, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 1761
    .end local v0    # "e":Lcom/android/ims/ImsException;
    goto :goto_128

    .line 1763
    :cond_10d
    invoke-direct {v1, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 1764
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "getInstance null for phoneId="

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v7, v1, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 1766
    :goto_128
    return-void
.end method

.method public blacklist setImsPreCallInfo(ILjava/lang/String;Ljava/lang/String;Ljava/util/HashMap;[Ljava/lang/String;)V
    .registers 14
    .param p1, "mode"    # I
    .param p2, "address"    # Ljava/lang/String;
    .param p3, "fromUri"    # Ljava/lang/String;
    .param p5, "location"    # [Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2350
    .local p4, "extraHeaders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setImsPreCallInfo mode : "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", address: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Lcom/mediatek/ims/internal/MtkImsManager;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", fromUri: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2351
    invoke-static {p3}, Lcom/mediatek/ims/internal/MtkImsManager;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extraHeaders: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", location: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2350
    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2355
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 2358
    :try_start_49
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-interface/range {v1 .. v7}, Lcom/mediatek/ims/internal/IMtkImsService;->setImsPreCallInfo(IILjava/lang/String;Ljava/lang/String;Ljava/util/Map;[Ljava/lang/String;)V
    :try_end_55
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_55} :catch_57

    .line 2363
    nop

    .line 2364
    return-void

    .line 2360
    :catch_57
    move-exception v0

    .line 2361
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "setImsPreCallInfo()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist setMTRedirect(Z)V
    .registers 6
    .param p1, "enable"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2182
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setMTRedirect: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2185
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 2188
    :try_start_19
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v0, v1, p1}, Lcom/mediatek/ims/internal/IMtkImsService;->setMTRedirect(IZ)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_19 .. :try_end_20} :catch_22

    .line 2192
    nop

    .line 2193
    return-void

    .line 2189
    :catch_22
    move-exception v0

    .line 2190
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "setMTRedirect()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist setSipHeader(Ljava/util/HashMap;Ljava/lang/String;)V
    .registers 7
    .param p2, "fromUri"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 2211
    .local p1, "extraHeaders":Ljava/util/HashMap;, "Ljava/util/HashMap<Ljava/lang/String;Ljava/lang/String;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSipHeader fromUri: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {p2}, Lcom/mediatek/ims/internal/MtkImsManager;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", extraHeaders: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2214
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 2217
    :try_start_27
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v0, v1, p1, p2}, Lcom/mediatek/ims/internal/IMtkImsService;->setSipHeader(ILjava/util/Map;Ljava/lang/String;)V
    :try_end_2e
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_2e} :catch_30

    .line 2221
    nop

    .line 2222
    return-void

    .line 2218
    :catch_30
    move-exception v0

    .line 2219
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Lcom/android/ims/ImsException;

    const-string v2, "setSipHeader()"

    const/16 v3, 0x6a

    invoke-direct {v1, v2, v0, v3}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v1
.end method

.method public blacklist setVdpProvisioned(I)V
    .registers 6
    .param p1, "value"    # I

    .line 2306
    :try_start_0
    const-class v0, Lcom/android/ims/ImsManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Setting Vdp value to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2307
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getConfigInterface()Lcom/android/ims/ImsConfig;

    move-result-object v0

    const/16 v1, 0x3eb

    invoke-virtual {v0, v1, p1}, Lcom/android/ims/ImsConfig;->setProvisionedValue(II)I
    :try_end_25
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_25} :catch_26

    .line 2312
    goto :goto_4d

    .line 2309
    :catch_26
    move-exception v0

    .line 2310
    .local v0, "e":Lcom/android/ims/ImsException;
    const-class v1, Lcom/android/ims/ImsManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to set Vdp value to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2313
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_4d
    return-void
.end method

.method public blacklist setVoltePreferSetting(I)V
    .registers 5
    .param p1, "mode"    # I

    .line 457
    :try_start_0
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getConfigInterfaceEx()Lcom/mediatek/ims/internal/MtkImsConfig;

    move-result-object v0

    .line 458
    .local v0, "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    if-eqz v0, :cond_9

    .line 459
    invoke-virtual {v0, p1}, Lcom/mediatek/ims/internal/MtkImsConfig;->setVoltePreference(I)V
    :try_end_9
    .catch Lcom/android/ims/ImsException; {:try_start_0 .. :try_end_9} :catch_a

    .line 463
    .end local v0    # "config":Lcom/mediatek/ims/internal/MtkImsConfig;
    :cond_9
    goto :goto_21

    .line 461
    :catch_a
    move-exception v0

    .line 462
    .local v0, "e":Lcom/android/ims/ImsException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setVoltePreferSetting(): "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 464
    .end local v0    # "e":Lcom/android/ims/ImsException;
    :goto_21
    return-void
.end method

.method public blacklist setVonrSetting(Z)Z
    .registers 8
    .param p1, "enabled"    # Z

    .line 2487
    const/4 v0, 0x1

    .line 2488
    .local v0, "result":Z
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v1

    .line 2489
    .local v1, "subId":I
    invoke-virtual {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->isSubIdValid(I)Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_23

    .line 2490
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setVonrSetting: invalid sub id, can not set property in  siminfo db; subId="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 2492
    return v3

    .line 2497
    :cond_23
    iget-object v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    const-class v4, Landroid/telephony/TelephonyManager;

    invoke-virtual {v2, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/telephony/TelephonyManager;

    .line 2498
    .local v2, "tm":Landroid/telephony/TelephonyManager;
    if-eqz v2, :cond_3b

    invoke-virtual {v2, v1}, Landroid/telephony/TelephonyManager;->getCallState(I)I

    move-result v4

    if-eqz v4, :cond_3b

    .line 2499
    const-string v4, "setVonrSetting: failed because of in call."

    invoke-direct {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->logi(Ljava/lang/String;)V

    .line 2500
    return v3

    .line 2503
    :cond_3b
    iget-object v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 2505
    invoke-static {p1}, Lcom/mediatek/ims/internal/MtkImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v4

    .line 2503
    const-string v5, "nr_advanced_calling_enabled"

    invoke-interface {v3, v1, v5, v4}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 2508
    if-eqz p1, :cond_57

    :try_start_48
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v3

    if-nez v3, :cond_57

    .line 2509
    const-string v3, "setVonrSetting: VoLTE is off, need enable VoLTE and VoNR"

    invoke-direct {p0, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2510
    invoke-virtual {p0, p1}, Lcom/mediatek/ims/internal/MtkImsManager;->setEnhanced4gLteModeSetting(Z)V

    goto :goto_7f

    .line 2512
    :cond_57
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "setVonrSetting: set VoNR to "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2513
    new-instance v3, Landroid/telephony/ims/feature/CapabilityChangeRequest;

    invoke-direct {v3}, Landroid/telephony/ims/feature/CapabilityChangeRequest;-><init>()V

    .line 2514
    .local v3, "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isNonTtyOrTtyOnVolteEnabled()Z

    move-result v4

    .line 2516
    .local v4, "isNonTty":Z
    invoke-virtual {p0, v3, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->updateVoiceCellFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 2517
    invoke-virtual {p0, v3, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->updateVideoCallFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 2518
    invoke-virtual {p0, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V
    :try_end_7f
    .catch Lcom/android/ims/ImsException; {:try_start_48 .. :try_end_7f} :catch_80

    .line 2523
    .end local v3    # "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    .end local v4    # "isNonTty":Z
    :goto_7f
    goto :goto_98

    .line 2520
    :catch_80
    move-exception v3

    .line 2521
    .local v3, "e":Lcom/android/ims/ImsException;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "setVonrSetting, couldn\'t set config: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 2522
    const/4 v0, 0x0

    .line 2524
    .end local v3    # "e":Lcom/android/ims/ImsException;
    :goto_98
    return v0
.end method

.method public blacklist setVonrSettingUiEnable(Z)Z
    .registers 6
    .param p1, "isShow"    # Z

    .line 2579
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v0

    .line 2580
    .local v0, "subId":I
    const-string v1, "persist.vendor.dbg.vonr_ui_ovr"

    const-string v2, "-1"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 2581
    invoke-virtual {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->isSubIdValid(I)Z

    move-result v1

    if-eqz v1, :cond_34

    .line 2582
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setVonrSettingUiEnable: set to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2583
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 2585
    invoke-static {p1}, Lcom/mediatek/ims/internal/MtkImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v2

    .line 2583
    const-string v3, "vonr_ui_enabled"

    invoke-interface {v1, v0, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 2586
    const/4 v1, 0x1

    return v1

    .line 2588
    :cond_34
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setVonrSettingUiEnable: invalid sub id, can not set property in  siminfo db; subId="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 2590
    const/4 v1, 0x0

    return v1
.end method

.method public blacklist setVtSettingOnly(Z)V
    .registers 6
    .param p1, "enabled"    # Z

    .line 574
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v1

    .line 575
    invoke-static {p1}, Lcom/mediatek/ims/internal/MtkImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v2

    .line 574
    const-string v3, "vt_ims_enabled"

    invoke-interface {v0, v1, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 576
    return-void
.end method

.method public blacklist setWfcRegErrorCode(I)V
    .registers 5
    .param p1, "errorCode"    # I

    .line 2317
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    if-eqz v0, :cond_2d

    .line 2318
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "] setWfcRegErrorCode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2319
    iget-object v0, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v0, v1, p1}, Lcom/mediatek/ims/internal/IMtkImsService;->setWfcRegErrorCode(II)V
    :try_end_2d
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_2d} :catch_2e

    .line 2323
    :cond_2d
    goto :goto_45

    .line 2321
    :catch_2e
    move-exception v0

    .line 2322
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Fail to setWfcRegErrorCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;)V

    .line 2324
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_45
    return-void
.end method

.method protected blacklist shouldEnableImsForIR()Z
    .registers 7

    .line 1786
    sget-boolean v0, Lcom/mediatek/ims/internal/MtkImsManager;->mSupportImsiSwitch:Z

    const/4 v1, 0x1

    if-nez v0, :cond_b

    .line 1787
    const-string v0, "[IR] IMSI switch feature not supported"

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1788
    return v1

    .line 1790
    :cond_b
    const/4 v0, 0x1

    .line 1791
    .local v0, "enableIms":Z
    iget v2, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-static {v2}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v2

    .line 1792
    .local v2, "subId":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_1b

    .line 1793
    const-string v3, "[IR] shouldEnableImsForIR: Invalid subId so return"

    invoke-direct {p0, v3}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1794
    return v1

    .line 1796
    :cond_1b
    const-string v1, "0"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->getOperatorNumericFromImpi(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1797
    .local v3, "permanentMccMnc":Ljava/lang/String;
    iget-object v4, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->getMccMncForSubId(ILandroid/telephony/SubscriptionManager;)Ljava/lang/String;

    move-result-object v4

    .line 1798
    .local v4, "currentMccMnc":Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_38

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    .line 1799
    const/4 v0, 0x0

    .line 1801
    :cond_38
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "[IR] updateVolteFeatureValue: subId = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", phoneId = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v5, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", Current currentMccMnc = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", permanentMccMnc = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", enableIms = "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1806
    return v0
.end method

.method protected blacklist shouldForceUpdated()Z
    .registers 3

    .line 375
    const-string v0, "vendor.ril.imsconfig.force.notify"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_a

    const/4 v1, 0x1

    :cond_a
    return v1
.end method

.method public blacklist takeCall(Lcom/android/ims/internal/IImsCallSession;Landroid/os/Bundle;Lcom/android/ims/ImsCall$Listener;)Lcom/android/ims/ImsCall;
    .registers 11
    .param p1, "session"    # Lcom/android/ims/internal/IImsCallSession;
    .param p2, "incomingCallExtras"    # Landroid/os/Bundle;
    .param p3, "listener"    # Lcom/android/ims/ImsCall$Listener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/android/ims/ImsException;
        }
    .end annotation

    .line 1357
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "takeCall :: incomingCall="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/ims/internal/MtkImsManager;->sensitiveEncode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1361
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getOrThrowExceptionIfServiceUnavailable()Lcom/android/ims/MmTelFeatureConnection;

    .line 1363
    if-eqz p2, :cond_98

    .line 1369
    const-string v0, "android:ussd"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 1370
    .local v0, "isUssd":Z
    if-eqz v0, :cond_45

    .line 1371
    const-string v1, "takeCall :: isUssd = true, invoke original AOPS\'s takeCall()"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1372
    invoke-super {p0, p1, p3}, Lcom/android/ims/ImsManager;->takeCall(Lcom/android/ims/internal/IImsCallSession;Lcom/android/ims/ImsCall$Listener;)Lcom/android/ims/ImsCall;

    move-result-object v1

    return-object v1

    .line 1376
    :cond_45
    invoke-static {p2}, Lcom/mediatek/ims/internal/MtkImsManager;->getCallId(Landroid/os/Bundle;)Ljava/lang/String;

    move-result-object v2

    .line 1378
    .local v2, "callId":Ljava/lang/String;
    if-nez v2, :cond_55

    .line 1379
    const-string v1, "takeCall :: callId is null, invoke original AOSP\'s takeCall()"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1380
    invoke-super {p0, p1, p3}, Lcom/android/ims/ImsManager;->takeCall(Lcom/android/ims/internal/IImsCallSession;Lcom/android/ims/ImsCall$Listener;)Lcom/android/ims/ImsCall;

    move-result-object v1

    return-object v1

    .line 1385
    :cond_55
    :try_start_55
    iget-object v3, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mMtkImsService:Lcom/mediatek/ims/internal/IMtkImsService;

    iget v4, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mPhoneId:I

    invoke-interface {v3, v4, v2}, Lcom/mediatek/ims/internal/IMtkImsService;->getPendingMtkCallSession(ILjava/lang/String;)Lcom/mediatek/ims/internal/IMtkImsCallSession;

    move-result-object v3

    .line 1388
    .local v3, "mtkSession":Lcom/mediatek/ims/internal/IMtkImsCallSession;
    if-nez v3, :cond_69

    .line 1389
    const-string v4, "takeCall :: mtkSession is null, invoke original AOSP\'s takeCall()"

    invoke-direct {p0, v4}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1390
    invoke-super {p0, p1, p3}, Lcom/android/ims/ImsManager;->takeCall(Lcom/android/ims/internal/IImsCallSession;Lcom/android/ims/ImsCall$Listener;)Lcom/android/ims/ImsCall;

    move-result-object v1

    return-object v1

    .line 1392
    :cond_69
    invoke-interface {v3}, Lcom/mediatek/ims/internal/IMtkImsCallSession;->getIImsCallSession()Lcom/android/ims/internal/IImsCallSession;

    move-result-object v4

    move-object p1, v4

    .line 1394
    invoke-interface {v3}, Lcom/mediatek/ims/internal/IMtkImsCallSession;->getCallProfile()Landroid/telephony/ims/ImsCallProfile;

    move-result-object v4

    .line 1395
    .local v4, "callProfile":Landroid/telephony/ims/ImsCallProfile;
    if-eqz v4, :cond_87

    .line 1399
    new-instance v5, Lcom/mediatek/ims/MtkImsCall;

    iget-object v6, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mContext:Landroid/content/Context;

    invoke-direct {v5, v6, v4}, Lcom/mediatek/ims/MtkImsCall;-><init>(Landroid/content/Context;Landroid/telephony/ims/ImsCallProfile;)V

    .line 1401
    .local v5, "call":Lcom/android/ims/ImsCall;
    new-instance v6, Lcom/mediatek/ims/internal/MtkImsCallSession;

    invoke-direct {v6, p1, v3}, Lcom/mediatek/ims/internal/MtkImsCallSession;-><init>(Lcom/android/ims/internal/IImsCallSession;Lcom/mediatek/ims/internal/IMtkImsCallSession;)V

    invoke-virtual {v5, v6}, Lcom/android/ims/ImsCall;->attachSession(Landroid/telephony/ims/ImsCallSession;)V

    .line 1402
    invoke-virtual {v5, p3}, Lcom/android/ims/ImsCall;->setListener(Lcom/android/ims/ImsCall$Listener;)V

    .line 1404
    return-object v5

    .line 1396
    .end local v5    # "call":Lcom/android/ims/ImsCall;
    :cond_87
    new-instance v5, Lcom/android/ims/ImsException;

    const-string v6, "takeCall(): profile is null"

    invoke-direct {v5, v6, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    .end local v0    # "isUssd":Z
    .end local v2    # "callId":Ljava/lang/String;
    .end local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    .end local p1    # "session":Lcom/android/ims/internal/IImsCallSession;
    .end local p2    # "incomingCallExtras":Landroid/os/Bundle;
    .end local p3    # "listener":Lcom/android/ims/ImsCall$Listener;
    throw v5
    :try_end_8f
    .catchall {:try_start_55 .. :try_end_8f} :catchall_8f

    .line 1405
    .end local v3    # "mtkSession":Lcom/mediatek/ims/internal/IMtkImsCallSession;
    .end local v4    # "callProfile":Landroid/telephony/ims/ImsCallProfile;
    .restart local v0    # "isUssd":Z
    .restart local v2    # "callId":Ljava/lang/String;
    .restart local p0    # "this":Lcom/mediatek/ims/internal/MtkImsManager;
    .restart local p1    # "session":Lcom/android/ims/internal/IImsCallSession;
    .restart local p2    # "incomingCallExtras":Landroid/os/Bundle;
    .restart local p3    # "listener":Lcom/android/ims/ImsCall$Listener;
    :catchall_8f
    move-exception v3

    .line 1406
    .local v3, "t":Ljava/lang/Throwable;
    new-instance v4, Lcom/android/ims/ImsException;

    const-string v5, "takeCall()"

    invoke-direct {v4, v5, v3, v1}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;I)V

    throw v4

    .line 1364
    .end local v0    # "isUssd":Z
    .end local v2    # "callId":Ljava/lang/String;
    .end local v3    # "t":Ljava/lang/Throwable;
    :cond_98
    new-instance v0, Lcom/android/ims/ImsException;

    const-string v1, "Can\'t retrieve session with null intent"

    const/16 v2, 0x65

    invoke-direct {v0, v1, v2}, Lcom/android/ims/ImsException;-><init>(Ljava/lang/String;I)V

    throw v0
.end method

.method protected blacklist updateViWifiFeatureValue()V
    .registers 4

    .line 581
    const-string v0, "updateViWifiFeature"

    invoke-direct {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->logi(Ljava/lang/String;)V

    .line 582
    new-instance v0, Landroid/telephony/ims/feature/CapabilityChangeRequest;

    invoke-direct {v0}, Landroid/telephony/ims/feature/CapabilityChangeRequest;-><init>()V

    .line 583
    .local v0, "request":Landroid/telephony/ims/feature/CapabilityChangeRequest;
    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isNonTtyOrTtyOnVolteEnabled()Z

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->updateVideoCallFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V

    .line 585
    :try_start_11
    invoke-virtual {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->changeMmTelCapability(Landroid/telephony/ims/feature/CapabilityChangeRequest;)V
    :try_end_14
    .catch Lcom/android/ims/ImsException; {:try_start_11 .. :try_end_14} :catch_15

    .line 588
    goto :goto_1b

    .line 586
    :catch_15
    move-exception v1

    .line 587
    .local v1, "e":Lcom/android/ims/ImsException;
    const-string v2, "setWfcNonPersistent(): "

    invoke-direct {p0, v2, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->loge(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 589
    .end local v1    # "e":Lcom/android/ims/ImsException;
    :goto_1b
    return-void
.end method

.method protected blacklist updateVideoCallFeatureValue(Landroid/telephony/ims/feature/CapabilityChangeRequest;Z)V
    .registers 27
    .param p1, "request"    # Landroid/telephony/ims/feature/CapabilityChangeRequest;
    .param p2, "isNonTty"    # Z

    .line 897
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isVtEnabledByPlatform()Z

    move-result v3

    .line 898
    .local v3, "available":Z
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isVtEnabledByUser()Z

    move-result v4

    .line 899
    .local v4, "vtEnabled":Z
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isEnhanced4gLteModeSettingEnabledByUser()Z

    move-result v5

    .line 900
    .local v5, "advancedEnabled":Z
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isDataEnabled()Z

    move-result v6

    .line 901
    .local v6, "isDataEnabled":Z
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isTestSim()Z

    move-result v7

    const-string v8, "OM"

    const-string v9, "persist.vendor.operator.optr"

    if-eqz v7, :cond_29

    .line 902
    invoke-static {v9, v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->isVTIgnoreDataChangedByOpid(Ljava/lang/String;)Z

    move-result v7

    goto :goto_2f

    .line 903
    :cond_29
    const-string v7, "ignore_data_enabled_changed_for_video_calls"

    invoke-virtual {v0, v7}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v7

    :goto_2f
    nop

    .line 904
    .local v7, "ignoreDataEnabledChanged":Z
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isDataRoaming()Z

    move-result v10

    if-eqz v10, :cond_3f

    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isDataRoamingSettingsEnabled()Z

    move-result v10

    if-eqz v10, :cond_3d

    goto :goto_3f

    :cond_3d
    const/4 v10, 0x0

    goto :goto_40

    :cond_3f
    :goto_3f
    const/4 v10, 0x1

    .line 905
    .local v10, "isDataRoamingEnable":Z
    :goto_40
    const-string v13, "mtk_ignore_data_roaming_for_video_calls"

    invoke-virtual {v0, v13}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v13

    .line 907
    .local v13, "ignoreDataRoaming":Z
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isImsOverNrEnabledByPlatform()Z

    move-result v14

    .line 917
    .local v14, "nrAvailable":Z
    if-eqz v3, :cond_5c

    if-eqz v4, :cond_5c

    if-eqz v2, :cond_5c

    if-eqz v5, :cond_5c

    if-nez v7, :cond_5a

    if-eqz v6, :cond_5c

    if-nez v13, :cond_5a

    if-eqz v10, :cond_5c

    :cond_5a
    const/4 v15, 0x1

    goto :goto_5d

    :cond_5c
    const/4 v15, 0x0

    .line 921
    .local v15, "isVilteFeatureOn":Z
    :goto_5d
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "updateVideoCallFeatureValue ViLTE: available = "

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", vtEnabled = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", advancedCallEnabled = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", nonTTY = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", ignoreDataEnabledChanged = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", data enabled = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", ignoreDataRoaming = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", data roaming enabled = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", nrAvailable = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, ", is test sim = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 930
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isTestSim()Z

    move-result v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " (ignore data = "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    .line 932
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isTestSim()Z

    move-result v12

    if-nez v12, :cond_d9

    const-string v8, "No need to check"

    goto :goto_e5

    .line 933
    :cond_d9
    invoke-static {v9, v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->isVTIgnoreDataChangedByOpid(Ljava/lang/String;)Z

    move-result v8

    invoke-static {v8}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v8

    :goto_e5
    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 921
    invoke-direct {v0, v8}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 936
    const/4 v8, 0x2

    if-eqz v15, :cond_fe

    .line 937
    const/4 v9, 0x0

    invoke-virtual {v1, v8, v9}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_102

    .line 942
    :cond_fe
    const/4 v9, 0x0

    invoke-virtual {v1, v8, v9}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 947
    :goto_102
    const/4 v11, 0x3

    if-eqz v15, :cond_10b

    if-eqz v14, :cond_10b

    .line 948
    invoke-virtual {v1, v8, v11}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_10e

    .line 952
    :cond_10b
    invoke-virtual {v1, v8, v11}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 958
    :goto_10e
    const/4 v11, 0x1

    .line 959
    .local v11, "isViWifiNeedCheckWfcEnabled":Z
    const/4 v12, 0x1

    .line 960
    .local v12, "isViWifiNeedCheckVolteEnabled":Z
    const/16 v16, 0x0

    .line 961
    .local v16, "isViWifiNeedCheckDataEnabled":Z
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isWfcEnabledByUser()Z

    move-result v9

    .line 962
    .local v9, "isWfcEnabled":Z
    const/16 v18, 0x0

    .line 965
    .local v18, "isVTOverWifiDisabled":Z
    const/16 v19, 0x0

    .line 966
    .local v19, "b":Landroid/os/PersistableBundle;
    iget-object v8, v0, Lcom/mediatek/ims/internal/MtkImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    if-eqz v8, :cond_12d

    .line 968
    iget-object v8, v0, Lcom/mediatek/ims/internal/MtkImsManager;->mConfigManager:Landroid/telephony/CarrierConfigManager;

    move/from16 v20, v7

    .end local v7    # "ignoreDataEnabledChanged":Z
    .local v20, "ignoreDataEnabledChanged":Z
    invoke-virtual/range {p0 .. p0}, Lcom/mediatek/ims/internal/MtkImsManager;->getSubId()I

    move-result v7

    invoke-virtual {v8, v7}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v19

    move-object/from16 v7, v19

    goto :goto_131

    .line 966
    .end local v20    # "ignoreDataEnabledChanged":Z
    .restart local v7    # "ignoreDataEnabledChanged":Z
    :cond_12d
    move/from16 v20, v7

    .end local v7    # "ignoreDataEnabledChanged":Z
    .restart local v20    # "ignoreDataEnabledChanged":Z
    move-object/from16 v7, v19

    .line 970
    .end local v19    # "b":Landroid/os/PersistableBundle;
    .local v7, "b":Landroid/os/PersistableBundle;
    :goto_131
    const-string v8, "mtk_disable_vt_over_wifi_bool"

    move/from16 v19, v10

    .end local v10    # "isDataRoamingEnable":Z
    .local v19, "isDataRoamingEnable":Z
    const-string v10, "mtk_vt_over_wifi_check_data_enable_bool"

    move/from16 v21, v11

    .end local v11    # "isViWifiNeedCheckWfcEnabled":Z
    .local v21, "isViWifiNeedCheckWfcEnabled":Z
    const-string v11, "mtk_vt_over_wifi_check_volte_enable_bool"

    move/from16 v22, v12

    .end local v12    # "isViWifiNeedCheckVolteEnabled":Z
    .local v22, "isViWifiNeedCheckVolteEnabled":Z
    const-string v12, "mtk_vt_over_wifi_check_wfc_enable_bool"

    if-eqz v7, :cond_154

    .line 971
    invoke-virtual {v7, v12}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v12

    .line 973
    .end local v21    # "isViWifiNeedCheckWfcEnabled":Z
    .local v12, "isViWifiNeedCheckWfcEnabled":Z
    invoke-virtual {v7, v11}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v11

    .line 975
    .end local v22    # "isViWifiNeedCheckVolteEnabled":Z
    .local v11, "isViWifiNeedCheckVolteEnabled":Z
    invoke-virtual {v7, v10}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    .line 977
    .end local v16    # "isViWifiNeedCheckDataEnabled":Z
    .local v10, "isViWifiNeedCheckDataEnabled":Z
    invoke-virtual {v7, v8}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    move-object/from16 v23, v7

    .end local v18    # "isVTOverWifiDisabled":Z
    .local v8, "isVTOverWifiDisabled":Z
    goto :goto_176

    .line 980
    .end local v8    # "isVTOverWifiDisabled":Z
    .end local v10    # "isViWifiNeedCheckDataEnabled":Z
    .end local v11    # "isViWifiNeedCheckVolteEnabled":Z
    .end local v12    # "isViWifiNeedCheckWfcEnabled":Z
    .restart local v16    # "isViWifiNeedCheckDataEnabled":Z
    .restart local v18    # "isVTOverWifiDisabled":Z
    .restart local v21    # "isViWifiNeedCheckWfcEnabled":Z
    .restart local v22    # "isViWifiNeedCheckVolteEnabled":Z
    :cond_154
    move-object/from16 v23, v7

    .end local v7    # "b":Landroid/os/PersistableBundle;
    .local v23, "b":Landroid/os/PersistableBundle;
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v7

    invoke-virtual {v7, v12}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v12

    .line 982
    .end local v21    # "isViWifiNeedCheckWfcEnabled":Z
    .restart local v12    # "isViWifiNeedCheckWfcEnabled":Z
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v7

    invoke-virtual {v7, v11}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v11

    .line 984
    .end local v22    # "isViWifiNeedCheckVolteEnabled":Z
    .restart local v11    # "isViWifiNeedCheckVolteEnabled":Z
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v7

    invoke-virtual {v7, v10}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v10

    .line 986
    .end local v16    # "isViWifiNeedCheckDataEnabled":Z
    .restart local v10    # "isViWifiNeedCheckDataEnabled":Z
    invoke-static {}, Landroid/telephony/CarrierConfigManager;->getDefaultConfig()Landroid/os/PersistableBundle;

    move-result-object v7

    invoke-virtual {v7, v8}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    .line 990
    .end local v18    # "isVTOverWifiDisabled":Z
    .restart local v8    # "isVTOverWifiDisabled":Z
    :goto_176
    if-eqz v4, :cond_184

    if-eqz v11, :cond_17c

    if-eqz v5, :cond_184

    :cond_17c
    if-eqz v12, :cond_180

    if-eqz v9, :cond_184

    :cond_180
    if-nez v8, :cond_184

    const/4 v7, 0x1

    goto :goto_185

    :cond_184
    const/4 v7, 0x0

    .line 993
    .local v7, "viwifiEnabled":Z
    :goto_185
    if-eqz v3, :cond_192

    if-eqz v7, :cond_192

    if-eqz v2, :cond_192

    if-eqz v10, :cond_18f

    if-eqz v6, :cond_192

    :cond_18f
    const/16 v17, 0x1

    goto :goto_194

    :cond_192
    const/16 v17, 0x0

    :goto_194
    move/from16 v16, v17

    .line 996
    .local v16, "isViwifiFeatureOn":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v4

    .end local v4    # "vtEnabled":Z
    .local v17, "vtEnabled":Z
    const-string v4, "updateVideoCallFeatureValue ViWiFi: available = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", viwifiEnabled = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", isViWifiNeedCheckWfcEnabled = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", isWfcEnabled = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", isViWifiNeedCheckDataEnabled = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", isViWifiNeedCheckVolteEnabled = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ", isVTOverWifiDisabled = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 1004
    if-eqz v16, :cond_1f2

    .line 1005
    const/4 v2, 0x2

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v4}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToEnableForTech(II)V

    goto :goto_1f7

    .line 1010
    :cond_1f2
    const/4 v2, 0x2

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v4}, Landroid/telephony/ims/feature/CapabilityChangeRequest;->addCapabilitiesToDisableForTech(II)V

    .line 1014
    :goto_1f7
    return-void
.end method

.method protected blacklist updateVonrSetting(IZ)V
    .registers 7
    .param p1, "subId"    # I
    .param p2, "enabled"    # Z

    .line 2468
    const-string v0, "vonr_setting_visibility_bool"

    invoke-virtual {p0, v0}, Lcom/mediatek/ims/internal/MtkImsManager;->getBooleanCarrierConfig(Ljava/lang/String;)Z

    move-result v0

    .line 2470
    .local v0, "visible":Z
    if-eqz v0, :cond_23

    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isShowVonrSettingUI()Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_23

    .line 2475
    :cond_f
    if-nez p2, :cond_22

    invoke-virtual {p0}, Lcom/mediatek/ims/internal/MtkImsManager;->isVonrEnabledByUser()Z

    move-result v1

    if-eqz v1, :cond_22

    .line 2476
    iget-object v1, p0, Lcom/mediatek/ims/internal/MtkImsManager;->mSubscriptionManagerProxy:Lcom/android/ims/ImsManager$SubscriptionManagerProxy;

    .line 2478
    invoke-static {p2}, Lcom/mediatek/ims/internal/MtkImsManager;->booleanToPropertyString(Z)Ljava/lang/String;

    move-result-object v2

    .line 2476
    const-string v3, "nr_advanced_calling_enabled"

    invoke-interface {v1, p1, v3, v2}, Lcom/android/ims/ImsManager$SubscriptionManagerProxy;->setSubscriptionProperty(ILjava/lang/String;Ljava/lang/String;)V

    .line 2480
    :cond_22
    return-void

    .line 2471
    :cond_23
    :goto_23
    const-string v1, "updateVonrSetting: VoNR Setting UI not support"

    invoke-direct {p0, v1}, Lcom/mediatek/ims/internal/MtkImsManager;->log(Ljava/lang/String;)V

    .line 2472
    return-void
.end method
