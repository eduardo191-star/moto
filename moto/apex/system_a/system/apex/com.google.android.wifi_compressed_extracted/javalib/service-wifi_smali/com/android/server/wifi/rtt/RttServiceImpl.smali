.class public Lcom/android/server/wifi/rtt/RttServiceImpl;
.super Landroid/net/wifi/rtt/IWifiRttManager$Stub;
.source "RttServiceImpl.java"


# static fields
.field public static final HAL_AWARE_RANGING_TIMEOUT_MS:J = 0x2710L

.field public static final HAL_RANGING_TIMEOUT_MS:J = 0x1388L


# instance fields
.field private mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private mActivityManager:Landroid/app/ActivityManager;

.field private mAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

.field private final mBuildProperties:Lcom/android/server/wifi/BuildProperties;

.field private mCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

.field private mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

.field private mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

.field private mIsHALProximityRangingSupported:Z

.field private mLastRequestTimestamp:J

.field private mPowerManager:Landroid/os/PowerManager;

.field private mProximityRangingDeviceName:Ljava/lang/String;

.field private mProximityRangingRandomizedMacAddress:Landroid/net/MacAddress;

.field private final mRangingResultsCallback:Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;

.field private final mRttLifecycleCb:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

.field private mRttMetrics:Lcom/android/server/wifi/rtt/RttMetrics;

.field private mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

.field private final mShellCommand:Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;

.field final mSupplicantRttEventCallback:Lcom/android/server/wifi/rtt/SupplicantWifiRttController$SupplicantWifiRttControllerEventCallback;

.field mSupplicantWifiRttController:Lcom/android/server/wifi/rtt/SupplicantWifiRttController;

.field private mSupplicantWifiRttControllerInterfaceName:Ljava/lang/String;

.field private mVerboseHalLoggingEnabled:Z

.field private mVerboseLoggingEnabled:Z

.field private mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

.field private mWifiNative:Lcom/android/server/wifi/WifiNative;

.field private mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

.field private mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

.field private mWifiSsidTranslator:Lcom/android/server/wifi/SsidTranslator;


# direct methods
.method public static synthetic $r8$lambda$8lknUTjznuOG4E2fGztO_i2zDNQ(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->lambda$disable$4()V

    return-void
.end method

.method public static synthetic $r8$lambda$AtMtZd05DPKvFbUJPk7z5XAOR0c(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->lambda$start$1()V

    return-void
.end method

.method public static synthetic $r8$lambda$FemhJpKD6vNrBuIUgFs9x44lXa0(Landroid/net/wifi/rtt/ResponderConfig;)Z
    .registers 2

    .line 760
    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    const/4 v0, 0x4

    if-ne p0, v0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$L14BX-MwaEGqN8JFBaZN4X5N9fk(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/WorkSource;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->lambda$cancelRanging$7(Landroid/os/WorkSource;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ShI16dd8mj4oVzgMlflBZPw4LkU(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/WifiSettingsConfigStore;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->lambda$start$2(Lcom/android/server/wifi/WifiSettingsConfigStore;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e-sADahDjop8sIVDwuYB_ZbURaA(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl;->lambda$start$0(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jXs62oBdJ7yGPvVpnME6Us6buco(Lcom/android/server/wifi/rtt/RttServiceImpl;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->lambda$enableIfPossible$3()V

    return-void
.end method

.method public static synthetic $r8$lambda$zCNZ33NYLxkDy2DWOAoZkmZz8CY(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/WorkSource;ILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p10}, Lcom/android/server/wifi/rtt/RttServiceImpl;->lambda$startRanging$6(Landroid/os/WorkSource;ILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActivityManager(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/app/ActivityManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mActivityManager:Landroid/app/ActivityManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmAwareManager(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/net/wifi/aware/WifiAwareManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmClock(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/Clock;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mClock:Lcom/android/server/wifi/Clock;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHalDeviceManager(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/HalDeviceManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLastRequestTimestamp(Lcom/android/server/wifi/rtt/RttServiceImpl;)J
    .registers 3

    .line 0
    iget-wide v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mLastRequestTimestamp:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetmPowerManager(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/os/PowerManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mPowerManager:Landroid/os/PowerManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRangingResultsCallback(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRangingResultsCallback:Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttMetrics:Lcom/android/server/wifi/rtt/RttMetrics;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRttServiceSynchronized(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/rtt/RttServiceImpl;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mVerboseLoggingEnabled:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmLastRequestTimestamp(Lcom/android/server/wifi/rtt/RttServiceImpl;J)V
    .registers 3

    .line 0
    iput-wide p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mLastRequestTimestamp:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/hal/WifiRttController;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 239
    invoke-direct {p0}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;-><init>()V

    const/4 v0, 0x0

    .line 123
    iput-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mVerboseLoggingEnabled:Z

    .line 124
    iput-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mVerboseHalLoggingEnabled:Z

    const/4 v1, 0x0

    .line 144
    iput-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mSupplicantWifiRttControllerInterfaceName:Ljava/lang/String;

    .line 161
    iput-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mIsHALProximityRangingSupported:Z

    .line 163
    iput-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mProximityRangingDeviceName:Ljava/lang/String;

    .line 164
    iput-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mProximityRangingRandomizedMacAddress:Landroid/net/MacAddress;

    .line 178
    new-instance v0, Lcom/android/server/wifi/rtt/RttServiceImpl$1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$1;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    iput-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mSupplicantRttEventCallback:Lcom/android/server/wifi/rtt/SupplicantWifiRttController$SupplicantWifiRttControllerEventCallback;

    .line 205
    new-instance v0, Lcom/android/server/wifi/rtt/RttServiceImpl$2;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$2;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    iput-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRangingResultsCallback:Lcom/android/server/wifi/hal/WifiRttController$RttControllerRangingResultsCallback;

    .line 216
    new-instance v0, Lcom/android/server/wifi/rtt/RttServiceImpl$3;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$3;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    iput-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttLifecycleCb:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

    .line 240
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    .line 241
    new-instance p1, Lcom/android/server/wifi/SystemBuildProperties;

    invoke-direct {p1}, Lcom/android/server/wifi/SystemBuildProperties;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    .line 242
    new-instance p1, Lcom/android/server/wifi/FrameworkFacade;

    invoke-direct {p1}, Lcom/android/server/wifi/FrameworkFacade;-><init>()V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    .line 243
    new-instance p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;

    invoke-direct {p1, p0, v1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/rtt/RttServiceImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mShellCommand:Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;

    .line 244
    invoke-virtual {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->reset()V

    return-void
.end method

.method static calculateRangeRequestTimeoutMs(Ljava/util/List;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)J
    .registers 8

    const-wide/16 v0, 0x1388

    if-nez p0, :cond_5

    return-wide v0

    .line 1186
    :cond_5
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_9
    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/rtt/ResponderConfig;

    .line 1187
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getResponderType()I

    move-result v3

    const/4 v4, 0x4

    if-ne v3, v4, :cond_22

    const-wide/16 v3, 0x2710

    .line 1188
    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    :cond_22
    if-eqz p1, :cond_9

    .line 1195
    iget-boolean v3, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->ntbInitiatorSupported:Z

    if-eqz v3, :cond_9

    .line 1196
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->is80211azNtbSupported()Z

    move-result v3

    if-eqz v3, :cond_9

    .line 1198
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getNtbMaxTimeBetweenMeasurementsMicros()J

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    div-long/2addr v2, v4

    .line 1197
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_9

    :cond_3a
    return-wide v0
.end method

.method private checkLocationHardware()Z
    .registers 2

    .line 1129
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.LOCATION_HARDWARE"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_c

    const/4 p0, 0x1

    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private covertCapabilitiesToBundle(Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)Landroid/os/Bundle;
    .registers 4

    .line 614
    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    if-nez p1, :cond_8

    return-object p0

    .line 618
    :cond_8
    const-string v0, "key_one_sided_rtt"

    iget-boolean v1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->oneSidedRttSupported:Z

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 620
    const-string v0, "key_lci"

    iget-boolean v1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lciSupported:Z

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 621
    const-string v0, "key_lcr"

    iget-boolean v1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->lcrSupported:Z

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 622
    const-string v0, "key_sta_responder"

    iget-boolean v1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->responderSupported:Z

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 624
    const-string v0, "key_ntb_initiator"

    iget-boolean v1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->ntbInitiatorSupported:Z

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 626
    const-string v0, "key_secure_he_ltf_supported"

    iget-boolean v1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->secureHeLtfSupported:Z

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 628
    const-string v0, "key_rnm_mfp_supported"

    iget-boolean v1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->rangingFrameProtectionSupported:Z

    invoke-virtual {p0, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 630
    const-string v0, "key_max_supported_secure_he_ltf_proto_ver"

    iget p1, p1, Lcom/android/server/wifi/hal/WifiRttController$Capabilities;->maxSupportedSecureHeLtfProtocolVersion:I

    invoke-virtual {p0, v0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object p0
.end method

.method private enableVerboseLogging(Z)V
    .registers 3

    .line 483
    iput-boolean p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mVerboseHalLoggingEnabled:Z

    .line 484
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->updateVerboseLoggingEnabled()V

    .line 485
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttMetrics:Lcom/android/server/wifi/rtt/RttMetrics;

    iget-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/rtt/RttMetrics;->enableVerboseLogging(Z)V

    .line 486
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-eqz p1, :cond_15

    .line 487
    iget-boolean p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mVerboseLoggingEnabled:Z

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/hal/WifiRttController;->enableVerboseLogging(Z)V

    :cond_15
    return-void
.end method

.method private enforceAccessPermission()V
    .registers 3

    .line 1116
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.ACCESS_WIFI_STATE"

    const-string v1, "RttServiceImpl"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceChangePermission()V
    .registers 3

    .line 1120
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.CHANGE_WIFI_STATE"

    const-string v1, "RttServiceImpl"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceLocationHardware()V
    .registers 3

    .line 1124
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.LOCATION_HARDWARE"

    const-string v1, "RttServiceImpl"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private enforceNetworkStackPermission()V
    .registers 3

    .line 1112
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    const-string v0, "android.permission.NETWORK_STACK"

    const-string v1, "RttServiceImpl"

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private getSecurityTypeFromPasnAkms(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-ne p1, p0, :cond_5

    const/4 p0, 0x0

    return p0

    :cond_5
    and-int/lit8 p0, p1, 0x2

    if-eqz p0, :cond_b

    const/4 p0, 0x4

    return p0

    :cond_b
    and-int/lit8 p0, p1, 0x8

    if-nez p0, :cond_16

    and-int/lit8 p0, p1, 0x20

    if-eqz p0, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x3

    return p0

    :cond_16
    :goto_16
    const/4 p0, 0x2

    return p0
.end method

.method private synthetic lambda$cancelRanging$7(Landroid/os/WorkSource;)V
    .registers 3

    .line 842
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    const/4 v0, 0x0

    invoke-static {p0, v0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->-$$Nest$mcleanUpClientRequests(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;ILandroid/os/WorkSource;)V

    return-void
.end method

.method private synthetic lambda$disable$4()V
    .registers 1

    .line 576
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    invoke-static {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->-$$Nest$mcleanUpOnDisable(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;)V

    return-void
.end method

.method private synthetic lambda$enableIfPossible$3()V
    .registers 2

    .line 563
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->-$$Nest$mexecuteNextRangingRequestIfPossible(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;Z)V

    return-void
.end method

.method private synthetic lambda$start$0(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Ljava/lang/Boolean;)V
    .registers 3

    .line 447
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enableVerboseLogging(Z)V

    return-void
.end method

.method private synthetic lambda$start$1()V
    .registers 3

    .line 470
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {v0}, Lcom/android/server/wifi/HalDeviceManager;->isStarted()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 471
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttLifecycleCb:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/HalDeviceManager;->registerRttControllerLifecycleCallback(Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;Landroid/os/Handler;)V

    :cond_13
    return-void
.end method

.method private synthetic lambda$start$2(Lcom/android/server/wifi/WifiSettingsConfigStore;)V
    .registers 7

    .line 420
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 421
    const-string v1, "android.os.action.DEVICE_IDLE_MODE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 422
    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$4;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$4;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    .line 441
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object v3, v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x0

    invoke-virtual {v2, v1, v0, v4, v3}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 445
    sget-object v0, Lcom/android/server/wifi/WifiSettingsConfigStore;->WIFI_VERBOSE_LOGGING_ENABLED:Lcom/android/server/wifi/WifiSettingsConfigStore$Key;

    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object v2, v2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1, v2}, Lcom/android/server/wifi/WifiSettingsConfigStore;->registerChangeListener(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;Lcom/android/server/wifi/WifiSettingsConfigStore$OnSettingsChangedListener;Landroid/os/Handler;)V

    .line 449
    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiSettingsConfigStore;->get(Lcom/android/server/wifi/WifiSettingsConfigStore$Key;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enableVerboseLogging(Z)V

    .line 451
    new-instance p1, Landroid/content/IntentFilter;

    invoke-direct {p1}, Landroid/content/IntentFilter;-><init>()V

    .line 452
    const-string v0, "android.location.MODE_CHANGED"

    invoke-virtual {p1, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 453
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$5;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$5;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object v2, v2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1, p1, v4, v2}, Landroid/content/Context;->registerReceiverForAllUsers(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 467
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/HalDeviceManager;->initialize()V

    .line 468
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    new-instance v0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object v1, v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/HalDeviceManager;->registerStatusListener(Lcom/android/server/wifi/HalDeviceManager$ManagerStatusListener;Landroid/os/Handler;)V

    .line 475
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    invoke-virtual {p1}, Lcom/android/server/wifi/HalDeviceManager;->isStarted()Z

    move-result p1

    if-eqz p1, :cond_72

    .line 476
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttLifecycleCb:Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    invoke-virtual {p1, v0, p0}, Lcom/android/server/wifi/HalDeviceManager;->registerRttControllerLifecycleCallback(Lcom/android/server/wifi/HalDeviceManager$InterfaceRttControllerLifecycleCallback;Landroid/os/Handler;)V

    :cond_72
    return-void
.end method

.method private synthetic lambda$startRanging$6(Landroid/os/WorkSource;ILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V
    .registers 22

    if-eqz p1, :cond_b

    .line 819
    invoke-virtual {p1}, Landroid/os/WorkSource;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_b

    :cond_9
    :goto_9
    move-object v2, p1

    goto :goto_11

    .line 820
    :cond_b
    :goto_b
    new-instance p1, Landroid/os/WorkSource;

    invoke-direct {p1, p2}, Landroid/os/WorkSource;-><init>(I)V

    goto :goto_9

    .line 822
    :goto_11
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    move v1, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, p10

    invoke-static/range {v0 .. v10}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->-$$Nest$mqueueRangingRequest(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;ILandroid/os/WorkSource;Landroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V

    return-void
.end method

.method private override11azOverlays(Landroid/net/wifi/rtt/RangingRequest;)V
    .registers 6

    .line 639
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f050004

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 641
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v1, 0x7f050003

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    if-gtz v0, :cond_1e

    if-lez p0, :cond_43

    .line 644
    :cond_1e
    iget-object p1, p1, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_24
    :goto_24
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/rtt/ResponderConfig;

    .line 645
    invoke-virtual {v1}, Landroid/net/wifi/rtt/ResponderConfig;->is80211azNtbSupported()Z

    move-result v2

    if-eqz v2, :cond_24

    if-lez p0, :cond_3c

    int-to-long v2, p0

    .line 646
    invoke-virtual {v1, v2, v3}, Landroid/net/wifi/rtt/ResponderConfig;->setNtbMaxTimeBetweenMeasurementsMicros(J)V

    :cond_3c
    if-lez v0, :cond_24

    int-to-long v2, v0

    .line 647
    invoke-virtual {v1, v2, v3}, Landroid/net/wifi/rtt/ResponderConfig;->setNtbMinTimeBetweenMeasurementsMicros(J)V

    goto :goto_24

    :cond_43
    return-void
.end method

.method private sendRttStateChangedBroadcast(Z)V
    .registers 3

    .line 1135
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.net.wifi.rtt.action.WIFI_RTT_STATE_CHANGED"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 1136
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1137
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    sget-object v0, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    return-void
.end method

.method private setProximityRangingDeviceName(Ljava/lang/String;)V
    .registers 2

    .line 1080
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mProximityRangingDeviceName:Ljava/lang/String;

    return-void
.end method

.method private updatePasswordIfRequired(Landroid/net/wifi/rtt/PasnConfig;)V
    .registers 5

    .line 678
    invoke-virtual {p1}, Landroid/net/wifi/rtt/PasnConfig;->getPassword()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_32

    invoke-virtual {p1}, Landroid/net/wifi/rtt/PasnConfig;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v0

    if-nez v0, :cond_d

    goto :goto_32

    .line 681
    :cond_d
    invoke-virtual {p1}, Landroid/net/wifi/rtt/PasnConfig;->getBaseAkms()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->getSecurityTypeFromPasnAkms(I)I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_1b

    const/4 v1, 0x2

    if-ne v0, v1, :cond_32

    .line 687
    :cond_1b
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 688
    invoke-virtual {p1}, Landroid/net/wifi/rtt/PasnConfig;->getWifiSsid()Landroid/net/wifi/WifiSsid;

    move-result-object v2

    .line 687
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    .line 689
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 690
    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworkWithPassword(Landroid/net/wifi/WifiSsid;I)Landroid/net/wifi/WifiConfiguration;

    move-result-object p0

    if-eqz p0, :cond_32

    .line 693
    iget-object p0, p0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/net/wifi/rtt/PasnConfig;->setPassword(Ljava/lang/String;)V

    :cond_32
    :goto_32
    return-void
.end method

.method private updateSecureRangingParams(Landroid/net/wifi/rtt/RangingRequest;)V
    .registers 3

    .line 702
    iget-object p1, p1, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_6
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/rtt/ResponderConfig;

    .line 703
    invoke-virtual {v0}, Landroid/net/wifi/rtt/ResponderConfig;->getSecureRangingConfig()Landroid/net/wifi/rtt/SecureRangingConfig;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 705
    invoke-virtual {v0}, Landroid/net/wifi/rtt/SecureRangingConfig;->getPasnConfig()Landroid/net/wifi/rtt/PasnConfig;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->updatePasswordIfRequired(Landroid/net/wifi/rtt/PasnConfig;)V

    goto :goto_6

    :cond_20
    return-void
.end method

.method private updateVerboseLoggingEnabled()V
    .registers 4

    .line 254
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f05008a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    .line 256
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mFrameworkFacade:Lcom/android/server/wifi/FrameworkFacade;

    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mBuildProperties:Lcom/android/server/wifi/BuildProperties;

    invoke-virtual {v1, v0, v2}, Lcom/android/server/wifi/FrameworkFacade;->isVerboseLoggingAlwaysOn(ILcom/android/server/wifi/BuildProperties;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mVerboseHalLoggingEnabled:Z

    if-eqz v0, :cond_1c

    goto :goto_1e

    :cond_1c
    const/4 v0, 0x0

    goto :goto_1f

    :cond_1e
    :goto_1e
    const/4 v0, 0x1

    :goto_1f
    iput-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mVerboseLoggingEnabled:Z

    return-void
.end method


# virtual methods
.method public cancelRanging(Landroid/os/WorkSource;)V
    .registers 4

    .line 831
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceLocationHardware()V

    if-eqz p1, :cond_a

    .line 834
    invoke-virtual {p1}, Landroid/os/WorkSource;->withoutNames()Landroid/os/WorkSource;

    move-result-object p1

    goto :goto_b

    :cond_a
    const/4 p1, 0x0

    :goto_b
    if-eqz p1, :cond_21

    .line 836
    invoke-virtual {p1}, Landroid/os/WorkSource;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    goto :goto_21

    .line 841
    :cond_14
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object v0, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/WorkSource;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 837
    :cond_21
    :goto_21
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "cancelRanging: invalid work-source -- "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "RttServiceImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public disable()V
    .registers 3

    const/4 v0, 0x0

    .line 574
    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->sendRttStateChangedBroadcast(Z)V

    .line 575
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object v0, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 1142
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.DUMP"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2c

    .line 1144
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Permission Denial: can\'t dump RttService from pid="

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1145
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", uid="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1144
    invoke-virtual {p2, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void

    .line 1148
    :cond_2c
    const-string v0, "Wi-Fi RTT Service"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1149
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 1150
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "  mWifiRttController: "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1151
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-eqz p0, :cond_50

    .line 1152
    invoke-virtual {p0, p2}, Lcom/android/server/wifi/hal/WifiRttController;->dump(Ljava/io/PrintWriter;)V

    :cond_50
    return-void
.end method

.method public enableIfPossible()V
    .registers 3

    .line 555
    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->isAvailable()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/4 v0, 0x1

    .line 560
    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->sendRttStateChangedBroadcast(Z)V

    .line 561
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object v0, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getMockableCallingUid()I
    .registers 1

    .line 543
    invoke-static {}, Landroid/net/wifi/rtt/IWifiRttManager$Stub;->getCallingUid()I

    move-result p0

    return p0
.end method

.method public getProximityDetectionCharacteristics()Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;
    .registers 3

    .line 881
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceNetworkStackPermission()V

    .line 886
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mIsHALProximityRangingSupported:Z

    if-nez v0, :cond_c

    goto :goto_1e

    .line 890
    :cond_c
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 898
    const-string v1, "key_proximity_detection_device_name"

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mProximityRangingDeviceName:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 900
    new-instance p0, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;

    invoke-direct {p0, v0}, Landroid/net/wifi/rtt/ProximityDetectionCharacteristics;-><init>(Landroid/os/Bundle;)V

    return-object p0

    :cond_1e
    :goto_1e
    const/4 p0, 0x0

    return-object p0
.end method

.method public getProximityDetectionRandomizedMacAddress()Landroid/net/MacAddress;
    .registers 2

    .line 928
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceNetworkStackPermission()V

    .line 933
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mIsHALProximityRangingSupported:Z

    if-eqz v0, :cond_e

    .line 934
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mProximityRangingRandomizedMacAddress:Landroid/net/MacAddress;

    return-object p0

    :cond_e
    const/4 p0, 0x0

    return-object p0
.end method

.method public getRttCharacteristics()Landroid/os/Bundle;
    .registers 2

    .line 606
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceAccessPermission()V

    .line 607
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    if-nez v0, :cond_11

    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-eqz v0, :cond_11

    .line 608
    invoke-virtual {v0}, Lcom/android/server/wifi/hal/WifiRttController;->getRttCapabilities()Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    .line 610
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->covertCapabilitiesToBundle(Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public handleBootCompleted()V
    .registers 1

    .line 497
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->updateVerboseLoggingEnabled()V

    return-void
.end method

.method public handleShellCommand(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;[Ljava/lang/String;)I
    .registers 11

    .line 584
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mShellCommand:Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;

    .line 585
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {p2}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {p3}, Landroid/os/ParcelFileDescriptor;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v4

    move-object v1, p0

    move-object v5, p4

    .line 584
    invoke-virtual/range {v0 .. v5}, Lcom/android/wifi/x/com/android/modules/utils/BasicShellCommandHandler;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public isAvailable()Z
    .registers 4

    .line 595
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 597
    :try_start_4
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiRttController:Lcom/android/server/wifi/hal/WifiRttController;

    if-eqz v2, :cond_1c

    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mPowerManager:Landroid/os/PowerManager;

    invoke-virtual {v2}, Landroid/os/PowerManager;->isDeviceIdleMode()Z

    move-result v2

    if-nez v2, :cond_1c

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 598
    invoke-virtual {p0}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result p0
    :try_end_16
    .catchall {:try_start_4 .. :try_end_16} :catchall_1a

    if-eqz p0, :cond_1c

    const/4 p0, 0x1

    goto :goto_1d

    :catchall_1a
    move-exception p0

    goto :goto_21

    :cond_1c
    const/4 p0, 0x0

    .line 600
    :goto_1d
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :goto_21
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 601
    throw p0
.end method

.method public registerProximityDetectionMacAddressCallback(Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;)V
    .registers 3

    .line 947
    const-string v0, "Listener must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 948
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceNetworkStackPermission()V

    return-void
.end method

.method public setHALProximityRangingSupported(Z)V
    .registers 2

    .line 170
    iput-boolean p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mIsHALProximityRangingSupported:Z

    return-void
.end method

.method public setProximityDetectionDeviceName(Ljava/lang/String;)V
    .registers 4

    .line 908
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceNetworkStackPermission()V

    .line 912
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1b

    .line 915
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x20

    if-gt v0, v1, :cond_15

    .line 918
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->setProximityRangingDeviceName(Ljava/lang/String;)V

    return-void

    .line 916
    :cond_15
    const-string p0, "deviceName must not be longer than 32 bytes"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 913
    :cond_1b
    const-string p0, "deviceName must not be null or empty"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method setRttCapabilitiesForTest(Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)V
    .registers 2

    .line 249
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mCapabilities:Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    return-void
.end method

.method public setWifiState(I)V
    .registers 3

    const/4 p0, 0x3

    .line 508
    const-string v0, "RttServiceImpl"

    if-ne p1, p0, :cond_b

    .line 509
    const-string p0, "Wi-Fi Turned ON - Try to create SupplicantWifiRttController"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_b
    const/4 p0, 0x1

    if-ne p1, p0, :cond_13

    .line 529
    const-string p0, "Wi-Fi Turned OFF - Remove SupplicantWifiRttController"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_13
    return-void
.end method

.method public start(Landroid/os/Looper;Lcom/android/server/wifi/Clock;Landroid/net/wifi/aware/WifiAwareManager;Lcom/android/server/wifi/rtt/RttMetrics;Lcom/android/server/wifi/util/WifiPermissionsUtil;Lcom/android/server/wifi/WifiSettingsConfigStore;Lcom/android/server/wifi/HalDeviceManager;Lcom/android/server/wifi/WifiConfigManager;Lcom/android/server/wifi/SsidTranslator;Lcom/android/server/wifi/WifiNative;Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 12

    .line 402
    iput-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mClock:Lcom/android/server/wifi/Clock;

    .line 403
    iput-object p3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    .line 404
    iput-object p7, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mHalDeviceManager:Lcom/android/server/wifi/HalDeviceManager;

    .line 405
    iput-object p4, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttMetrics:Lcom/android/server/wifi/rtt/RttMetrics;

    .line 406
    iput-object p5, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    .line 407
    new-instance p2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    invoke-direct {p2, p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/Looper;)V

    iput-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    .line 408
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    const-string p2, "activity"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/app/ActivityManager;

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mActivityManager:Landroid/app/ActivityManager;

    .line 409
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mContext:Landroid/content/Context;

    const-class p2, Landroid/os/PowerManager;

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/PowerManager;

    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mPowerManager:Landroid/os/PowerManager;

    .line 410
    iput-object p8, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiConfigManager:Lcom/android/server/wifi/WifiConfigManager;

    .line 411
    iput-object p9, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 412
    iput-object p10, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiNative:Lcom/android/server/wifi/WifiNative;

    .line 413
    iput-object p11, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 419
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object p1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    new-instance p2, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, p6}, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;Lcom/android/server/wifi/WifiSettingsConfigStore;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public startContinuousRanging(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IContinuousRangingResultCallback;)V
    .registers 7

    .line 981
    const-string p3, "binder must not be null"

    invoke-static {p1, p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 982
    const-string p1, "Callback must not be null"

    invoke-static {p6, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 983
    const-string p1, "packageName must not be null"

    invoke-static {p2, p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 984
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceNetworkStackPermission()V

    .line 990
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    move-result p1

    if-eqz p1, :cond_d9

    if-eqz p5, :cond_d3

    .line 993
    iget-object p1, p5, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    if-eqz p1, :cond_d3

    iget-object p1, p5, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-eqz p1, :cond_d3

    .line 996
    iget-object p1, p5, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_41

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/net/wifi/rtt/ResponderConfig;

    if-eqz p2, :cond_3b

    goto :goto_2c

    .line 998
    :cond_3b
    const-string p0, "Request must not contain null Responders"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1002
    :cond_41
    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->isAvailable()Z

    move-result p0

    const-string p1, "startContinuousRanging: disabled, callback failed -- "

    const-string p2, "RttServiceImpl"

    if-nez p0, :cond_61

    const/4 p0, 0x2

    .line 1004
    :try_start_4c
    invoke-interface {p6, p0}, Landroid/net/wifi/rtt/IContinuousRangingResultCallback;->onRangingFailure(I)V
    :try_end_4f
    .catch Landroid/os/RemoteException; {:try_start_4c .. :try_end_4f} :catch_50

    return-void

    :catch_50
    move-exception p0

    .line 1007
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1014
    :cond_61
    iget-object p0, p5, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/4 p3, 0x1

    if-ne p0, p3, :cond_cd

    .line 1018
    iget-object p0, p5, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/rtt/ResponderConfig;

    .line 1019
    iget p4, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    if-ne p4, p3, :cond_c7

    .line 1023
    invoke-virtual {p0}, Landroid/net/wifi/rtt/ResponderConfig;->getMacAddress()Landroid/net/MacAddress;

    move-result-object p4

    if-nez p4, :cond_89

    invoke-virtual {p0}, Landroid/net/wifi/rtt/ResponderConfig;->getUsdPeerId()I

    move-result p4

    if-lez p4, :cond_83

    goto :goto_89

    .line 1025
    :cond_83
    const-string p0, "Responder must have MAC address or USD peer ID"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1027
    :cond_89
    :goto_89
    invoke-virtual {p0}, Landroid/net/wifi/rtt/ResponderConfig;->getSecureRangingConfig()Landroid/net/wifi/rtt/SecureRangingConfig;

    move-result-object p4

    if-eqz p4, :cond_c1

    .line 1031
    invoke-virtual {p0}, Landroid/net/wifi/rtt/ResponderConfig;->getProximityDetectionConfig()Landroid/net/wifi/rtt/ProximityDetectionConfig;

    move-result-object p4

    if-eqz p4, :cond_bb

    .line 1036
    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "startContinuousRanging: responder="

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1038
    :try_start_a6
    invoke-interface {p6, p3}, Landroid/net/wifi/rtt/IContinuousRangingResultCallback;->onRangingFailure(I)V
    :try_end_a9
    .catch Landroid/os/RemoteException; {:try_start_a6 .. :try_end_a9} :catch_aa

    return-void

    :catch_aa
    move-exception p0

    .line 1041
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1033
    :cond_bb
    const-string p0, "Responder must have proximity detection config"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1029
    :cond_c1
    const-string p0, "Responder must have secure ranging config"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1021
    :cond_c7
    const-string p0, "Responder type must be RESPONDER_STA"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 1016
    :cond_cd
    const-string p0, "Request must only contain one Responder"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 994
    :cond_d3
    const-string p0, "Request must not be null or empty"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 991
    :cond_d9
    const-string p0, "ContinuousRanging API is not supported"

    invoke-static {p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline1;->m(Ljava/lang/String;)V

    return-void
.end method

.method public startRanging(Landroid/os/IBinder;Ljava/lang/String;Ljava/lang/String;Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;Landroid/os/Bundle;)V
    .registers 22

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    if-eqz p1, :cond_10f

    if-eqz v8, :cond_109

    .line 727
    iget-object v0, v8, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    if-eqz v0, :cond_109

    iget-object v0, v8, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-eqz v0, :cond_109

    .line 730
    iget-object v0, v8, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/rtt/ResponderConfig;

    if-eqz v1, :cond_2d

    goto :goto_1e

    .line 732
    :cond_2d
    const-string p0, "Request must not contain null Responders"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    :cond_33
    if-eqz v9, :cond_103

    .line 738
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mAwareManager:Landroid/net/wifi/aware/WifiAwareManager;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_3d

    move v0, v2

    goto :goto_3e

    :cond_3d
    move v0, v1

    :goto_3e
    invoke-virtual {v8, v0}, Landroid/net/wifi/rtt/RangingRequest;->enforceValidity(Z)V

    .line 740
    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->isAvailable()Z

    move-result v0

    const-string v3, "RttServiceImpl"

    if-nez v0, :cond_68

    .line 742
    :try_start_49
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttMetrics:Lcom/android/server/wifi/rtt/RttMetrics;

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    const/4 p0, 0x2

    .line 744
    invoke-interface {v9, p0}, Landroid/net/wifi/rtt/IRttCallback;->onRangingFailure(I)V
    :try_end_53
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_53} :catch_54

    return-void

    :catch_54
    move-exception v0

    move-object p0, v0

    .line 746
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "startRanging: disabled, callback failed -- "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_68
    move-object v5, v3

    .line 751
    invoke-virtual {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->getMockableCallingUid()I

    move-result v3

    .line 754
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceAccessPermission()V

    .line 755
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceChangePermission()V

    .line 756
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, v3, v6}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkPackage(ILjava/lang/String;)V

    .line 759
    iget-object v0, v8, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v10, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda0;

    invoke-direct {v10}, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v10}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result v0

    const/4 v10, 0x0

    if-eqz v0, :cond_ac

    .line 762
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_ac

    .line 765
    const-string v0, "EXTRA_PARAM_KEY_ATTRIBUTION_SOURCE"

    move-object/from16 v11, p7

    invoke-virtual {v11, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    .line 767
    iget-object v11, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-object v12, v0

    check-cast v12, Landroid/content/AttributionSource;

    const-string v13, "wifi aware ranging"

    invoke-virtual {v11, v12, v2, v13}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_aa

    .line 771
    iget-object v11, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v11, v6, v7, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceFineLocationPermission(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_aa
    move-object v11, v0

    goto :goto_b2

    .line 776
    :cond_ac
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mWifiPermissionsUtil:Lcom/android/server/wifi/util/WifiPermissionsUtil;

    invoke-virtual {v0, v6, v7, v3}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->enforceFineLocationPermission(Ljava/lang/String;Ljava/lang/String;I)V

    move-object v11, v10

    :goto_b2
    if-eqz p4, :cond_bb

    .line 782
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceLocationHardware()V

    .line 785
    invoke-virtual/range {p4 .. p4}, Landroid/os/WorkSource;->withoutNames()Landroid/os/WorkSource;

    move-result-object v10

    .line 791
    :cond_bb
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->checkLocationHardware()Z

    move-result v0

    if-eqz v0, :cond_cd

    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mShellCommand:Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;

    const-string v12, "override_assume_no_privilege"

    invoke-virtual {v0, v12}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttShellCommand;->getControlParam(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_cd

    :goto_cb
    move-object v12, v5

    goto :goto_cf

    :cond_cd
    move v2, v1

    goto :goto_cb

    .line 795
    :goto_cf
    new-instance v5, Lcom/android/server/wifi/rtt/RttServiceImpl$6;

    invoke-direct {v5, p0, v3, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$6;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;ILandroid/os/IBinder;)V

    .line 808
    :try_start_d4
    invoke-interface {p1, v5, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_d7
    .catch Landroid/os/RemoteException; {:try_start_d4 .. :try_end_d7} :catch_ef

    .line 814
    invoke-direct {p0, v8}, Lcom/android/server/wifi/rtt/RttServiceImpl;->override11azOverlays(Landroid/net/wifi/rtt/RangingRequest;)V

    .line 815
    invoke-direct {p0, v8}, Lcom/android/server/wifi/rtt/RttServiceImpl;->updateSecureRangingParams(Landroid/net/wifi/rtt/RangingRequest;)V

    .line 817
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl;->mRttServiceSynchronized:Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;

    iget-object v12, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    new-instance v0, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;

    move-object v1, v10

    move v10, v2

    move-object v2, v1

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v11}, Lcom/android/server/wifi/rtt/RttServiceImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/WorkSource;ILandroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V

    invoke-virtual {v12, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catch_ef
    move-exception v0

    move-object p0, v0

    .line 810
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Error on linkToDeath - "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v12, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 736
    :cond_103
    const-string p0, "Callback must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 728
    :cond_109
    const-string p0, "Request must not be null or empty"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void

    .line 725
    :cond_10f
    const-string p0, "Binder must not be null"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public stopContinuousRanging(Landroid/os/WorkSource;)V
    .registers 2

    .line 1051
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceNetworkStackPermission()V

    return-void
.end method

.method public unregisterProximityDetectionMacAddressCallback(Landroid/net/wifi/rtt/IProximityDetectionMacAddressCallback;)V
    .registers 3

    .line 963
    const-string v0, "Listener must not be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 964
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->enforceNetworkStackPermission()V

    return-void
.end method
