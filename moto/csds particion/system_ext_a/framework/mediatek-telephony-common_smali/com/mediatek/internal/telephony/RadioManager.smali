.class public Lcom/mediatek/internal/telephony/RadioManager;
.super Landroid/os/Handler;
.source "RadioManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/internal/telephony/RadioManager$RadioPowerRunnable;,
        Lcom/mediatek/internal/telephony/RadioManager$SimModeChangeRunnable;,
        Lcom/mediatek/internal/telephony/RadioManager$MSimModeChangeRunnable;,
        Lcom/mediatek/internal/telephony/RadioManager$ForceSetRadioPowerRunnable;,
        Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;,
        Lcom/mediatek/internal/telephony/RadioManager$PowerSM;,
        Lcom/mediatek/internal/telephony/RadioManager$ModemPowerCasue;,
        Lcom/mediatek/internal/telephony/RadioManager$PowerEvent;,
        Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;
    }
.end annotation


# static fields
.field protected static final blacklist ACTION_AIRPLANE_CHANGE_DONE:Ljava/lang/String; = "com.mediatek.intent.action.AIRPLANE_CHANGE_DONE"

.field public static final blacklist ACTION_FORCE_SET_RADIO_POWER:Ljava/lang/String; = "com.mediatek.internal.telephony.RadioManager.intent.action.FORCE_SET_RADIO_POWER"

.field public static final blacklist ACTION_MODEM_POWER_NO_CHANGE:Ljava/lang/String; = "com.mediatek.intent.action.MODEM_POWER_CHANGE"

.field private static final blacklist ACTION_WIFI_OFFLOAD_SERVICE_ON:Ljava/lang/String; = "mediatek.intent.action.WFC_POWER_ON_MODEM"

.field private static final blacklist ACTION_WIFI_ONLY_MODE_CHANGED:Ljava/lang/String; = "android.intent.action.ACTION_WIFI_ONLY_MODE"

.field protected static final blacklist AIRPLANE_MODE_OFF:Z = false

.field protected static final blacklist AIRPLANE_MODE_ON:Z = true

.field public static final blacklist ERROR_AIRPLANE_MODE:I = 0x2

.field public static final blacklist ERROR_ICCID_NOT_READY:I = 0x5

.field public static final blacklist ERROR_MODEM_OFF:I = 0x4

.field public static final blacklist ERROR_NO_PHONE_INSTANCE:I = 0x1

.field public static final blacklist ERROR_PCO:I = 0x6

.field public static final blacklist ERROR_PCO_ALREADY_OFF:I = 0x7

.field public static final blacklist ERROR_SIM_SWITCH_EXECUTING:I = 0x8

.field public static final blacklist ERROR_TURN_OFF_RADIO_DURING_ECC:I = 0x9

.field public static final blacklist ERROR_WIFI_ONLY:I = 0x3

.field private static final blacklist EVENT_DSBP_STATE_CHANGED:[I

.field private static final blacklist EVENT_DSBP_STATE_CHANGED_SLOT_1:I = 0xa

.field private static final blacklist EVENT_DSBP_STATE_CHANGED_SLOT_2:I = 0xb

.field private static final blacklist EVENT_DSBP_STATE_CHANGED_SLOT_3:I = 0xc

.field private static final blacklist EVENT_DSBP_STATE_CHANGED_SLOT_4:I = 0xd

.field private static final blacklist EVENT_MULTI_SIM_CONFIG_CHANGED:I = 0xe

.field private static final blacklist EVENT_RADIO_AVAILABLE:[I

.field private static final blacklist EVENT_RADIO_AVAILABLE_SLOT_1:I = 0x1

.field private static final blacklist EVENT_RADIO_AVAILABLE_SLOT_2:I = 0x2

.field private static final blacklist EVENT_RADIO_AVAILABLE_SLOT_3:I = 0x3

.field private static final blacklist EVENT_RADIO_AVAILABLE_SLOT_4:I = 0x4

.field private static final blacklist EVENT_REPORT_AIRPLANE_DONE:I = 0x8

.field private static final blacklist EVENT_REPORT_SIM_MODE_DONE:I = 0x9

.field private static final blacklist EVENT_SET_MODEM_POWER_OFF_DONE:I = 0x6

.field private static final blacklist EVENT_SET_SILENT_REBOOT_DONE:I = 0x7

.field private static final blacklist EVENT_VIRTUAL_SIM_ON:I = 0x5

.field protected static final blacklist EXTRA_AIRPLANE_MODE:Ljava/lang/String; = "airplaneMode"

.field public static final blacklist EXTRA_MODEM_POWER:Ljava/lang/String; = "modemPower"

.field private static final blacklist EXTRA_WIFI_OFFLOAD_SERVICE_ON:Ljava/lang/String; = "mediatek:POWER_ON_MODEM"

.field private static final blacklist ICC_READ_NOT_READY:Z = false

.field private static final blacklist ICC_READ_READY:Z = true

.field protected static final blacklist INITIAL_RETRY_INTERVAL_MSEC:I = 0xc8

.field protected static final blacklist INVALID_PHONE_ID:I = -0x1

.field private static final blacklist IS_NOT_SILENT_REBOOT:Ljava/lang/String; = "0"

.field protected static final blacklist IS_SILENT_REBOOT:Ljava/lang/String; = "1"

.field static final blacklist LOG_TAG:Ljava/lang/String; = "RadioManager"

.field private static final blacklist MAX_PHONE_COUNT:I = 0x4

.field protected static final blacklist MODEM_POWER_OFF:Z = false

.field protected static final blacklist MODEM_POWER_ON:Z = true

.field protected static final blacklist MODE_PHONE1_ONLY:I = 0x1

.field private static final blacklist MODE_PHONE2_ONLY:I = 0x2

.field private static final blacklist MODE_PHONE3_ONLY:I = 0x4

.field private static final blacklist MODE_PHONE4_ONLY:I = 0x8

.field protected static final blacklist NO_SIM_INSERTED:I = 0x0

.field private static final blacklist PREF_CATEGORY_RADIO_STATUS:Ljava/lang/String; = "RADIO_STATUS"

.field private static final blacklist PROPERTY_AIRPLANE_MODE:Ljava/lang/String; = "persist.vendor.radio.airplane.mode.on"

.field protected static blacklist PROPERTY_RADIO_OFF:[Ljava/lang/String; = null

.field protected static final blacklist PROPERTY_SILENT_REBOOT_MD1:Ljava/lang/String; = "vendor.gsm.ril.eboot"

.field private static final blacklist PROPERTY_SIM_MODE:Ljava/lang/String; = "persist.vendor.radio.sim.mode"

.field protected static final blacklist RADIO_POWER_OFF:Z = false

.field protected static final blacklist RADIO_POWER_ON:Z = true

.field public static final blacklist REASON_NONE:I = -0x1

.field public static final blacklist REASON_PCO_OFF:I = 0x1

.field public static final blacklist REASON_PCO_ON:I = 0x0

.field private static final blacklist REGISTRANTS_WITH_NO_NAME:Ljava/lang/String; = "NO_NAME"

.field protected static final blacklist SIM_INSERTED:I = 0x1

.field private static final blacklist SIM_NOT_INITIALIZED:I = -0x1

.field protected static final blacklist STRING_NO_SIM_INSERTED:Ljava/lang/String; = "N/A"

.field public static final blacklist SUCCESS:I = 0x0

.field protected static final blacklist TO_SET_MODEM_POWER:I = 0x2

.field protected static final blacklist TO_SET_RADIO_POWER:I = 0x1

.field private static final blacklist WIFI_ONLY_INIT:I = -0x1

.field private static final blacklist WIFI_ONLY_MODE_OFF:Z = false

.field private static final blacklist WIFI_ONLY_MODE_ON:Z = true

.field private static final blacklist isOP01:Z

.field private static final blacklist isOP09:Z

.field private static final blacklist mFlightModePowerOffModem:Z

.field protected static blacklist mNotifyRadioPowerChange:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Lcom/mediatek/internal/telephony/IRadioPower;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected static blacklist sIccidPreference:Landroid/content/SharedPreferences;

.field private static blacklist sRadioManager:Lcom/mediatek/internal/telephony/RadioManager;


# instance fields
.field private blacklist mAirDnMsgSent:Z

.field protected blacklist mAirplaneMode:Z

.field protected blacklist mBitmapForPhoneCount:I

.field private blacklist mCi:[Lcom/android/internal/telephony/CommandsInterface;

.field private blacklist mContext:Landroid/content/Context;

.field private blacklist mForceRefreshSimStateRunnable:[Ljava/lang/Runnable;

.field private blacklist mForceSetRadioPowerRunnable:[Ljava/lang/Runnable;

.field private blacklist mImsSwitchController:Lcom/mediatek/internal/telephony/ImsSwitchController;

.field private blacklist mInitializeWaitCounter:[I

.field private blacklist mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private blacklist mIsDsbpChanging:[Z

.field private blacklist mIsPendingRadioByDsbpChanging:Z

.field private blacklist mIsWifiOn:Z

.field private blacklist mIsWifiOnlyDevice:Z

.field private blacklist mModemPower:Z

.field private blacklist mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

.field private blacklist mNeedIgnoreMessageForChangeDone:Z

.field private blacklist mNeedIgnoreMessageForWait:Z

.field private blacklist mNotifyMSimModeChangeRunnable:Ljava/lang/Runnable;

.field private blacklist mNotifySimModeChangeRunnable:[Ljava/lang/Runnable;

.field protected blacklist mPhoneCount:I

.field private blacklist mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

.field private blacklist mRadioPowerRunnable:[Ljava/lang/Runnable;

.field public blacklist mReason:[I

.field private blacklist mSimModeSetting:I

.field private blacklist mWifiOnlyMode:Z


# direct methods
.method static bridge synthetic blacklist -$$Nest$fgetmContext(Lcom/mediatek/internal/telephony/RadioManager;)Landroid/content/Context;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsDsbpChanging(Lcom/mediatek/internal/telephony/RadioManager;)[Z
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsDsbpChanging:[Z

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmIsWifiOn(Lcom/mediatek/internal/telephony/RadioManager;)Z
    .registers 1

    iget-boolean p0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    return p0
.end method

.method static bridge synthetic blacklist -$$Nest$fgetmPowerSM(Lcom/mediatek/internal/telephony/RadioManager;)Lcom/mediatek/internal/telephony/RadioManager$PowerSM;
    .registers 1

    iget-object p0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    return-object p0
.end method

.method static bridge synthetic blacklist -$$Nest$fputmIsPendingRadioByDsbpChanging(Lcom/mediatek/internal/telephony/RadioManager;Z)V
    .registers 2

    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsPendingRadioByDsbpChanging:Z

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$monReceiveForceSetRadioPowerIntent(Lcom/mediatek/internal/telephony/RadioManager;Landroid/content/Intent;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager;->onReceiveForceSetRadioPowerIntent(Landroid/content/Intent;)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetModemPower(Lcom/mediatek/internal/telephony/RadioManager;ZI)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/mediatek/internal/telephony/RadioManager;->setModemPower(ZI)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$msetRadioPowerAfterCapabilitySwitch(Lcom/mediatek/internal/telephony/RadioManager;)V
    .registers 1

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPowerAfterCapabilitySwitch()V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$smlog(Ljava/lang/String;)V
    .registers 1

    invoke-static {p0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    return-void
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 185
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifyRadioPowerChange:Ljava/util/concurrent/ConcurrentHashMap;

    .line 188
    const-string v0, "vendor.ril.ipo.radiooff"

    const-string v1, "vendor.ril.ipo.radiooff.2"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioManager;->PROPERTY_RADIO_OFF:[Ljava/lang/String;

    .line 208
    const/4 v0, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x1

    const/4 v3, 0x2

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioManager;->EVENT_RADIO_AVAILABLE:[I

    .line 211
    const/16 v0, 0xc

    const/16 v1, 0xd

    const/16 v2, 0xa

    const/16 v3, 0xb

    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/mediatek/internal/telephony/RadioManager;->EVENT_DSBP_STATE_CHANGED:[I

    .line 232
    nop

    .line 233
    const-string v0, "ro.vendor.mtk_flight_mode_power_off_md"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/RadioManager;->mFlightModePowerOffModem:Z

    .line 235
    nop

    .line 236
    const-string v0, "persist.vendor.operator.optr"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "OP01"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    sput-boolean v2, Lcom/mediatek/internal/telephony/RadioManager;->isOP01:Z

    .line 237
    nop

    .line 238
    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "OP09"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/mediatek/internal/telephony/RadioManager;->isOP09:Z

    .line 237
    return-void
.end method

.method protected constructor blacklist <init>(Landroid/content/Context;I[Lcom/android/internal/telephony/CommandsInterface;)V
    .registers 21
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "phoneCount"    # I
    .param p3, "ci"    # [Lcom/android/internal/telephony/CommandsInterface;

    .line 270
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    invoke-direct/range {p0 .. p0}, Landroid/os/Handler;-><init>()V

    .line 128
    const/4 v3, 0x0

    iput-boolean v3, v0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    .line 133
    iput-boolean v3, v0, Lcom/mediatek/internal/telephony/RadioManager;->mWifiOnlyMode:Z

    .line 178
    iput-boolean v3, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    .line 181
    iput-boolean v3, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIsPendingRadioByDsbpChanging:Z

    .line 183
    const/4 v4, 0x0

    iput-object v4, v0, Lcom/mediatek/internal/telephony/RadioManager;->mImsSwitchController:Lcom/mediatek/internal/telephony/ImsSwitchController;

    .line 250
    const/4 v5, 0x1

    iput-boolean v5, v0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPower:Z

    .line 384
    new-instance v6, Lcom/mediatek/internal/telephony/RadioManager$1;

    invoke-direct {v6, v0}, Lcom/mediatek/internal/telephony/RadioManager$1;-><init>(Lcom/mediatek/internal/telephony/RadioManager;)V

    iput-object v6, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 272
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    const-string v7, "airplane_mode_on"

    invoke-static {v6, v7, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v6

    .line 274
    .local v6, "airplaneMode":I
    invoke-static/range {p1 .. p1}, Lcom/android/ims/ImsManager;->getWfcMode(Landroid/content/Context;)I

    move-result v7

    .line 276
    .local v7, "wifionlyMode":I
    iput-boolean v3, v0, Lcom/mediatek/internal/telephony/RadioManager;->mAirDnMsgSent:Z

    .line 279
    invoke-static {v1, v3}, Lcom/android/ims/ImsManager;->getInstance(Landroid/content/Context;I)Lcom/android/ims/ImsManager;

    move-result-object v8

    .line 280
    .local v8, "imsMgr":Lcom/android/ims/ImsManager;
    invoke-virtual {v8}, Lcom/android/ims/ImsManager;->isServiceReady()Z

    move-result v9

    if-eqz v9, :cond_59

    invoke-static/range {p1 .. p1}, Lcom/android/ims/ImsManager;->isWfcEnabledByPlatform(Landroid/content/Context;)Z

    move-result v9

    if-eqz v9, :cond_59

    .line 281
    const-string v9, "initial actual wifi state when wifi calling is on"

    invoke-static {v9}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 282
    const-string v9, "wifi"

    invoke-virtual {v1, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/net/wifi/WifiManager;

    .line 283
    .local v9, "wiFiManager":Landroid/net/wifi/WifiManager;
    if-eqz v9, :cond_59

    .line 284
    invoke-virtual {v9}, Landroid/net/wifi/WifiManager;->isWifiEnabled()Z

    move-result v10

    if-ne v10, v5, :cond_56

    move v10, v5

    goto :goto_57

    :cond_56
    move v10, v3

    :goto_57
    iput-boolean v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    .line 289
    .end local v9    # "wiFiManager":Landroid/net/wifi/WifiManager;
    :cond_59
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Initialize RadioManager under airplane mode:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " wifi only mode:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " wifi mode: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-boolean v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "phoneCount:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 293
    const/4 v9, 0x4

    new-array v10, v9, [I

    iput-object v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mInitializeWaitCounter:[I

    .line 294
    const/4 v10, 0x0

    .local v10, "i":I
    :goto_95
    if-ge v10, v9, :cond_9e

    .line 295
    iget-object v11, v0, Lcom/mediatek/internal/telephony/RadioManager;->mInitializeWaitCounter:[I

    aput v3, v11, v10

    .line 294
    add-int/lit8 v10, v10, 0x1

    goto :goto_95

    .line 297
    .end local v10    # "i":I
    :cond_9e
    new-array v10, v9, [Lcom/mediatek/internal/telephony/RadioManager$RadioPowerRunnable;

    iput-object v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mRadioPowerRunnable:[Ljava/lang/Runnable;

    .line 298
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_a3
    if-ge v10, v9, :cond_b1

    .line 299
    iget-object v11, v0, Lcom/mediatek/internal/telephony/RadioManager;->mRadioPowerRunnable:[Ljava/lang/Runnable;

    new-instance v12, Lcom/mediatek/internal/telephony/RadioManager$RadioPowerRunnable;

    invoke-direct {v12, v0, v5, v10}, Lcom/mediatek/internal/telephony/RadioManager$RadioPowerRunnable;-><init>(Lcom/mediatek/internal/telephony/RadioManager;ZI)V

    aput-object v12, v11, v10

    .line 298
    add-int/lit8 v10, v10, 0x1

    goto :goto_a3

    .line 301
    .end local v10    # "i":I
    :cond_b1
    new-array v10, v9, [Lcom/mediatek/internal/telephony/RadioManager$SimModeChangeRunnable;

    iput-object v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifySimModeChangeRunnable:[Ljava/lang/Runnable;

    .line 302
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_b6
    if-ge v10, v9, :cond_c4

    .line 303
    iget-object v11, v0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifySimModeChangeRunnable:[Ljava/lang/Runnable;

    new-instance v12, Lcom/mediatek/internal/telephony/RadioManager$SimModeChangeRunnable;

    invoke-direct {v12, v0, v5, v10}, Lcom/mediatek/internal/telephony/RadioManager$SimModeChangeRunnable;-><init>(Lcom/mediatek/internal/telephony/RadioManager;ZI)V

    aput-object v12, v11, v10

    .line 302
    add-int/lit8 v10, v10, 0x1

    goto :goto_b6

    .line 305
    .end local v10    # "i":I
    :cond_c4
    new-instance v10, Lcom/mediatek/internal/telephony/RadioManager$MSimModeChangeRunnable;

    const/4 v11, 0x3

    invoke-direct {v10, v0, v11}, Lcom/mediatek/internal/telephony/RadioManager$MSimModeChangeRunnable;-><init>(Lcom/mediatek/internal/telephony/RadioManager;I)V

    iput-object v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifyMSimModeChangeRunnable:Ljava/lang/Runnable;

    .line 306
    new-array v10, v9, [Lcom/mediatek/internal/telephony/RadioManager$ForceSetRadioPowerRunnable;

    iput-object v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mForceSetRadioPowerRunnable:[Ljava/lang/Runnable;

    .line 307
    const/4 v10, 0x0

    .restart local v10    # "i":I
    :goto_d1
    if-ge v10, v9, :cond_df

    .line 308
    iget-object v11, v0, Lcom/mediatek/internal/telephony/RadioManager;->mForceSetRadioPowerRunnable:[Ljava/lang/Runnable;

    new-instance v12, Lcom/mediatek/internal/telephony/RadioManager$ForceSetRadioPowerRunnable;

    invoke-direct {v12, v0, v5, v10}, Lcom/mediatek/internal/telephony/RadioManager$ForceSetRadioPowerRunnable;-><init>(Lcom/mediatek/internal/telephony/RadioManager;ZI)V

    aput-object v12, v11, v10

    .line 307
    add-int/lit8 v10, v10, 0x1

    goto :goto_d1

    .line 310
    .end local v10    # "i":I
    :cond_df
    new-array v10, v9, [Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;

    iput-object v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mForceRefreshSimStateRunnable:[Ljava/lang/Runnable;

    .line 312
    iput-object v1, v0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    .line 313
    if-nez v6, :cond_e9

    move v10, v3

    goto :goto_ea

    :cond_e9
    move v10, v5

    :goto_ea
    iput-boolean v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    .line 314
    if-nez v7, :cond_f0

    move v10, v5

    goto :goto_f1

    :cond_f0
    move v10, v3

    :goto_f1
    iput-boolean v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mWifiOnlyMode:Z

    .line 316
    move-object/from16 v10, p3

    iput-object v10, v0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    .line 317
    iput v2, v0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    .line 318
    invoke-direct {v0, v2}, Lcom/mediatek/internal/telephony/RadioManager;->convertPhoneCountIntoBitmap(I)I

    move-result v11

    iput v11, v0, Lcom/mediatek/internal/telephony/RadioManager;->mBitmapForPhoneCount:I

    .line 319
    iget-object v11, v0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    const-string v12, "RADIO_STATUS"

    invoke-virtual {v11, v12, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v11

    sput-object v11, Lcom/mediatek/internal/telephony/RadioManager;->sIccidPreference:Landroid/content/SharedPreferences;

    .line 320
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v11

    const-string v12, "msim_mode_setting"

    iget v13, v0, Lcom/mediatek/internal/telephony/RadioManager;->mBitmapForPhoneCount:I

    invoke-static {v11, v12, v13}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v11

    iput v11, v0, Lcom/mediatek/internal/telephony/RadioManager;->mSimModeSetting:I

    .line 322
    new-instance v11, Lcom/mediatek/internal/telephony/ImsSwitchController;

    iget-object v12, v0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    iget v13, v0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    iget-object v14, v0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    invoke-direct {v11, v12, v13, v14}, Lcom/mediatek/internal/telephony/ImsSwitchController;-><init>(Landroid/content/Context;I[Lcom/android/internal/telephony/CommandsInterface;)V

    iput-object v11, v0, Lcom/mediatek/internal/telephony/RadioManager;->mImsSwitchController:Lcom/mediatek/internal/telephony/ImsSwitchController;

    .line 324
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v11

    .line 325
    .local v11, "mainPhoneId":I
    iget-object v12, v0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v12, v12, v11

    check-cast v12, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 327
    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    .line 328
    const/16 v14, 0x8

    invoke-virtual {v0, v14}, Lcom/mediatek/internal/telephony/RadioManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v15

    .line 325
    invoke-virtual {v12, v14, v13, v15}, Lcom/mediatek/internal/telephony/MtkRIL;->setVendorSetting(ILjava/lang/String;Landroid/os/Message;)V

    .line 330
    const-string v12, "Not BSP Package, register intent!!!"

    invoke-static {v12}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 331
    new-instance v12, Landroid/content/IntentFilter;

    invoke-direct {v12}, Landroid/content/IntentFilter;-><init>()V

    .line 332
    .local v12, "filter":Landroid/content/IntentFilter;
    const-string v13, "android.telephony.action.SIM_CARD_STATE_CHANGED"

    invoke-virtual {v12, v13}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 333
    const-string v13, "com.mediatek.internal.telephony.RadioManager.intent.action.FORCE_SET_RADIO_POWER"

    invoke-virtual {v12, v13}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 334
    const-string v13, "android.intent.action.ACTION_WIFI_ONLY_MODE"

    invoke-virtual {v12, v13}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 335
    const-string v13, "mediatek.intent.action.WFC_POWER_ON_MODEM"

    invoke-virtual {v12, v13}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 336
    const-string v13, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_DONE"

    invoke-virtual {v12, v13}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 337
    const-string v13, "android.intent.action.ACTION_SET_RADIO_CAPABILITY_FAILED"

    invoke-virtual {v12, v13}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 338
    iget-object v13, v0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    iget-object v14, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    const/4 v15, 0x2

    invoke-virtual {v13, v14, v12, v15}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 340
    invoke-direct/range {p0 .. p0}, Lcom/mediatek/internal/telephony/RadioManager;->registerListener()V

    .line 341
    const/16 v13, 0xe

    invoke-static {v0, v13, v4}, Lcom/android/internal/telephony/PhoneConfigurationManager;->registerForMultiSimConfigChange(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 344
    const-string v4, ""

    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->getActiveRatConfig()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v4, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_181

    .line 345
    iput-boolean v5, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOnlyDevice:Z

    .line 348
    :cond_181
    new-instance v4, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    const-string v13, "PowerSM"

    invoke-direct {v4, v0, v13}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;-><init>(Lcom/mediatek/internal/telephony/RadioManager;Ljava/lang/String;)V

    iput-object v4, v0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    .line 349
    iget-object v4, v0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    invoke-virtual {v4}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->start()V

    .line 351
    new-array v4, v9, [I

    iput-object v4, v0, Lcom/mediatek/internal/telephony/RadioManager;->mReason:[I

    .line 352
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_194
    if-ge v4, v9, :cond_1cb

    .line 353
    if-ge v4, v2, :cond_1c0

    .line 354
    invoke-static {v4}, Lcom/mediatek/internal/telephony/MtkSubscriptionManager;->getSubIdUsingPhoneId(I)I

    move-result v14

    .line 355
    .local v14, "subId":I
    iget-object v9, v0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    const-string v13, "dataKeySaState"

    invoke-static {v9, v4, v13, v3}, Lcom/mediatek/internal/telephony/selfactivation/SaPersistDataHelper;->getIntData(Landroid/content/Context;ILjava/lang/String;I)I

    move-result v9

    .line 357
    .local v9, "selfActivationState":I
    const-string v13, "persist.vendor.pco5.radio.ctrl"

    const-string v3, "0"

    invoke-static {v13, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 358
    .local v13, "pcoEnable":Ljava/lang/String;
    if-ne v15, v9, :cond_1b9

    .line 359
    invoke-virtual {v13, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1b9

    .line 360
    iget-object v3, v0, Lcom/mediatek/internal/telephony/RadioManager;->mReason:[I

    aput v5, v3, v4

    goto :goto_1bf

    .line 362
    :cond_1b9
    iget-object v3, v0, Lcom/mediatek/internal/telephony/RadioManager;->mReason:[I

    const/16 v16, -0x1

    aput v16, v3, v4

    .line 364
    .end local v9    # "selfActivationState":I
    .end local v13    # "pcoEnable":Ljava/lang/String;
    .end local v14    # "subId":I
    :goto_1bf
    goto :goto_1c6

    .line 365
    :cond_1c0
    const/16 v16, -0x1

    iget-object v3, v0, Lcom/mediatek/internal/telephony/RadioManager;->mReason:[I

    aput v16, v3, v4

    .line 352
    :goto_1c6
    add-int/lit8 v4, v4, 0x1

    const/4 v3, 0x0

    const/4 v9, 0x4

    goto :goto_194

    .line 369
    .end local v4    # "i":I
    :cond_1cb
    const/4 v3, 0x4

    new-array v4, v3, [Z

    iput-object v4, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIsDsbpChanging:[Z

    .line 370
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_1d1
    if-ge v4, v3, :cond_1db

    .line 371
    iget-object v5, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIsDsbpChanging:[Z

    const/4 v9, 0x0

    aput-boolean v9, v5, v4

    .line 370
    add-int/lit8 v4, v4, 0x1

    goto :goto_1d1

    .line 373
    .end local v4    # "i":I
    :cond_1db
    return-void
.end method

.method private blacklist binaryToHex(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "binaryStr"    # Ljava/lang/String;

    .line 2108
    new-instance v0, Ljava/math/BigInteger;

    const/4 v1, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/math/BigInteger;-><init>(I[B)V

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%040x"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final blacklist cleanModemPowerMessage()V
    .registers 4

    .line 1733
    const-string v0, "cleanModemPowerMessage"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1734
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    if-eqz v0, :cond_19

    .line 1735
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_a
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    array-length v1, v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_17

    .line 1736
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    aput-object v2, v1, v0

    .line 1735
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    .line 1738
    .end local v0    # "i":I
    :cond_17
    iput-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    .line 1740
    :cond_19
    return-void
.end method

.method private blacklist convertPhoneCountIntoBitmap(I)I
    .registers 5
    .param p1, "phoneCount"    # I

    .line 376
    const/4 v0, 0x0

    .line 377
    .local v0, "ret":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    if-ge v1, p1, :cond_a

    .line 378
    const/4 v2, 0x1

    shl-int/2addr v2, v1

    add-int/2addr v0, v2

    .line 377
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 380
    .end local v1    # "i":I
    :cond_a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Convert phoneCount "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " into bitmap "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 381
    return v0
.end method

.method private static final blacklist createMessage(ZIII)[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;
    .registers 10
    .param p0, "power"    # Z
    .param p1, "phoneBitMap"    # I
    .param p2, "mainCapabilityPhoneId"    # I
    .param p3, "phoneCount"    # I

    .line 1759
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getMultiSimConfiguration()Landroid/telephony/TelephonyManager$MultiSimVariants;

    move-result-object v0

    .line 1760
    .local v0, "config":Landroid/telephony/TelephonyManager$MultiSimVariants;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "createMessage, config:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1762
    new-array v1, p3, [Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    .line 1763
    .local v1, "msgs":[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;
    const/4 v2, 0x0

    .line 1764
    .local v2, "phoneId":I
    sget-object v3, Lcom/mediatek/internal/telephony/RadioManager$2;->$SwitchMap$android$telephony$TelephonyManager$MultiSimVariants:[I

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager$MultiSimVariants;->ordinal()I

    move-result v4

    aget v3, v3, v4

    packed-switch v3, :pswitch_data_76

    .line 1772
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    .line 1773
    new-instance v3, Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    invoke-direct {v3, v2}, Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;-><init>(I)V

    aput-object v3, v1, v2

    goto :goto_45

    .line 1768
    :pswitch_3c
    move v2, p2

    .line 1769
    new-instance v3, Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    invoke-direct {v3, v2}, Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;-><init>(I)V

    aput-object v3, v1, v2

    .line 1770
    nop

    .line 1777
    :goto_45
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_46
    if-ge v3, p3, :cond_75

    .line 1778
    aget-object v4, v1, v3

    if-eqz v4, :cond_72

    .line 1779
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "createMessage, ["

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "]: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    aget-object v5, v1, v3

    invoke-virtual {v5}, Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1777
    :cond_72
    add-int/lit8 v3, v3, 0x1

    goto :goto_46

    .line 1782
    .end local v3    # "i":I
    :cond_75
    return-object v1

    :pswitch_data_76
    .packed-switch 0x1
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
    .end packed-switch
.end method

.method private blacklist eventIdtoString(I)Ljava/lang/String;
    .registers 3
    .param p1, "what"    # I

    .line 1507
    const/4 v0, 0x0

    .line 1508
    .local v0, "str":Ljava/lang/String;
    packed-switch p1, :pswitch_data_1c

    :pswitch_4
    goto :goto_1a

    .line 1534
    :pswitch_5
    const-string v0, "EVENT_MULTI_SIM_CONFIG_CHANGED"

    .line 1535
    goto :goto_1a

    .line 1531
    :pswitch_8
    const-string v0, "EVENT_DSBP_STATE_CHANGED"

    .line 1532
    goto :goto_1a

    .line 1525
    :pswitch_b
    const-string v0, "EVENT_REPORT_SIM_MODE_DONE"

    .line 1526
    goto :goto_1a

    .line 1522
    :pswitch_e
    const-string v0, "EVENT_REPORT_AIRPLANE_DONE"

    .line 1523
    goto :goto_1a

    .line 1519
    :pswitch_11
    const-string v0, "EVENT_SET_SILENT_REBOOT_DONE"

    .line 1520
    goto :goto_1a

    .line 1516
    :pswitch_14
    const-string v0, "EVENT_VIRTUAL_SIM_ON"

    .line 1517
    goto :goto_1a

    .line 1513
    :pswitch_17
    const-string v0, "EVENT_RADIO_AVAILABLE"

    .line 1514
    nop

    .line 1539
    :goto_1a
    return-object v0

    nop

    :pswitch_data_1c
    .packed-switch 0x1
        :pswitch_17
        :pswitch_17
        :pswitch_17
        :pswitch_17
        :pswitch_14
        :pswitch_4
        :pswitch_11
        :pswitch_e
        :pswitch_b
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method private blacklist getCiIndex(Landroid/os/Message;)I
    .registers 5
    .param p1, "msg"    # Landroid/os/Message;

    .line 1544
    new-instance v0, Ljava/lang/Integer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/Integer;-><init>(I)V

    .line 1551
    .local v0, "index":Ljava/lang/Integer;
    if-eqz p1, :cond_35

    .line 1552
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_18

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v1, v1, Ljava/lang/Integer;

    if-eqz v1, :cond_18

    .line 1553
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v0, v1

    check-cast v0, Ljava/lang/Integer;

    goto :goto_35

    .line 1554
    :cond_18
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_35

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    instance-of v1, v1, Landroid/os/AsyncResult;

    if-eqz v1, :cond_35

    .line 1555
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1556
    .local v1, "ar":Landroid/os/AsyncResult;
    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    if-eqz v2, :cond_35

    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    instance-of v2, v2, Ljava/lang/Integer;

    if-eqz v2, :cond_35

    .line 1557
    iget-object v2, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    move-object v0, v2

    check-cast v0, Ljava/lang/Integer;

    .line 1561
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :cond_35
    :goto_35
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method public static blacklist getInstance()Lcom/mediatek/internal/telephony/RadioManager;
    .registers 2

    .line 265
    const-class v0, Lcom/mediatek/internal/telephony/RadioManager;

    monitor-enter v0

    .line 266
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/RadioManager;->sRadioManager:Lcom/mediatek/internal/telephony/RadioManager;

    monitor-exit v0

    return-object v1

    .line 267
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public static blacklist init(Landroid/content/Context;I[Lcom/android/internal/telephony/CommandsInterface;)Lcom/mediatek/internal/telephony/RadioManager;
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "phoneCount"    # I
    .param p2, "ci"    # [Lcom/android/internal/telephony/CommandsInterface;

    .line 241
    const-class v0, Lcom/mediatek/internal/telephony/RadioManager;

    monitor-enter v0

    .line 242
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/RadioManager;->sRadioManager:Lcom/mediatek/internal/telephony/RadioManager;

    if-nez v1, :cond_e

    .line 243
    new-instance v1, Lcom/mediatek/internal/telephony/RadioManager;

    invoke-direct {v1, p0, p1, p2}, Lcom/mediatek/internal/telephony/RadioManager;-><init>(Landroid/content/Context;I[Lcom/android/internal/telephony/CommandsInterface;)V

    sput-object v1, Lcom/mediatek/internal/telephony/RadioManager;->sRadioManager:Lcom/mediatek/internal/telephony/RadioManager;

    .line 245
    :cond_e
    sget-object v1, Lcom/mediatek/internal/telephony/RadioManager;->sRadioManager:Lcom/mediatek/internal/telephony/RadioManager;

    monitor-exit v0

    return-object v1

    .line 246
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public static blacklist isFlightModePowerOffModemConfigEnabled()Z
    .registers 4

    .line 1319
    const-string v0, "vendor.ril.testmode"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 1320
    const-string v0, "vendor.ril.test.poweroffmd"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 1324
    :cond_19
    sget-boolean v0, Lcom/mediatek/internal/telephony/RadioManager;->isOP01:Z

    if-nez v0, :cond_21

    sget-boolean v0, Lcom/mediatek/internal/telephony/RadioManager;->isOP09:Z

    if-eqz v0, :cond_66

    .line 1326
    :cond_21
    const-string v0, "vendor.ril.atci.flightmode"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1327
    .local v0, "fromAtci":Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2f

    .line 1328
    return v3

    .line 1332
    :cond_2f
    const-string v2, "vendor.gsm.sim.ril.testsim"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_62

    .line 1333
    const-string v2, "vendor.gsm.sim.ril.testsim.2"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_62

    .line 1334
    const-string v2, "vendor.gsm.sim.ril.testsim.3"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_62

    .line 1335
    const-string v2, "vendor.gsm.sim.ril.testsim.4"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_60

    goto :goto_62

    :cond_60
    const/4 v1, 0x0

    goto :goto_63

    :cond_62
    :goto_62
    move v1, v3

    .line 1336
    .local v1, "isTestSim":Z
    :goto_63
    if-eqz v1, :cond_66

    .line 1337
    return v3

    .line 1342
    .end local v0    # "fromAtci":Ljava/lang/String;
    .end local v1    # "isTestSim":Z
    :cond_66
    sget-boolean v0, Lcom/mediatek/internal/telephony/RadioManager;->mFlightModePowerOffModem:Z

    return v0
.end method

.method public static blacklist isFlightModePowerOffModemEnabled()Z
    .registers 2

    .line 1347
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    move-result-object v0

    if-nez v0, :cond_10

    .line 1348
    const-string v0, "Instance not exists, return config only"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1349
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v0

    return v0

    .line 1352
    :cond_10
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1f

    .line 1353
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    move-result-object v0

    iget-boolean v0, v0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    xor-int/2addr v0, v1

    return v0

    .line 1355
    :cond_1f
    const/4 v0, 0x0

    return v0
.end method

.method public static blacklist isModemPowerOff(I)Z
    .registers 2
    .param p0, "phoneId"    # I

    .line 1363
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->getInstance()Lcom/mediatek/internal/telephony/RadioManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/mediatek/internal/telephony/RadioManager;->isModemOff(I)Z

    move-result v0

    return v0
.end method

.method public static blacklist isPowerOnFeatureAllClosed()Z
    .registers 1

    .line 1314
    const/4 v0, 0x0

    return v0
.end method

.method private blacklist isRadioAvaliable()Z
    .registers 5

    .line 1693
    const/4 v0, 0x1

    .line 1694
    .local v0, "isRadioAvaliable":Z
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    iget v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v1, v2, :cond_27

    .line 1695
    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->isRadioAvaliable(I)Z

    move-result v2

    if-nez v2, :cond_24

    .line 1696
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "isRadioAvaliable=false, phoneId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1697
    const/4 v0, 0x0

    .line 1698
    goto :goto_27

    .line 1694
    :cond_24
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 1701
    .end local v1    # "i":I
    :cond_27
    :goto_27
    return v0
.end method

.method private blacklist isRadioAvaliable(I)Z
    .registers 6
    .param p1, "phoneId"    # I

    .line 1706
    invoke-static {p1}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1707
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1708
    return v1

    .line 1711
    :cond_8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "phoneId = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", RadioState="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 1712
    invoke-interface {v3}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1711
    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1713
    iget-object v2, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v2}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v2

    const/4 v3, 0x2

    if-eq v2, v3, :cond_38

    const/4 v1, 0x1

    :cond_38
    return v1
.end method

.method private blacklist isRequiredRadioOff(Ljava/lang/String;)Z
    .registers 4
    .param p1, "iccid"    # Ljava/lang/String;

    .line 1803
    sget-object v0, Lcom/mediatek/internal/telephony/RadioManager;->sIccidPreference:Landroid/content/SharedPreferences;

    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager;->getHashCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1804
    const/4 v0, 0x1

    return v0

    .line 1806
    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method private final blacklist isSetModemPowerFinish()Z
    .registers 4

    .line 1717
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    if-eqz v0, :cond_5b

    .line 1718
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_5
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    array-length v1, v1

    if-ge v0, v1, :cond_5b

    .line 1719
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    aget-object v1, v1, v0

    const-string v2, "isSetModemPowerFinish ["

    if-eqz v1, :cond_3e

    .line 1720
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1721
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    aget-object v1, v1, v0

    iget-boolean v1, v1, Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;->isFinish:Z

    if-nez v1, :cond_58

    .line 1722
    const/4 v1, 0x0

    return v1

    .line 1725
    :cond_3e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]: MPMsg is null"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1718
    :cond_58
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 1729
    .end local v0    # "i":I
    :cond_5b
    const/4 v0, 0x1

    return v0
.end method

.method public static blacklist isUnderCryptKeeper()Z
    .registers 2

    .line 691
    const-string v0, "ro.crypto.type"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "block"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 692
    const-string v0, "ro.crypto.state"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "encrypted"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 693
    const-string v0, "vold.decrypt"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "trigger_restart_min_framework"

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_31

    .line 694
    const-string v0, "[Special Case] Under CryptKeeper, Not to turn on/off modem"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 695
    const/4 v0, 0x1

    return v0

    .line 697
    :cond_31
    const-string v0, "[Special Case] Not Under CryptKeeper"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 698
    const/4 v0, 0x0

    return v0
.end method

.method private static blacklist log(Ljava/lang/String;)V
    .registers 3
    .param p0, "s"    # Ljava/lang/String;

    .line 1619
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[RadioManager] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RadioManager"

    invoke-static {v1, v0}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1620
    return-void
.end method

.method private blacklist notifyDsbpStateChanged(ILandroid/os/AsyncResult;)V
    .registers 7
    .param p1, "what"    # I
    .param p2, "ar"    # Landroid/os/AsyncResult;

    .line 1472
    iget-object v0, p2, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v0, :cond_59

    iget-object v0, p2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    if-eqz v0, :cond_59

    .line 1473
    iget-object v0, p2, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 1474
    .local v0, "state":I
    const/4 v1, 0x0

    .line 1475
    .local v1, "phoneId":I
    packed-switch p1, :pswitch_data_5a

    goto :goto_1d

    .line 1486
    :pswitch_15
    const/4 v1, 0x3

    .line 1487
    goto :goto_1d

    .line 1483
    :pswitch_17
    const/4 v1, 0x2

    .line 1484
    goto :goto_1d

    .line 1480
    :pswitch_19
    const/4 v1, 0x1

    .line 1481
    goto :goto_1d

    .line 1477
    :pswitch_1b
    const/4 v1, 0x0

    .line 1478
    nop

    .line 1491
    :goto_1d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "notifyDsbpStateChanged state:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "phoneId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1492
    const/4 v2, 0x1

    if-ne v0, v2, :cond_45

    .line 1493
    iget-object v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsDsbpChanging:[Z

    aput-boolean v2, v3, v1

    goto :goto_59

    .line 1495
    :cond_45
    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsDsbpChanging:[Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v1

    .line 1496
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager;->findMainCapabilityPhoneId()I

    move-result v2

    if-ne v2, v1, :cond_59

    .line 1497
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsPendingRadioByDsbpChanging:Z

    if-eqz v2, :cond_59

    .line 1498
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsPendingRadioByDsbpChanging:Z

    .line 1499
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPowerAfterCapabilitySwitch()V

    .line 1504
    .end local v0    # "state":I
    .end local v1    # "phoneId":I
    :cond_59
    :goto_59
    return-void

    :pswitch_data_5a
    .packed-switch 0xa
        :pswitch_1b
        :pswitch_19
        :pswitch_17
        :pswitch_15
    .end packed-switch
.end method

.method private blacklist notifyMultiSimConfigChanged(I)V
    .registers 9
    .param p1, "activeModems"    # I

    .line 1441
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    .line 1442
    .local v0, "phoneCount":I
    iget v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    .line 1443
    .local v1, "oldPhoneCount":I
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "multiSimConfigChanged, activeModems:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", phoneCount:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", oldPhoneCount:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1446
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->unregisterListener()V

    .line 1447
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getCommandsInterfaces()[Lcom/android/internal/telephony/CommandsInterface;

    move-result-object v2

    iput-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    .line 1449
    iput v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    .line 1450
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager;->convertPhoneCountIntoBitmap(I)I

    move-result v2

    iput v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mBitmapForPhoneCount:I

    .line 1451
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->registerListener()V

    .line 1454
    move v2, v1

    .local v2, "i":I
    :goto_49
    iget v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v2, v3, :cond_b8

    .line 1455
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "MultiSimSwitch, Phone["

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "] is a new phone"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1458
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v3

    .line 1459
    .local v3, "iccid":Ljava/lang/String;
    const-string v4, "N/A"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_92

    .line 1460
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "MultiSimSwitch, Phone "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":SIM ICCID not ready, do nothing"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1461
    return-void

    .line 1464
    :cond_92
    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-nez v4, :cond_b5

    .line 1465
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Set Radio Power on due to MultiSimConfigChanged, phoneId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1466
    invoke-static {v2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6, v6, v6}, Lcom/android/internal/telephony/Phone;->setRadioPower(ZZZZ)V

    .line 1454
    .end local v3    # "iccid":Ljava/lang/String;
    :cond_b5
    add-int/lit8 v2, v2, 0x1

    goto :goto_49

    .line 1469
    .end local v2    # "i":I
    :cond_b8
    return-void
.end method

.method private static declared-synchronized blacklist notifyRadioPowerChange(ZI)V
    .registers 7
    .param p0, "power"    # Z
    .param p1, "phoneId"    # I

    const-class v0, Lcom/mediatek/internal/telephony/RadioManager;

    monitor-enter v0

    .line 1611
    :try_start_3
    sget-object v1, Lcom/mediatek/internal/telephony/RadioManager;->mNotifyRadioPowerChange:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 1612
    .local v2, "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lcom/mediatek/internal/telephony/IRadioPower;Ljava/lang/String;>;"
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "notifyRadioPowerChange: user:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1613
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mediatek/internal/telephony/IRadioPower;

    .line 1614
    .local v3, "iRadioPower":Lcom/mediatek/internal/telephony/IRadioPower;
    invoke-interface {v3, p0, p1}, Lcom/mediatek/internal/telephony/IRadioPower;->notifyRadioPowerChange(ZI)V
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_41

    .line 1615
    .end local v2    # "e":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Lcom/mediatek/internal/telephony/IRadioPower;Ljava/lang/String;>;"
    .end local v3    # "iRadioPower":Lcom/mediatek/internal/telephony/IRadioPower;
    goto :goto_d

    .line 1616
    :cond_3f
    monitor-exit v0

    return-void

    .line 1610
    .end local p0    # "power":Z
    .end local p1    # "phoneId":I
    :catchall_41
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private blacklist onReceiveForceSetRadioPowerIntent(Landroid/content/Intent;)V
    .registers 7
    .param p1, "intent"    # Landroid/content/Intent;

    .line 564
    const/4 v0, 0x0

    .line 565
    .local v0, "phoneId":I
    const-string v1, "mode"

    const/4 v2, -0x1

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 566
    .local v1, "mode":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "force set radio power, mode: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 567
    if-ne v1, v2, :cond_26

    .line 568
    const-string v2, "Invalid mode, MSIM_MODE intent has no extra value"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 569
    return-void

    .line 571
    :cond_26
    const/4 v0, 0x0

    :goto_27
    iget v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v0, v2, :cond_3c

    .line 573
    const/4 v2, 0x1

    shl-int v3, v2, v0

    and-int/2addr v3, v1

    if-nez v3, :cond_33

    const/4 v3, 0x0

    goto :goto_34

    :cond_33
    move v3, v2

    .line 574
    .local v3, "singlePhonePower":Z
    :goto_34
    if-ne v2, v3, :cond_39

    .line 575
    invoke-virtual {p0, v2, v0}, Lcom/mediatek/internal/telephony/RadioManager;->forceSetRadioPower(ZI)V

    .line 571
    .end local v3    # "singlePhonePower":Z
    :cond_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 578
    :cond_3c
    return-void
.end method

.method private blacklist putIccIdToPreference(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V
    .registers 6
    .param p1, "editor"    # Landroid/content/SharedPreferences$Editor;
    .param p2, "iccid"    # Ljava/lang/String;

    .line 1269
    if-eqz p2, :cond_38

    .line 1271
    const-string v0, "N/A"

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1272
    const-string v0, "N/A"

    .local v0, "printableIccid":Ljava/lang/String;
    goto :goto_1a

    .line 1274
    .end local v0    # "printableIccid":Ljava/lang/String;
    :cond_d
    nop

    .line 1275
    invoke-static {p2}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager;->getHashCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1274
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager;->binaryToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1277
    .restart local v0    # "printableIccid":Ljava/lang/String;
    :goto_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Add radio off SIM: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1278
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->getHashCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1280
    .end local v0    # "printableIccid":Ljava/lang/String;
    :cond_38
    return-void
.end method

.method public static declared-synchronized blacklist registerForRadioPowerChange(Ljava/lang/String;Lcom/mediatek/internal/telephony/IRadioPower;)V
    .registers 5
    .param p0, "name"    # Ljava/lang/String;
    .param p1, "iRadioPower"    # Lcom/mediatek/internal/telephony/IRadioPower;

    const-class v0, Lcom/mediatek/internal/telephony/RadioManager;

    monitor-enter v0

    .line 1598
    if-nez p0, :cond_8

    .line 1599
    :try_start_5
    const-string v1, "NO_NAME"

    move-object p0, v1

    .line 1601
    :cond_8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " registerForRadioPowerChange"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1602
    sget-object v1, Lcom/mediatek/internal/telephony/RadioManager;->mNotifyRadioPowerChange:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_23
    .catchall {:try_start_5 .. :try_end_23} :catchall_25

    .line 1603
    monitor-exit v0

    return-void

    .line 1597
    .end local p0    # "name":Ljava/lang/String;
    .end local p1    # "iRadioPower":Lcom/mediatek/internal/telephony/IRadioPower;
    :catchall_25
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private blacklist registerListener()V
    .registers 5

    .line 1786
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v0, v1, :cond_2b

    .line 1787
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v1, v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForVirtualSimOn(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1788
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v1, v1, v0

    sget-object v2, Lcom/mediatek/internal/telephony/RadioManager;->EVENT_RADIO_AVAILABLE:[I

    aget v2, v2, v0

    invoke-interface {v1, p0, v2, v3}, Lcom/android/internal/telephony/CommandsInterface;->registerForAvailable(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1789
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v1, v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    sget-object v2, Lcom/mediatek/internal/telephony/RadioManager;->EVENT_DSBP_STATE_CHANGED:[I

    aget v2, v2, v0

    invoke-virtual {v1, p0, v2, v3}, Lcom/mediatek/internal/telephony/MtkRIL;->registerForDsbpStateChanged(Landroid/os/Handler;ILjava/lang/Object;)V

    .line 1786
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1792
    .end local v0    # "i":I
    :cond_2b
    return-void
.end method

.method private blacklist removeIccIdFromPreference(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V
    .registers 6
    .param p1, "editor"    # Landroid/content/SharedPreferences$Editor;
    .param p2, "iccid"    # Ljava/lang/String;

    .line 1283
    if-eqz p2, :cond_37

    .line 1285
    const-string v0, "N/A"

    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1286
    const-string v0, "N/A"

    .local v0, "printableIccid":Ljava/lang/String;
    goto :goto_1a

    .line 1288
    .end local v0    # "printableIccid":Ljava/lang/String;
    :cond_d
    nop

    .line 1289
    invoke-static {p2}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager;->getHashCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1288
    invoke-direct {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager;->binaryToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1291
    .restart local v0    # "printableIccid":Ljava/lang/String;
    :goto_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove radio off SIM: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1292
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->getHashCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1294
    .end local v0    # "printableIccid":Ljava/lang/String;
    :cond_37
    return-void
.end method

.method public static blacklist sendRequestBeforeSetRadioPower(ZI)V
    .registers 4
    .param p0, "power"    # Z
    .param p1, "phoneId"    # I

    .line 1302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Send request before EFUN, power:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " phoneId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1304
    invoke-static {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager;->notifyRadioPowerChange(ZI)V

    .line 1305
    return-void
.end method

.method private blacklist setModemPower(ZI)V
    .registers 9
    .param p1, "power"    # Z
    .param p2, "phoneBitMap"    # I

    .line 762
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Set Modem Power according to bitmap, Power:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", PhoneBitMap:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 763
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->isDeviceShuttingDown()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 764
    const-string v0, "RadioManager"

    const-string v1, "[RadioManager] skip the request because device is shutdown"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 765
    return-void

    .line 768
    :cond_36
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getMultiSimConfiguration()Landroid/telephony/TelephonyManager$MultiSimVariants;

    move-result-object v0

    .line 772
    .local v0, "config":Landroid/telephony/TelephonyManager$MultiSimVariants;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager;->findMainCapabilityPhoneId()I

    move-result v1

    invoke-virtual {p0, p1, p2, v1}, Lcom/mediatek/internal/telephony/RadioManager;->monitorModemPowerChangeDone(ZII)[Landroid/os/Message;

    move-result-object v1

    .line 775
    .local v1, "responses":[Landroid/os/Message;
    const/4 v2, 0x0

    .line 776
    .local v2, "phoneId":I
    sget-object v3, Lcom/mediatek/internal/telephony/RadioManager$2;->$SwitchMap$android$telephony$TelephonyManager$MultiSimVariants:[I

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager$MultiSimVariants;->ordinal()I

    move-result v4

    aget v3, v3, v4

    const-string v4, ", phoneId:"

    packed-switch v3, :pswitch_data_d8

    .line 786
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/internal/telephony/Phone;->getPhoneId()I

    move-result v2

    .line 787
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Set Modem Power under SS mode:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 788
    iget-object v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v3, v3, v2

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    aget-object v4, v1, v2

    invoke-virtual {v3, p1, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->setModemPower(ZLandroid/os/Message;)V

    goto :goto_b4

    .line 780
    :pswitch_86
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager;->findMainCapabilityPhoneId()I

    move-result v2

    .line 781
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Set Modem Power, Power:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 782
    iget-object v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v3, v3, v2

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    aget-object v4, v1, v2

    invoke-virtual {v3, p1, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->setModemPower(ZLandroid/os/Message;)V

    .line 783
    nop

    .line 792
    :goto_b4
    const/4 v3, 0x1

    if-ne p1, v3, :cond_d7

    sget-boolean v3, Lcom/mediatek/internal/telephony/RadioManager;->isOP01:Z

    if-nez v3, :cond_bf

    sget-boolean v3, Lcom/mediatek/internal/telephony/RadioManager;->isOP09:Z

    if-eqz v3, :cond_d7

    .line 793
    :cond_bf
    const-string v3, "vendor.ril.atci.flightmode"

    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "1"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_d7

    .line 794
    const-string v4, "Power on Modem, Set vendor.ril.atci.flightmode to 0"

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 795
    const-string v4, "0"

    invoke-static {v3, v4}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 797
    :cond_d7
    return-void

    :pswitch_data_d8
    .packed-switch 0x1
        :pswitch_86
        :pswitch_86
        :pswitch_86
    .end packed-switch
.end method

.method private blacklist setRadioPowerAfterCapabilitySwitch()V
    .registers 5

    .line 415
    const-string v0, "Update radio power after capability switch or dsbp changing"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 417
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    .line 418
    .local v0, "targetSubId":I
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v1

    .line 419
    .local v1, "targetPhoneId":I
    invoke-static {v1}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v2

    if-nez v2, :cond_21

    .line 420
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v1

    .line 422
    :cond_21
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {p0, v2, v1}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    .line 423
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_29
    iget v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v2, v3, :cond_39

    .line 424
    if-eq v1, v2, :cond_36

    .line 429
    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    xor-int/lit8 v3, v3, 0x1

    invoke-virtual {p0, v3, v2}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    .line 423
    :cond_36
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    .line 432
    .end local v2    # "i":I
    :cond_39
    return-void
.end method

.method public static declared-synchronized blacklist unregisterForRadioPowerChange(Lcom/mediatek/internal/telephony/IRadioPower;)V
    .registers 4
    .param p0, "iRadioPower"    # Lcom/mediatek/internal/telephony/IRadioPower;

    const-class v0, Lcom/mediatek/internal/telephony/RadioManager;

    monitor-enter v0

    .line 1606
    :try_start_3
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/mediatek/internal/telephony/RadioManager;->mNotifyRadioPowerChange:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " unregisterForRadioPowerChange"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1607
    sget-object v1, Lcom/mediatek/internal/telephony/RadioManager;->mNotifyRadioPowerChange:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1, p0}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_28

    .line 1608
    monitor-exit v0

    return-void

    .line 1605
    .end local p0    # "iRadioPower":Lcom/mediatek/internal/telephony/IRadioPower;
    :catchall_28
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method private blacklist unregisterListener()V
    .registers 3

    .line 1795
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    array-length v1, v1

    if-ge v0, v1, :cond_22

    .line 1796
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v1, v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForVirtualSimOn(Landroid/os/Handler;)V

    .line 1797
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v1, v1, v0

    invoke-interface {v1, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForAvailable(Landroid/os/Handler;)V

    .line 1798
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v1, v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    invoke-virtual {v1, p0}, Lcom/mediatek/internal/telephony/MtkRIL;->unregisterForDsbpStateChanged(Landroid/os/Handler;)V

    .line 1795
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 1800
    .end local v0    # "i":I
    :cond_22
    return-void
.end method

.method private blacklist waitRadioAvaliable(Z)Z
    .registers 5
    .param p1, "state"    # Z

    .line 1687
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOnlyDevice:Z

    if-nez v0, :cond_c

    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->isRadioAvaliable()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    .line 1688
    .local v0, "wait":Z
    :goto_d
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "waitRadioAvaliable, state="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", wait="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1689
    return v0
.end method


# virtual methods
.method protected blacklist findMainCapabilityPhoneId()I
    .registers 4

    .line 800
    const/4 v0, 0x0

    .line 801
    .local v0, "result":I
    nop

    .line 802
    const-string v1, "persist.vendor.radio.simswitch"

    const-string v2, "1"

    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 801
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 803
    .local v1, "switchStatus":I
    add-int/lit8 v0, v1, -0x1

    .line 804
    if-ltz v0, :cond_1c

    iget v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-lt v0, v2, :cond_1b

    goto :goto_1c

    .line 807
    :cond_1b
    return v0

    .line 805
    :cond_1c
    :goto_1c
    const/4 v2, 0x0

    return v2
.end method

.method public blacklist forceRefreshSimState(ZI)V
    .registers 8
    .param p1, "power"    # Z
    .param p2, "phoneId"    # I

    .line 1091
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "force refresh sim state"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ,power: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1093
    invoke-static {p2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1094
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    if-nez v0, :cond_27

    .line 1095
    return-void

    .line 1098
    :cond_27
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_38

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v1, v2, :cond_38

    .line 1099
    const-string v1, "force refresh sim state under airplane mode, ignore"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1100
    return-void

    .line 1103
    :cond_38
    invoke-static {p2}, Lcom/mediatek/internal/telephony/RadioManager;->isModemPowerOff(I)Z

    move-result v1

    if-eqz v1, :cond_67

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v1, v2, :cond_67

    .line 1104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Modem Power Off for phone "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", Power on modem first"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1105
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    shl-int v3, v2, p2

    const/16 v4, 0x10

    invoke-static {v1, v2, v3, v4}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$mupdateModemPowerState(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;ZII)V

    .line 1113
    :cond_67
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mForceRefreshSimStateRunnable:[Ljava/lang/Runnable;

    aget-object v1, v1, p2

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1114
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->isIccIdReady(I)Z

    move-result v1

    if-eqz v1, :cond_93

    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v1

    if-eqz v1, :cond_87

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-nez v1, :cond_87

    if-ne p1, v2, :cond_87

    .line 1115
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->isModemOff(I)Z

    move-result v1

    if-eqz v1, :cond_87

    goto :goto_93

    .line 1124
    :cond_87
    move v1, p1

    .line 1125
    .local v1, "radioPower":Z
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/mediatek/internal/telephony/RadioManager;->refreshIccIdPreference(ZLjava/lang/String;)V

    .line 1126
    invoke-virtual {p0, v1, p2}, Lcom/mediatek/internal/telephony/RadioManager;->refreshSimSetting(ZI)V

    .line 1127
    return-void

    .line 1116
    .end local v1    # "radioPower":Z
    :cond_93
    :goto_93
    const-string v1, "force refresh sim state, read iccid not ready, wait for200ms"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1118
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mForceRefreshSimStateRunnable:[Ljava/lang/Runnable;

    new-instance v2, Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;

    invoke-direct {v2, p0, p1, p2}, Lcom/mediatek/internal/telephony/RadioManager$ForceRefreshSimStateRunnable;-><init>(Lcom/mediatek/internal/telephony/RadioManager;ZI)V

    aput-object v2, v1, p2

    .line 1120
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mForceRefreshSimStateRunnable:[Ljava/lang/Runnable;

    aget-object v1, v1, p2

    const-wide/16 v2, 0xc8

    invoke-virtual {p0, v1, v2, v3}, Lcom/mediatek/internal/telephony/RadioManager;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1121
    return-void
.end method

.method public blacklist forceSetRadioPower(ZI)V
    .registers 8
    .param p1, "power"    # Z
    .param p2, "phoneId"    # I

    .line 1046
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "force set radio power for phone"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " ,power: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1048
    invoke-static {p2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 1049
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    if-nez v0, :cond_27

    .line 1050
    return-void

    .line 1053
    :cond_27
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_38

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v1, v2, :cond_38

    .line 1054
    const-string v1, "Force Set Radio Power under airplane mode, ignore"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1055
    return-void

    .line 1058
    :cond_38
    invoke-static {p2}, Lcom/mediatek/internal/telephony/RadioManager;->isModemPowerOff(I)Z

    move-result v1

    if-eqz v1, :cond_67

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v1, v2, :cond_67

    .line 1060
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Modem Power Off for phone "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", Power on modem first"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1061
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    shl-int v3, v2, p2

    const/16 v4, 0x10

    invoke-static {v1, v2, v3, v4}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$mupdateModemPowerState(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;ZII)V

    .line 1070
    :cond_67
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mForceSetRadioPowerRunnable:[Ljava/lang/Runnable;

    aget-object v1, v1, p2

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1071
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->isIccIdReady(I)Z

    move-result v1

    if-eqz v1, :cond_97

    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v1

    if-eqz v1, :cond_87

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-nez v1, :cond_87

    if-ne p1, v2, :cond_87

    .line 1072
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->isModemOff(I)Z

    move-result v1

    if-eqz v1, :cond_87

    goto :goto_97

    .line 1080
    :cond_87
    move v1, p1

    .line 1081
    .local v1, "radioPower":Z
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/mediatek/internal/telephony/RadioManager;->refreshIccIdPreference(ZLjava/lang/String;)V

    .line 1082
    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, v2, v2}, Lcom/android/internal/telephony/Phone;->setRadioPower(ZZZZ)V

    .line 1083
    invoke-virtual {p0, v1, p2}, Lcom/mediatek/internal/telephony/RadioManager;->refreshSimSetting(ZI)V

    .line 1084
    return-void

    .line 1073
    .end local v1    # "radioPower":Z
    :cond_97
    :goto_97
    const-string v1, "force set radio power, read iccid not ready, wait for200ms"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1075
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mForceSetRadioPowerRunnable:[Ljava/lang/Runnable;

    new-instance v2, Lcom/mediatek/internal/telephony/RadioManager$ForceSetRadioPowerRunnable;

    invoke-direct {v2, p0, p1, p2}, Lcom/mediatek/internal/telephony/RadioManager$ForceSetRadioPowerRunnable;-><init>(Lcom/mediatek/internal/telephony/RadioManager;ZI)V

    aput-object v2, v1, p2

    .line 1076
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mForceSetRadioPowerRunnable:[Ljava/lang/Runnable;

    aget-object v1, v1, p2

    const-wide/16 v2, 0xc8

    invoke-virtual {p0, v1, v2, v3}, Lcom/mediatek/internal/telephony/RadioManager;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1077
    return-void
.end method

.method public blacklist getHashCode(Ljava/lang/String;)Ljava/lang/String;
    .registers 5
    .param p1, "iccid"    # Ljava/lang/String;

    .line 1811
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 1812
    .local v0, "alga":Ljava/security/MessageDigest;
    invoke-virtual {p1}, Ljava/lang/String;->getBytes()[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->update([B)V

    .line 1813
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    .line 1814
    .local v1, "hashCode":[B
    new-instance v2, Ljava/lang/String;

    invoke-direct {v2, v1}, Ljava/lang/String;-><init>([B)V
    :try_end_16
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_16} :catch_17

    .line 1815
    .local v2, "strIccid":Ljava/lang/String;
    return-object v2

    .line 1816
    .end local v0    # "alga":Ljava/security/MessageDigest;
    .end local v1    # "hashCode":[B
    .end local v2    # "strIccid":Ljava/lang/String;
    :catch_17
    move-exception v0

    .line 1817
    .local v0, "e":Ljava/security/NoSuchAlgorithmException;
    new-instance v1, Ljava/lang/RuntimeException;

    const-string v2, "isRequiredRadioOff SHA-256 must exist"

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public whitelist handleMessage(Landroid/os/Message;)V
    .registers 8
    .param p1, "msg"    # Landroid/os/Message;

    .line 1372
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager;->getCiIndex(Landroid/os/Message;)I

    move-result v0

    .line 1374
    .local v0, "phoneIdForMsg":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage msg.what: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager;->eventIdtoString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1375
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x1

    packed-switch v1, :pswitch_data_fe

    .line 1435
    :pswitch_26
    invoke-super {p0, p1}, Landroid/os/Handler;->handleMessage(Landroid/os/Message;)V

    goto/16 :goto_fd

    .line 1431
    :pswitch_2b
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    iget-object v1, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1432
    .local v1, "activeModems":I
    invoke-direct {p0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->notifyMultiSimConfigChanged(I)V

    .line 1433
    goto/16 :goto_fd

    .line 1427
    .end local v1    # "activeModems":I
    :pswitch_3c
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1428
    .local v1, "ar":Landroid/os/AsyncResult;
    iget v2, p1, Landroid/os/Message;->what:I

    invoke-direct {p0, v2, v1}, Lcom/mediatek/internal/telephony/RadioManager;->notifyDsbpStateChanged(ILandroid/os/AsyncResult;)V

    .line 1429
    goto/16 :goto_fd

    .line 1387
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :pswitch_47
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "handle EVENT_SET_MODEM_POWER_OFF_DONE -> "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPower:Z

    if-eqz v3, :cond_59

    const-string v3, "ON"

    goto :goto_5b

    :cond_59
    const-string v3, "OFF"

    :goto_5b
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1388
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPower:Z

    if-nez v1, :cond_ec

    .line 1389
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/os/AsyncResult;

    .line 1390
    .restart local v1    # "ar":Landroid/os/AsyncResult;
    iget-object v3, v1, Landroid/os/AsyncResult;->userObj:Ljava/lang/Object;

    check-cast v3, Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    .line 1391
    .local v3, "powerMessage":Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleModemPowerMessage, message:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v3}, Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1392
    iget-object v4, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v4, :cond_a9

    .line 1393
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleModemPowerMessage, result: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Landroid/os/AsyncResult;->result:Ljava/lang/Object;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    goto :goto_c1

    .line 1396
    :cond_a9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "handleModemPowerMessage, Unhandle ar.exception:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-object v5, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1399
    :goto_c1
    iput-boolean v2, v3, Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;->isFinish:Z

    .line 1401
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->isSetModemPowerFinish()Z

    move-result v2

    if-nez v2, :cond_ca

    .line 1402
    return-void

    .line 1404
    :cond_ca
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->cleanModemPowerMessage()V

    .line 1406
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager;->unMonitorModemPowerChangeDone()V

    .line 1407
    iget-object v2, v1, Landroid/os/AsyncResult;->exception:Ljava/lang/Throwable;

    if-nez v2, :cond_e0

    .line 1408
    const-string v2, "send EVENT_MODEM_POWER_OFF_DONE"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1409
    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    const/4 v4, 0x5

    invoke-static {v2, v4}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$msendEvent(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;I)V

    goto :goto_eb

    .line 1416
    :cond_e0
    const-string v2, "retry turn off MD()"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1417
    const/4 v2, 0x0

    iget v4, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    invoke-direct {p0, v2, v4}, Lcom/mediatek/internal/telephony/RadioManager;->setModemPower(ZI)V

    .line 1419
    .end local v3    # "powerMessage":Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;
    :goto_eb
    goto :goto_fd

    .line 1420
    .end local v1    # "ar":Landroid/os/AsyncResult;
    :cond_ec
    const-string v1, "EVENT_SET_MODEM_POWER_OFF_DONE: wrong state"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1422
    goto :goto_fd

    .line 1384
    :pswitch_f2
    invoke-virtual {p0, v2, v0}, Lcom/mediatek/internal/telephony/RadioManager;->forceSetRadioPower(ZI)V

    .line 1385
    goto :goto_fd

    .line 1381
    :pswitch_f6
    iget v1, p1, Landroid/os/Message;->what:I

    sub-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->notifyRadioAvailable(I)V

    .line 1382
    nop

    .line 1438
    :goto_fd
    return-void

    :pswitch_data_fe
    .packed-switch 0x1
        :pswitch_f6
        :pswitch_f6
        :pswitch_f6
        :pswitch_f6
        :pswitch_f2
        :pswitch_47
        :pswitch_26
        :pswitch_26
        :pswitch_26
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_3c
        :pswitch_2b
    .end packed-switch
.end method

.method public blacklist isAllowAirplaneModeChange()Z
    .registers 2

    .line 1623
    const-string v0, "always allow airplane mode"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1624
    const/4 v0, 0x1

    return v0
.end method

.method protected blacklist isIccIdReady(I)Z
    .registers 5
    .param p1, "phoneId"    # I

    .line 952
    invoke-virtual {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v0

    .line 953
    .local v0, "iccId":Ljava/lang/String;
    const/4 v1, 0x0

    .line 954
    .local v1, "ret":Z
    if-eqz v0, :cond_12

    const-string v2, ""

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_10

    goto :goto_12

    .line 958
    :cond_10
    const/4 v1, 0x1

    goto :goto_13

    .line 955
    :cond_12
    :goto_12
    const/4 v1, 0x0

    .line 960
    :goto_13
    return v1
.end method

.method protected blacklist isModemOff(I)Z
    .registers 7
    .param p1, "phoneId"    # I

    .line 1565
    const/4 v0, 0x0

    .line 1567
    .local v0, "powerOff":Z
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getMultiSimConfiguration()Landroid/telephony/TelephonyManager$MultiSimVariants;

    move-result-object v1

    .line 1568
    .local v1, "config":Landroid/telephony/TelephonyManager$MultiSimVariants;
    sget-object v2, Lcom/mediatek/internal/telephony/RadioManager$2;->$SwitchMap$android$telephony$TelephonyManager$MultiSimVariants:[I

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager$MultiSimVariants;->ordinal()I

    move-result v3

    aget v2, v2, v3

    const-string v3, "vendor.ril.ipo.radiooff"

    const-string v4, "1"

    packed-switch v2, :pswitch_data_4e

    .line 1590
    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_4c

    .line 1587
    :pswitch_21
    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1588
    goto :goto_4c

    .line 1573
    :pswitch_2a
    packed-switch p1, :pswitch_data_58

    .line 1581
    const/4 v0, 0x1

    .line 1582
    goto :goto_4c

    .line 1578
    :pswitch_2f
    const-string v2, "vendor.ril.ipo.radiooff.2"

    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1579
    goto :goto_4c

    .line 1575
    :pswitch_3a
    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1576
    goto :goto_4c

    .line 1570
    :pswitch_43
    invoke-static {v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 1571
    nop

    .line 1593
    :goto_4c
    return v0

    nop

    :pswitch_data_4e
    .packed-switch 0x1
        :pswitch_43
        :pswitch_2a
        :pswitch_21
    .end packed-switch

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_3a
        :pswitch_2f
    .end packed-switch
.end method

.method protected blacklist isValidPhoneId(I)Z
    .registers 3
    .param p1, "phoneId"    # I

    .line 581
    if-ltz p1, :cond_f

    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    if-lt p1, v0, :cond_d

    goto :goto_f

    .line 584
    :cond_d
    const/4 v0, 0x1

    return v0

    .line 582
    :cond_f
    :goto_f
    const/4 v0, 0x0

    return v0
.end method

.method protected final blacklist monitorModemPowerChangeDone(ZII)[Landroid/os/Message;
    .registers 9
    .param p1, "power"    # Z
    .param p2, "phoneBitMap"    # I
    .param p3, "mainCapabilityPhoneId"    # I

    .line 1629
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPower:Z

    .line 1631
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "monitorModemPowerChangeDone, Power:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", PhoneBitMap:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mainCapabilityPhoneId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mPhoneCount:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1634
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mNeedIgnoreMessageForChangeDone:Z

    .line 1635
    iget v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    new-array v0, v0, [Landroid/os/Message;

    .line 1637
    .local v0, "msgs":[Landroid/os/Message;
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPower:Z

    if-nez v1, :cond_5f

    .line 1640
    iget v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    invoke-static {p1, p2, p3, v1}, Lcom/mediatek/internal/telephony/RadioManager;->createMessage(ZIII)[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    move-result-object v1

    .line 1642
    .local v1, "messages":[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;
    iput-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPowerMessages:[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;

    .line 1645
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_4c
    array-length v3, v1

    if-ge v2, v3, :cond_5f

    .line 1646
    aget-object v3, v1, v2

    if-eqz v3, :cond_5c

    .line 1647
    const/4 v3, 0x6

    aget-object v4, v1, v2

    invoke-virtual {p0, v3, v4}, Lcom/mediatek/internal/telephony/RadioManager;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    aput-object v3, v0, v2

    .line 1645
    :cond_5c
    add-int/lit8 v2, v2, 0x1

    goto :goto_4c

    .line 1652
    .end local v1    # "messages":[Lcom/mediatek/internal/telephony/RadioManager$ModemPowerMessage;
    .end local v2    # "i":I
    :cond_5f
    return-object v0
.end method

.method public blacklist notifyAirplaneModeChange(Z)V
    .registers 10
    .param p1, "enabled"    # Z

    .line 612
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne p1, v0, :cond_2d

    .line 613
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "enabled = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mAirplaneMode = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is not expected (the same)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 615
    return-void

    .line 617
    :cond_2d
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager;->findMainCapabilityPhoneId()I

    move-result v0

    .line 618
    .local v0, "phoneId":I
    iput-boolean p1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    .line 619
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Airplane mode changed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mDesiredPower: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-boolean v2, v2, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemPower:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mCurrentModemPower: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-boolean v2, v2, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mCurrentModemPower:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 622
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v1, v1, v0

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 624
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 625
    const/16 v3, 0x8

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/RadioManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 622
    invoke-virtual {v1, v3, v2, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->setVendorSetting(ILjava/lang/String;Landroid/os/Message;)V

    .line 628
    if-eqz p1, :cond_7d

    .line 629
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    .line 632
    :cond_7d
    const/4 v1, -0x1

    .line 634
    .local v1, "radioAction":I
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v2

    if-eqz v2, :cond_b1

    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isUnderCryptKeeper()Z

    move-result v2

    if-nez v2, :cond_b1

    .line 635
    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget-boolean v2, v2, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->mDesiredModemPower:Z

    if-eqz v2, :cond_9b

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-nez v2, :cond_9b

    .line 637
    const-string v2, "Airplane mode changed: turn on all radio due to mode conflict"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 638
    const/4 v1, 0x1

    goto :goto_b7

    .line 639
    :cond_9b
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-nez v2, :cond_aa

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    if-eqz v2, :cond_aa

    .line 641
    const-string v2, "airplane mode changed: airplane mode on and wifi-calling on. Then,leave airplane mode: turn on/off all radio"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 643
    const/4 v1, 0x1

    goto :goto_b7

    .line 645
    :cond_aa
    const-string v2, "Airplane mode changed: turn on/off all modem"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 646
    const/4 v1, 0x2

    goto :goto_b7

    .line 649
    :cond_b1
    const-string v2, "Airplane mode changed: turn on/off all radio"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 650
    const/4 v1, 0x1

    .line 653
    :goto_b7
    const/4 v2, 0x1

    if-ne v1, v2, :cond_fe

    .line 654
    xor-int/lit8 v2, p1, 0x1

    .line 656
    .local v2, "radioPower":Z
    iget-object v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v3

    .line 657
    .local v3, "targetSubId":I
    iget-object v4, p0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    invoke-static {v3}, Landroid/telephony/SubscriptionManager;->getPhoneId(I)I

    move-result v4

    .line 658
    .local v4, "targetPhoneId":I
    invoke-static {v4}, Landroid/telephony/SubscriptionManager;->isValidPhoneId(I)Z

    move-result v5

    if-nez v5, :cond_d8

    .line 659
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v4

    .line 661
    :cond_d8
    invoke-virtual {p0, v2, v4}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    .line 662
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_dc
    iget v6, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v5, v6, :cond_e8

    .line 663
    if-eq v4, v5, :cond_e5

    .line 664
    invoke-virtual {p0, v2, v5}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    .line 662
    :cond_e5
    add-int/lit8 v5, v5, 0x1

    goto :goto_dc

    .line 668
    .end local v5    # "i":I
    :cond_e8
    new-instance v5, Landroid/content/Intent;

    const-string v6, "com.mediatek.intent.action.AIRPLANE_CHANGE_DONE"

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 669
    .local v5, "intent":Landroid/content/Intent;
    xor-int/lit8 v6, p1, 0x1

    const-string v7, "airplaneMode"

    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 670
    iget-object v6, p0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    sget-object v7, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v6, v5, v7}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .end local v2    # "radioPower":Z
    .end local v3    # "targetSubId":I
    .end local v4    # "targetPhoneId":I
    .end local v5    # "intent":Landroid/content/Intent;
    goto :goto_110

    .line 672
    :cond_fe
    const/4 v2, 0x2

    if-ne v1, v2, :cond_110

    .line 673
    xor-int/lit8 v3, p1, 0x1

    .line 674
    .local v3, "modemPower":Z
    const-string v4, "1"

    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/RadioManager;->setSilentRebootPropertyForAllModem(Ljava/lang/String;)V

    .line 675
    iget-object v4, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget v5, p0, Lcom/mediatek/internal/telephony/RadioManager;->mBitmapForPhoneCount:I

    invoke-static {v4, v3, v5, v2}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$mupdateModemPowerState(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;ZII)V

    goto :goto_111

    .line 672
    .end local v3    # "modemPower":Z
    :cond_110
    :goto_110
    nop

    .line 678
    :goto_111
    return-void
.end method

.method public blacklist notifyMSimModeChange(I)V
    .registers 8
    .param p1, "mode"    # I

    .line 1206
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MSIM mode changed, mode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1207
    const/4 v0, -0x1

    if-ne p1, v0, :cond_1f

    .line 1208
    const-string v0, "Invalid mode, MSIM_MODE intent has no extra value"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1209
    return-void

    .line 1211
    :cond_1f
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2a

    .line 1212
    const-string v0, "Airplane mode on or MSIM Mode option is closed, do nothing!"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1213
    return-void

    .line 1216
    :cond_2a
    const/4 v0, 0x0

    .line 1217
    .local v0, "phoneId":I
    const/4 v2, 0x1

    .line 1218
    .local v2, "iccIdReady":Z
    const/4 v0, 0x0

    :goto_2d
    iget v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v0, v3, :cond_3c

    .line 1219
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager;->isIccIdReady(I)Z

    move-result v3

    if-nez v3, :cond_39

    .line 1220
    const/4 v2, 0x0

    .line 1221
    goto :goto_3c

    .line 1218
    :cond_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_2d

    .line 1225
    :cond_3c
    :goto_3c
    iget-object v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifyMSimModeChangeRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/RadioManager;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1226
    if-nez v2, :cond_52

    .line 1229
    new-instance v1, Lcom/mediatek/internal/telephony/RadioManager$MSimModeChangeRunnable;

    invoke-direct {v1, p0, p1}, Lcom/mediatek/internal/telephony/RadioManager$MSimModeChangeRunnable;-><init>(Lcom/mediatek/internal/telephony/RadioManager;I)V

    iput-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifyMSimModeChangeRunnable:Ljava/lang/Runnable;

    .line 1231
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifyMSimModeChangeRunnable:Ljava/lang/Runnable;

    const-wide/16 v3, 0xc8

    invoke-virtual {p0, v1, v3, v4}, Lcom/mediatek/internal/telephony/RadioManager;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1232
    return-void

    .line 1235
    :cond_52
    const/4 v0, 0x0

    :goto_53
    iget v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v0, v3, :cond_b9

    .line 1236
    shl-int v3, v1, v0

    and-int/2addr v3, p1

    if-nez v3, :cond_5e

    .line 1237
    const/4 v3, 0x0

    goto :goto_5f

    :cond_5e
    move v3, v1

    .line 1238
    .local v3, "singlePhonePower":Z
    :goto_5f
    const-string v4, "N/A"

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8c

    .line 1239
    const/4 v3, 0x0

    .line 1240
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "phoneId "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " sim not insert, set  power  to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1243
    :cond_8c
    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p0, v3, v4}, Lcom/mediatek/internal/telephony/RadioManager;->refreshIccIdPreference(ZLjava/lang/String;)V

    .line 1244
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Set Radio Power due to MSIM mode change, power: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ", phoneId: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1246
    invoke-virtual {p0, v3, v0}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    .line 1235
    .end local v3    # "singlePhonePower":Z
    add-int/lit8 v0, v0, 0x1

    goto :goto_53

    .line 1249
    .end local v0    # "phoneId":I
    .end local v2    # "iccIdReady":Z
    :cond_b9
    return-void
.end method

.method public blacklist notifyRadioAvailable(I)V
    .registers 7
    .param p1, "phoneId"    # I

    .line 720
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Phone "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " notifies radio available airplane mode: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " cryptkeeper: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 722
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isUnderCryptKeeper()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mIsWifiOn:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 720
    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 723
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->isRadioAvaliable()Z

    move-result v0

    if-eqz v0, :cond_48

    .line 724
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$msendEvent(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;I)V

    .line 726
    :cond_48
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioCapabilitySwitchUtil;->getMainCapabilityPhoneId()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, p1, :cond_75

    .line 729
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->cleanModemPowerMessage()V

    .line 730
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v0, v1, :cond_75

    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v0

    if-eqz v0, :cond_75

    .line 731
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isUnderCryptKeeper()Z

    move-result v0

    if-nez v0, :cond_75

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    if-nez v0, :cond_75

    .line 733
    const-string v0, "Power off modem because boot up under airplane mode"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 734
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    shl-int v2, v1, p1

    const/16 v3, 0x40

    const/4 v4, 0x0

    invoke-static {v0, v4, v2, v3}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$mupdateModemPowerState(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;ZII)V

    .line 743
    :cond_75
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirDnMsgSent:Z

    if-nez v0, :cond_9e

    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v0, v1, :cond_9e

    .line 744
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v0

    if-eqz v0, :cond_89

    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isUnderCryptKeeper()Z

    move-result v0

    if-eqz v0, :cond_9e

    .line 745
    :cond_89
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.mediatek.intent.action.AIRPLANE_CHANGE_DONE"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 746
    .local v0, "intent":Landroid/content/Intent;
    const-string v2, "airplaneMode"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 747
    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    sget-object v3, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v2, v0, v3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 748
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirDnMsgSent:Z

    .line 750
    .end local v0    # "intent":Landroid/content/Intent;
    :cond_9e
    return-void
.end method

.method public blacklist notifySimModeChange(ZI)V
    .registers 6
    .param p1, "power"    # Z
    .param p2, "phoneId"    # I

    .line 1154
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SIM mode changed, power: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", phoneId"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1155
    iget-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2b

    .line 1156
    const-string v0, "Airplane mode on or MSIM Mode option is closed, do nothing!"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1157
    return-void

    .line 1159
    :cond_2b
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifySimModeChangeRunnable:[Ljava/lang/Runnable;

    aget-object v0, v0, p2

    invoke-virtual {p0, v0}, Lcom/mediatek/internal/telephony/RadioManager;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1160
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->isIccIdReady(I)Z

    move-result v0

    if-nez v0, :cond_50

    .line 1161
    const-string v0, "sim mode read iccid not ready, wait for 200ms"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1163
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifySimModeChangeRunnable:[Ljava/lang/Runnable;

    new-instance v1, Lcom/mediatek/internal/telephony/RadioManager$SimModeChangeRunnable;

    invoke-direct {v1, p0, p1, p2}, Lcom/mediatek/internal/telephony/RadioManager$SimModeChangeRunnable;-><init>(Lcom/mediatek/internal/telephony/RadioManager;ZI)V

    aput-object v1, v0, p2

    .line 1165
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mNotifySimModeChangeRunnable:[Ljava/lang/Runnable;

    aget-object v0, v0, p2

    const-wide/16 v1, 0xc8

    invoke-virtual {p0, v0, v1, v2}, Lcom/mediatek/internal/telephony/RadioManager;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1166
    return-void

    .line 1169
    :cond_50
    const-string v0, "N/A"

    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7d

    .line 1170
    const/4 p1, 0x0

    .line 1171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "phoneId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " sim not insert, set  power  to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1173
    :cond_7d
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/mediatek/internal/telephony/RadioManager;->refreshIccIdPreference(ZLjava/lang/String;)V

    .line 1174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Set Radio Power due to SIM mode change, power: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", phoneId: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1176
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    .line 1178
    return-void
.end method

.method protected blacklist onReceiveSimStateChangedIntent(Landroid/content/Intent;)V
    .registers 11
    .param p1, "intent"    # Landroid/content/Intent;

    .line 490
    const-string v0, "android.telephony.extra.SIM_STATE"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 494
    .local v0, "simStatus":I
    const-string v2, "phone"

    const/4 v3, -0x1

    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 496
    .local v2, "phoneId":I
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager;->isValidPhoneId(I)Z

    move-result v3

    if-nez v3, :cond_31

    .line 497
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "INTENT:Invalid phone id:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", do nothing!"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 498
    return-void

    .line 501
    :cond_31
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "INTENT:SIM_STATE_CHANGED: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", sim status: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", phoneId: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 504
    const/4 v3, 0x1

    .line 506
    .local v3, "desiredRadioPower":Z
    const/16 v5, 0xb

    const-string v6, "]: "

    const-string v7, "Phone["

    const/4 v8, 0x1

    if-ne v5, v0, :cond_d9

    .line 507
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0, v8}, Lcom/mediatek/internal/telephony/RadioManager;->simStatusToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 510
    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v1

    .line 511
    .local v1, "iccid":Ljava/lang/String;
    const-string v5, "N/A"

    invoke-virtual {v5, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b2

    .line 512
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Phone "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":SIM ready but ICCID not ready, do nothing"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 513
    return-void

    .line 516
    :cond_b2
    const/4 v3, 0x1

    .line 517
    iget-boolean v5, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-nez v5, :cond_d8

    .line 518
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Set Radio Power due to SIM_STATE_CHANGED, power: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 520
    invoke-virtual {p0, v3, v2}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    .line 522
    .end local v1    # "iccid":Ljava/lang/String;
    :cond_d8
    goto :goto_fb

    .line 524
    :cond_d9
    if-ne v8, v0, :cond_fb

    .line 525
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->simStatusToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 536
    :cond_fb
    :goto_fb
    return-void
.end method

.method public blacklist onReceiveWifiOnlyModeStateChangedIntent(Landroid/content/Intent;)V
    .registers 6
    .param p1, "intent"    # Landroid/content/Intent;

    .line 544
    const-string v0, "state"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 545
    .local v0, "enabled":Z
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Received ACTION_WIFI_ONLY_MODE_CHANGED, enabled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 548
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mWifiOnlyMode:Z

    if-ne v0, v1, :cond_4a

    .line 549
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "enabled = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", mWifiOnlyMode = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mWifiOnlyMode:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is not expected (the same)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 551
    return-void

    .line 554
    :cond_4a
    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mWifiOnlyMode:Z

    .line 555
    iget-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-nez v1, :cond_5d

    .line 556
    xor-int/lit8 v1, v0, 0x1

    .line 557
    .local v1, "radioPower":Z
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_53
    iget v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v2, v3, :cond_5d

    .line 558
    invoke-virtual {p0, v1, v2}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    .line 557
    add-int/lit8 v2, v2, 0x1

    goto :goto_53

    .line 561
    .end local v1    # "radioPower":Z
    .end local v2    # "i":I
    :cond_5d
    return-void
.end method

.method protected blacklist onReceiveWifiStateChangedIntent(Landroid/content/Intent;)V
    .registers 9
    .param p1, "intent"    # Landroid/content/Intent;

    .line 435
    const/4 v0, 0x1

    .line 436
    .local v0, "extraWifiState":I
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mediatek.intent.action.WFC_POWER_ON_MODEM"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b6

    .line 437
    const-string v1, "mediatek:POWER_ON_MODEM"

    const/4 v2, 0x0

    invoke-virtual {p1, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    const/4 v3, 0x1

    if-eqz v1, :cond_19

    .line 438
    const/4 v1, 0x3

    goto :goto_1a

    :cond_19
    move v1, v3

    :goto_1a
    move v0, v1

    .line 444
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Receiving ACTION_WIFI_OFFLOAD_SERVICE_ON, airplaneMode: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " isFlightModePowerOffModemConfigEnabled:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 446
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, ", mIsWifiOn: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v4, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 444
    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 451
    const/4 v1, 0x4

    const-string v4, "1"

    packed-switch v0, :pswitch_data_bc

    .line 484
    :pswitch_53
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "default: WIFI_STATE_CHANGED extra"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    goto :goto_b5

    .line 453
    :pswitch_6a
    const-string v5, "WIFI_STATE_CHANGED enabled"

    invoke-static {v5}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 454
    const/4 v5, 0x1

    .line 455
    .local v5, "modemPower":Z
    iput-boolean v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    .line 456
    iget-boolean v6, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v6, v3, :cond_b5

    .line 457
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v3

    if-eqz v3, :cond_b5

    .line 460
    const/4 v3, 0x1

    .line 461
    .local v3, "currModemPower":Z
    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->isModemPowerOff(I)Z

    move-result v2

    if-eqz v2, :cond_84

    .line 462
    const/4 v3, 0x0

    .line 465
    :cond_84
    const-string v2, "WIFI_STATE_CHANGED enabled, set modem on"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 466
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/RadioManager;->setSilentRebootPropertyForAllModem(Ljava/lang/String;)V

    .line 467
    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget v4, p0, Lcom/mediatek/internal/telephony/RadioManager;->mBitmapForPhoneCount:I

    invoke-static {v2, v5, v4, v1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$mupdateModemPowerState(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;ZII)V

    .line 469
    .end local v3    # "currModemPower":Z
    goto :goto_b5

    .line 472
    .end local v5    # "modemPower":Z
    :pswitch_94
    const-string v5, "WIFI_STATE_CHANGED disabled"

    invoke-static {v5}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 473
    const/4 v5, 0x0

    .line 474
    .restart local v5    # "modemPower":Z
    iput-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOn:Z

    .line 475
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v2, v3, :cond_b5

    .line 476
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemConfigEnabled()Z

    move-result v2

    if-eqz v2, :cond_b5

    .line 477
    const-string v2, "WIFI_STATE_CHANGED disabled, set modem off"

    invoke-static {v2}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 478
    invoke-virtual {p0, v4}, Lcom/mediatek/internal/telephony/RadioManager;->setSilentRebootPropertyForAllModem(Ljava/lang/String;)V

    .line 479
    iget-object v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mBitmapForPhoneCount:I

    invoke-static {v2, v5, v3, v1}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$mupdateModemPowerState(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;ZII)V

    .line 487
    .end local v5    # "modemPower":Z
    :cond_b5
    :goto_b5
    return-void

    .line 440
    :cond_b6
    const-string v1, "Wrong intent"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 441
    return-void

    :pswitch_data_bc
    .packed-switch 0x1
        :pswitch_94
        :pswitch_53
        :pswitch_6a
    .end packed-switch
.end method

.method protected blacklist readIccIdUsingPhoneId(I)Ljava/lang/String;
    .registers 7
    .param p1, "phoneId"    # I

    .line 964
    const-string v0, "N/A"

    .line 967
    .local v0, "ret":Ljava/lang/String;
    invoke-static {}, Lcom/android/internal/telephony/uicc/UiccController;->getInstance()Lcom/android/internal/telephony/uicc/UiccController;

    move-result-object v1

    check-cast v1, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;

    .line 968
    .local v1, "ctrl":Lcom/mediatek/internal/telephony/uicc/MtkUiccController;
    if-eqz v1, :cond_e

    .line 969
    invoke-virtual {v1, p1}, Lcom/mediatek/internal/telephony/uicc/MtkUiccController;->getIccid(I)Ljava/lang/String;

    move-result-object v0

    .line 972
    :cond_e
    const-string v2, "N/A"

    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 973
    const-string v2, "N/A"

    .local v2, "printableIccid":Ljava/lang/String;
    goto :goto_25

    .line 975
    .end local v2    # "printableIccid":Ljava/lang/String;
    :cond_19
    invoke-static {v0}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager;->getHashCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/mediatek/internal/telephony/RadioManager;->binaryToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 977
    .restart local v2    # "printableIccid":Ljava/lang/String;
    :goto_25
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Hash(ICCID) for phone "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " is "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 978
    return-object v0
.end method

.method protected blacklist refreshIccIdPreference(ZLjava/lang/String;)V
    .registers 5
    .param p1, "power"    # Z
    .param p2, "iccid"    # Ljava/lang/String;

    .line 1252
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v0

    invoke-virtual {v0}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->simSwitchMode()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_11

    .line 1254
    const-string v0, "SIM on/off feature is enabled, don\'t refresh iccid preference"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1255
    return-void

    .line 1258
    :cond_11
    const-string v0, "refresh iccid preference"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1259
    sget-object v0, Lcom/mediatek/internal/telephony/RadioManager;->sIccidPreference:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1260
    .local v0, "editor":Landroid/content/SharedPreferences$Editor;
    if-nez p1, :cond_2a

    const-string v1, "N/A"

    invoke-virtual {v1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    .line 1261
    invoke-direct {p0, v0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->putIccIdToPreference(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V

    goto :goto_2d

    .line 1263
    :cond_2a
    invoke-direct {p0, v0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->removeIccIdFromPreference(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;)V

    .line 1265
    :goto_2d
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1266
    return-void
.end method

.method protected blacklist refreshSimSetting(ZI)V
    .registers 8
    .param p1, "radioPower"    # Z
    .param p2, "phoneId"    # I

    .line 986
    invoke-static {}, Lcom/android/internal/telephony/PhoneFactory;->getDefaultPhone()Lcom/android/internal/telephony/Phone;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->getServiceStateTracker()Lcom/android/internal/telephony/ServiceStateTracker;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/internal/telephony/ServiceStateTracker;->isDeviceShuttingDown()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 987
    const-string v0, "RadioManager"

    const-string v1, "[RadioManager] skip the refreshSimSetting because device is shutdown"

    invoke-static {v0, v1}, Landroid/telephony/Rlog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 989
    return-void

    .line 992
    :cond_16
    iget v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mSimModeSetting:I

    .line 994
    .local v0, "oldMode":I
    const/4 v1, 0x1

    if-nez p1, :cond_23

    .line 995
    iget v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mSimModeSetting:I

    shl-int/2addr v1, p2

    not-int v1, v1

    and-int/2addr v1, v2

    iput v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mSimModeSetting:I

    goto :goto_29

    .line 997
    :cond_23
    iget v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mSimModeSetting:I

    shl-int/2addr v1, p2

    or-int/2addr v1, v2

    iput v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mSimModeSetting:I

    .line 1000
    :goto_29
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Refresh MSIM mode setting to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mSimModeSetting:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1001
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager;->findMainCapabilityPhoneId()I

    move-result v2

    aget-object v1, v1, v2

    check-cast v1, Lcom/mediatek/internal/telephony/MtkRIL;

    iget v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mSimModeSetting:I

    .line 1003
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    .line 1004
    const/16 v3, 0x9

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/RadioManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    .line 1001
    invoke-virtual {v1, v3, v2, v4}, Lcom/mediatek/internal/telephony/MtkRIL;->setVendorSetting(ILjava/lang/String;Landroid/os/Message;)V

    .line 1005
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "msim_mode_setting"

    iget v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mSimModeSetting:I

    invoke-static {v1, v2, v3}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 1007
    return-void
.end method

.method public blacklist setRadioPower(ZI)I
    .registers 12
    .param p1, "power"    # Z
    .param p2, "phoneId"    # I

    .line 831
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setRadioPower, power="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "  phoneId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 833
    invoke-static {p2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v0

    .line 834
    .local v0, "phone":Lcom/android/internal/telephony/Phone;
    const/4 v1, 0x1

    if-nez v0, :cond_28

    .line 835
    return v1

    .line 838
    :cond_28
    invoke-static {}, Lcom/mediatek/internal/telephony/RadioManager;->isFlightModePowerOffModemEnabled()Z

    move-result v2

    const/4 v3, 0x2

    if-nez v2, :cond_31

    if-eqz p1, :cond_3b

    :cond_31
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-ne v2, v1, :cond_3b

    .line 839
    const-string v1, "Set Radio Power on under airplane mode, ignore"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 840
    return v3

    .line 844
    :cond_3b
    const-string v2, ""

    invoke-static {}, Lcom/mediatek/internal/telephony/ratconfiguration/RatConfiguration;->getActiveRatConfig()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_50

    .line 845
    iput-boolean v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mIsWifiOnlyDevice:Z

    .line 846
    const-string v1, "wifi-only device, so return"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 847
    const/4 v1, 0x3

    return v1

    .line 852
    :cond_50
    invoke-static {p2}, Lcom/mediatek/internal/telephony/RadioManager;->isModemPowerOff(I)Z

    move-result v2

    if-eqz v2, :cond_74

    .line 853
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "modem for phone "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " off, do not set radio again"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 854
    const/4 v1, 0x4

    return v1

    .line 858
    :cond_74
    const-string v2, "persist.vendor.pco5.radio.ctrl"

    const-string v4, "0"

    invoke-static {v2, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 859
    .local v2, "pcoEnable":Ljava/lang/String;
    iget-object v5, p0, Lcom/mediatek/internal/telephony/RadioManager;->mReason:[I

    aget v5, v5, p2

    if-ne v1, v5, :cond_91

    if-eqz p1, :cond_91

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_91

    .line 860
    const-string v1, "Not allow to turn on radio under PCO=5"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 861
    const/4 v1, 0x6

    return v1

    .line 865
    :cond_91
    iget-object v4, p0, Lcom/mediatek/internal/telephony/RadioManager;->mReason:[I

    aget v4, v4, p2

    if-ne v1, v4, :cond_a6

    iget-object v4, v0, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    .line 866
    invoke-interface {v4}, Lcom/android/internal/telephony/CommandsInterface;->getRadioState()I

    move-result v4

    if-nez v4, :cond_a6

    .line 867
    const-string v1, "PCO5 and already off"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 868
    const/4 v1, 0x7

    return v1

    .line 872
    :cond_a6
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v4

    invoke-virtual {v4}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->isInEmergencyCall()Z

    move-result v4

    .line 875
    .local v4, "isInEcc":Z
    if-nez p1, :cond_b8

    if-eqz v4, :cond_b8

    .line 876
    const-string v1, "Not allow to operate radio power during emergency call"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 877
    return v3

    .line 884
    :cond_b8
    iget-object v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mRadioPowerRunnable:[Ljava/lang/Runnable;

    aget-object v3, v3, p2

    invoke-virtual {p0, v3}, Lcom/mediatek/internal/telephony/RadioManager;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 885
    invoke-direct {p0}, Lcom/mediatek/internal/telephony/RadioManager;->isRadioAvaliable()Z

    move-result v3

    if-eqz v3, :cond_174

    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->isIccIdReady(I)Z

    move-result v3

    if-nez v3, :cond_cd

    goto/16 :goto_174

    .line 902
    :cond_cd
    move v3, p1

    .line 903
    .local v3, "radioPower":Z
    invoke-static {}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->getDefault()Lcom/mediatek/telephony/MtkTelephonyManagerEx;

    move-result-object v5

    invoke-virtual {v5}, Lcom/mediatek/telephony/MtkTelephonyManagerEx;->simSwitchMode()I

    move-result v5

    if-ne v5, v1, :cond_13c

    .line 905
    const-string v5, "Radio on/off feature is enabled, adjust radio power according to ICCID"

    invoke-static {v5}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 906
    invoke-virtual {p0, p2}, Lcom/mediatek/internal/telephony/RadioManager;->readIccIdUsingPhoneId(I)Ljava/lang/String;

    move-result-object v5

    .line 908
    .local v5, "iccId":Ljava/lang/String;
    invoke-direct {p0, v5}, Lcom/mediatek/internal/telephony/RadioManager;->isRequiredRadioOff(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_12b

    .line 909
    if-eqz v4, :cond_f1

    .line 910
    const-string v1, "Adjust radio to off because once manually turned off during ECC, return"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 911
    const/16 v1, 0x9

    return v1

    .line 914
    :cond_f1
    const-string v6, "N/A"

    invoke-virtual {v6, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_fc

    .line 915
    const-string v6, "N/A"

    .local v6, "printableIccid":Ljava/lang/String;
    goto :goto_109

    .line 917
    .end local v6    # "printableIccid":Ljava/lang/String;
    :cond_fc
    nop

    .line 918
    invoke-static {v5}, Landroid/telephony/SubscriptionInfo;->getPrintableId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 917
    invoke-virtual {p0, v6}, Lcom/mediatek/internal/telephony/RadioManager;->getHashCode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lcom/mediatek/internal/telephony/RadioManager;->binaryToHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 920
    .restart local v6    # "printableIccid":Ljava/lang/String;
    :goto_109
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Adjust radio to off because once manually turned off, hash(iccid): "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " , phone: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 922
    const/4 v3, 0x0

    .line 923
    .end local v6    # "printableIccid":Ljava/lang/String;
    :cond_12a
    goto :goto_13c

    :cond_12b
    iget-boolean v6, p0, Lcom/mediatek/internal/telephony/RadioManager;->mAirplaneMode:Z

    if-nez v6, :cond_12a

    invoke-virtual {v0}, Lcom/android/internal/telephony/Phone;->isShuttingDown()Z

    move-result v6

    if-nez v6, :cond_12a

    iget-object v6, p0, Lcom/mediatek/internal/telephony/RadioManager;->mReason:[I

    aget v6, v6, p2

    if-eq v1, v6, :cond_12a

    .line 925
    const/4 v3, 0x1

    .line 929
    .end local v5    # "iccId":Ljava/lang/String;
    :cond_13c
    :goto_13c
    iget-boolean v5, p0, Lcom/mediatek/internal/telephony/RadioManager;->mWifiOnlyMode:Z

    if-ne v5, v1, :cond_148

    if-nez v4, :cond_148

    .line 930
    const-string v1, "setradiopower but wifi only, turn off"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 931
    const/4 v3, 0x0

    .line 934
    :cond_148
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Trigger set Radio Power, power: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ", phoneId: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 935
    invoke-static {p2}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v1

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5, v5, v5}, Lcom/android/internal/telephony/Phone;->setRadioPower(ZZZZ)V

    .line 937
    invoke-virtual {p0, v3, p2}, Lcom/mediatek/internal/telephony/RadioManager;->refreshSimSetting(ZI)V

    .line 938
    return v5

    .line 886
    .end local v3    # "radioPower":Z
    :cond_174
    :goto_174
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mForceSetRadioPowerRunnable:[Ljava/lang/Runnable;

    aget-object v1, v1, p2

    invoke-virtual {p0, v1}, Lcom/mediatek/internal/telephony/RadioManager;->hasCallbacks(Ljava/lang/Runnable;)Z

    move-result v1

    if-eqz v1, :cond_195

    .line 887
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ForceSetRadioPowerRunnable exists queue, do not execute RadioPowerRunnablefor phone "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    goto :goto_1cf

    .line 890
    :cond_195
    iget v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge p2, v1, :cond_1b1

    .line 891
    const-string v1, "RILD initialize not completed, wait for 200ms"

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 893
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mRadioPowerRunnable:[Ljava/lang/Runnable;

    new-instance v3, Lcom/mediatek/internal/telephony/RadioManager$RadioPowerRunnable;

    invoke-direct {v3, p0, p1, p2}, Lcom/mediatek/internal/telephony/RadioManager$RadioPowerRunnable;-><init>(Lcom/mediatek/internal/telephony/RadioManager;ZI)V

    aput-object v3, v1, p2

    .line 894
    iget-object v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mRadioPowerRunnable:[Ljava/lang/Runnable;

    aget-object v1, v1, p2

    const-wide/16 v5, 0xc8

    invoke-virtual {p0, v1, v5, v6}, Lcom/mediatek/internal/telephony/RadioManager;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_1cf

    .line 896
    :cond_1b1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "mPhoneCount = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ", ignore this request"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 899
    :goto_1cf
    const/4 v1, 0x5

    return v1
.end method

.method public blacklist setRadioPower(ZII)I
    .registers 5
    .param p1, "power"    # Z
    .param p2, "phoneId"    # I
    .param p3, "reason"    # I

    .line 947
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mReason:[I

    aput p3, v0, p2

    .line 948
    invoke-virtual {p0, p1, p2}, Lcom/mediatek/internal/telephony/RadioManager;->setRadioPower(ZI)I

    move-result v0

    return v0
.end method

.method public blacklist setSilentRebootPropertyForAllModem(Ljava/lang/String;)V
    .registers 9
    .param p1, "isSilentReboot"    # Ljava/lang/String;

    .line 703
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getMultiSimConfiguration()Landroid/telephony/TelephonyManager$MultiSimVariants;

    move-result-object v0

    .line 704
    .local v0, "config":Landroid/telephony/TelephonyManager$MultiSimVariants;
    invoke-virtual {p0}, Lcom/mediatek/internal/telephony/RadioManager;->findMainCapabilityPhoneId()I

    move-result v1

    .line 705
    .local v1, "phoneId":I
    const/4 v2, 0x0

    .line 706
    .local v2, "on":I
    const-string v3, "1"

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 707
    const/4 v2, 0x1

    .line 710
    :cond_16
    const-string v3, "enable silent reboot"

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 711
    iget-object v3, p0, Lcom/mediatek/internal/telephony/RadioManager;->mCi:[Lcom/android/internal/telephony/CommandsInterface;

    aget-object v3, v3, v1

    check-cast v3, Lcom/mediatek/internal/telephony/MtkRIL;

    .line 712
    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    .line 713
    const/4 v5, 0x7

    invoke-virtual {p0, v5}, Lcom/mediatek/internal/telephony/RadioManager;->obtainMessage(I)Landroid/os/Message;

    move-result-object v5

    .line 711
    const/16 v6, 0xa

    invoke-virtual {v3, v6, v4, v5}, Lcom/mediatek/internal/telephony/MtkRIL;->setVendorSetting(ILjava/lang/String;Landroid/os/Message;)V

    .line 714
    return-void
.end method

.method protected blacklist simStatusToString(I)Ljava/lang/String;
    .registers 3
    .param p1, "simStatus"    # I

    .line 589
    const/4 v0, 0x0

    .line 590
    .local v0, "result":Ljava/lang/String;
    packed-switch p1, :pswitch_data_10

    goto :goto_e

    .line 595
    :pswitch_5
    const-string v0, "SIM DETECTED"

    .line 596
    goto :goto_e

    .line 598
    :pswitch_8
    const-string v0, "NO SIM DETECTED"

    goto :goto_e

    .line 592
    :pswitch_b
    const-string v0, "SIM HAVE NOT INITIALIZED"

    .line 593
    nop

    .line 601
    :goto_e
    return-object v0

    nop

    :pswitch_data_10
    .packed-switch -0x1
        :pswitch_b
        :pswitch_8
        :pswitch_5
    .end packed-switch
.end method

.method protected blacklist unMonitorModemPowerChangeDone()V
    .registers 6

    .line 1656
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mNeedIgnoreMessageForChangeDone:Z

    .line 1658
    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.mediatek.intent.action.AIRPLANE_CHANGE_DONE"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1659
    .local v1, "intent":Landroid/content/Intent;
    iget-boolean v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mModemPower:Z

    xor-int/2addr v0, v2

    const-string v2, "airplaneMode"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1660
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 1663
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1a
    iget v2, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPhoneCount:I

    if-ge v0, v2, :cond_43

    .line 1664
    invoke-static {v0}, Lcom/android/internal/telephony/PhoneFactory;->getPhone(I)Lcom/android/internal/telephony/Phone;

    move-result-object v2

    .line 1665
    .local v2, "phone":Lcom/android/internal/telephony/Phone;
    if-nez v2, :cond_25

    .line 1666
    goto :goto_40

    .line 1668
    :cond_25
    iget-object v3, v2, Lcom/android/internal/telephony/Phone;->mCi:Lcom/android/internal/telephony/CommandsInterface;

    invoke-interface {v3, p0}, Lcom/android/internal/telephony/CommandsInterface;->unregisterForRadioStateChanged(Landroid/os/Handler;)V

    .line 1669
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "unMonitorModemPowerChangeDone, phoneId = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1663
    :goto_40
    add-int/lit8 v0, v0, 0x1

    goto :goto_1a

    .line 1671
    .end local v0    # "i":I
    .end local v2    # "phone":Lcom/android/internal/telephony/Phone;
    :cond_43
    return-void
.end method

.method protected blacklist waitForReady(Z)Z
    .registers 5
    .param p1, "state"    # Z

    .line 1674
    invoke-direct {p0, p1}, Lcom/mediatek/internal/telephony/RadioManager;->waitRadioAvaliable(Z)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1675
    const-string v0, "waitForReady, wait radio avaliable"

    invoke-static {v0}, Lcom/mediatek/internal/telephony/RadioManager;->log(Ljava/lang/String;)V

    .line 1676
    iget-object v0, p0, Lcom/mediatek/internal/telephony/RadioManager;->mPowerSM:Lcom/mediatek/internal/telephony/RadioManager$PowerSM;

    iget v1, p0, Lcom/mediatek/internal/telephony/RadioManager;->mBitmapForPhoneCount:I

    const/4 v2, 0x2

    invoke-static {v0, p1, v1, v2}, Lcom/mediatek/internal/telephony/RadioManager$PowerSM;->-$$Nest$mupdateModemPowerState(Lcom/mediatek/internal/telephony/RadioManager$PowerSM;ZII)V

    .line 1680
    const/4 v0, 0x1

    return v0

    .line 1682
    :cond_15
    const/4 v0, 0x0

    return v0
.end method
