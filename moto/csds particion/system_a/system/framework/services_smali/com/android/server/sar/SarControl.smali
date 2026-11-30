.class public Lcom/android/server/sar/SarControl;
.super Ljava/lang/Object;
.source "SarControl.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sar/SarControl$SarHandler;,
        Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;,
        Lcom/android/server/sar/SarControl$FacadeCellInfoCallback;,
        Lcom/android/server/sar/SarControl$CellInfoResultsCallback;
    }
.end annotation


# static fields
.field private static final BOTTOM_SENSOR_ID:I = -0x1

.field private static final DEVICE_OUT_EARPIECE:I = 0x1

.field private static final EXTRA_PREV_VOLUME_STREAM_DEVICES:Ljava/lang/String; = "android.media.EXTRA_PREV_VOLUME_STREAM_DEVICES"

.field private static final EXTRA_VOLUME_STREAM_DEVICES:Ljava/lang/String; = "android.media.EXTRA_VOLUME_STREAM_DEVICES"

.field private static final EXTRA_VOLUME_STREAM_TYPE:Ljava/lang/String; = "android.media.EXTRA_VOLUME_STREAM_TYPE"

.field private static final INTERVAL:I = 0x5dc

.field private static final MSG_CELLINFO_UPDATE:I = 0x8

.field private static final MSG_SETUP_DEBUG:I = 0x2

.field private static final MSG_TEARDOWN_DEBUG:I = 0x4

.field private static final MSG_UPDATE_DEBUG:I = 0x3

.field private static final MSG_UPDATE_MODEM:I = 0x0

.field private static final MSG_UPDATE_WIFI:I = 0x1

.field private static final RF_PATH:Ljava/lang/String; = "/sys/class/ant_det/gpio_level"

.field private static final SAR_SENSOR_PATH:Ljava/lang/String; = "/sys/bus/i2c/drivers/awinic_sar/3-0012"

.field private static final SAR_SENSOR_PATH_TWO:Ljava/lang/String; = "/sys/bus/i2c/drivers/hx9031as/3-0028"

.field private static final SILENCE_CONTROL_DISABLE_ALARM:I = 0x1

.field public static final SILENCE_CONTROL_ENABLED:Ljava/lang/String; = "pick_to_silence_enabled"

.field private static final SILENCE_CONTROL_ENABLED_ALARM:I = 0x0

.field private static final SILENCE_ENABLE_ALARM_VALUE_PREFS_KEY:Ljava/lang/String; = "enable_silence_alarms"

.field private static final STREAM_DEVICES_CHANGED_ACTION:Ljava/lang/String; = "android.media.STREAM_DEVICES_CHANGED_ACTION"

.field private static final TAG:Ljava/lang/String; = "LagosSarControl"

.field private static final TOP_LEFT_SENSOR_ID:I = -0x1

.field private static final TOP_RIGHT_SENSOR_ID:I = -0x1

.field private static final UPDATE_DELAY:I = 0x190

.field private static mCarrierFr:Z

.field private static final mSkuPropertys:Ljava/lang/String;

.field private static sInstance:Lcom/android/server/sar/SarControl;


# instance fields
.field private final DEBUG:Z

.field private final DEBUG_WINDOW:Z

.field private final IS_FACTORY_PROP:Z

.field private final IS_SAR_SENSOR:Z

.field private final IS_SAR_SENSOR_LAGOS:Z

.field private final IS_USER_PROP:Ljava/lang/String;

.field private final IS_USER_VERSION:Z

.field private final IS_slif_alarm:Z

.field private isAlarmFocus:Z

.field private lastReturnTime:J

.field private final mAsOnAudioPortUpdateListener:Landroid/media/AudioManager$OnAudioPortUpdateListener;

.field private mAudioManager:Landroid/media/AudioManager;

.field private final mBandSarT0Enable:Z

.field private final mBandSarT1Enable:Z

.field private mBottomLeftSensorActive:Z

.field private mBottomRightSensorActive:Z

.field private mBottomSensorActive:Z

.field private mBottomSensorActiveLeft:Z

.field private mBottomSensorActiveRight:Z

.field private mCallConnected:Z

.field private mConnected:Z

.field private final mContext:Landroid/content/Context;

.field private mCurrentBand:I

.field private mDataConnected:Z

.field private mDebugInfo:Landroid/widget/TextView;

.field private mDebugParams:Landroid/view/WindowManager$LayoutParams;

.field private mEarpiece:Z

.field private final mHandler:Landroid/os/Handler;

.field private mHotspot:Z

.field private final mIndiaSarEnable:Z

.field private mLastUsbCharging:Z

.field private mModemTable:I

.field private mP2P:Z

.field private final mReceiver:Landroid/content/BroadcastReceiver;

.field private final mReceiver2:Landroid/content/BroadcastReceiver;

.field private mRfPort:Z

.field private final mRfSarEnable:Z

.field private final mRfportEnable:Z

.field private mSarSensorEnable:Z

.field private final mSensorEventListener:Landroid/hardware/SensorEventListener;

.field private mSensorEventListenerAcc:Landroid/hardware/SensorEventListener;

.field private mSensorEventListenerAcclift:Landroid/hardware/SensorEventListener;

.field private mSensorManager:Landroid/hardware/SensorManager;

.field protected mTelephonyCallback:Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mTempSarEnable:Z

.field private final mTestCharge:Z

.field private mTestSim1:Z

.field private mTestSim1Connected:Z

.field private mTestSim2:Z

.field private mTestSim2Connected:Z

.field private final mTestSimCards:Ljava/lang/String;

.field private final mTestSku:Ljava/lang/String;

.field private mTopLeftSensorActive:Z

.field private mTopRightSensorActive:Z

.field private mTopSensorActive:Z

.field private mUsbCharging:Z

.field private mWLAN:Z

.field private mWWAN:Z

.field private mWifiConnected:Z

.field private mWifiManager:Landroid/net/wifi/WifiManager;

.field private mWifiTable:I

.field private mWindowManager:Landroid/view/WindowManager;

.field private stepCount:I


# direct methods
.method public static synthetic $r8$lambda$WvGRxzTFBosmyXEQpuloZvXc0Js(Lcom/android/server/sar/SarControl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->lambda$setup$0()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetDEBUG(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetIS_slif_alarm(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->IS_slif_alarm:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetisAlarmFocus(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->isAlarmFocus:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetlastReturnTime(Lcom/android/server/sar/SarControl;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/sar/SarControl;->lastReturnTime:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmCallConnected(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mCallConnected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnected(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mConnected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/sar/SarControl;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDataConnected(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mDataConnected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDebugInfo(Lcom/android/server/sar/SarControl;)Landroid/widget/TextView;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sar/SarControl;->mDebugInfo:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmDebugParams(Lcom/android/server/sar/SarControl;)Landroid/view/WindowManager$LayoutParams;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sar/SarControl;->mDebugParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmEarpiece(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHandler(Lcom/android/server/sar/SarControl;)Landroid/os/Handler;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHotspot(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastUsbCharging(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mLastUsbCharging:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmP2P(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mP2P:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmRfPort(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTelephonyManager(Lcom/android/server/sar/SarControl;)Landroid/telephony/TelephonyManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sar/SarControl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTestCharge(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mTestCharge:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTestSim1(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mTestSim1:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTestSim1Connected(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mTestSim1Connected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTestSim2(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mTestSim2:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmTestSim2Connected(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mTestSim2Connected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmUsbCharging(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWLAN(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mWLAN:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWWAN(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mWWAN:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiConnected(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/sar/SarControl;->mWifiConnected:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWindowManager(Lcom/android/server/sar/SarControl;)Landroid/view/WindowManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/sar/SarControl;->mWindowManager:Landroid/view/WindowManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputisAlarmFocus(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->isAlarmFocus:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputlastReturnTime(Lcom/android/server/sar/SarControl;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/sar/SarControl;->lastReturnTime:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmCallConnected(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mCallConnected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmConnected(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mConnected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmDataConnected(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mDataConnected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmEarpiece(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmHotspot(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastUsbCharging(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mLastUsbCharging:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmModemTable(Lcom/android/server/sar/SarControl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/sar/SarControl;->mModemTable:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmP2P(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mP2P:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRfPort(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTestSim1(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mTestSim1:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTestSim1Connected(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mTestSim1Connected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTestSim2(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mTestSim2:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmTestSim2Connected(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mTestSim2Connected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmUsbCharging(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWLAN(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mWLAN:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWWAN(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mWWAN:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifiConnected(Lcom/android/server/sar/SarControl;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mWifiConnected:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifiTable(Lcom/android/server/sar/SarControl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/sar/SarControl;->mWifiTable:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputstepCount(Lcom/android/server/sar/SarControl;I)V
    .registers 2

    .line 0
    iput p1, p0, Lcom/android/server/sar/SarControl;->stepCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mdumpDebugInfo(Lcom/android/server/sar/SarControl;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->dumpDebugInfo()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$misDeviceCharging(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->isDeviceCharging()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misInCommunicationOrInCall(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->isInCommunicationOrInCall()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misTestSimCard(Lcom/android/server/sar/SarControl;Ljava/lang/String;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sar/SarControl;->isTestSimCard(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misVoiceCallOnEarpiece(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->isVoiceCallOnEarpiece()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$misVoiceCallStreamActive(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->isVoiceCallStreamActive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mreadFile(Lcom/android/server/sar/SarControl;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sar/SarControl;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msetAlarmReaset(Lcom/android/server/sar/SarControl;Landroid/content/Context;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sar/SarControl;->setAlarmReaset(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetModemTable(Lcom/android/server/sar/SarControl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sar/SarControl;->setModemTable(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetWifiTable(Lcom/android/server/sar/SarControl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sar/SarControl;->setWifiTable(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshouldEnableCallSilenceGestureLpAlarm(Lcom/android/server/sar/SarControl;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->shouldEnableCallSilenceGestureLpAlarm()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateModem(Lcom/android/server/sar/SarControl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateModem()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateServiceState(Lcom/android/server/sar/SarControl;Landroid/telephony/ServiceState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/sar/SarControl;->updateServiceState(Landroid/telephony/ServiceState;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateWifi(Lcom/android/server/sar/SarControl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateWifi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetmCarrierFr()Z
    .registers 1

    .line 0
    sget-boolean v0, Lcom/android/server/sar/SarControl;->mCarrierFr:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$smsendBroadcastToStopAlarm(Landroid/content/Context;I)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/sar/SarControl;->sendBroadcastToStopAlarm(Landroid/content/Context;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 106
    invoke-static {}, Lcom/moto/feature/Carrier;->isEMEA()Z

    move-result v0

    sput-boolean v0, Lcom/android/server/sar/SarControl;->mCarrierFr:Z

    .line 156
    const-string/jumbo v0, "ro.boot.hardware.sku"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/sar/SarControl;->mSkuPropertys:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .registers 11
    .param p1, "context"    # Landroid/content/Context;

    .line 174
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mCallConnected:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mDataConnected:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mConnected:Z

    .line 111
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mTestSim1:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mTestSim1Connected:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mTestSim2:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mTestSim2Connected:Z

    .line 114
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mTopLeftSensorActive:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mTopSensorActive:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    .line 115
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mBottomLeftSensorActive:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mBottomRightSensorActive:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveRight:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveLeft:Z

    .line 116
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mSarSensorEnable:Z

    .line 117
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/server/sar/SarControl;->mCurrentBand:I

    .line 118
    iput v0, p0, Lcom/android/server/sar/SarControl;->stepCount:I

    .line 119
    const-string/jumbo v2, "persist.jcf.ft.sar.card"

    const-string v3, "00101"

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/sar/SarControl;->mTestSimCards:Ljava/lang/String;

    .line 120
    const-string/jumbo v2, "persist.jcf.ft.sar.sensor"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/sar/SarControl;->IS_SAR_SENSOR:Z

    .line 121
    const-string/jumbo v2, "persist.jcf.ft.sar.lagos"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/sar/SarControl;->IS_SAR_SENSOR_LAGOS:Z

    .line 123
    const-string/jumbo v2, "persist.jcf.ft.alarm.lagos"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/sar/SarControl;->IS_slif_alarm:Z

    .line 124
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    .line 129
    const-string/jumbo v2, "ro.odm.factory_mode"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/sar/SarControl;->IS_FACTORY_PROP:Z

    .line 130
    const-string/jumbo v2, "ro.build.type"

    const-string/jumbo v4, "user"

    invoke-static {v2, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/sar/SarControl;->IS_USER_PROP:Ljava/lang/String;

    .line 131
    sget-object v2, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v4, "eng"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7e

    sget-object v2, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string/jumbo v4, "userdebug"

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7e

    move v2, v3

    goto :goto_7f

    :cond_7e
    move v2, v0

    :goto_7f
    iput-boolean v2, p0, Lcom/android/server/sar/SarControl;->IS_USER_VERSION:Z

    .line 132
    const-string/jumbo v2, "persist.jcf.ft.sar.usb"

    invoke-static {v2, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/server/sar/SarControl;->mTestCharge:Z

    .line 135
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    .line 136
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mLastUsbCharging:Z

    .line 137
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    .line 138
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    .line 139
    iput v1, p0, Lcom/android/server/sar/SarControl;->mModemTable:I

    iput v1, p0, Lcom/android/server/sar/SarControl;->mWifiTable:I

    .line 140
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mWLAN:Z

    .line 141
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mWWAN:Z

    .line 142
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mWifiConnected:Z

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mP2P:Z

    .line 143
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->isAlarmFocus:Z

    .line 145
    const-string/jumbo v1, "persist.jcf.ft.sar.debug"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    .line 146
    const-string/jumbo v1, "persist.jcf.ft.sar.debug.window"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG_WINDOW:Z

    .line 147
    const-string/jumbo v1, "persist.jcf.ft.sar.rfport"

    invoke-static {v1, v3}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mRfportEnable:Z

    .line 148
    const-string/jumbo v1, "persist.jcf.ft.sar.india"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mIndiaSarEnable:Z

    .line 149
    const-string/jumbo v1, "persist.jcf.ft.temp"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mTempSarEnable:Z

    .line 150
    const-string/jumbo v1, "persist.jcf.ft.band0"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBandSarT0Enable:Z

    .line 151
    const-string/jumbo v1, "persist.jcf.ft.band1"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBandSarT1Enable:Z

    .line 152
    const-string/jumbo v1, "persist.jcf.ft.onrf"

    invoke-static {v1, v0}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mRfSarEnable:Z

    .line 157
    const-string/jumbo v0, "persist.jcf.ft.sar.sku"

    const-string v1, ""

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/sar/SarControl;->mTestSku:Ljava/lang/String;

    .line 314
    new-instance v0, Lcom/android/server/sar/SarControl$1;

    invoke-direct {v0, p0}, Lcom/android/server/sar/SarControl$1;-><init>(Lcom/android/server/sar/SarControl;)V

    iput-object v0, p0, Lcom/android/server/sar/SarControl;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    .line 362
    new-instance v0, Lcom/android/server/sar/SarControl$2;

    invoke-direct {v0, p0}, Lcom/android/server/sar/SarControl$2;-><init>(Lcom/android/server/sar/SarControl;)V

    iput-object v0, p0, Lcom/android/server/sar/SarControl;->mSensorEventListenerAcc:Landroid/hardware/SensorEventListener;

    .line 642
    new-instance v0, Lcom/android/server/sar/SarControl$4;

    invoke-direct {v0, p0}, Lcom/android/server/sar/SarControl$4;-><init>(Lcom/android/server/sar/SarControl;)V

    iput-object v0, p0, Lcom/android/server/sar/SarControl;->mSensorEventListenerAcclift:Landroid/hardware/SensorEventListener;

    .line 1078
    new-instance v0, Lcom/android/server/sar/SarControl$7;

    invoke-direct {v0, p0}, Lcom/android/server/sar/SarControl$7;-><init>(Lcom/android/server/sar/SarControl;)V

    iput-object v0, p0, Lcom/android/server/sar/SarControl;->mAsOnAudioPortUpdateListener:Landroid/media/AudioManager$OnAudioPortUpdateListener;

    .line 1147
    new-instance v0, Lcom/android/server/sar/SarControl$8;

    invoke-direct {v0, p0}, Lcom/android/server/sar/SarControl$8;-><init>(Lcom/android/server/sar/SarControl;)V

    iput-object v0, p0, Lcom/android/server/sar/SarControl;->mReceiver:Landroid/content/BroadcastReceiver;

    .line 1527
    new-instance v0, Lcom/android/server/sar/SarControl$9;

    invoke-direct {v0, p0}, Lcom/android/server/sar/SarControl$9;-><init>(Lcom/android/server/sar/SarControl;)V

    iput-object v0, p0, Lcom/android/server/sar/SarControl;->mReceiver2:Landroid/content/BroadcastReceiver;

    .line 175
    iput-object p1, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    .line 176
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "LagosSarControl"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 177
    .local v0, "handlerThread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 178
    new-instance v1, Lcom/android/server/sar/SarControl$SarHandler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/android/server/sar/SarControl$SarHandler;-><init>(Lcom/android/server/sar/SarControl;Landroid/os/Looper;)V

    iput-object v1, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    .line 180
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG_WINDOW:Z

    if-eqz v1, :cond_189

    .line 181
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-string/jumbo v2, "window"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    iput-object v1, p0, Lcom/android/server/sar/SarControl;->mWindowManager:Landroid/view/WindowManager;

    .line 182
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/server/sar/SarControl;->mDebugInfo:Landroid/widget/TextView;

    .line 183
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mDebugInfo:Landroid/widget/TextView;

    const/high16 v2, -0x10000

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 184
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mDebugInfo:Landroid/widget/TextView;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 185
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mDebugInfo:Landroid/widget/TextView;

    const v2, -0x777778

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setBackgroundColor(I)V

    .line 186
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mDebugInfo:Landroid/widget/TextView;

    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 188
    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    const/16 v7, 0x18

    const/4 v8, -0x3

    const/4 v4, -0x1

    const/16 v5, 0x258

    const/16 v6, 0x7d9

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v1, p0, Lcom/android/server/sar/SarControl;->mDebugParams:Landroid/view/WindowManager$LayoutParams;

    .line 194
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mDebugParams:Landroid/view/WindowManager$LayoutParams;

    const/16 v2, 0x30

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 195
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mDebugParams:Landroid/view/WindowManager$LayoutParams;

    const-string v2, "SarControlDebugInfo"

    invoke-virtual {v1, v2}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 197
    :cond_189
    return-void
.end method

.method private dumpDebugInfo()Ljava/lang/String;
    .registers 10

    .line 1975
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1976
    .local v0, "debugInfo":Ljava/lang/StringBuilder;
    const-string v1, "\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1977
    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "MM-dd HH:mm:ss.SSS"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1978
    const-string v1, "\n\nModem| Connect\t| RfPort\t| Earpiece\t| UsbCharging\t| Hotspot \n table"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1979
    iget v1, p0, Lcom/android/server/sar/SarControl;->mModemTable:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1980
    const-string v1, "\t| "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1981
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mConnected:Z

    const-string v3, "No"

    const-string v4, "Yes"

    if-eqz v2, :cond_3a

    move-object v2, v4

    goto :goto_3b

    :cond_3a
    move-object v2, v3

    :goto_3b
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1982
    const-string v2, "\t\t\t\t| "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1983
    iget-boolean v5, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    if-eqz v5, :cond_49

    move-object v5, v4

    goto :goto_4a

    :cond_49
    move-object v5, v3

    :goto_4a
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1984
    const-string v5, "\t\t\t| "

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1985
    iget-boolean v6, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    if-eqz v6, :cond_58

    move-object v6, v4

    goto :goto_59

    :cond_58
    move-object v6, v3

    :goto_59
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1986
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1987
    iget-boolean v6, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    if-eqz v6, :cond_65

    move-object v6, v4

    goto :goto_66

    :cond_65
    move-object v6, v3

    :goto_66
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1988
    const-string v6, "\t\t\t\t\t\t| "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1989
    iget-boolean v7, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    if-eqz v7, :cond_74

    move-object v7, v4

    goto :goto_75

    :cond_74
    move-object v7, v3

    :goto_75
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1990
    const-string v7, "XT2423-4"

    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getSoftwareSku()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    const-string v8, "\n\t\t\t\t| "

    if-eqz v7, :cond_b9

    .line 1991
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->isSarSensorEnable()Z

    move-result v7

    if-eqz v7, :cond_de

    .line 1992
    const-string v7, "\n\t\t\t\t|TopSensor\t|BottomSensorR\t|BottomSensorL"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1993
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1994
    iget-boolean v7, p0, Lcom/android/server/sar/SarControl;->mTopSensorActive:Z

    if-eqz v7, :cond_9a

    move-object v7, v4

    goto :goto_9b

    :cond_9a
    move-object v7, v3

    :goto_9b
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1995
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1996
    iget-boolean v7, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveRight:Z

    if-eqz v7, :cond_a7

    move-object v7, v4

    goto :goto_a8

    :cond_a7
    move-object v7, v3

    :goto_a8
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1997
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1998
    iget-boolean v7, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveLeft:Z

    if-eqz v7, :cond_b4

    move-object v7, v4

    goto :goto_b5

    :cond_b4
    move-object v7, v3

    :goto_b5
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_de

    .line 2001
    :cond_b9
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->isSarSensorEnable()Z

    move-result v7

    if-eqz v7, :cond_de

    .line 2002
    const-string v7, "\n\t\t\t\t|TopSensor\t|BottomSensor"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2003
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2004
    iget-boolean v7, p0, Lcom/android/server/sar/SarControl;->mTopSensorActive:Z

    if-eqz v7, :cond_cd

    move-object v7, v4

    goto :goto_ce

    :cond_cd
    move-object v7, v3

    :goto_ce
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2005
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2006
    iget-boolean v7, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    if-eqz v7, :cond_da

    move-object v7, v4

    goto :goto_db

    :cond_da
    move-object v7, v3

    :goto_db
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2010
    :cond_de
    :goto_de
    const-string v7, "\n\nWi-Fi\t\t| WLAN\t\t\t| WWAN\t| Earpiece\t| UsbCharging\t| Hotspot \n table"

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2011
    iget v7, p0, Lcom/android/server/sar/SarControl;->mWifiTable:I

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 2012
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2013
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mWLAN:Z

    if-eqz v1, :cond_f1

    move-object v1, v4

    goto :goto_f2

    :cond_f1
    move-object v1, v3

    :goto_f2
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2014
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2015
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mWWAN:Z

    if-eqz v1, :cond_fe

    move-object v1, v4

    goto :goto_ff

    :cond_fe
    move-object v1, v3

    :goto_ff
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2016
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2017
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    if-eqz v1, :cond_10b

    move-object v1, v4

    goto :goto_10c

    :cond_10b
    move-object v1, v3

    :goto_10c
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2018
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2019
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    if-eqz v1, :cond_118

    move-object v1, v4

    goto :goto_119

    :cond_118
    move-object v1, v3

    :goto_119
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2020
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2021
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    if-eqz v1, :cond_125

    move-object v1, v4

    goto :goto_126

    :cond_125
    move-object v1, v3

    :goto_126
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2022
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->isSarSensorEnable()Z

    move-result v1

    if-eqz v1, :cond_159

    .line 2023
    const-string v1, "\n\t\t\t\t|TopLeftSensor\t|BottomSensor\t|TopRightSensor"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2024
    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2025
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mTopLeftSensorActive:Z

    if-eqz v1, :cond_13d

    move-object v1, v4

    goto :goto_13e

    :cond_13d
    move-object v1, v3

    :goto_13e
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2026
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2027
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    if-eqz v1, :cond_14a

    move-object v1, v4

    goto :goto_14b

    :cond_14a
    move-object v1, v3

    :goto_14b
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2028
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2029
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    if-eqz v1, :cond_156

    move-object v3, v4

    :cond_156
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2031
    :cond_159
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method private findModemTable()I
    .registers 5

    .line 1656
    const/4 v0, 0x0

    .line 1663
    .local v0, "table":I
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->isLagosLiteSku()Z

    move-result v1

    const-string/jumbo v2, "userdebug"

    if-nez v1, :cond_e

    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->IS_SAR_SENSOR_LAGOS:Z

    if-eqz v1, :cond_10

    :cond_e
    goto/16 :goto_76

    .line 1699
    :cond_10
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mConnected:Z

    if-eqz v1, :cond_67

    .line 1704
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    if-eqz v1, :cond_1f

    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mRfportEnable:Z

    if-eqz v1, :cond_1f

    .line 1705
    const/4 v0, 0x1

    goto/16 :goto_ed

    .line 1706
    :cond_1f
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    if-eqz v1, :cond_26

    .line 1707
    const/4 v0, 0x2

    goto/16 :goto_ed

    .line 1708
    :cond_26
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    if-eqz v1, :cond_35

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_35

    .line 1709
    const/4 v0, 0x0

    goto/16 :goto_ed

    .line 1711
    :cond_35
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->isSarSensorEnable()Z

    move-result v1

    if-nez v1, :cond_3f

    .line 1712
    const/16 v0, 0x8

    goto/16 :goto_ed

    .line 1714
    :cond_3f
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    if-eqz v1, :cond_4a

    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    if-eqz v1, :cond_4a

    .line 1715
    const/4 v0, 0x3

    goto/16 :goto_ed

    .line 1716
    :cond_4a
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    if-eqz v1, :cond_51

    .line 1717
    const/4 v0, 0x7

    goto/16 :goto_ed

    .line 1718
    :cond_51
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    if-eqz v1, :cond_59

    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    if-eqz v1, :cond_61

    :cond_59
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    if-nez v1, :cond_64

    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    if-eqz v1, :cond_64

    .line 1720
    :cond_61
    const/4 v0, 0x6

    goto/16 :goto_ed

    .line 1724
    :cond_64
    const/4 v0, 0x4

    goto/16 :goto_ed

    .line 1731
    :cond_67
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    if-eqz v1, :cond_ed

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_ed

    .line 1732
    const/4 v0, 0x0

    goto/16 :goto_ed

    .line 1664
    :goto_76
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "mBottomSensorActiveRight:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveRight:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "mBottomSensorActiveLeft:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveLeft:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "mBottomSensorActive:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, "getSarBands()"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1666
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->getSarBands()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1664
    const-string v3, "LagosSarControl"

    invoke-static {v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1667
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mConnected:Z

    if-eqz v1, :cond_e8

    .line 1672
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    if-eqz v1, :cond_bf

    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mRfportEnable:Z

    if-eqz v1, :cond_bf

    .line 1673
    const/4 v0, 0x1

    goto :goto_ed

    .line 1674
    :cond_bf
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    if-eqz v1, :cond_c5

    .line 1675
    const/4 v0, 0x2

    goto :goto_ed

    .line 1676
    :cond_c5
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    if-eqz v1, :cond_d3

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d3

    .line 1677
    const/4 v0, 0x0

    goto :goto_ed

    .line 1682
    :cond_d3
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    if-eqz v1, :cond_d9

    .line 1683
    const/4 v0, 0x7

    goto :goto_ed

    .line 1686
    :cond_d9
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->isIndiaCarrier()Z

    move-result v1

    if-nez v1, :cond_e3

    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mIndiaSarEnable:Z

    if-eqz v1, :cond_e4

    :cond_e3
    goto :goto_e6

    .line 1689
    :cond_e4
    const/4 v0, 0x4

    goto :goto_ed

    .line 1687
    :goto_e6
    const/4 v0, 0x5

    goto :goto_ed

    .line 1692
    :cond_e8
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    if-eqz v1, :cond_ed

    .line 1693
    const/4 v0, 0x0

    .line 1736
    :cond_ed
    :goto_ed
    return v0
.end method

.method private findWifiTable()I
    .registers 5

    .line 1770
    const/4 v0, 0x0

    .line 1778
    .local v0, "table":I
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->isLagosLiteSku()Z

    move-result v1

    const-string/jumbo v2, "userdebug"

    if-nez v1, :cond_e

    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->IS_SAR_SENSOR_LAGOS:Z

    if-eqz v1, :cond_f

    :cond_e
    goto :goto_5e

    .line 1837
    :cond_f
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mWLAN:Z

    if-eqz v1, :cond_7d

    .line 1838
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "mTopRightSensorActive:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "mTopLeftSensorActive:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mTopLeftSensorActive:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "mBottomSensorActive:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "LagosSarControl"

    invoke-static {v3, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1879
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    if-eqz v1, :cond_48

    .line 1880
    const/4 v0, 0x4

    goto :goto_7d

    .line 1881
    :cond_48
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    if-eqz v1, :cond_56

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_56

    .line 1882
    const/4 v0, 0x2

    goto :goto_7d

    .line 1884
    :cond_56
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    if-eqz v1, :cond_5c

    .line 1885
    const/4 v0, 0x3

    goto :goto_7d

    .line 1888
    :cond_5c
    const/4 v0, 0x1

    goto :goto_7d

    .line 1779
    :goto_5e
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mWLAN:Z

    if-eqz v1, :cond_7d

    .line 1817
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    if-eqz v1, :cond_68

    .line 1818
    const/4 v0, 0x4

    goto :goto_7d

    .line 1819
    :cond_68
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    if-eqz v1, :cond_76

    sget-object v1, Landroid/os/Build;->TYPE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 1820
    const/4 v0, 0x2

    goto :goto_7d

    .line 1822
    :cond_76
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    if-eqz v1, :cond_7c

    .line 1823
    const/4 v0, 0x3

    goto :goto_7d

    .line 1826
    :cond_7c
    const/4 v0, 0x1

    .line 1898
    :cond_7d
    :goto_7d
    return v0
.end method

.method private static getAlarmSilenceValue(Landroid/content/Context;)I
    .registers 4
    .param p0, "context"    # Landroid/content/Context;

    .line 491
    nop

    .line 492
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 491
    const-string v1, "enable_silence_alarms"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/android/server/sar/SarControl;
    .registers 2
    .param p0, "context"    # Landroid/content/Context;

    .line 168
    sget-object v0, Lcom/android/server/sar/SarControl;->sInstance:Lcom/android/server/sar/SarControl;

    if-nez v0, :cond_b

    .line 169
    new-instance v0, Lcom/android/server/sar/SarControl;

    invoke-direct {v0, p0}, Lcom/android/server/sar/SarControl;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/android/server/sar/SarControl;->sInstance:Lcom/android/server/sar/SarControl;

    .line 171
    :cond_b
    sget-object v0, Lcom/android/server/sar/SarControl;->sInstance:Lcom/android/server/sar/SarControl;

    return-object v0
.end method

.method private getSarBands()I
    .registers 3

    .line 949
    const/4 v0, -0x1

    .line 1034
    .local v0, "currentBand":I
    iget v1, p0, Lcom/android/server/sar/SarControl;->mCurrentBand:I

    return v1
.end method

.method private isDeviceCharging()Z
    .registers 4

    .line 1963
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-string v1, "batterymanager"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/BatteryManager;

    .line 1964
    .local v0, "bm":Landroid/os/BatteryManager;
    invoke-virtual {v0}, Landroid/os/BatteryManager;->isCharging()Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    .line 1965
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mLastUsbCharging:Z

    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    if-eq v1, v2, :cond_1a

    .line 1966
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mLastUsbCharging:Z

    .line 1968
    :cond_1a
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v1, :cond_37

    .line 1969
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "isDeviceCharging="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LagosSarControl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1971
    :cond_37
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    return v1
.end method

.method private isInCommunicationOrInCall()Z
    .registers 4

    .line 1142
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    .line 1143
    .local v0, "mode":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "isInCommunicationOrInCall"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LagosSarControl"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1144
    const/4 v1, 0x2

    if-eq v0, v1, :cond_23

    const/4 v1, 0x3

    if-ne v0, v1, :cond_24

    :cond_23
    goto :goto_26

    :cond_24
    const/4 v1, 0x0

    goto :goto_27

    :goto_26
    const/4 v1, 0x1

    :goto_27
    return v1
.end method

.method private isIndiaCarrier()Z
    .registers 3

    .line 1902
    const-string/jumbo v0, "retin"

    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public static isStreamActive(I)Z
    .registers 8
    .param p0, "audioStream"    # I

    .line 521
    const/4 v0, 0x0

    .line 522
    .local v0, "audioSystemClazz":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 525
    .local v2, "res":Ljava/lang/Boolean;
    :try_start_6
    const-string v3, "android.media.AudioSystem"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    move-object v0, v3

    .line 526
    nop

    .line 528
    const-string/jumbo v3, "isStreamActive"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v5, v4, v1

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x1

    aput-object v5, v4, v6

    invoke-virtual {v0, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v3

    .line 531
    .local v3, "method":Ljava/lang/reflect/Method;
    if-eqz v3, :cond_42

    .line 532
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v4, v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;
    :try_end_36
    .catch Ljava/lang/ClassNotFoundException; {:try_start_6 .. :try_end_36} :catch_40
    .catch Ljava/lang/NoSuchMethodException; {:try_start_6 .. :try_end_36} :catch_3e
    .catch Ljava/lang/IllegalAccessException; {:try_start_6 .. :try_end_36} :catch_3c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_6 .. :try_end_36} :catch_3a
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_6 .. :try_end_36} :catch_38

    move-object v2, v1

    goto :goto_42

    .line 543
    .end local v3    # "method":Ljava/lang/reflect/Method;
    :catch_38
    move-exception v1

    goto :goto_43

    .line 541
    :catch_3a
    move-exception v1

    goto :goto_48

    .line 539
    :catch_3c
    move-exception v1

    goto :goto_4d

    .line 537
    :catch_3e
    move-exception v1

    goto :goto_52

    .line 535
    :catch_40
    move-exception v1

    goto :goto_57

    .line 545
    :cond_42
    :goto_42
    goto :goto_5c

    .line 543
    :goto_43
    nop

    .line 544
    .local v1, "e":Ljava/lang/reflect/InvocationTargetException;
    invoke-virtual {v1}, Ljava/lang/reflect/InvocationTargetException;->printStackTrace()V

    goto :goto_5c

    .line 541
    .end local v1    # "e":Ljava/lang/reflect/InvocationTargetException;
    :goto_48
    nop

    .line 542
    .local v1, "e":Ljava/lang/IllegalArgumentException;
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_42

    .line 539
    :goto_4d
    nop

    .line 540
    .local v1, "e":Ljava/lang/IllegalAccessException;
    invoke-virtual {v1}, Ljava/lang/IllegalAccessException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/IllegalAccessException;
    goto :goto_42

    .line 537
    :goto_52
    nop

    .line 538
    .local v1, "e":Ljava/lang/NoSuchMethodException;
    invoke-virtual {v1}, Ljava/lang/NoSuchMethodException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/NoSuchMethodException;
    goto :goto_42

    .line 535
    :goto_57
    nop

    .line 536
    .local v1, "e":Ljava/lang/ClassNotFoundException;
    invoke-virtual {v1}, Ljava/lang/ClassNotFoundException;->printStackTrace()V

    .end local v1    # "e":Ljava/lang/ClassNotFoundException;
    goto :goto_42

    .line 547
    :goto_5c
    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method private isTestSimCard(Ljava/lang/String;)Z
    .registers 3
    .param p1, "plmn"    # Ljava/lang/String;

    .line 1563
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mTestSimCards:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18

    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mTestSimCards:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    :goto_19
    return v0
.end method

.method private isVoiceCallOnEarpiece()Z
    .registers 8

    .line 1549
    new-instance v0, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V

    .line 1550
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v0

    .line 1551
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v0

    .line 1552
    .local v0, "voiceCallAttr":Landroid/media/AudioAttributes;
    iget-object v2, p0, Lcom/android/server/sar/SarControl;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v2, v0}, Landroid/media/AudioManager;->getDevicesForAttributes(Landroid/media/AudioAttributes;)Ljava/util/List;

    move-result-object v2

    .line 1553
    .local v2, "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_18
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_33

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/media/AudioDeviceAttributes;

    .line 1554
    .local v4, "device":Landroid/media/AudioDeviceAttributes;
    invoke-virtual {v4}, Landroid/media/AudioDeviceAttributes;->getRole()I

    move-result v5

    if-ne v5, v1, :cond_32

    .line 1555
    invoke-virtual {v4}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v5

    const/4 v6, 0x1

    if-ne v5, v6, :cond_32

    .line 1556
    return v6

    .line 1558
    .end local v4    # "device":Landroid/media/AudioDeviceAttributes;
    :cond_32
    goto :goto_18

    .line 1559
    :cond_33
    const/4 v1, 0x0

    return v1
.end method

.method private isVoiceCallStreamActive()Z
    .registers 3

    .line 1544
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v0

    .line 1545
    .local v0, "mode":I
    const/4 v1, 0x3

    if-eq v0, v1, :cond_c

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v1, 0x0

    goto :goto_10

    :goto_f
    const/4 v1, 0x1

    :goto_10
    return v1
.end method

.method private synthetic lambda$setup$0()V
    .registers 2

    .line 287
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/android/server/sar/ModemSarUtils;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/ModemSarUtils;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/sar/ModemSarUtils;->initTable()V

    return-void
.end method

.method private readFile(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .param p1, "path"    # Ljava/lang/String;

    .line 1063
    const-string v0, ""

    .line 1065
    .local v0, "s":Ljava/lang/String;
    :try_start_2
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, p1}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V

    const/16 v3, 0x80

    invoke-direct {v1, v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    .line 1066
    .local v1, "reader":Ljava/io/BufferedReader;
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    move-object v0, v2

    .line 1067
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_16} :catch_17

    .line 1070
    .end local v1    # "reader":Ljava/io/BufferedReader;
    goto :goto_2f

    .line 1068
    :catch_17
    move-exception v1

    .line 1069
    .local v1, "e":Ljava/io/IOException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "readFile "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "LagosSarControl"

    invoke-static {v3, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1071
    .end local v1    # "e":Ljava/io/IOException;
    :goto_2f
    return-object v0
.end method

.method private requestAudioFocus()V
    .registers 5

    .line 552
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 554
    .local v0, "audioManager":Landroid/media/AudioManager;
    new-instance v1, Lcom/android/server/sar/SarControl$3;

    invoke-direct {v1, p0, v0}, Lcom/android/server/sar/SarControl$3;-><init>(Lcom/android/server/sar/SarControl;Landroid/media/AudioManager;)V

    const/4 v2, 0x4

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    .line 591
    return-void
.end method

.method private sendAtCmd(Landroid/telephony/TelephonyManager;Ljava/lang/String;)V
    .registers 3
    .param p1, "mTelephonyManagerBand"    # Landroid/telephony/TelephonyManager;
    .param p2, "cmd"    # Ljava/lang/String;

    .line 788
    nop

    .line 789
    nop

    .line 793
    return-void
.end method

.method private static sendBroadcastToStopAlarm(Landroid/content/Context;I)V
    .registers 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "warkup"    # I

    .line 418
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.ontim.intent.action.ITERRUPT_ALARM"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 420
    .local v0, "intent":Landroid/content/Intent;
    const-string/jumbo v1, "pick_up_state"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 422
    sget-object v1, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 424
    const-string v1, "LagosSarControl"

    const-string/jumbo v2, "sendBroadcastToStopAlarm success"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 425
    return-void
.end method

.method private setAlarmReaset(Landroid/content/Context;)V
    .registers 9
    .param p1, "context"    # Landroid/content/Context;

    .line 464
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "is_old_alarm_volum"

    const/4 v2, -0x1

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v2, :cond_62

    .line 466
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-string v3, "audio"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 468
    .local v0, "audioManager":Landroid/media/AudioManager;
    if-eqz v0, :cond_62

    .line 472
    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/media/AudioManager;->getLastAudibleStreamVolume(I)I

    move-result v4

    .line 474
    .local v4, "oldAlarmVolume":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "setAlarmReaset() =oldAlarmVolume"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string/jumbo v6, "value"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    .line 475
    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v6

    invoke-static {v6, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 474
    const-string v6, "LagosSarControl"

    invoke-static {v6, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 478
    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v5

    invoke-static {v5, v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v4

    .line 480
    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v5}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 482
    iget-object v3, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    invoke-static {v3, v1, v2}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 487
    .end local v0    # "audioManager":Landroid/media/AudioManager;
    .end local v4    # "oldAlarmVolume":I
    :cond_62
    return-void
.end method

.method private setAlarmSilence(Landroid/content/Context;)V
    .registers 14
    .param p1, "context"    # Landroid/content/Context;

    .line 428
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 430
    .local v0, "audioManager":Landroid/media/AudioManager;
    if-eqz v0, :cond_b6

    .line 433
    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamMinVolume(I)I

    move-result v2

    .line 435
    .local v2, "minAlarmVolume":I
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "minAlarmVolume() ="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LagosSarControl"

    invoke-static {v4, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 437
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getLastAudibleStreamVolume(I)I

    move-result v3

    .line 439
    .local v3, "oldAlarmVolume":I
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getStreamVolume(I)I

    move-result v5

    .line 441
    .local v5, "oldAlarmStreamVolume":I
    invoke-virtual {v0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result v6

    .line 443
    .local v6, "RingerMode":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "oldAlarmStreamVolume ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 444
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "oldAlarmVolume()RingerMode ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "oldAlarmVolume() ="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    const/4 v7, 0x0

    invoke-static {v1, v7}, Landroid/media/AudioSystem;->isStreamActive(II)Z

    move-result v8

    .line 448
    .local v8, "isc":Z
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v10, "setAlarmSilence ="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 449
    invoke-virtual {v0}, Landroid/media/AudioManager;->getMode()I

    move-result v9

    .line 451
    .local v9, "mode":I
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "activeStream() ="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 452
    if-eqz v8, :cond_b6

    .line 454
    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v10, "is_old_alarm_volum"

    invoke-static {v4, v10, v5}, Landroid/provider/Settings$Global;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    .line 456
    invoke-virtual {v0, v1, v7, v7}, Landroid/media/AudioManager;->setStreamVolume(III)V

    .line 460
    .end local v2    # "minAlarmVolume":I
    .end local v3    # "oldAlarmVolume":I
    .end local v5    # "oldAlarmStreamVolume":I
    .end local v6    # "RingerMode":I
    .end local v8    # "isc":Z
    .end local v9    # "mode":I
    :cond_b6
    return-void
.end method

.method private setModemTable(I)V
    .registers 7
    .param p1, "tableIndex"    # I

    .line 1645
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1646
    .local v0, "time":J
    const/16 v2, 0x8

    if-ne p1, v2, :cond_9

    .line 1647
    const/4 p1, 0x5

    .line 1649
    :cond_9
    iget-object v2, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/server/sar/ModemSarUtils;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/ModemSarUtils;

    move-result-object v2

    invoke-virtual {v2, p1}, Lcom/android/server/sar/ModemSarUtils;->setTable(I)V

    .line 1650
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MSG_UPDATE_MODEM tableIndex:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1651
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1650
    const-string v3, "LagosSarControl"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1652
    return-void
.end method

.method private setWifiTable(I)V
    .registers 7
    .param p1, "tableIndex"    # I

    .line 1756
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1759
    .local v0, "time":J
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->IS_FACTORY_PROP:Z

    if-eqz v2, :cond_9

    .line 1760
    const/4 p1, 0x0

    .line 1764
    :cond_9
    invoke-virtual {p0, p1}, Lcom/android/server/sar/SarControl;->selectTxpowerScenario(I)Z

    .line 1765
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "MSG_UPDATE_WIFI tableIndex:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " +"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1766
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v3, v0

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string/jumbo v3, "ms"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1765
    const-string v3, "LagosSarControl"

    invoke-static {v3, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1767
    return-void
.end method

.method private setup()V
    .registers 9

    .line 226
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/server/sar/SarControl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 228
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "sensor"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    iput-object v0, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    .line 229
    iget-boolean v0, p0, Lcom/android/server/sar/SarControl;->mSarSensorEnable:Z

    const/4 v1, 0x3

    if-eqz v0, :cond_4d

    .line 230
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    .line 231
    .local v0, "topLeftSensor":Landroid/hardware/Sensor;
    iget-object v3, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v3, v4, v0, v1, v5}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    .line 232
    iget-object v3, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v3, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v3

    .line 233
    .local v3, "topRightSensor":Landroid/hardware/Sensor;
    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    iget-object v6, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v4, v5, v3, v1, v6}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    .line 234
    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v4, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    .line 235
    .local v2, "bottomSensor":Landroid/hardware/Sensor;
    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    iget-object v6, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v4, v5, v2, v1, v6}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    .line 238
    .end local v0    # "topLeftSensor":Landroid/hardware/Sensor;
    .end local v2    # "bottomSensor":Landroid/hardware/Sensor;
    .end local v3    # "topRightSensor":Landroid/hardware/Sensor;
    :cond_4d
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v2, 0x13

    invoke-virtual {v0, v2}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    .line 239
    .local v0, "accelerometer":Landroid/hardware/Sensor;
    iget-object v2, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v3, p0, Lcom/android/server/sar/SarControl;->mSensorEventListenerAcc:Landroid/hardware/SensorEventListener;

    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v3, v0, v1, v4}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    .line 242
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->IS_slif_alarm:Z

    if-eqz v2, :cond_76

    .line 243
    iget-object v2, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v3, 0x16

    invoke-virtual {v2, v3}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v2

    .line 244
    .local v2, "tilfSensor":Landroid/hardware/Sensor;
    iget-object v3, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mSensorEventListenerAcclift:Landroid/hardware/SensorEventListener;

    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v3, v4, v2, v1, v5}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;ILandroid/os/Handler;)Z

    .line 246
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->isAlarmFocus:Z

    .line 251
    .end local v2    # "tilfSensor":Landroid/hardware/Sensor;
    :cond_76
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-string v2, "audio"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioManager;

    iput-object v1, p0, Lcom/android/server/sar/SarControl;->mAudioManager:Landroid/media/AudioManager;

    .line 252
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mAudioManager:Landroid/media/AudioManager;

    iget-object v2, p0, Lcom/android/server/sar/SarControl;->mAsOnAudioPortUpdateListener:Landroid/media/AudioManager$OnAudioPortUpdateListener;

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->registerAudioPortUpdateListener(Landroid/media/AudioManager$OnAudioPortUpdateListener;)V

    .line 253
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-class v2, Landroid/net/wifi/WifiManager;

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiManager;

    iput-object v1, p0, Lcom/android/server/sar/SarControl;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 255
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 256
    .local v1, "intentFilter":Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.LOCKED_BOOT_COMPLETED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 257
    const-string v2, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 259
    sget-object v2, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string v3, "eng"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b9

    sget-object v2, Landroid/os/Build;->TYPE:Ljava/lang/String;

    const-string/jumbo v3, "userdebug"

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_cc

    :cond_b9
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mTestCharge:Z

    if-nez v2, :cond_cc

    .line 260
    const-string v2, "android.intent.action.ACTION_POWER_CONNECTED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 261
    const-string v2, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 262
    const-string v2, "android.intent.action.ACTION_POWER_DISCONNECTED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 265
    :cond_cc
    const-string v2, "android.net.wifi.WIFI_AP_STATE_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 266
    const-string v2, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 267
    const-string v2, "android.net.wifi.p2p.STATE_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 268
    const-string v2, "android.intent.action.SIM_STATE_CHANGED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 269
    const-string v2, "android.intent.action.SERVICE_STATE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 270
    const-string v2, "android.intent.action.PHONE_STATE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 271
    const-string v2, "android.intent.action.ANY_DATA_STATE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 272
    const-string v2, "android.intent.action.SCREEN_ON"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 273
    const-string v2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 275
    iget-object v2, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/sar/SarControl;->mReceiver:Landroid/content/BroadcastReceiver;

    sget-object v4, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, v1

    invoke-virtual/range {v2 .. v7}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 277
    new-instance v2, Landroid/content/IntentFilter;

    invoke-direct {v2}, Landroid/content/IntentFilter;-><init>()V

    .line 278
    .local v2, "intentFilternew":Landroid/content/IntentFilter;
    const-string v3, "com.android.deskclock.action.UPDATE_ALARM_INSTANCES"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 279
    const-string v3, "com.android.deskclock.action.SET_INSTANCE_STATE"

    invoke-virtual {v2, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 280
    iget-object v3, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mReceiver2:Landroid/content/BroadcastReceiver;

    const/4 v5, 0x2

    invoke-virtual {v3, v4, v2, v5}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 281
    const-string v3, "XT2423-4"

    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getSoftwareSku()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13c

    .line 283
    new-instance v3, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;

    invoke-direct {v3, p0}, Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;-><init>(Lcom/android/server/sar/SarControl;)V

    iput-object v3, p0, Lcom/android/server/sar/SarControl;->mTelephonyCallback:Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;

    .line 284
    iget-object v3, p0, Lcom/android/server/sar/SarControl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v4

    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mTelephonyCallback:Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;

    invoke-virtual {v3, v4, v5}, Landroid/telephony/TelephonyManager;->registerTelephonyCallback(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyCallback;)V

    .line 287
    :cond_13c
    iget-object v3, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    new-instance v4, Lcom/android/server/sar/SarControl$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lcom/android/server/sar/SarControl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/sar/SarControl;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 288
    return-void
.end method

.method private shouldEnableCallSilenceGestureLpAlarm()Z
    .registers 2

    .line 499
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getSilenceControlValue()Z

    move-result v0

    nop

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    .line 500
    invoke-static {v0}, Lcom/android/server/sar/SarControl;->getAlarmSilenceValue(Landroid/content/Context;)I

    move-result v0

    if-nez v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 499
    :goto_12
    return v0
.end method

.method private teardown()V
    .registers 3

    .line 291
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mAsOnAudioPortUpdateListener:Landroid/media/AudioManager$OnAudioPortUpdateListener;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->unregisterAudioPortUpdateListener(Landroid/media/AudioManager$OnAudioPortUpdateListener;)V

    .line 292
    iget-boolean v0, p0, Lcom/android/server/sar/SarControl;->mSarSensorEnable:Z

    if-eqz v0, :cond_12

    .line 293
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mSensorEventListener:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 295
    :cond_12
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mSensorEventListenerAcc:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 297
    iget-boolean v0, p0, Lcom/android/server/sar/SarControl;->IS_slif_alarm:Z

    if-eqz v0, :cond_24

    .line 298
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mSensorEventListenerAcclift:Landroid/hardware/SensorEventListener;

    invoke-virtual {v0, v1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 302
    :cond_24
    const-string v0, "XT2423-4"

    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getSoftwareSku()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 304
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_3b

    .line 305
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mTelephonyCallback:Lcom/android/server/sar/SarControl$SimStatusDialogTelephonyCallback;

    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->unregisterTelephonyCallback(Landroid/telephony/TelephonyCallback;)V

    .line 309
    :cond_3b
    iget-boolean v0, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v0, :cond_45

    .line 310
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    .line 312
    :cond_45
    return-void
.end method

.method private testObtainAlarmStream()V
    .registers 13

    .line 596
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 598
    .local v0, "audioManager":Landroid/media/AudioManager;
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v1}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 600
    .local v1, "voiceCallAttr":Landroid/media/AudioAttributes;
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getDevicesForAttributes(Landroid/media/AudioAttributes;)Ljava/util/List;

    move-result-object v3

    .line 602
    .local v3, "devices":Ljava/util/List;, "Ljava/util/List<Landroid/media/AudioDeviceAttributes;>;"
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_20
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    const-string v7, "LagosSarControl"

    if-eqz v5, :cond_60

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/media/AudioDeviceAttributes;

    .line 604
    .local v5, "device":Landroid/media/AudioDeviceAttributes;
    invoke-virtual {v5}, Landroid/media/AudioDeviceAttributes;->getRole()I

    move-result v8

    const/4 v9, 0x2

    if-ne v8, v9, :cond_42

    invoke-virtual {v5}, Landroid/media/AudioDeviceAttributes;->getType()I

    move-result v8

    if-ne v8, v6, :cond_42

    .line 606
    const-string v6, "device is true"

    invoke-static {v7, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_47

    .line 608
    :cond_42
    const-string v6, "device is false"

    invoke-static {v7, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 610
    :goto_47
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "device.getRole()"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Landroid/media/AudioDeviceAttributes;->getRole()I

    move-result v8

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    .end local v5    # "device":Landroid/media/AudioDeviceAttributes;
    goto :goto_20

    .line 612
    :cond_60
    const/4 v4, 0x0

    invoke-static {v2, v4}, Landroid/media/AudioSystem;->isStreamActive(II)Z

    move-result v2

    .line 614
    .local v2, "isc":Z
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "device.isc"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v7, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    const/4 v5, 0x3

    invoke-virtual {v0, v5}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object v5

    .line 618
    .local v5, "devicess":[Landroid/media/AudioDeviceInfo;
    array-length v8, v5

    :goto_7f
    if-ge v4, v8, :cond_af

    aget-object v9, v5, v4

    .line 620
    .local v9, "device":Landroid/media/AudioDeviceInfo;
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "device"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v7, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    invoke-virtual {v9}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v10

    if-eq v10, v6, :cond_ac

    .line 624
    invoke-virtual {v9}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v10

    const/16 v11, 0x8

    if-eq v10, v11, :cond_ac

    .line 625
    invoke-virtual {v9}, Landroid/media/AudioDeviceInfo;->getType()I

    .line 618
    .end local v9    # "device":Landroid/media/AudioDeviceInfo;
    :cond_ac
    add-int/lit8 v4, v4, 0x1

    goto :goto_7f

    .line 638
    :cond_af
    return-void
.end method

.method private updateModem()V
    .registers 8

    .line 1617
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->findModemTable()I

    move-result v0

    .line 1618
    .local v0, "table":I
    iget v1, p0, Lcom/android/server/sar/SarControl;->mModemTable:I

    const-wide/16 v2, 0x190

    if-eq v1, v0, :cond_e4

    .line 1619
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateModem table:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " lastTable:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/server/sar/SarControl;->mModemTable:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mRfPort:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " mConnected:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mConnected:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " mEarpiece:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", mUsbCharging: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " mHotspot:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " Build type = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v4, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 1621
    const-string/jumbo v5, "userdebug"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1619
    const-string v4, "LagosSarControl"

    invoke-static {v4, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1622
    iput v0, p0, Lcom/android/server/sar/SarControl;->mModemTable:I

    .line 1623
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 1624
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    iget v6, p0, Lcom/android/server/sar/SarControl;->mModemTable:I

    invoke-virtual {v5, v4, v6, v4}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1626
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mTempSarEnable:Z

    if-eqz v1, :cond_e4

    .line 1627
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-static {v1}, Lcom/android/server/sar/ModemSarUtils;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/ModemSarUtils;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/sar/ModemSarUtils;->getSoftwareSku()Ljava/lang/String;

    move-result-object v1

    .line 1628
    .local v1, "sku":Ljava/lang/String;
    const-string v4, "RF2"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a9

    const-string v4, "RF2-SKU11"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_a9

    const-string v4, "RF2-SKU10"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b5

    :cond_a9
    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/android/server/sar/ModemSarUtils;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/ModemSarUtils;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/sar/ModemSarUtils;->isFogo4G()Z

    move-result v4

    if-eqz v4, :cond_c9

    .line 1629
    :cond_b5
    const-string v4, "RF2-nonfc"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_e4

    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/android/server/sar/ModemSarUtils;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/ModemSarUtils;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/sar/ModemSarUtils;->isFogo4G()Z

    move-result v4

    if-eqz v4, :cond_e4

    .line 1630
    :cond_c9
    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    if-eqz v4, :cond_db

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mCallConnected:Z

    if-eqz v4, :cond_db

    .line 1631
    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/android/server/sar/TempSarControl;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/TempSarControl;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/sar/TempSarControl;->startTempSar()V

    goto :goto_e4

    .line 1633
    :cond_db
    iget-object v4, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/android/server/sar/TempSarControl;->getInstance(Landroid/content/Context;)Lcom/android/server/sar/TempSarControl;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/sar/TempSarControl;->stopTempSar()V

    .line 1638
    .end local v1    # "sku":Ljava/lang/String;
    :cond_e4
    :goto_e4
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v1, :cond_f9

    .line 1639
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 1640
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v5, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1642
    :cond_f9
    return-void
.end method

.method private updateServiceState(Landroid/telephony/ServiceState;)V
    .registers 14
    .param p1, "serviceState"    # Landroid/telephony/ServiceState;

    .line 796
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/server/sar/SarControl;->mCurrentBand:I

    .line 797
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    const-string v2, "LagosSarControl"

    if-eqz v1, :cond_1e

    .line 798
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "updateServiceState, serviceState="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 801
    :cond_1e
    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getNetworkRegistrationInfoList()Ljava/util/List;

    move-result-object v1

    .line 802
    .local v1, "networkRegistrationInfoList":Ljava/util/List;, "Ljava/util/List<Landroid/telephony/NetworkRegistrationInfo;>;"
    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v3, :cond_3b

    .line 803
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateServiceState, NetworkRegistrationInfo="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 805
    :cond_3b
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/telephony/NetworkRegistrationInfo;

    .line 807
    .local v4, "networkRegistrationInfo":Landroid/telephony/NetworkRegistrationInfo;
    invoke-virtual {v4}, Landroid/telephony/NetworkRegistrationInfo;->getCellIdentity()Landroid/telephony/CellIdentity;

    move-result-object v5

    .line 809
    .local v5, "cellIdentity":Landroid/telephony/CellIdentity;
    iget-boolean v6, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v6, :cond_68

    .line 810
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "updateServiceState updateBand, cellIdentity="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 814
    :cond_68
    instance-of v6, v5, Landroid/telephony/CellIdentityLte;

    const/4 v7, 0x0

    if-eqz v6, :cond_a2

    .line 815
    iget-boolean v6, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v6, :cond_77

    .line 816
    const-string/jumbo v6, "updateServiceState updateBand, CellIdentityLte"

    invoke-static {v2, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 819
    :cond_77
    move-object v6, v5

    check-cast v6, Landroid/telephony/CellIdentityLte;

    invoke-virtual {v6}, Landroid/telephony/CellIdentityLte;->getBands()[I

    move-result-object v6

    .line 821
    .local v6, "bands":[I
    array-length v8, v6

    :goto_7f
    nop

    if-ge v7, v8, :cond_e3

    aget v9, v6, v7

    .line 822
    .local v9, "band":I
    iput v9, p0, Lcom/android/server/sar/SarControl;->mCurrentBand:I

    .line 823
    iget-boolean v10, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v10, :cond_9f

    .line 824
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "updateServiceState updateBand, band4="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 821
    .end local v9    # "band":I
    :cond_9f
    add-int/lit8 v7, v7, 0x1

    goto :goto_7f

    .line 829
    .end local v6    # "bands":[I
    :cond_a2
    instance-of v6, v5, Landroid/telephony/CellIdentityNr;

    if-eqz v6, :cond_db

    .line 830
    iget-boolean v6, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v6, :cond_b0

    .line 831
    const-string/jumbo v6, "updateServiceState updateBand, CellIdentityNr"

    invoke-static {v2, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 834
    :cond_b0
    move-object v6, v5

    check-cast v6, Landroid/telephony/CellIdentityNr;

    invoke-virtual {v6}, Landroid/telephony/CellIdentityNr;->getBands()[I

    move-result-object v6

    .line 836
    .restart local v6    # "bands":[I
    array-length v8, v6

    :goto_b8
    nop

    if-ge v7, v8, :cond_e3

    aget v9, v6, v7

    .line 837
    .restart local v9    # "band":I
    iput v9, p0, Lcom/android/server/sar/SarControl;->mCurrentBand:I

    .line 838
    iget-boolean v10, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v10, :cond_d8

    .line 839
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v11, "updateServiceState updateBand, band5="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v2, v10}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 836
    .end local v9    # "band":I
    :cond_d8
    add-int/lit8 v7, v7, 0x1

    goto :goto_b8

    .line 845
    .end local v6    # "bands":[I
    :cond_db
    const-string/jumbo v6, "updateServiceState updateBand, band6="

    invoke-static {v2, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 846
    iput v0, p0, Lcom/android/server/sar/SarControl;->mCurrentBand:I

    .line 848
    .end local v4    # "networkRegistrationInfo":Landroid/telephony/NetworkRegistrationInfo;
    .end local v5    # "cellIdentity":Landroid/telephony/CellIdentity;
    :cond_e3
    goto/16 :goto_3f

    .line 849
    :cond_e5
    return-void
.end method

.method private updateWifi()V
    .registers 9

    .line 1740
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->findWifiTable()I

    move-result v0

    .line 1741
    .local v0, "table":I
    iget v1, p0, Lcom/android/server/sar/SarControl;->mWifiTable:I

    const-wide/16 v2, 0x190

    if-eq v1, v0, :cond_73

    .line 1742
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateWifi table:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " lastTable:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/android/server/sar/SarControl;->mWifiTable:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " mWLAN:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mWLAN:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " mWWAN:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mWWAN:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " mEarpiece:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mEarpiece:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, ", mUsbCharging: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mUsbCharging:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " mHotspot:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mHotspot:Z

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "LagosSarControl"

    invoke-static {v4, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1745
    iput v0, p0, Lcom/android/server/sar/SarControl;->mWifiTable:I

    .line 1746
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x1

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 1747
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    iget v6, p0, Lcom/android/server/sar/SarControl;->mWifiTable:I

    const/4 v7, 0x0

    invoke-virtual {v5, v4, v6, v7}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1749
    :cond_73
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v1, :cond_88

    .line 1750
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x3

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeMessages(I)V

    .line 1751
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    iget-object v5, p0, Lcom/android/server/sar/SarControl;->mHandler:Landroid/os/Handler;

    invoke-virtual {v5, v4}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v4

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1753
    :cond_88
    return-void
.end method


# virtual methods
.method public getLagosLiteSku()Ljava/lang/String;
    .registers 2

    .line 1959
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mTestSku:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    sget-object v0, Lcom/android/server/sar/SarControl;->mSkuPropertys:Ljava/lang/String;

    goto :goto_d

    :cond_b
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mTestSku:Ljava/lang/String;

    :goto_d
    return-object v0
.end method

.method public getSilenceControlValue()Z
    .registers 4

    .line 505
    iget-object v0, p0, Lcom/android/server/sar/SarControl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "pick_to_silence_enabled"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_11

    const/4 v2, 0x1

    :cond_11
    return v2
.end method

.method public getSoftwareSku()Ljava/lang/String;
    .registers 2

    .line 200
    const-string/jumbo v0, "test"

    return-object v0
.end method

.method public isLagosLiteSku()Z
    .registers 3

    .line 1941
    const-string v0, "XT2535-1"

    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1942
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-2"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1943
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-3"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1944
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-5"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1945
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-6"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1946
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-14"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1947
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-15"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1948
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-16"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1949
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-9"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1950
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-12"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1951
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-13"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    nop

    if-nez v0, :cond_9e

    .line 1952
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->getLagosLiteSku()Ljava/lang/String;

    move-result-object v0

    const-string v1, "XT2535-10"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9c

    goto :goto_9e

    .line 1955
    :cond_9c
    const/4 v0, 0x0

    return v0

    .line 1953
    :cond_9e
    :goto_9e
    const/4 v0, 0x1

    return v0
.end method

.method public isSarSensorEnable()Z
    .registers 6

    .line 1907
    new-instance v0, Ljava/io/File;

    const-string v1, "/sys/bus/i2c/drivers/awinic_sar/3-0012"

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1908
    .local v0, "sarSensorDir":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    const-string v2, "/sys/bus/i2c/drivers/hx9031as/3-0028"

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1910
    .local v1, "sarSensorDir_two":Ljava/io/File;
    invoke-virtual {p0}, Lcom/android/server/sar/SarControl;->isLagosLiteSku()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_19

    .line 1911
    iput-boolean v4, p0, Lcom/android/server/sar/SarControl;->mSarSensorEnable:Z

    goto :goto_47

    .line 1913
    :cond_19
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    nop

    if-nez v2, :cond_2a

    .line 1914
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_27

    goto :goto_2a

    .line 1918
    :cond_27
    iput-boolean v4, p0, Lcom/android/server/sar/SarControl;->mSarSensorEnable:Z

    goto :goto_47

    .line 1915
    :cond_2a
    :goto_2a
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sar sensor value :"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "LagosSarControl"

    invoke-static {v4, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1916
    iput-boolean v3, p0, Lcom/android/server/sar/SarControl;->mSarSensorEnable:Z

    .line 1923
    :goto_47
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->IS_SAR_SENSOR:Z

    if-eqz v2, :cond_4d

    .line 1924
    iput-boolean v3, p0, Lcom/android/server/sar/SarControl;->mSarSensorEnable:Z

    .line 1936
    :cond_4d
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mSarSensorEnable:Z

    return v2
.end method

.method public onRfPort(Z)V
    .registers 6
    .param p1, "down"    # Z

    .line 1038
    const-string v0, "/sys/class/ant_det/gpio_level"

    invoke-direct {p0, v0}, Lcom/android/server/sar/SarControl;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1039
    .local v0, "value":Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onRfPort "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p1, :cond_17

    const-string/jumbo v2, "key-down"

    goto :goto_1a

    :cond_17
    const-string/jumbo v2, "key-up"

    :goto_1a
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " value:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LagosSarControl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1040
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_51

    .line 1042
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_48

    .line 1043
    const-string v1, "0,0"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_46

    .line 1044
    const/4 v1, 0x1

    .local v1, "rfPort":Z
    goto :goto_4e

    .line 1046
    .end local v1    # "rfPort":Z
    :cond_46
    const/4 v1, 0x0

    .restart local v1    # "rfPort":Z
    goto :goto_4e

    .line 1049
    .end local v1    # "rfPort":Z
    :cond_48
    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 1051
    .restart local v1    # "rfPort":Z
    :goto_4e
    if-eq p1, v1, :cond_51

    .line 1052
    move p1, v1

    .line 1055
    .end local v1    # "rfPort":Z
    :cond_51
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onRfPort rf:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1056
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    if-eq v1, p1, :cond_6f

    .line 1057
    iput-boolean p1, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    .line 1058
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateModem()V

    .line 1060
    :cond_6f
    return-void
.end method

.method public onServerDied()V
    .registers 3

    .line 221
    const-string v0, "LagosSarControl"

    const-string/jumbo v1, "onServerDied"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->teardown()V

    .line 223
    return-void
.end method

.method public onSystemReady()V
    .registers 4

    .line 204
    const-string v0, "/sys/class/ant_det/gpio_level"

    invoke-direct {p0, v0}, Lcom/android/server/sar/SarControl;->readFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 205
    .local v0, "value":Ljava/lang/String;
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2c

    .line 206
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_24

    .line 207
    const-string v1, "0,0"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    .line 208
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    goto :goto_2c

    .line 210
    :cond_20
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    goto :goto_2c

    .line 213
    :cond_24
    const-string v1, "1"

    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    .line 216
    :cond_2c
    :goto_2c
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSystemReady mRfPort:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mRfPort:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, " value:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LagosSarControl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->setup()V

    .line 218
    return-void
.end method

.method public selectTxpowerScenario(I)Z
    .registers 8
    .param p1, "index"    # I

    .line 2036
    const-string v0, "LagosSarControl"

    const-string/jumbo v1, "set_pwr_ctrl _G_Scenario %d"

    .line 2037
    .local v1, "cmd":Ljava/lang/String;
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 2039
    :try_start_11
    new-instance v2, Ljava/lang/ProcessBuilder;

    const-string v3, "/system/bin/iwpriv"

    const-string/jumbo v4, "wlan0"

    const-string v5, "driver"

    filled-new-array {v3, v4, v5, v1}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    .line 2040
    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v2

    .line 2041
    .local v2, "p":Ljava/lang/Process;
    invoke-virtual {v2}, Ljava/lang/Process;->waitFor()I

    move-result v3

    .line 2042
    .local v3, "status":I
    if-nez v3, :cond_42

    .line 2043
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Setting SAR scenarioEx to "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_42

    .line 2046
    .end local v2    # "p":Ljava/lang/Process;
    .end local v3    # "status":I
    :catch_40
    move-exception v2

    goto :goto_58

    .line 2045
    .restart local v2    # "p":Ljava/lang/Process;
    .restart local v3    # "status":I
    :cond_42
    :goto_42
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Setting SAR scenarioEx to status: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_56} :catch_40

    .line 2048
    nop

    .end local v2    # "p":Ljava/lang/Process;
    .end local v3    # "status":I
    goto :goto_6d

    .line 2046
    :goto_58
    nop

    .line 2047
    .local v2, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Setting SAR scenarioEx to exception:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2050
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_6d
    const/4 v0, 0x1

    return v0
.end method

.method public telephonyRequestCellInfoUpdate()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/telephony/CellInfo;",
            ">;"
        }
    .end annotation

    .line 911
    new-instance v0, Lcom/android/server/sar/SarControl$5;

    invoke-direct {v0, p0}, Lcom/android/server/sar/SarControl$5;-><init>(Lcom/android/server/sar/SarControl;)V

    .line 930
    .local v0, "tmCiCb":Lcom/android/server/sar/SarControl$FacadeCellInfoCallback;
    monitor-enter v0

    .line 931
    :try_start_6
    iget-object v1, p0, Lcom/android/server/sar/SarControl;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    new-instance v2, Lcom/android/server/sar/SarControl$6;

    invoke-direct {v2, p0}, Lcom/android/server/sar/SarControl$6;-><init>(Lcom/android/server/sar/SarControl;)V

    invoke-virtual {v1, v2, v0}, Landroid/telephony/TelephonyManager;->requestCellInfoUpdate(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyManager$CellInfoCallback;)V
    :try_end_10
    .catchall {:try_start_6 .. :try_end_10} :catchall_1a

    .line 939
    const-wide/16 v1, 0x3e8

    :try_start_12
    invoke-virtual {v0, v1, v2}, Ljava/lang/Object;->wait(J)V
    :try_end_15
    .catch Ljava/lang/InterruptedException; {:try_start_12 .. :try_end_15} :catch_1c
    .catchall {:try_start_12 .. :try_end_15} :catchall_1a

    .line 943
    nop

    .line 944
    :try_start_16
    monitor-exit v0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_1a

    .line 945
    iget-object v1, v0, Lcom/android/server/sar/SarControl$FacadeCellInfoCallback;->cellInfo:Ljava/util/List;

    return-object v1

    .line 944
    :catchall_1a
    move-exception v1

    goto :goto_27

    .line 940
    :catch_1c
    move-exception v1

    .line 941
    .local v1, "e":Ljava/lang/InterruptedException;
    :try_start_1d
    const-string v2, "LagosSarControl"

    const-string v3, "Timed out waiting for cellInfo Executor"

    invoke-static {v2, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 942
    monitor-exit v0

    const/4 v2, 0x0

    return-object v2

    .line 944
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :goto_27
    monitor-exit v0
    :try_end_28
    .catchall {:try_start_1d .. :try_end_28} :catchall_1a

    throw v1
.end method

.method public updateBottom(I)V
    .registers 5
    .param p1, "value"    # I

    .line 738
    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->NEAR:I

    if-eq p1, v0, :cond_8

    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->CLOSE:I

    if-ne p1, v0, :cond_9

    :cond_8
    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :goto_b
    const/4 v0, 0x1

    .line 739
    .local v0, "bottomSensorActive":Z
    :goto_c
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    if-eq v1, v0, :cond_35

    .line 740
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    .line 741
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v1, :cond_2f

    .line 742
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSensorkeyChanged mBottomSensorActive:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LagosSarControl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 744
    :cond_2f
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateModem()V

    .line 745
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateWifi()V

    .line 747
    :cond_35
    return-void
.end method

.method public updateBottomLeft(I)V
    .registers 5
    .param p1, "value"    # I

    .line 750
    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->NEAR:I

    if-eq p1, v0, :cond_8

    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->CLOSE:I

    if-ne p1, v0, :cond_9

    :cond_8
    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :goto_b
    const/4 v0, 0x1

    .line 751
    .local v0, "bottomLeftSensorActive":Z
    :goto_c
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomLeftSensorActive:Z

    if-eq v1, v0, :cond_3f

    .line 752
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mBottomLeftSensorActive:Z

    .line 753
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v1, :cond_2f

    .line 754
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSensorChanged mBottomLeftSensorActive:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mBottomLeftSensorActive:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LagosSarControl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 756
    :cond_2f
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomLeftSensorActive:Z

    .line 757
    .local v1, "bottomSensorActive":Z
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveRight:Z

    if-eq v2, v1, :cond_3f

    .line 758
    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    .line 759
    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveRight:Z

    .line 761
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateModem()V

    .line 762
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateWifi()V

    .line 766
    .end local v1    # "bottomSensorActive":Z
    :cond_3f
    return-void
.end method

.method public updateBottomRight(I)V
    .registers 5
    .param p1, "value"    # I

    .line 769
    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->NEAR:I

    if-eq p1, v0, :cond_8

    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->CLOSE:I

    if-ne p1, v0, :cond_9

    :cond_8
    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :goto_b
    const/4 v0, 0x1

    .line 770
    .local v0, "bottomRightSensorActive":Z
    :goto_c
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomRightSensorActive:Z

    if-eq v1, v0, :cond_3f

    .line 771
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mBottomRightSensorActive:Z

    .line 772
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v1, :cond_2f

    .line 773
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onSensorChanged mmBottomRightSensorActive:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mBottomRightSensorActive:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "LagosSarControl"

    invoke-static {v2, v1}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 775
    :cond_2f
    iget-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomRightSensorActive:Z

    .line 776
    .local v1, "bottomSensorActive":Z
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveLeft:Z

    if-eq v2, v1, :cond_3f

    .line 777
    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActive:Z

    .line 778
    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mBottomSensorActiveLeft:Z

    .line 780
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateModem()V

    .line 781
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateWifi()V

    .line 785
    .end local v1    # "bottomSensorActive":Z
    :cond_3f
    return-void
.end method

.method public updateTopLeft(I)V
    .registers 7
    .param p1, "value"    # I

    .line 706
    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->NEAR:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p1, v0, :cond_a

    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->CLOSE:I

    if-ne p1, v0, :cond_b

    :cond_a
    goto :goto_d

    :cond_b
    move v0, v2

    goto :goto_e

    :goto_d
    move v0, v1

    .line 707
    .local v0, "topLeftSensorActive":Z
    :goto_e
    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mTopLeftSensorActive:Z

    if-eq v3, v0, :cond_47

    .line 708
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mTopLeftSensorActive:Z

    .line 709
    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v3, :cond_31

    .line 710
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "onSensorkeyChanged mTopLeftSensorActive:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mTopLeftSensorActive:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LagosSarControl"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 712
    :cond_31
    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mTopLeftSensorActive:Z

    if-nez v3, :cond_39

    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    if-eqz v3, :cond_3a

    :cond_39
    goto :goto_3b

    :cond_3a
    move v1, v2

    .line 713
    .local v1, "topSensorActive":Z
    :goto_3b
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mTopSensorActive:Z

    if-eq v2, v1, :cond_47

    .line 714
    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mTopSensorActive:Z

    .line 715
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateModem()V

    .line 716
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateWifi()V

    .line 719
    .end local v1    # "topSensorActive":Z
    :cond_47
    return-void
.end method

.method public updateTopRight(I)V
    .registers 7
    .param p1, "value"    # I

    .line 722
    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->NEAR:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq p1, v0, :cond_a

    sget v0, Lcom/android/server/sar/KeyToSensorEvent;->CLOSE:I

    if-ne p1, v0, :cond_b

    :cond_a
    goto :goto_d

    :cond_b
    move v0, v2

    goto :goto_e

    :goto_d
    move v0, v1

    .line 723
    .local v0, "topRightSensorActive":Z
    :goto_e
    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    if-eq v3, v0, :cond_47

    .line 724
    iput-boolean v0, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    .line 725
    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->DEBUG:Z

    if-eqz v3, :cond_31

    .line 726
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "onSensorkeyChanged mTopRightSensorActive:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v4, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "LagosSarControl"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    :cond_31
    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mTopLeftSensorActive:Z

    if-nez v3, :cond_39

    iget-boolean v3, p0, Lcom/android/server/sar/SarControl;->mTopRightSensorActive:Z

    if-eqz v3, :cond_3a

    :cond_39
    goto :goto_3b

    :cond_3a
    move v1, v2

    .line 729
    .local v1, "topSensorActive":Z
    :goto_3b
    iget-boolean v2, p0, Lcom/android/server/sar/SarControl;->mTopSensorActive:Z

    if-eq v2, v1, :cond_47

    .line 730
    iput-boolean v1, p0, Lcom/android/server/sar/SarControl;->mTopSensorActive:Z

    .line 731
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateModem()V

    .line 732
    invoke-direct {p0}, Lcom/android/server/sar/SarControl;->updateWifi()V

    .line 735
    .end local v1    # "topSensorActive":Z
    :cond_47
    return-void
.end method
