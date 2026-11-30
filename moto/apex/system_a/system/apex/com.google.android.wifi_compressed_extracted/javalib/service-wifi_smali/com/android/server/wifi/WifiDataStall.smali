.class public Lcom/android/server/wifi/WifiDataStall;
.super Ljava/lang/Object;
.source "WifiDataStall.java"


# instance fields
.field private final mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

.field private mChannelBandwidth:I

.field private final mClientModeImplMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

.field private mClock:Lcom/android/server/wifi/Clock;

.field private final mContext:Landroid/content/Context;

.field private mDataStallRx:Z

.field private mDataStallStartTimeMs:J

.field private mDataStallTx:Z

.field private final mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

.field private mIsCellularDataAvailable:Z

.field private mIsThroughputSufficient:Z

.field private mLastBssid:Ljava/lang/String;

.field private mLastFrequency:I

.field private mLastRxBytes:J

.field private mLastTxBytes:J

.field private final mPhoneStateListener:Landroid/telephony/PhoneStateListener;

.field private mPhoneStateListenerEnabled:Z

.field private mRxTputKbps:I

.field private mTelephonyManager:Landroid/telephony/TelephonyManager;

.field private final mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

.field private mTxTputKbps:I

.field private mVerboseLoggingEnabled:Z

.field private final mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

.field private final mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

.field private final mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;


# direct methods
.method static bridge synthetic -$$Nest$fgetmActiveModeWarden(Lcom/android/server/wifi/WifiDataStall;)Lcom/android/server/wifi/ActiveModeWarden;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmIsCellularDataAvailable(Lcom/android/server/wifi/WifiDataStall;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDataStall;->mIsCellularDataAvailable:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputmIsCellularDataAvailable(Lcom/android/server/wifi/WifiDataStall;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiDataStall;->mIsCellularDataAvailable:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mdisablePhoneStateListener(Lcom/android/server/wifi/WifiDataStall;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall;->disablePhoneStateListener()V

    return-void
.end method

.method static bridge synthetic -$$Nest$menablePhoneStateListener(Lcom/android/server/wifi/WifiDataStall;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall;->enablePhoneStateListener()V

    return-void
.end method

.method static bridge synthetic -$$Nest$minit(Lcom/android/server/wifi/WifiDataStall;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall;->init()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mlogd(Lcom/android/server/wifi/WifiDataStall;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiDataStall;->logd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mreset(Lcom/android/server/wifi/WifiDataStall;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall;->reset()V

    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/WifiMetrics;Landroid/content/Context;Lcom/android/server/wifi/DeviceConfigFacade;Lcom/android/server/wifi/WifiChannelUtilization;Lcom/android/server/wifi/Clock;Landroid/os/Handler;Lcom/android/server/wifi/ThroughputPredictor;Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ClientModeImplMonitor;Lcom/android/server/wifi/WifiGlobals;)V
    .registers 15

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiDataStall;->mVerboseLoggingEnabled:Z

    const/4 v1, -0x1

    .line 75
    iput v1, p0, Lcom/android/server/wifi/WifiDataStall;->mLastFrequency:I

    const-wide/16 v2, -0x1

    .line 77
    iput-wide v2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallStartTimeMs:J

    .line 79
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    .line 80
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    const/4 v2, 0x1

    .line 83
    iput-boolean v2, p0, Lcom/android/server/wifi/WifiDataStall;->mIsThroughputSufficient:Z

    .line 84
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiDataStall;->mIsCellularDataAvailable:Z

    .line 86
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiDataStall;->mPhoneStateListenerEnabled:Z

    .line 87
    iput v1, p0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    .line 88
    iput v1, p0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    .line 89
    iput v1, p0, Lcom/android/server/wifi/WifiDataStall;->mChannelBandwidth:I

    .line 158
    iput-object p3, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 159
    iput-object p1, p0, Lcom/android/server/wifi/WifiDataStall;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    .line 160
    iput-object p2, p0, Lcom/android/server/wifi/WifiDataStall;->mContext:Landroid/content/Context;

    .line 161
    iput-object p5, p0, Lcom/android/server/wifi/WifiDataStall;->mClock:Lcom/android/server/wifi/Clock;

    .line 162
    iput-object p4, p0, Lcom/android/server/wifi/WifiDataStall;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    const/16 p1, 0x7530

    .line 163
    invoke-virtual {p4, p1}, Lcom/android/server/wifi/WifiChannelUtilization;->setCacheUpdateIntervalMs(I)V

    .line 164
    iput-object p7, p0, Lcom/android/server/wifi/WifiDataStall;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    .line 165
    iput-object p8, p0, Lcom/android/server/wifi/WifiDataStall;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    .line 166
    iput-object p9, p0, Lcom/android/server/wifi/WifiDataStall;->mClientModeImplMonitor:Lcom/android/server/wifi/ClientModeImplMonitor;

    .line 167
    iput-object p10, p0, Lcom/android/server/wifi/WifiDataStall;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    .line 168
    new-instance p1, Lcom/android/server/wifi/WifiDataStall$1;

    new-instance p2, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;

    invoke-direct {p2, p6}, Lcom/android/wifi/x/com/android/modules/utils/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/WifiDataStall$1;-><init>(Lcom/android/server/wifi/WifiDataStall;Ljava/util/concurrent/Executor;)V

    iput-object p1, p0, Lcom/android/server/wifi/WifiDataStall;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    .line 183
    new-instance p1, Lcom/android/server/wifi/WifiDataStall$PrimaryModeChangeCallback;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/WifiDataStall$PrimaryModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/WifiDataStall-IA;)V

    invoke-virtual {p8, p1}, Lcom/android/server/wifi/ActiveModeWarden;->registerPrimaryClientModeManagerChangedCallback(Lcom/android/server/wifi/ActiveModeWarden$PrimaryClientModeManagerChangedCallback;)V

    .line 185
    new-instance p1, Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/WifiDataStall$ModeChangeCallback;-><init>(Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/WifiDataStall-IA;)V

    invoke-virtual {p8, p1}, Lcom/android/server/wifi/ActiveModeWarden;->registerModeChangeCallback(Lcom/android/server/wifi/ActiveModeWarden$ModeChangeCallback;)V

    .line 186
    new-instance p1, Lcom/android/server/wifi/WifiDataStall$ClientModeImplListenerInternal;

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/WifiDataStall$ClientModeImplListenerInternal;-><init>(Lcom/android/server/wifi/WifiDataStall;Lcom/android/server/wifi/WifiDataStall-IA;)V

    invoke-virtual {p9, p1}, Lcom/android/server/wifi/ClientModeImplMonitor;->registerListener(Lcom/android/server/wifi/ClientModeImplListener;)V

    return-void
.end method

.method private calculateUsabilityEventType(Ljava/lang/String;ZZ)I
    .registers 4

    if-eqz p2, :cond_6

    if-eqz p3, :cond_6

    const/4 p2, 0x3

    goto :goto_f

    :cond_6
    if-eqz p2, :cond_a

    const/4 p2, 0x1

    goto :goto_f

    :cond_a
    if-eqz p3, :cond_e

    const/4 p2, 0x2

    goto :goto_f

    :cond_e
    const/4 p2, 0x0

    .line 583
    :goto_f
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/WifiMetrics;->logWifiIsUnusableEvent(Ljava/lang/String;I)V

    return p2
.end method

.method private createTelephonyManagerForDefaultDataSubIfNeeded()V
    .registers 3

    .line 215
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-nez v0, :cond_10

    .line 216
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mContext:Landroid/content/Context;

    const-string v1, "phone"

    .line 217
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    iput-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 219
    :cond_10
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2b

    .line 220
    iget-object v1, p0, Lcom/android/server/wifi/WifiDataStall;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 221
    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->getSubscriptionId()I

    move-result v1

    if-eq v0, v1, :cond_2b

    .line 222
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    .line 223
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultDataSubscriptionId()I

    move-result v1

    .line 222
    invoke-virtual {v0, v1}, Landroid/telephony/TelephonyManager;->createForSubscriptionId(I)Landroid/telephony/TelephonyManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    :cond_2b
    return-void
.end method

.method private detectAndOverrideFalseInSufficient(ZZZ)Z
    .registers 4

    .line 0
    if-nez p2, :cond_5

    if-nez p1, :cond_5

    return p3

    :cond_5
    return p1
.end method

.method private detectConsecutiveTwoDataStalls(Ljava/lang/String;IZZ)I
    .registers 11

    const v0, 0xea60

    const/4 v1, 0x0

    if-lt p2, v0, :cond_7

    return v1

    :cond_7
    const-wide/16 v2, -0x1

    if-nez p3, :cond_15

    if-eqz p4, :cond_e

    goto :goto_15

    .line 555
    :cond_e
    iput-wide v2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallStartTimeMs:J

    .line 556
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    .line 557
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    goto :goto_7c

    .line 524
    :cond_15
    :goto_15
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    const/4 v0, 0x1

    if-nez p2, :cond_1f

    if-eqz p3, :cond_1d

    goto :goto_1f

    :cond_1d
    move p2, v1

    goto :goto_20

    :cond_1f
    :goto_1f
    move p2, v0

    :goto_20
    iput-boolean p2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    .line 525
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    if-nez p2, :cond_2a

    if-eqz p4, :cond_29

    goto :goto_2a

    :cond_29
    move v0, v1

    :cond_2a
    :goto_2a
    iput-boolean v0, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    .line 526
    iget-wide p2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallStartTimeMs:J

    cmp-long p2, p2, v2

    .line 537
    iget-object p3, p0, Lcom/android/server/wifi/WifiDataStall;->mClock:Lcom/android/server/wifi/Clock;

    if-nez p2, :cond_51

    .line 527
    invoke-virtual {p3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p2

    iput-wide p2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallStartTimeMs:J

    .line 528
    iget-object p2, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p2}, Lcom/android/server/wifi/DeviceConfigFacade;->getDataStallDurationMs()I

    move-result p2

    if-nez p2, :cond_7c

    .line 529
    iput-wide v2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallStartTimeMs:J

    .line 530
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiDataStall;->calculateUsabilityEventType(Ljava/lang/String;ZZ)I

    move-result p1

    .line 532
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    .line 533
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    return p1

    .line 537
    :cond_51
    invoke-virtual {p3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide p2

    iget-wide v4, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallStartTimeMs:J

    sub-long/2addr p2, v4

    .line 538
    iget-object p4, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p4}, Lcom/android/server/wifi/DeviceConfigFacade;->getDataStallDurationMs()I

    move-result p4

    int-to-long v4, p4

    cmp-long p4, p2, v4

    if-ltz p4, :cond_7c

    .line 539
    iput-wide v2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallStartTimeMs:J

    const-wide/16 v2, 0x7530

    cmp-long p2, p2, v2

    if-gtz p2, :cond_78

    .line 541
    iget-boolean p2, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    iget-boolean p3, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/WifiDataStall;->calculateUsabilityEventType(Ljava/lang/String;ZZ)I

    move-result p1

    .line 543
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    .line 544
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    return p1

    .line 547
    :cond_78
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    .line 548
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    :cond_7c
    :goto_7c
    return v1
.end method

.method private disablePhoneStateListener()V
    .registers 3

    .line 253
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_10

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mPhoneStateListenerEnabled:Z

    if-eqz v1, :cond_10

    const/4 v1, 0x0

    .line 254
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mPhoneStateListenerEnabled:Z

    .line 255
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    invoke-virtual {v0, p0, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    :cond_10
    return-void
.end method

.method private enablePhoneStateListener()V
    .registers 3

    .line 241
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall;->createTelephonyManagerForDefaultDataSubIfNeeded()V

    .line 242
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mTelephonyManager:Landroid/telephony/TelephonyManager;

    if-eqz v0, :cond_15

    iget-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mPhoneStateListenerEnabled:Z

    if-nez v1, :cond_15

    const/4 v1, 0x1

    .line 243
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mPhoneStateListenerEnabled:Z

    .line 244
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall;->mPhoneStateListener:Landroid/telephony/PhoneStateListener;

    const/16 v1, 0x40

    invoke-virtual {v0, p0, v1}, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V

    :cond_15
    return-void
.end method

.method private init()V
    .registers 3

    .line 193
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiChannelUtilization;->init(Lcom/android/server/wifi/WifiLinkLayerStats;)V

    .line 194
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall;->reset()V

    return-void
.end method

.method private isL2ThroughputSufficient(IIZ)Z
    .registers 9

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p1, v0, :cond_5

    return v1

    .line 633
    :cond_5
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->getTxTputSufficientLowThrKbps()I

    move-result v0

    .line 634
    iget-object v2, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v2}, Lcom/android/server/wifi/DeviceConfigFacade;->getTxTputSufficientHighThrKbps()I

    move-result v2

    if-eqz p3, :cond_1f

    .line 636
    iget-object p3, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p3}, Lcom/android/server/wifi/DeviceConfigFacade;->getRxTputSufficientLowThrKbps()I

    move-result v0

    .line 637
    iget-object p3, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p3}, Lcom/android/server/wifi/DeviceConfigFacade;->getRxTputSufficientHighThrKbps()I

    move-result v2

    .line 639
    :cond_1f
    iget-object p3, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {p3}, Lcom/android/server/wifi/DeviceConfigFacade;->getTputSufficientRatioThrNum()I

    move-result p3

    mul-int/2addr p3, p2

    iget-object v3, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 640
    invoke-virtual {v3}, Lcom/android/server/wifi/DeviceConfigFacade;->getTputSufficientRatioThrDen()I

    move-result v3

    mul-int/2addr v3, v0

    const/4 v4, 0x0

    if-ge p3, v3, :cond_32

    move p3, v1

    goto :goto_33

    :cond_32
    move p3, v4

    :goto_33
    if-lt p1, v0, :cond_37

    move v0, v1

    goto :goto_38

    :cond_37
    move v0, v4

    :goto_38
    if-eqz p3, :cond_3b

    return v0

    :cond_3b
    if-lt p1, v2, :cond_3f

    move p3, v1

    goto :goto_40

    :cond_3f
    move p3, v4

    .line 645
    :goto_40
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 646
    invoke-virtual {v0}, Lcom/android/server/wifi/DeviceConfigFacade;->getTputSufficientRatioThrDen()I

    move-result v0

    mul-int/2addr p1, v0

    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 647
    invoke-virtual {p0}, Lcom/android/server/wifi/DeviceConfigFacade;->getTputSufficientRatioThrNum()I

    move-result p0

    mul-int/2addr p2, p0

    if-lt p1, p2, :cond_52

    move p0, v1

    goto :goto_53

    :cond_52
    move p0, v4

    :goto_53
    if-nez p3, :cond_59

    if-eqz p0, :cond_58

    goto :goto_59

    :cond_58
    return v4

    :cond_59
    :goto_59
    return v1
.end method

.method private isThroughputSufficientInternal(IIZZIJJ)Z
    .registers 32

    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    const v10, 0xea60

    if-gt v5, v10, :cond_9a

    .line 590
    iget-wide v12, v0, Lcom/android/server/wifi/WifiDataStall;->mLastTxBytes:J

    const-wide/16 v14, 0x0

    cmp-long v10, v12, v14

    if-eqz v10, :cond_9a

    move-wide/from16 v16, v14

    iget-wide v14, v0, Lcom/android/server/wifi/WifiDataStall;->mLastRxBytes:J

    cmp-long v10, v14, v16

    if-nez v10, :cond_26

    goto :goto_9a

    :cond_26
    sub-long v12, v6, v12

    const-wide/16 v16, 0x8

    mul-long v12, v12, v16

    move-wide/from16 v18, v12

    int-to-long v11, v5

    move-wide/from16 v20, v11

    .line 597
    div-long v10, v18, v20

    long-to-int v11, v10

    sub-long v12, v8, v14

    mul-long v12, v12, v16

    .line 598
    div-long v12, v12, v20

    long-to-int v12, v12

    .line 600
    iput-wide v6, v0, Lcom/android/server/wifi/WifiDataStall;->mLastTxBytes:J

    .line 601
    iput-wide v8, v0, Lcom/android/server/wifi/WifiDataStall;->mLastRxBytes:J

    const/4 v6, 0x0

    .line 603
    invoke-direct {v0, v1, v11, v6}, Lcom/android/server/wifi/WifiDataStall;->isL2ThroughputSufficient(IIZ)Z

    move-result v7

    const/4 v10, 0x1

    .line 604
    invoke-direct {v0, v2, v12, v10}, Lcom/android/server/wifi/WifiDataStall;->isL2ThroughputSufficient(IIZ)Z

    move-result v5

    .line 605
    iget-boolean v8, v0, Lcom/android/server/wifi/WifiDataStall;->mIsThroughputSufficient:Z

    invoke-direct {v0, v7, v3, v8}, Lcom/android/server/wifi/WifiDataStall;->detectAndOverrideFalseInSufficient(ZZZ)Z

    move-result v7

    .line 607
    iget-boolean v8, v0, Lcom/android/server/wifi/WifiDataStall;->mIsThroughputSufficient:Z

    invoke-direct {v0, v5, v4, v8}, Lcom/android/server/wifi/WifiDataStall;->detectAndOverrideFalseInSufficient(ZZZ)Z

    move-result v5

    if-eqz v7, :cond_5a

    if-eqz v5, :cond_5a

    const/4 v6, 0x1

    .line 612
    :cond_5a
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "L2 txTputKbps: "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 613
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 614
    const-string v1, ", rxTputKbps: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", L3 txTputKbps: "

    .line 615
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 616
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", TxTrafficHigh: "

    .line 617
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", RxTrafficHigh: "

    .line 618
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", Throughput Sufficient: "

    .line 619
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 620
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 613
    invoke-direct {v0, v1}, Lcom/android/server/wifi/WifiDataStall;->logd(Ljava/lang/String;)V

    return v6

    .line 592
    :cond_9a
    :goto_9a
    iput-wide v6, v0, Lcom/android/server/wifi/WifiDataStall;->mLastTxBytes:J

    .line 593
    iput-wide v8, v0, Lcom/android/server/wifi/WifiDataStall;->mLastRxBytes:J

    const/4 v10, 0x1

    return v10
.end method

.method private logd(Ljava/lang/String;)V
    .registers 3

    .line 658
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDataStall;->mVerboseLoggingEnabled:Z

    if-eqz p0, :cond_a

    .line 659
    const-string p0, "WifiDataStall"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    return-void
.end method

.method private reset()V
    .registers 4

    const-wide/16 v0, 0x0

    .line 201
    iput-wide v0, p0, Lcom/android/server/wifi/WifiDataStall;->mLastTxBytes:J

    .line 202
    iput-wide v0, p0, Lcom/android/server/wifi/WifiDataStall;->mLastRxBytes:J

    const/4 v0, -0x1

    .line 203
    iput v0, p0, Lcom/android/server/wifi/WifiDataStall;->mLastFrequency:I

    const/4 v1, 0x0

    .line 204
    iput-object v1, p0, Lcom/android/server/wifi/WifiDataStall;->mLastBssid:Ljava/lang/String;

    const-wide/16 v1, -0x1

    .line 205
    iput-wide v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallStartTimeMs:J

    const/4 v1, 0x0

    .line 206
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    .line 207
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    const/4 v1, 0x1

    .line 208
    iput-boolean v1, p0, Lcom/android/server/wifi/WifiDataStall;->mIsThroughputSufficient:Z

    .line 209
    iput v0, p0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    .line 210
    iput v0, p0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    .line 211
    iput v0, p0, Lcom/android/server/wifi/WifiDataStall;->mChannelBandwidth:I

    return-void
.end method

.method private updateTxPer(JJZZ)I
    .registers 9

    const/4 p0, 0x5

    if-nez p5, :cond_4

    return p0

    :cond_4
    add-long/2addr p1, p3

    const-wide/16 v0, 0x0

    cmp-long p5, p1, v0

    if-lez p5, :cond_13

    if-nez p6, :cond_e

    goto :goto_13

    :cond_e
    const-wide/16 p5, 0x64

    mul-long/2addr p3, p5

    .line 571
    div-long/2addr p3, p1

    long-to-int p0, p3

    :cond_13
    :goto_13
    return p0
.end method


# virtual methods
.method public checkDataStallAndThroughputSufficiency(Ljava/lang/String;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/server/wifi/WifiLinkLayerStats;Landroid/net/wifi/WifiInfo;JJ)I
    .registers 48

    move-object/from16 v0, p0

    move-object/from16 v10, p2

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    .line 385
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v7

    .line 386
    iget-object v3, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    invoke-virtual {v3, v2, v7}, Lcom/android/server/wifi/WifiChannelUtilization;->refreshChannelStatsAndChannelUtilization(Lcom/android/server/wifi/WifiLinkLayerStats;I)V

    .line 387
    iget-object v3, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    invoke-virtual {v3, v7}, Lcom/android/server/wifi/WifiChannelUtilization;->getUtilizationRatio(I)I

    move-result v3

    .line 388
    iget-object v4, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v4, v3, v7}, Lcom/android/server/wifi/WifiMetrics;->incrementChannelUtilizationCount(II)V

    const/4 v11, 0x1

    if-eqz v1, :cond_21

    if-nez v2, :cond_25

    :cond_21
    const/16 v24, 0x0

    goto/16 :goto_233

    .line 404
    :cond_25
    iget-wide v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_be:J

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_bk:J

    add-long/2addr v4, v8

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vi:J

    add-long/2addr v4, v8

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vo:J

    add-long/2addr v4, v8

    iget-wide v8, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_be:J

    iget-wide v13, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_bk:J

    add-long/2addr v8, v13

    iget-wide v13, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vi:J

    add-long/2addr v8, v13

    iget-wide v13, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->txmpdu_vo:J

    add-long/2addr v8, v13

    sub-long v14, v4, v8

    .line 408
    iget-wide v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_be:J

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_bk:J

    add-long/2addr v4, v8

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vi:J

    add-long/2addr v4, v8

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vo:J

    add-long/2addr v4, v8

    iget-wide v8, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_be:J

    const/16 v24, 0x0

    iget-wide v12, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_bk:J

    add-long/2addr v8, v12

    iget-wide v12, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vi:J

    add-long/2addr v8, v12

    iget-wide v12, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->retries_vo:J

    add-long/2addr v8, v12

    sub-long v16, v4, v8

    .line 412
    iget-wide v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_be:J

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_bk:J

    add-long/2addr v4, v8

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vi:J

    add-long/2addr v4, v8

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vo:J

    add-long/2addr v4, v8

    iget-wide v8, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_be:J

    iget-wide v12, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_bk:J

    add-long/2addr v8, v12

    iget-wide v12, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vi:J

    add-long/2addr v8, v12

    iget-wide v12, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->lostmpdu_vo:J

    add-long/2addr v8, v12

    sub-long v18, v4, v8

    .line 416
    iget-wide v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_be:J

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_bk:J

    add-long/2addr v4, v8

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vi:J

    add-long/2addr v4, v8

    iget-wide v8, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vo:J

    add-long/2addr v4, v8

    iget-wide v8, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_be:J

    iget-wide v12, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_bk:J

    add-long/2addr v8, v12

    iget-wide v12, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vi:J

    add-long/2addr v8, v12

    iget-wide v12, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->rxmpdu_vo:J

    add-long/2addr v8, v12

    sub-long v20, v4, v8

    .line 420
    iget-wide v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    iget-wide v1, v1, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    sub-long/2addr v4, v1

    long-to-int v8, v4

    add-long v1, v14, v16

    const-wide/16 v25, 0x3e8

    mul-long v1, v1, v25

    .line 423
    iget-object v4, v0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 424
    invoke-virtual {v4}, Lcom/android/server/wifi/DeviceConfigFacade;->getTxPktPerSecondThr()I

    move-result v4

    mul-int/2addr v4, v8

    int-to-long v4, v4

    cmp-long v1, v1, v4

    if-lez v1, :cond_a1

    move v6, v11

    goto :goto_a3

    :cond_a1
    move/from16 v6, v24

    :goto_a3
    mul-long v1, v20, v25

    .line 425
    iget-object v4, v0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 426
    invoke-virtual {v4}, Lcom/android/server/wifi/DeviceConfigFacade;->getRxPktPerSecondThr()I

    move-result v4

    mul-int/2addr v4, v8

    int-to-long v4, v4

    cmp-long v1, v1, v4

    if-lez v1, :cond_b3

    move v9, v11

    goto :goto_b5

    :cond_b3
    move/from16 v9, v24

    :goto_b5
    if-ltz v8, :cond_22b

    const-wide/16 v1, 0x0

    cmp-long v4, v14, v1

    if-ltz v4, :cond_22b

    cmp-long v4, v16, v1

    if-ltz v4, :cond_22b

    cmp-long v4, v18, v1

    if-ltz v4, :cond_22b

    cmp-long v1, v20, v1

    if-gez v1, :cond_cb

    goto/16 :goto_22b

    .line 438
    :cond_cb
    iget-object v13, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    int-to-long v1, v8

    move-wide/from16 v22, v1

    invoke-virtual/range {v13 .. v23}, Lcom/android/server/wifi/WifiMetrics;->updateWifiIsUnusableLinkLayerStats(JJJJJ)V

    .line 441
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->getLinkSpeed()I

    move-result v12

    .line 442
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->getRxLinkSpeedMbps()I

    move-result v13

    .line 443
    iget-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mLastBssid:Ljava/lang/String;

    const/4 v2, -0x1

    if-eqz v1, :cond_f6

    iget v4, v0, Lcom/android/server/wifi/WifiDataStall;->mLastFrequency:I

    if-eq v4, v2, :cond_f6

    .line 444
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f3

    iget v1, v0, Lcom/android/server/wifi/WifiDataStall;->mLastFrequency:I

    if-ne v1, v7, :cond_f3

    goto :goto_f6

    :cond_f3
    move/from16 v5, v24

    goto :goto_f7

    :cond_f6
    :goto_f6
    move v5, v11

    .line 446
    :goto_f7
    iput v7, v0, Lcom/android/server/wifi/WifiDataStall;->mLastFrequency:I

    .line 447
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mLastBssid:Ljava/lang/String;

    if-ne v3, v2, :cond_113

    .line 450
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->is24GHz()Z

    move-result v1

    if-eqz v1, :cond_10b

    const/16 v1, 0x28

    :goto_109
    move v3, v1

    goto :goto_10e

    :cond_10b
    const/16 v1, 0xf

    goto :goto_109

    .line 451
    :goto_10e
    const-string v1, " use default cca Level"

    invoke-direct {v0, v1}, Lcom/android/server/wifi/WifiDataStall;->logd(Ljava/lang/String;)V

    :cond_113
    move v1, v3

    .line 453
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " ccaLevel = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/android/server/wifi/WifiDataStall;->logd(Ljava/lang/String;)V

    move-wide/from16 v3, v16

    move-wide/from16 v36, v14

    move v15, v1

    move v14, v2

    move-wide/from16 v1, v36

    .line 455
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/WifiDataStall;->updateTxPer(JJZZ)I

    move-result v1

    if-lez v12, :cond_167

    if-nez v6, :cond_141

    .line 463
    iget-object v4, v0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 464
    invoke-virtual {v4}, Lcom/android/server/wifi/DeviceConfigFacade;->getTxLinkSpeedLowThresholdMbps()I

    move-result v4

    if-le v12, v4, :cond_13e

    goto :goto_141

    :cond_13e
    const-wide/16 p3, 0x100

    goto :goto_156

    :cond_141
    :goto_141
    int-to-long v4, v12

    mul-long v4, v4, v25

    const-wide/16 p3, 0x100

    rsub-int/lit8 v2, v1, 0x64

    int-to-long v2, v2

    mul-long/2addr v4, v2

    const-wide/16 v2, 0x64

    .line 465
    div-long/2addr v4, v2

    rsub-int v2, v15, 0x100

    int-to-long v2, v2

    mul-long/2addr v4, v2

    div-long v4, v4, p3

    long-to-int v2, v4

    iput v2, v0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    .line 468
    :goto_156
    iget v2, v0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    iget-object v3, v0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v3}, Lcom/android/server/wifi/DeviceConfigFacade;->getDataStallTxTputThrKbps()I

    move-result v3

    if-ge v2, v3, :cond_162

    move v2, v11

    goto :goto_164

    :cond_162
    move/from16 v2, v24

    :goto_164
    move/from16 v16, v2

    goto :goto_16d

    :cond_167
    const-wide/16 p3, 0x100

    .line 470
    iput v14, v0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    move/from16 v16, v24

    :goto_16d
    if-lez v13, :cond_196

    if-nez v9, :cond_179

    .line 475
    iget-object v2, v0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 476
    invoke-virtual {v2}, Lcom/android/server/wifi/DeviceConfigFacade;->getRxLinkSpeedLowThresholdMbps()I

    move-result v2

    if-le v13, v2, :cond_185

    :cond_179
    int-to-long v2, v13

    mul-long v2, v2, v25

    rsub-int v4, v15, 0x100

    int-to-long v4, v4

    mul-long/2addr v2, v4

    .line 477
    div-long v2, v2, p3

    long-to-int v2, v2

    iput v2, v0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    .line 480
    :cond_185
    iget v2, v0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    iget-object v3, v0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    invoke-virtual {v3}, Lcom/android/server/wifi/DeviceConfigFacade;->getDataStallRxTputThrKbps()I

    move-result v3

    if-ge v2, v3, :cond_191

    move v2, v11

    goto :goto_193

    :cond_191
    move/from16 v2, v24

    :goto_193
    move/from16 v17, v2

    goto :goto_19a

    .line 482
    :cond_196
    iput v14, v0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    move/from16 v17, v24

    .line 484
    :goto_19a
    iget-object v2, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v3, v0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    iget v4, v0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    invoke-virtual {v2, v3, v4, v7}, Lcom/android/server/wifi/WifiMetrics;->incrementThroughputKbpsCount(III)V

    move v2, v1

    .line 486
    iget v1, v0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    move v3, v2

    iget v2, v0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    move v14, v3

    move v3, v6

    move v5, v8

    move v4, v9

    move-wide/from16 v6, p6

    move-wide/from16 v8, p8

    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/WifiDataStall;->isThroughputSufficientInternal(IIZZIJJ)Z

    move-result v1

    move v6, v3

    iput-boolean v1, v0, Lcom/android/server/wifi/WifiDataStall;->mIsThroughputSufficient:Z

    if-eqz v10, :cond_1bf

    .line 490
    iget v2, v10, Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;->channelBandwidth:I

    iput v2, v0, Lcom/android/server/wifi/WifiDataStall;->mChannelBandwidth:I

    goto :goto_1c0

    :cond_1bf
    const/4 v2, -0x1

    .line 491
    :goto_1c0
    iput v2, v0, Lcom/android/server/wifi/WifiDataStall;->mChannelBandwidth:I

    .line 493
    iget-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiGlobals:Lcom/android/server/wifi/WifiGlobals;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiGlobals;->getPollRssiIntervalMillis()I

    move-result v1

    add-int/lit16 v1, v1, 0xc8

    if-lez v5, :cond_1f5

    if-gt v5, v1, :cond_1f5

    .line 496
    iget-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget-boolean v2, v0, Lcom/android/server/wifi/WifiDataStall;->mIsThroughputSufficient:Z

    iget-boolean v3, v0, Lcom/android/server/wifi/WifiDataStall;->mIsCellularDataAvailable:Z

    .line 497
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v30

    iget v7, v0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    iget v8, v0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    iget v9, v0, Lcom/android/server/wifi/WifiDataStall;->mChannelBandwidth:I

    move-object/from16 v26, p1

    move-object/from16 v25, v1

    move/from16 v28, v2

    move/from16 v29, v3

    move/from16 v27, v5

    move/from16 v31, v7

    move/from16 v32, v8

    move/from16 v35, v9

    move/from16 v33, v12

    move/from16 v34, v13

    .line 496
    invoke-virtual/range {v25 .. v35}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectionDuration(Ljava/lang/String;IZZIIIIII)V

    :cond_1f5
    if-nez v16, :cond_20b

    .line 501
    iget-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 502
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getDataStallCcaLevelThr()I

    move-result v1

    if-ge v15, v1, :cond_20b

    iget-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 503
    invoke-virtual {v1}, Lcom/android/server/wifi/DeviceConfigFacade;->getDataStallTxPerThr()I

    move-result v1

    if-lt v14, v1, :cond_208

    goto :goto_20b

    :cond_208
    move/from16 v1, v24

    goto :goto_20c

    :cond_20b
    :goto_20b
    move v1, v11

    :goto_20c
    if-nez v17, :cond_219

    .line 504
    iget-object v2, v0, Lcom/android/server/wifi/WifiDataStall;->mDeviceConfigFacade:Lcom/android/server/wifi/DeviceConfigFacade;

    .line 505
    invoke-virtual {v2}, Lcom/android/server/wifi/DeviceConfigFacade;->getDataStallCcaLevelThr()I

    move-result v2

    if-lt v15, v2, :cond_217

    goto :goto_219

    :cond_217
    move/from16 v11, v24

    :cond_219
    :goto_219
    if-eqz v6, :cond_21c

    goto :goto_21e

    .line 507
    :cond_21c
    iget-boolean v1, v0, Lcom/android/server/wifi/WifiDataStall;->mDataStallTx:Z

    :goto_21e
    if-eqz v4, :cond_223

    :goto_220
    move-object/from16 v2, p1

    goto :goto_226

    .line 508
    :cond_223
    iget-boolean v11, v0, Lcom/android/server/wifi/WifiDataStall;->mDataStallRx:Z

    goto :goto_220

    .line 510
    :goto_226
    invoke-direct {v0, v2, v5, v1, v11}, Lcom/android/server/wifi/WifiDataStall;->detectConsecutiveTwoDataStalls(Ljava/lang/String;IZZ)I

    move-result v0

    return v0

    .line 432
    :cond_22b
    :goto_22b
    iput-boolean v11, v0, Lcom/android/server/wifi/WifiDataStall;->mIsThroughputSufficient:Z

    .line 434
    iget-object v0, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->resetWifiIsUnusableLinkLayerStats()V

    return v24

    .line 392
    :goto_233
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v1

    const/16 v2, -0x7f

    if-eq v1, v2, :cond_259

    if-eqz v10, :cond_259

    .line 393
    iget-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    .line 394
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v2

    .line 393
    invoke-virtual {v1, v10, v2, v7, v3}, Lcom/android/server/wifi/ThroughputPredictor;->predictTxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;III)I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    iput v1, v0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    .line 395
    iget-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    .line 396
    invoke-virtual/range {p5 .. p5}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result v2

    .line 395
    invoke-virtual {v1, v10, v2, v7, v3}, Lcom/android/server/wifi/ThroughputPredictor;->predictRxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;III)I

    move-result v1

    mul-int/lit16 v1, v1, 0x3e8

    iput v1, v0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    .line 398
    :cond_259
    iput-boolean v11, v0, Lcom/android/server/wifi/WifiDataStall;->mIsThroughputSufficient:Z

    .line 399
    iget-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->resetWifiIsUnusableLinkLayerStats()V

    .line 400
    iget-object v1, v0, Lcom/android/server/wifi/WifiDataStall;->mWifiMetrics:Lcom/android/server/wifi/WifiMetrics;

    iget v2, v0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    iget v0, v0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    invoke-virtual {v1, v2, v0, v7}, Lcom/android/server/wifi/WifiMetrics;->incrementThroughputKbpsCount(III)V

    return v24
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 264
    iput-boolean p1, p0, Lcom/android/server/wifi/WifiDataStall;->mVerboseLoggingEnabled:Z

    .line 265
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiChannelUtilization;->enableVerboseLogging(Z)V

    return-void
.end method

.method public getRxThroughputKbps()I
    .registers 3

    .line 309
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "rx tput in kbps: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiDataStall;->logd(Ljava/lang/String;)V

    .line 310
    iget p0, p0, Lcom/android/server/wifi/WifiDataStall;->mRxTputKbps:I

    return p0
.end method

.method public getRxTransmittedBytes()J
    .registers 3

    .line 363
    iget-wide v0, p0, Lcom/android/server/wifi/WifiDataStall;->mLastRxBytes:J

    return-wide v0
.end method

.method public getThrouhgputPredictorSpeeds(Landroid/net/wifi/WifiInfo;Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;)Lcom/android/server/wifi/WifiDataStall$Speeds;
    .registers 7

    .line 325
    new-instance v0, Lcom/android/server/wifi/WifiDataStall$Speeds;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiDataStall$Speeds;-><init>()V

    if-nez p1, :cond_8

    goto :goto_17

    .line 330
    :cond_8
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getFrequency()I

    move-result v1

    .line 331
    invoke-virtual {p1}, Landroid/net/wifi/WifiInfo;->getRssi()I

    move-result p1

    const/16 v2, -0x7f

    if-ne p1, v2, :cond_15

    goto :goto_17

    :cond_15
    if-nez p2, :cond_18

    :goto_17
    return-object v0

    .line 340
    :cond_18
    iget-object v2, p0, Lcom/android/server/wifi/WifiDataStall;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiChannelUtilization;->getUtilizationRatio(I)I

    move-result v2

    .line 342
    iget-object v3, p0, Lcom/android/server/wifi/WifiDataStall;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    invoke-virtual {v3, p2, p1, v1, v2}, Lcom/android/server/wifi/ThroughputPredictor;->predictRxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;III)I

    move-result v3

    mul-int/lit16 v3, v3, 0x3e8

    iput v3, v0, Lcom/android/server/wifi/WifiDataStall$Speeds;->DownstreamKbps:I

    .line 344
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall;->mThroughputPredictor:Lcom/android/server/wifi/ThroughputPredictor;

    invoke-virtual {p0, p2, p1, v1, v2}, Lcom/android/server/wifi/ThroughputPredictor;->predictTxThroughput(Lcom/android/server/wifi/WifiNative$ConnectionCapabilities;III)I

    move-result p0

    mul-int/lit16 p0, p0, 0x3e8

    iput p0, v0, Lcom/android/server/wifi/WifiDataStall$Speeds;->UpstreamKbps:I

    return-object v0
.end method

.method public getTxThroughputKbps()I
    .registers 3

    .line 299
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "tx tput in kbps: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/WifiDataStall;->logd(Ljava/lang/String;)V

    .line 300
    iget p0, p0, Lcom/android/server/wifi/WifiDataStall;->mTxTputKbps:I

    return p0
.end method

.method public getTxTransmittedBytes()J
    .registers 3

    .line 355
    iget-wide v0, p0, Lcom/android/server/wifi/WifiDataStall;->mLastTxBytes:J

    return-wide v0
.end method

.method public isCellularDataAvailable()Z
    .registers 1

    .line 290
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDataStall;->mIsCellularDataAvailable:Z

    return p0
.end method

.method public isThroughputSufficient()Z
    .registers 1

    .line 282
    iget-boolean p0, p0, Lcom/android/server/wifi/WifiDataStall;->mIsThroughputSufficient:Z

    return p0
.end method

.method public resetPhoneStateListener()V
    .registers 3

    .line 231
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall;->disablePhoneStateListener()V

    .line 232
    iget-object v0, p0, Lcom/android/server/wifi/WifiDataStall;->mActiveModeWarden:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    const/4 v1, 0x0

    .line 233
    invoke-interface {v0, v1}, Lcom/android/server/wifi/ClientMode;->onCellularConnectivityChanged(I)V

    .line 234
    invoke-direct {p0}, Lcom/android/server/wifi/WifiDataStall;->enablePhoneStateListener()V

    return-void
.end method

.method public setDeviceMobilityState(I)V
    .registers 2

    .line 273
    iget-object p0, p0, Lcom/android/server/wifi/WifiDataStall;->mWifiChannelUtilization:Lcom/android/server/wifi/WifiChannelUtilization;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/WifiChannelUtilization;->setDeviceMobilityState(I)V

    return-void
.end method
