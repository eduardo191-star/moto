.class Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback$Stub;
.source "SupplicantStaIfaceCallbackAidlImpl.java"


# instance fields
.field private final mContext:Landroid/content/Context;

.field private mCurrentSsid:Ljava/lang/String;

.field private final mEventHandler:Landroid/os/Handler;

.field private final mIfaceName:Ljava/lang/String;

.field private final mLock:Ljava/lang/Object;

.field private final mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private final mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

.field private mStateBeforeDisconnect:I

.field private final mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;


# direct methods
.method public static synthetic $r8$lambda$2QoW6aeNtwoUs_WmZDpl7s22DZ4(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->lambda$onUsdSubscribeConfigFailed$3(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$76jS0pEfM8YTM3IpFmffDvCyyHg(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->lambda$onUsdPublishStarted$0(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$D7nr9KwPqLEVgjOGB68kuRmNLE4(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->lambda$onUsdServiceDiscovered$7(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$L1ZlzeSIrXN3LEbdri7mnx2aETc(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->lambda$onUsdSubscribeTerminated$5(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$Z0RkGHIv0ngxZYJ4csVVtJXQSR8(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->lambda$onUsdPublishConfigFailed$2(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$k6qDkuVJD5CfqVC_M_NCXOVM-yw(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->lambda$onUsdMessageReceived$8(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$o3LYs3vpWPfhHJdrI20GBZ2xWA4(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->lambda$onUsdSubscribeStarted$1(II)V

    return-void
.end method

.method public static synthetic $r8$lambda$x0Nb9Rb125W_G4pkQs1ElJnXF40(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->lambda$onUsdPublishReplied$6(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zb7i0RGkQ315dmVERaRhTFHJty8(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->lambda$onUsdPublishTerminated$4(II)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;Ljava/lang/String;Ljava/lang/Object;Landroid/content/Context;Lcom/android/server/wifi/WifiMonitor;Lcom/android/server/wifi/SsidTranslator;Landroid/os/Handler;)V
    .registers 9

    .line 117
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantStaIfaceCallback$Stub;-><init>()V

    const/4 v0, 0x2

    .line 108
    iput v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStateBeforeDisconnect:I

    const/4 v0, 0x0

    .line 111
    iput-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 118
    iput-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    .line 119
    iput-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 120
    iput-object p3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    .line 121
    iput-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mContext:Landroid/content/Context;

    .line 122
    iput-object p5, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    .line 123
    iput-object p6, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 124
    iput-object p7, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    return-void
.end method

.method private addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V
    .registers 6

    .line 265
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p3, :cond_17

    .line 266
    :try_start_5
    array-length v1, p3

    if-nez v1, :cond_9

    goto :goto_17

    .line 269
    :cond_9
    invoke-direct {p0, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->parseAnqpElement(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;

    move-result-object p0

    if-eqz p0, :cond_15

    .line 271
    invoke-interface {p1, p2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_15

    :catchall_13
    move-exception p0

    goto :goto_19

    .line 273
    :cond_15
    :goto_15
    monitor-exit v0

    return-void

    .line 267
    :cond_17
    :goto_17
    monitor-exit v0

    return-void

    .line 273
    :goto_19
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_13

    throw p0
.end method

.method private convertHalToFrameworkTerminateReasonCode(I)I
    .registers 2

    .line 0
    const/4 p0, 0x2

    if-eq p1, p0, :cond_4

    const/4 p0, 0x0

    :cond_4
    return p0
.end method

.method private static convertHalToFrameworkUsdConfigErrorCode(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-eq p0, v0, :cond_8

    const/4 v0, 0x2

    if-eq p0, v0, :cond_8

    const/4 p0, 0x0

    return p0

    :cond_8
    return v0
.end method

.method private convertMloLinkInfoChangedReason(I)Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;
    .registers 2

    if-eqz p1, :cond_11

    const/4 p0, 0x1

    if-eq p1, p0, :cond_e

    const/4 p0, 0x2

    if-eq p1, p0, :cond_b

    .line 1509
    sget-object p0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->UNKNOWN:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    return-object p0

    .line 1507
    :cond_b
    sget-object p0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->MULTI_LINK_DYNAMIC_RECONFIG:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    return-object p0

    .line 1505
    :cond_e
    sget-object p0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->MULTI_LINK_RECONFIG_AP_REMOVAL:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    return-object p0

    .line 1503
    :cond_11
    sget-object p0, Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;->TID_TO_LINK_MAP:Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    return-object p0
.end method

.method private getMloLinksInfoChangedReasonStr(I)Ljava/lang/String;
    .registers 2

    if-eqz p1, :cond_11

    const/4 p0, 0x1

    if-eq p1, p0, :cond_e

    const/4 p0, 0x2

    if-eq p1, p0, :cond_b

    .line 1496
    const-string p0, "UNKNOWN"

    return-object p0

    .line 1494
    :cond_b
    const-string p0, "MULTI_LINK_DYNAMIC_RECONFIG"

    return-object p0

    .line 1492
    :cond_e
    const-string p0, "MULTI_LINK_RECONFIG_AP_REMOVAL"

    return-object p0

    .line 1490
    :cond_11
    const-string p0, "TID_TO_LINK_MAP"

    return-object p0
.end method

.method private static halAuxiliaryEventToFrameworkSupplicantEventCode(I)I
    .registers 2

    if-eqz p0, :cond_15

    const/4 v0, 0x1

    if-eq p0, v0, :cond_13

    const/4 v0, 0x2

    if-eq p0, v0, :cond_11

    .line 1383
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string v0, "Invalid auxiliary event code received"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_11
    const/4 p0, 0x7

    return p0

    :cond_13
    const/4 p0, 0x6

    return p0

    :cond_15
    const/4 p0, 0x4

    return p0
.end method

.method private halToFrameworkBssTmDataFlagsMask(I)I
    .registers 3

    .line 0
    and-int/lit8 p0, p1, 0x1

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    and-int/lit8 v0, p1, 0x2

    if-eqz v0, :cond_d

    or-int/lit8 p0, p0, 0x2

    :cond_d
    and-int/lit8 v0, p1, 0x4

    if-eqz v0, :cond_13

    or-int/lit8 p0, p0, 0x4

    :cond_13
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_19

    or-int/lit8 p0, p0, 0x8

    :cond_19
    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_1f

    or-int/lit8 p0, p0, 0x10

    :cond_1f
    and-int/lit8 v0, p1, 0x20

    if-eqz v0, :cond_25

    or-int/lit8 p0, p0, 0x20

    :cond_25
    and-int/lit8 v0, p1, 0x40

    if-eqz v0, :cond_2b

    or-int/lit8 p0, p0, 0x40

    :cond_2b
    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_31

    or-int/lit16 p0, p0, 0x80

    :cond_31
    return p0
.end method

.method private halToFrameworkBtmResponseStatus(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_1a

    const/16 p0, 0xfe

    return p0

    :pswitch_6
    const/16 p0, 0x8

    return p0

    :pswitch_9
    const/4 p0, 0x7

    return p0

    :pswitch_b
    const/4 p0, 0x6

    return p0

    :pswitch_d
    const/4 p0, 0x5

    return p0

    :pswitch_f
    const/4 p0, 0x4

    return p0

    :pswitch_11
    const/4 p0, 0x3

    return p0

    :pswitch_13
    const/4 p0, 0x2

    return p0

    :pswitch_15
    const/4 p0, 0x1

    return p0

    :pswitch_17
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private halToFrameworkDppEventType(I)I
    .registers 2

    if-eqz p1, :cond_e

    const/4 p0, 0x1

    if-eq p1, p0, :cond_d

    .line 964
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "Invalid DppEventType received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_d
    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkDppFailureCode(I)I
    .registers 2

    packed-switch p1, :pswitch_data_28

    .line 1012
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "Invalid DppFailureCode received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_c
    const/16 p0, 0xb

    return p0

    :pswitch_f
    const/16 p0, 0xa

    return p0

    :pswitch_12
    const/16 p0, 0x9

    return p0

    :pswitch_15
    const/16 p0, 0x8

    return p0

    :pswitch_18
    const/4 p0, 0x7

    return p0

    :pswitch_1a
    const/4 p0, 0x6

    return p0

    :pswitch_1c
    const/4 p0, 0x5

    return p0

    :pswitch_1e
    const/4 p0, 0x4

    return p0

    :pswitch_20
    const/4 p0, 0x3

    return p0

    :pswitch_22
    const/4 p0, 0x2

    return p0

    :pswitch_24
    const/4 p0, 0x1

    return p0

    :pswitch_26
    const/4 p0, 0x0

    return p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_26
        :pswitch_24
        :pswitch_22
        :pswitch_20
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method

.method private halToFrameworkDppProgressCode(I)I
    .registers 2

    if-eqz p1, :cond_14

    const/4 p0, 0x1

    if-eq p1, p0, :cond_13

    const/4 p0, 0x2

    if-eq p1, p0, :cond_13

    const/4 p0, 0x3

    if-eq p1, p0, :cond_13

    .line 980
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "Invalid DppProgressCode received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_13
    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkMboAssocDisallowedReasonCode(B)B
    .registers 2

    if-eqz p1, :cond_1a

    const/4 p0, 0x1

    if-eq p1, p0, :cond_19

    const/4 p0, 0x2

    if-eq p1, p0, :cond_19

    const/4 p0, 0x3

    if-eq p1, p0, :cond_19

    const/4 p0, 0x4

    if-eq p1, p0, :cond_19

    const/4 p0, 0x5

    if-eq p1, p0, :cond_19

    .line 1032
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "Invalid MboAssocDisallowedReasonCode received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    :cond_19
    return p0

    :cond_1a
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkMboCellularDataConnectionPreference(I)I
    .registers 2

    .line 0
    if-eqz p1, :cond_c

    const/4 p0, 0x1

    if-eq p1, p0, :cond_b

    const/16 p0, 0xff

    if-eq p1, p0, :cond_b

    const/16 p0, 0xfe

    :cond_b
    return p0

    :cond_c
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkMboTransitionReason(I)I
    .registers 2

    .line 0
    packed-switch p1, :pswitch_data_1a

    const/16 p0, 0xfe

    return p0

    :pswitch_6
    const/16 p0, 0x8

    return p0

    :pswitch_9
    const/4 p0, 0x7

    return p0

    :pswitch_b
    const/4 p0, 0x6

    return p0

    :pswitch_d
    const/4 p0, 0x5

    return p0

    :pswitch_f
    const/4 p0, 0x4

    return p0

    :pswitch_11
    const/4 p0, 0x3

    return p0

    :pswitch_13
    const/4 p0, 0x2

    return p0

    :pswitch_15
    const/4 p0, 0x1

    return p0

    :pswitch_17
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_1a
    .packed-switch 0x0
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_11
        :pswitch_f
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_6
    .end packed-switch
.end method

.method private static halToFrameworkQosPolicyScsResponseStatusCode(I)I
    .registers 3

    packed-switch p0, :pswitch_data_2c

    .line 1569
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid QosPolicyScsResponseStatusCode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "SupplicantStaIfaceCallbackAidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_18
    const/16 p0, 0x8

    return p0

    :pswitch_1b
    const/4 p0, 0x7

    return p0

    :pswitch_1d
    const/4 p0, 0x6

    return p0

    :pswitch_1f
    const/4 p0, 0x5

    return p0

    :pswitch_21
    const/4 p0, 0x4

    return p0

    :pswitch_23
    const/4 p0, 0x3

    return p0

    :pswitch_25
    const/4 p0, 0x2

    return p0

    :pswitch_27
    const/4 p0, 0x1

    return p0

    :pswitch_29
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_29
        :pswitch_27
        :pswitch_25
        :pswitch_23
        :pswitch_21
        :pswitch_1f
        :pswitch_1d
        :pswitch_1b
        :pswitch_18
    .end packed-switch
.end method

.method private halToFrameworkReasonCode(I)I
    .registers 2

    packed-switch p1, :pswitch_data_c0

    packed-switch p1, :pswitch_data_112

    .line 1162
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "Invalid reason code received"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_f
    const/16 p0, 0x42

    return p0

    :pswitch_12
    const/16 p0, 0x41

    return p0

    :pswitch_15
    const/16 p0, 0x40

    return p0

    :pswitch_18
    const/16 p0, 0x3f

    return p0

    :pswitch_1b
    const/16 p0, 0x3e

    return p0

    :pswitch_1e
    const/16 p0, 0x3d

    return p0

    :pswitch_21
    const/16 p0, 0x3c

    return p0

    :pswitch_24
    const/16 p0, 0x3b

    return p0

    :pswitch_27
    const/16 p0, 0x3a

    return p0

    :pswitch_2a
    const/16 p0, 0x39

    return p0

    :pswitch_2d
    const/16 p0, 0x38

    return p0

    :pswitch_30
    const/16 p0, 0x37

    return p0

    :pswitch_33
    const/16 p0, 0x36

    return p0

    :pswitch_36
    const/16 p0, 0x35

    return p0

    :pswitch_39
    const/16 p0, 0x34

    return p0

    :pswitch_3c
    const/16 p0, 0x33

    return p0

    :pswitch_3f
    const/16 p0, 0x32

    return p0

    :pswitch_42
    const/16 p0, 0x31

    return p0

    :pswitch_45
    const/16 p0, 0x30

    return p0

    :pswitch_48
    const/16 p0, 0x2f

    return p0

    :pswitch_4b
    const/16 p0, 0x2e

    return p0

    :pswitch_4e
    const/16 p0, 0x2d

    return p0

    :pswitch_51
    const/16 p0, 0x27

    return p0

    :pswitch_54
    const/16 p0, 0x26

    return p0

    :pswitch_57
    const/16 p0, 0x25

    return p0

    :pswitch_5a
    const/16 p0, 0x24

    return p0

    :pswitch_5d
    const/16 p0, 0x23

    return p0

    :pswitch_60
    const/16 p0, 0x22

    return p0

    :pswitch_63
    const/16 p0, 0x21

    return p0

    :pswitch_66
    const/16 p0, 0x20

    return p0

    :pswitch_69
    const/16 p0, 0x1f

    return p0

    :pswitch_6c
    const/16 p0, 0x1e

    return p0

    :pswitch_6f
    const/16 p0, 0x1d

    return p0

    :pswitch_72
    const/16 p0, 0x1c

    return p0

    :pswitch_75
    const/16 p0, 0x1b

    return p0

    :pswitch_78
    const/16 p0, 0x1a

    return p0

    :pswitch_7b
    const/16 p0, 0x19

    return p0

    :pswitch_7e
    const/16 p0, 0x18

    return p0

    :pswitch_81
    const/16 p0, 0x17

    return p0

    :pswitch_84
    const/16 p0, 0x16

    return p0

    :pswitch_87
    const/16 p0, 0x15

    return p0

    :pswitch_8a
    const/16 p0, 0x14

    return p0

    :pswitch_8d
    const/16 p0, 0x13

    return p0

    :pswitch_90
    const/16 p0, 0x12

    return p0

    :pswitch_93
    const/16 p0, 0x11

    return p0

    :pswitch_96
    const/16 p0, 0x10

    return p0

    :pswitch_99
    const/16 p0, 0xf

    return p0

    :pswitch_9c
    const/16 p0, 0xe

    return p0

    :pswitch_9f
    const/16 p0, 0xd

    return p0

    :pswitch_a2
    const/16 p0, 0xc

    return p0

    :pswitch_a5
    const/16 p0, 0xb

    return p0

    :pswitch_a8
    const/16 p0, 0xa

    return p0

    :pswitch_ab
    const/16 p0, 0x9

    return p0

    :pswitch_ae
    const/16 p0, 0x8

    return p0

    :pswitch_b1
    const/4 p0, 0x7

    return p0

    :pswitch_b3
    const/4 p0, 0x6

    return p0

    :pswitch_b5
    const/4 p0, 0x5

    return p0

    :pswitch_b7
    const/4 p0, 0x4

    return p0

    :pswitch_b9
    const/4 p0, 0x3

    return p0

    :pswitch_bb
    const/4 p0, 0x2

    return p0

    :pswitch_bd
    const/4 p0, 0x1

    return p0

    nop

    :pswitch_data_c0
    .packed-switch 0x1
        :pswitch_bd
        :pswitch_bb
        :pswitch_b9
        :pswitch_b7
        :pswitch_b5
        :pswitch_b3
        :pswitch_b1
        :pswitch_ae
        :pswitch_ab
        :pswitch_a8
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_93
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_87
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_7b
        :pswitch_78
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
    .end packed-switch

    :pswitch_data_112
    .packed-switch 0x2d
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
    .end packed-switch
.end method

.method protected static halToFrameworkStatusCode(I)I
    .registers 2

    packed-switch p0, :pswitch_data_128

    .line 1368
    :pswitch_3
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string v0, "Invalid status code received"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :pswitch_c
    const/16 p0, 0x71

    return p0

    :pswitch_f
    const/16 p0, 0x70

    return p0

    :pswitch_12
    const/16 p0, 0x6b

    return p0

    :pswitch_15
    const/16 p0, 0x6a

    return p0

    :pswitch_18
    const/16 p0, 0x69

    return p0

    :pswitch_1b
    const/16 p0, 0x68

    return p0

    :pswitch_1e
    const/16 p0, 0x67

    return p0

    :pswitch_21
    const/16 p0, 0x66

    return p0

    :pswitch_24
    const/16 p0, 0x65

    return p0

    :pswitch_27
    const/16 p0, 0x64

    return p0

    :pswitch_2a
    const/16 p0, 0x63

    return p0

    :pswitch_2d
    const/16 p0, 0x62

    return p0

    :pswitch_30
    const/16 p0, 0x61

    return p0

    :pswitch_33
    const/16 p0, 0x60

    return p0

    :pswitch_36
    const/16 p0, 0x5f

    return p0

    :pswitch_39
    const/16 p0, 0x5e

    return p0

    :pswitch_3c
    const/16 p0, 0x5d

    return p0

    :pswitch_3f
    const/16 p0, 0x5c

    return p0

    :pswitch_42
    const/16 p0, 0x59

    return p0

    :pswitch_45
    const/16 p0, 0x58

    return p0

    :pswitch_48
    const/16 p0, 0x57

    return p0

    :pswitch_4b
    const/16 p0, 0x56

    return p0

    :pswitch_4e
    const/16 p0, 0x55

    return p0

    :pswitch_51
    const/16 p0, 0x54

    return p0

    :pswitch_54
    const/16 p0, 0x53

    return p0

    :pswitch_57
    const/16 p0, 0x52

    return p0

    :pswitch_5a
    const/16 p0, 0x51

    return p0

    :pswitch_5d
    const/16 p0, 0x50

    return p0

    :pswitch_60
    const/16 p0, 0x4f

    return p0

    :pswitch_63
    const/16 p0, 0x4e

    return p0

    :pswitch_66
    const/16 p0, 0x4d

    return p0

    :pswitch_69
    const/16 p0, 0x4c

    return p0

    :pswitch_6c
    const/16 p0, 0x4b

    return p0

    :pswitch_6f
    const/16 p0, 0x4a

    return p0

    :pswitch_72
    const/16 p0, 0x49

    return p0

    :pswitch_75
    const/16 p0, 0x48

    return p0

    :pswitch_78
    const/16 p0, 0x44

    return p0

    :pswitch_7b
    const/16 p0, 0x43

    return p0

    :pswitch_7e
    const/16 p0, 0x41

    return p0

    :pswitch_81
    const/16 p0, 0x40

    return p0

    :pswitch_84
    const/16 p0, 0x3f

    return p0

    :pswitch_87
    const/16 p0, 0x3e

    return p0

    :pswitch_8a
    const/16 p0, 0x3d

    return p0

    :pswitch_8d
    const/16 p0, 0x3c

    return p0

    :pswitch_90
    const/16 p0, 0x3b

    return p0

    :pswitch_93
    const/16 p0, 0x3a

    return p0

    :pswitch_96
    const/16 p0, 0x39

    return p0

    :pswitch_99
    const/16 p0, 0x38

    return p0

    :pswitch_9c
    const/16 p0, 0x37

    return p0

    :pswitch_9f
    const/16 p0, 0x36

    return p0

    :pswitch_a2
    const/16 p0, 0x35

    return p0

    :pswitch_a5
    const/16 p0, 0x34

    return p0

    :pswitch_a8
    const/16 p0, 0x33

    return p0

    :pswitch_ab
    const/16 p0, 0x32

    return p0

    :pswitch_ae
    const/16 p0, 0x31

    return p0

    :pswitch_b1
    const/16 p0, 0x30

    return p0

    :pswitch_b4
    const/16 p0, 0x2f

    return p0

    :pswitch_b7
    const/16 p0, 0x2e

    return p0

    :pswitch_ba
    const/16 p0, 0x2d

    return p0

    :pswitch_bd
    const/16 p0, 0x2c

    return p0

    :pswitch_c0
    const/16 p0, 0x2b

    return p0

    :pswitch_c3
    const/16 p0, 0x2a

    return p0

    :pswitch_c6
    const/16 p0, 0x29

    return p0

    :pswitch_c9
    const/16 p0, 0x28

    return p0

    :pswitch_cc
    const/16 p0, 0x27

    return p0

    :pswitch_cf
    const/16 p0, 0x26

    return p0

    :pswitch_d2
    const/16 p0, 0x25

    return p0

    :pswitch_d5
    const/16 p0, 0x23

    return p0

    :pswitch_d8
    const/16 p0, 0x22

    return p0

    :pswitch_db
    const/16 p0, 0x21

    return p0

    :pswitch_de
    const/16 p0, 0x20

    return p0

    :pswitch_e1
    const/16 p0, 0x1f

    return p0

    :pswitch_e4
    const/16 p0, 0x1e

    return p0

    :pswitch_e7
    const/16 p0, 0x1d

    return p0

    :pswitch_ea
    const/16 p0, 0x1c

    return p0

    :pswitch_ed
    const/16 p0, 0x1b

    return p0

    :pswitch_f0
    const/16 p0, 0x19

    return p0

    :pswitch_f3
    const/16 p0, 0x18

    return p0

    :pswitch_f6
    const/16 p0, 0x17

    return p0

    :pswitch_f9
    const/16 p0, 0x16

    return p0

    :pswitch_fc
    const/16 p0, 0x13

    return p0

    :pswitch_ff
    const/16 p0, 0x12

    return p0

    :pswitch_102
    const/16 p0, 0x11

    return p0

    :pswitch_105
    const/16 p0, 0x10

    return p0

    :pswitch_108
    const/16 p0, 0xf

    return p0

    :pswitch_10b
    const/16 p0, 0xe

    return p0

    :pswitch_10e
    const/16 p0, 0xd

    return p0

    :pswitch_111
    const/16 p0, 0xc

    return p0

    :pswitch_114
    const/16 p0, 0xb

    return p0

    :pswitch_117
    const/16 p0, 0xa

    return p0

    :pswitch_11a
    const/4 p0, 0x7

    return p0

    :pswitch_11c
    const/4 p0, 0x6

    return p0

    :pswitch_11e
    const/4 p0, 0x5

    return p0

    :pswitch_120
    const/4 p0, 0x3

    return p0

    :pswitch_122
    const/4 p0, 0x2

    return p0

    :pswitch_124
    const/4 p0, 0x1

    return p0

    :pswitch_126
    const/4 p0, 0x0

    return p0

    :pswitch_data_128
    .packed-switch 0x0
        :pswitch_126
        :pswitch_124
        :pswitch_122
        :pswitch_120
        :pswitch_3
        :pswitch_11e
        :pswitch_11c
        :pswitch_11a
        :pswitch_3
        :pswitch_3
        :pswitch_117
        :pswitch_114
        :pswitch_111
        :pswitch_10e
        :pswitch_10b
        :pswitch_108
        :pswitch_105
        :pswitch_102
        :pswitch_ff
        :pswitch_fc
        :pswitch_3
        :pswitch_3
        :pswitch_f9
        :pswitch_f6
        :pswitch_f3
        :pswitch_f0
        :pswitch_3
        :pswitch_ed
        :pswitch_ea
        :pswitch_e7
        :pswitch_e4
        :pswitch_e1
        :pswitch_de
        :pswitch_db
        :pswitch_d8
        :pswitch_d5
        :pswitch_3
        :pswitch_d2
        :pswitch_cf
        :pswitch_cc
        :pswitch_c9
        :pswitch_c6
        :pswitch_c3
        :pswitch_c0
        :pswitch_bd
        :pswitch_ba
        :pswitch_b7
        :pswitch_b4
        :pswitch_b1
        :pswitch_ae
        :pswitch_ab
        :pswitch_a8
        :pswitch_a5
        :pswitch_a2
        :pswitch_9f
        :pswitch_9c
        :pswitch_99
        :pswitch_96
        :pswitch_93
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_87
        :pswitch_84
        :pswitch_81
        :pswitch_7e
        :pswitch_3
        :pswitch_7b
        :pswitch_78
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_75
        :pswitch_72
        :pswitch_6f
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5d
        :pswitch_5a
        :pswitch_57
        :pswitch_54
        :pswitch_51
        :pswitch_4e
        :pswitch_4b
        :pswitch_48
        :pswitch_45
        :pswitch_42
        :pswitch_3
        :pswitch_3
        :pswitch_3f
        :pswitch_3c
        :pswitch_39
        :pswitch_36
        :pswitch_33
        :pswitch_30
        :pswitch_2d
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_3
        :pswitch_f
        :pswitch_c
    .end packed-switch
.end method

.method private halToFrameworkUsdHalDiscoveryInfo(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;
    .registers 12

    .line 811
    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->getInterfaceVersion()I

    .line 839
    new-instance v0, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->ownId:I

    iget v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->peerId:I

    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->peerMacAddress:[B

    .line 841
    invoke-static {p0}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v3

    iget-object v4, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->serviceSpecificInfo:[B

    iget v5, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->protoType:I

    iget-boolean v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->isFsd:Z

    iget-object v7, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;->matchFilter:[B

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;-><init>(IILandroid/net/MacAddress;[BIZ[BLcom/android/server/wifi/usd/UsdRequestManager$UsdHalProximityRangingProtocolInfo;Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDeviceIdentityKey;)V

    return-object v0
.end method

.method private handleAssocRejectEvent(Lcom/android/server/wifi/AssocRejectEventInfo;)V
    .registers 9

    .line 371
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_92

    .line 372
    iget-boolean v1, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->timedOut:Z

    if-nez v1, :cond_92

    .line 373
    iget v1, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->statusCode:I

    .line 374
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "flush PMK cache due to association rejection for config id "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SupplicantStaIfaceCallbackAidlImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 376
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget v4, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->removePmkCacheEntry(I)V

    .line 378
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    .line 379
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v0

    if-eqz v0, :cond_92

    .line 381
    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v2

    const/16 v4, 0xf

    const/4 v5, 0x1

    if-ne v2, v5, :cond_4e

    if-ne v1, v4, :cond_4e

    .line 383
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v1, "WEP incorrect password"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    goto :goto_69

    .line 385
    :cond_4e
    invoke-virtual {v0}, Landroid/net/wifi/SecurityParams;->getSecurityType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_92

    if-eq v1, v4, :cond_62

    if-ne v1, v5, :cond_5a

    goto :goto_62

    .line 404
    :cond_5a
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v1, "SAE association rejection"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    goto :goto_92

    .line 401
    :cond_62
    :goto_62
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v1, "SAE incorrect password"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 413
    :goto_69
    :try_start_69
    iget-object v0, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0
    :try_end_6f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_69 .. :try_end_6f} :catch_71

    :goto_6f
    move-object v6, v0

    goto :goto_87

    .line 415
    :catch_71
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid bssid obtained from supplicant "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->bssid:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 416
    sget-object v0, Landroid/net/wifi/WifiManager;->ALL_ZEROS_MAC_ADDRESS:Landroid/net/MacAddress;

    goto :goto_6f

    .line 418
    :goto_87
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    const/4 v4, -0x1

    iget-object v5, p1, Lcom/android/server/wifi/AssocRejectEventInfo;->ssid:Ljava/lang/String;

    const/4 v3, 0x2

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    .line 422
    :cond_92
    :goto_92
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastAssociationRejectionEvent(Ljava/lang/String;Lcom/android/server/wifi/AssocRejectEventInfo;)V

    const/4 p1, 0x2

    .line 423
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStateBeforeDisconnect:I

    return-void
.end method

.method private handlePmkSaCacheAddedEvent([BJ[B)V
    .registers 14

    .line 662
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_b

    goto :goto_53

    .line 667
    :cond_b
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->getCandidateSecurityParams()Landroid/net/wifi/SecurityParams;

    move-result-object v1

    if-eqz v1, :cond_53

    const/4 v2, 0x2

    .line 668
    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v2

    if-nez v2, :cond_53

    const/16 v2, 0xd

    .line 669
    invoke-virtual {v1, v2}, Landroid/net/wifi/SecurityParams;->isSecurityType(I)Z

    move-result v1

    if-eqz v1, :cond_25

    goto :goto_53

    .line 673
    :cond_25
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget v4, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 674
    invoke-static {p4}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v8

    move-object v5, p1

    move-wide v6, p2

    .line 673
    invoke-virtual/range {v2 .. v8}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->addPmkCacheEntry(Ljava/lang/String;I[BJLjava/util/ArrayList;)V

    .line 675
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "handlePmkSaCacheAddedEvent: update pmk cache for config id "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p3, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " on "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    :cond_53
    :goto_53
    return-void
.end method

.method private handleSupplicantStateChangedEvent(I[BI[BZII)V
    .registers 24

    move-object/from16 v1, p0

    move/from16 v2, p1

    .line 188
    const-string v3, "onStateChanged: newState="

    const-string v4, "Failed convert supplicant key management mask to the framework value: "

    iget-object v5, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 190
    :try_start_b
    invoke-static {v2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->supplicantAidlStateToFrameworkState(I)Landroid/net/wifi/SupplicantState;

    move-result-object v6

    .line 191
    iget-object v0, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 192
    invoke-static/range {p4 .. p4}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v7

    iget-object v8, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 191
    invoke-virtual {v0, v7, v8}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v13

    .line 193
    invoke-static/range {p2 .. p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v14
    :try_end_1f
    .catchall {:try_start_b .. :try_end_1f} :catchall_28

    const/4 v7, 0x0

    if-eqz p6, :cond_26

    .line 197
    :try_start_22
    invoke-static/range {p6 .. p6}, Lcom/android/server/wifi/util/HalAidlUtil;->supplicantToWifiConfigurationKeyMgmtMask(I)Ljava/util/BitSet;

    move-result-object v7
    :try_end_26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22 .. :try_end_26} :catch_2b
    .catchall {:try_start_22 .. :try_end_26} :catchall_28

    :cond_26
    :goto_26
    move-object v15, v7

    goto :goto_42

    :catchall_28
    move-exception v0

    goto/16 :goto_e6

    :catch_2b
    move-exception v0

    .line 200
    :try_start_2c
    const-string v8, "SupplicantStaIfaceCallbackAidlImpl"

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 201
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 200
    invoke-static {v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26

    .line 205
    :goto_42
    iget-object v0, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", bssid="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", ssid="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    invoke-virtual {v13}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", filsHlpSent="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v12, p5

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, ", supplicantKeyMgmtMask="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "0x%08X"

    .line 208
    invoke-static/range {p6 .. p6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v3, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", frameworkKeyMgmtMask="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", frequencyMhz="

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v3, p7

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 205
    invoke-virtual {v0, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    if-eqz v2, :cond_9d

    .line 214
    iput v2, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStateBeforeDisconnect:I

    :cond_9d
    const/4 v0, 0x4

    const/16 v4, 0x9

    if-eq v2, v0, :cond_aa

    const/4 v0, 0x5

    if-eq v2, v0, :cond_aa

    const/4 v0, 0x6

    if-eq v2, v0, :cond_aa

    if-ne v2, v4, :cond_ba

    .line 221
    :cond_aa
    invoke-virtual {v13}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 222
    iget-object v0, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v7, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    const/4 v8, 0x0

    move/from16 v9, p3

    invoke-virtual {v0, v7, v9, v8}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->updateOnLinkedNetworkRoaming(Ljava/lang/String;IZ)Z

    :cond_ba
    if-ne v2, v4, :cond_c9

    .line 226
    iget-object v9, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v10, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v0, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    .line 227
    invoke-virtual {v0, v10}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkId(Ljava/lang/String;)I

    move-result v11

    .line 226
    invoke-virtual/range {v9 .. v15}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkConnectionEvent(Ljava/lang/String;IZLandroid/net/wifi/WifiSsid;Ljava/lang/String;Ljava/util/BitSet;)V

    .line 230
    :cond_c9
    iget-object v0, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v1, v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    .line 231
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkId(Ljava/lang/String;)I

    move-result v1

    move-object/from16 p0, v0

    move/from16 p2, v1

    move-object/from16 p1, v2

    move/from16 p5, v3

    move-object/from16 p6, v6

    move-object/from16 p3, v13

    move-object/from16 p4, v14

    .line 230
    invoke-virtual/range {p0 .. p6}, Lcom/android/server/wifi/WifiMonitor;->broadcastSupplicantStateChangeEvent(Ljava/lang/String;ILandroid/net/wifi/WifiSsid;Ljava/lang/String;ILandroid/net/wifi/SupplicantState;)V

    .line 233
    monitor-exit v5

    return-void

    :goto_e6
    monitor-exit v5
    :try_end_e7
    .catchall {:try_start_2c .. :try_end_e7} :catchall_28

    throw v0
.end method

.method private synthetic lambda$onUsdMessageReceived$8(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;)V
    .registers 5

    .line 852
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    if-nez v0, :cond_10

    .line 853
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "UsdEventsCallback callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 856
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object p0

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;->ownId:I

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;->peerId:I

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;->peerMacAddress:[B

    .line 857
    invoke-static {v2}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v2

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;->message:[B

    .line 856
    invoke-interface {p0, v0, v1, v2, p1}, Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;->onUsdMessageReceived(IILandroid/net/MacAddress;[B)V

    return-void
.end method

.method private synthetic lambda$onUsdPublishConfigFailed$2(II)V
    .registers 4

    .line 714
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    if-nez v0, :cond_10

    .line 715
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "UsdEventsCallback callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 718
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object p0

    .line 719
    invoke-static {p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->convertHalToFrameworkUsdConfigErrorCode(I)I

    move-result p2

    .line 718
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;->onUsdPublishConfigFailed(II)V

    return-void
.end method

.method private synthetic lambda$onUsdPublishReplied$6(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V
    .registers 3

    .line 784
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    if-eqz v0, :cond_19

    if-nez p1, :cond_b

    goto :goto_19

    .line 789
    :cond_b
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkUsdHalDiscoveryInfo(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;

    move-result-object p1

    .line 790
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;->onUsdPublishReplied(Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;)V

    return-void

    .line 785
    :cond_19
    :goto_19
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "UsdEventsCallback callback is null or info is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private synthetic lambda$onUsdPublishStarted$0(II)V
    .registers 4

    .line 692
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    if-nez v0, :cond_10

    .line 693
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "UsdEventsCallback callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 696
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;->onUsdPublishStarted(II)V

    return-void
.end method

.method private synthetic lambda$onUsdPublishTerminated$4(II)V
    .registers 4

    .line 738
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    if-nez v0, :cond_10

    .line 739
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "UsdEventsCallback callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 742
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    .line 743
    invoke-direct {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->convertHalToFrameworkTerminateReasonCode(I)I

    move-result p0

    .line 742
    invoke-interface {v0, p1, p0}, Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;->onUsdPublishTerminated(II)V

    return-void
.end method

.method private synthetic lambda$onUsdServiceDiscovered$7(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V
    .registers 3

    .line 797
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    if-nez v0, :cond_12

    if-eqz p1, :cond_12

    .line 798
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "UsdEventsCallback callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 802
    :cond_12
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkUsdHalDiscoveryInfo(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;

    move-result-object p1

    .line 803
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;->onUsdServiceDiscovered(Lcom/android/server/wifi/usd/UsdRequestManager$UsdHalDiscoveryInfo;)V

    return-void
.end method

.method private synthetic lambda$onUsdSubscribeConfigFailed$3(II)V
    .registers 4

    .line 726
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    if-nez v0, :cond_10

    .line 727
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "UsdEventsCallback callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 730
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object p0

    .line 731
    invoke-static {p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->convertHalToFrameworkUsdConfigErrorCode(I)I

    move-result p2

    .line 730
    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;->onUsdSubscribeConfigFailed(II)V

    return-void
.end method

.method private synthetic lambda$onUsdSubscribeStarted$1(II)V
    .registers 4

    .line 703
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    if-nez v0, :cond_10

    .line 704
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "UsdEventsCallback callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 707
    :cond_10
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;->onUsdSubscribeStarted(II)V

    return-void
.end method

.method private synthetic lambda$onUsdSubscribeTerminated$5(II)V
    .registers 4

    .line 772
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    if-nez v0, :cond_10

    .line 773
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "UsdEventsCallback callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 776
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getUsdEventsCallback()Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;

    move-result-object v0

    .line 777
    invoke-direct {p0, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->convertHalToFrameworkTerminateReasonCode(I)I

    move-result p0

    .line 776
    invoke-interface {v0, p1, p0}, Lcom/android/server/wifi/usd/UsdNativeManager$UsdEventsCallback;->onUsdSubscribeTerminated(II)V

    return-void
.end method

.method private parseAnqpElement(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;
    .registers 6

    .line 244
    const-string v0, "Failed parsing ANQP element payload: "

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p0

    .line 246
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/hotspot2/anqp/Constants;->getANQPElementID(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_18

    .line 247
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/anqp/ANQPParser;->parseElement(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;

    move-result-object p1

    goto :goto_20

    :catchall_14
    move-exception p1

    goto :goto_36

    :catch_16
    move-exception p2

    goto :goto_22

    .line 248
    :cond_18
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object p2

    invoke-static {p1, p2}, Lcom/android/server/wifi/hotspot2/anqp/ANQPParser;->parseHS20Element(Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;Ljava/nio/ByteBuffer;)Lcom/android/server/wifi/hotspot2/anqp/ANQPElement;

    move-result-object p1
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_20} :catch_16
    .catch Ljava/nio/BufferUnderflowException; {:try_start_5 .. :try_end_20} :catch_16
    .catchall {:try_start_5 .. :try_end_20} :catchall_14

    :goto_20
    :try_start_20
    monitor-exit p0

    return-object p1

    .line 250
    :goto_22
    const-string v1, "SupplicantStaIfaceCallbackAidlImpl"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 251
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    .line 253
    :goto_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_20 .. :try_end_37} :catchall_14

    throw p1
.end method

.method private processDppConfigReceivedEvent([BLjava/lang/String;[BILcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;Z)V
    .registers 9

    .line 554
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-nez v0, :cond_10

    .line 555
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "onDppSuccessConfigReceived callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 559
    :cond_10
    new-instance v0, Landroid/net/wifi/WifiConfiguration;

    invoke-direct {v0}, Landroid/net/wifi/WifiConfiguration;-><init>()V

    .line 562
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-static {p1}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsid(Landroid/net/wifi/WifiSsid;)Landroid/net/wifi/WifiSsid;

    move-result-object p1

    .line 563
    invoke-virtual {p1}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    if-eqz p2, :cond_3b

    .line 567
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\""

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    goto :goto_43

    :cond_3b
    if-eqz p3, :cond_43

    .line 569
    invoke-static {p3}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->preSharedKey:Ljava/lang/String;

    :cond_43
    :goto_43
    const/4 p1, 0x3

    const/4 p2, 0x2

    if-ne p4, p2, :cond_4c

    const/4 p3, 0x4

    .line 574
    invoke-virtual {v0, p3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_63

    :cond_4c
    const/4 p3, 0x1

    if-eq p4, p3, :cond_60

    if-nez p4, :cond_52

    goto :goto_60

    :cond_52
    if-ne p4, p1, :cond_5a

    const/16 p3, 0xd

    .line 578
    invoke-virtual {v0, p3}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    goto :goto_63

    :cond_5a
    const/4 p1, 0x7

    const/4 p2, 0x0

    .line 581
    invoke-virtual {p0, p1, p2, p2, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->onDppFailure(ILjava/lang/String;Ljava/lang/String;[C)V

    return-void

    .line 576
    :cond_60
    :goto_60
    invoke-virtual {v0, p2}, Landroid/net/wifi/WifiConfiguration;->setSecurityParams(I)V

    :goto_63
    if-eqz p5, :cond_70

    if-ne p4, p1, :cond_70

    .line 587
    iget-object p1, p5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;->connector:[B

    iget-object p3, p5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;->cSign:[B

    iget-object p4, p5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;->netAccessKey:[B

    invoke-virtual {v0, p1, p3, p4}, Landroid/net/wifi/WifiConfiguration;->setDppConnectionKeys([B[B[B)V

    .line 592
    :cond_70
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    const/16 p3, 0x3f2

    .line 593
    invoke-virtual {p1, p3}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/WifiConfiguration;->creatorName:Ljava/lang/String;

    .line 594
    iput p2, v0, Landroid/net/wifi/WifiConfiguration;->status:I

    .line 596
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object p0

    invoke-interface {p0, v0, p6}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onSuccessConfigReceived(Landroid/net/wifi/WifiConfiguration;Z)V

    return-void
.end method

.method protected static supplicantAidlStateToFrameworkState(I)Landroid/net/wifi/SupplicantState;
    .registers 2

    packed-switch p0, :pswitch_data_28

    .line 169
    const-string v0, "Invalid state: "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return-object p0

    .line 167
    :pswitch_a
    sget-object p0, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 165
    :pswitch_d
    sget-object p0, Landroid/net/wifi/SupplicantState;->GROUP_HANDSHAKE:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 163
    :pswitch_10
    sget-object p0, Landroid/net/wifi/SupplicantState;->FOUR_WAY_HANDSHAKE:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 161
    :pswitch_13
    sget-object p0, Landroid/net/wifi/SupplicantState;->ASSOCIATED:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 159
    :pswitch_16
    sget-object p0, Landroid/net/wifi/SupplicantState;->ASSOCIATING:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 157
    :pswitch_19
    sget-object p0, Landroid/net/wifi/SupplicantState;->AUTHENTICATING:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 155
    :pswitch_1c
    sget-object p0, Landroid/net/wifi/SupplicantState;->SCANNING:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 153
    :pswitch_1f
    sget-object p0, Landroid/net/wifi/SupplicantState;->INACTIVE:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 151
    :pswitch_22
    sget-object p0, Landroid/net/wifi/SupplicantState;->INTERFACE_DISABLED:Landroid/net/wifi/SupplicantState;

    return-object p0

    .line 149
    :pswitch_25
    sget-object p0, Landroid/net/wifi/SupplicantState;->DISCONNECTED:Landroid/net/wifi/SupplicantState;

    return-object p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_19
        :pswitch_16
        :pswitch_13
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 1479
    const-string p0, "b6b6f91847316363ec67aa204f584aa141692277"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public onAnqpQueryDone([BLcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;Lcom/android/wifi/x/android/hardware/wifi/supplicant/Hs20AnqpData;)V
    .registers 8

    .line 278
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 279
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onAnqpQueryDone"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 280
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 281
    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPVenueName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v3, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->venueName:[B

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 282
    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPRoamingConsortium:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v3, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->roamingConsortium:[B

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 283
    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPIPAddrAvailability:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v3, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->ipAddrTypeAvailability:[B

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 284
    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPNAIRealm:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v3, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->naiRealm:[B

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 285
    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQP3GPPNetwork:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v3, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->anqp3gppCellularNetwork:[B

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 286
    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPDomName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v3, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->domainName:[B

    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 287
    sget-object v2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->ANQPVenueUrl:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object p2, p2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AnqpData;->venueUrl:[B

    invoke-direct {p0, v1, v2, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 288
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSFriendlyName:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v2, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/Hs20AnqpData;->operatorFriendlyName:[B

    invoke-direct {p0, v1, p2, v2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 289
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSWANMetrics:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v2, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/Hs20AnqpData;->wanMetrics:[B

    invoke-direct {p0, v1, p2, v2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 290
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSConnCapability:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object v2, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/Hs20AnqpData;->connectionCapability:[B

    invoke-direct {p0, v1, p2, v2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 291
    sget-object p2, Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;->HSOSUProviders:Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;

    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/supplicant/Hs20AnqpData;->osuProvidersList:[B

    invoke-direct {p0, v1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->addAnqpElementToMap(Ljava/util/Map;Lcom/android/server/wifi/hotspot2/anqp/Constants$ANQPElementType;[B)V

    .line 292
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    new-instance p3, Lcom/android/server/wifi/hotspot2/AnqpEvent;

    .line 293
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-direct {p3, v2, v3, v1}, Lcom/android/server/wifi/hotspot2/AnqpEvent;-><init>(JLjava/util/Map;)V

    .line 292
    invoke-virtual {p2, p0, p3}, Lcom/android/server/wifi/WifiMonitor;->broadcastAnqpDoneEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/AnqpEvent;)V

    .line 294
    monitor-exit v0

    return-void

    :catchall_72
    move-exception p0

    monitor-exit v0
    :try_end_74
    .catchall {:try_start_3 .. :try_end_74} :catchall_72

    throw p0
.end method

.method public onAssociationRejected(Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;)V
    .registers 6

    .line 428
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 429
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onAssociationRejected"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 430
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->statusCode:I

    invoke-static {v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkStatusCode(I)I

    move-result v1

    iput v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->statusCode:I

    .line 431
    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->mboAssocDisallowedReason:B

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkMboAssocDisallowedReasonCode(B)B

    move-result v1

    iput-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->mboAssocDisallowedReason:B

    .line 433
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->ssid:[B

    .line 434
    invoke-static {v2}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 433
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    .line 434
    invoke-virtual {v1}, Landroid/net/wifi/WifiSsid;->getBytes()[B

    move-result-object v1

    iput-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;->ssid:[B

    .line 435
    new-instance v1, Lcom/android/server/wifi/AssocRejectEventInfo;

    invoke-direct {v1, p1}, Lcom/android/server/wifi/AssocRejectEventInfo;-><init>(Lcom/android/wifi/x/android/hardware/wifi/supplicant/AssociationRejectionData;)V

    .line 436
    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->handleAssocRejectEvent(Lcom/android/server/wifi/AssocRejectEventInfo;)V

    .line 437
    monitor-exit v0

    return-void

    :catchall_38
    move-exception p0

    monitor-exit v0
    :try_end_3a
    .catchall {:try_start_3 .. :try_end_3a} :catchall_38

    throw p0
.end method

.method public onAuthenticationTimeout([B)V
    .registers 11

    .line 442
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 443
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onAuthenticationTimeout"

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 444
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 445
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_4a

    .line 447
    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-nez v2, :cond_24

    .line 448
    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForWapiPskNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_4a

    goto :goto_24

    :catchall_21
    move-exception v0

    move-object p0, v0

    goto :goto_5b

    .line 449
    :cond_24
    :goto_24
    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration;->getNetworkSelectionStatus()Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiConfiguration$NetworkSelectionStatus;->hasEverConnected()Z

    move-result v0

    if-nez v0, :cond_4a

    iget v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStateBeforeDisconnect:I

    const/4 v2, 0x7

    if-ne v0, v2, :cond_4a

    .line 455
    const-string v0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string v2, "EAPOL H/S failed in first connect attempt. Possibly a wrong password"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 456
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 458
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v8

    const/4 v5, 0x2

    const/4 v6, -0x1

    .line 456
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    goto :goto_59

    .line 460
    :cond_4a
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 462
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v7

    const/4 v4, 0x1

    const/4 v5, -0x1

    .line 460
    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    .line 464
    :goto_59
    monitor-exit v1

    return-void

    :goto_5b
    monitor-exit v1
    :try_end_5c
    .catchall {:try_start_3 .. :try_end_5c} :catchall_21

    throw p0
.end method

.method public onAuxiliarySupplicantEvent(I[BLjava/lang/String;)V
    .registers 8

    .line 1462
    const-string v0, "onAuxiliarySupplicantEvent event="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1464
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halAuxiliaryEventToFrameworkSupplicantEventCode(I)I

    move-result p1

    .line 1465
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_29

    const/4 v0, -0x1

    if-eq p1, v0, :cond_32

    .line 1468
    :try_start_1d
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 1469
    invoke-static {p2}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p2

    .line 1468
    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuxiliarySupplicantEvent(Ljava/lang/String;ILandroid/net/MacAddress;Ljava/lang/String;)V
    :try_end_28
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1d .. :try_end_28} :catch_2b
    .catchall {:try_start_1d .. :try_end_28} :catchall_29

    goto :goto_32

    :catchall_29
    move-exception p0

    goto :goto_34

    .line 1471
    :catch_2b
    :try_start_2b
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "Invalid bssid received"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1474
    :cond_32
    :goto_32
    monitor-exit v1

    return-void

    :goto_34
    monitor-exit v1
    :try_end_35
    .catchall {:try_start_2b .. :try_end_35} :catchall_29

    throw p0
.end method

.method public onBssFrequencyChanged(I)V
    .registers 6

    .line 1535
    const-string v0, "onBssFrequencyChanged: frequency "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1536
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 1537
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastBssFrequencyChanged(Ljava/lang/String;I)V

    .line 1538
    monitor-exit v1

    return-void

    :catchall_1f
    move-exception p0

    monitor-exit v1
    :try_end_21
    .catchall {:try_start_5 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method public onBssTmHandlingDone(Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;)V
    .registers 5

    .line 1390
    new-instance v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;

    invoke-direct {v0}, Lcom/android/server/wifi/MboOceController$BtmFrameData;-><init>()V

    .line 1392
    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;->status:B

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkBtmResponseStatus(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mStatus:I

    .line 1393
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;->flags:I

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkBssTmDataFlagsMask(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBssTmDataFlagsMask:I

    .line 1394
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;->assocRetryDelayMs:I

    int-to-long v1, v1

    iput-wide v1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mBlockListDurationMs:J

    .line 1395
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;->flags:I

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_28

    .line 1396
    iget-byte v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;->mboTransitionReason:B

    invoke-direct {p0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkMboTransitionReason(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mTransitionReason:I

    .line 1399
    :cond_28
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;->flags:I

    and-int/lit16 v1, v1, 0x80

    if-eqz v1, :cond_36

    .line 1401
    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/BssTmData;->mboCellPreference:I

    .line 1402
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkMboCellularDataConnectionPreference(I)I

    move-result p1

    iput p1, v0, Lcom/android/server/wifi/MboOceController$BtmFrameData;->mCellPreference:I

    .line 1404
    :cond_36
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v1, "onBssTmHandlingDone: Handle BTM handling event"

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 1406
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/WifiMonitor;->broadcastBssTmHandlingDoneEvent(Ljava/lang/String;Lcom/android/server/wifi/MboOceController$BtmFrameData;)V

    return-void
.end method

.method public onBssidChanged(B[B)V
    .registers 6

    .line 469
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 470
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onBssidChanged"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    if-nez p1, :cond_1a

    .line 472
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 473
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    .line 472
    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/WifiMonitor;->broadcastTargetBssidEvent(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_28

    :catchall_18
    move-exception p0

    goto :goto_2a

    :cond_1a
    const/4 v1, 0x1

    if-ne p1, v1, :cond_28

    .line 475
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 476
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    .line 475
    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/WifiMonitor;->broadcastAssociatedBssidEvent(Ljava/lang/String;Ljava/lang/String;)V

    .line 478
    :cond_28
    :goto_28
    monitor-exit v0

    return-void

    :goto_2a
    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_18

    throw p0
.end method

.method public onDisconnected([BZI)V
    .registers 17

    move/from16 v0, p3

    .line 332
    const-string v1, "Flushing PMK cache for config id: "

    const-string v3, "onDisconnected state="

    iget-object v6, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 333
    :try_start_9
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v5, "onDisconnected"

    invoke-virtual {v4, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 334
    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->isVerboseLoggingEnabled()Z

    move-result v4

    if-eqz v4, :cond_40

    .line 335
    const-string v4, "SupplicantStaIfaceCallbackAidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStateBeforeDisconnect:I

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " locallyGenerated="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v3, " reasonCode="

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_40

    :catchall_3c
    move-exception v0

    move-object p0, v0

    goto/16 :goto_bd

    .line 339
    :cond_40
    :goto_40
    invoke-direct {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkReasonCode(I)I

    move-result v3

    .line 340
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 341
    invoke-virtual {v0, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getCurrentNetworkLocalConfig(Ljava/lang/String;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-eqz v0, :cond_ad

    const/4 v4, 0x2

    if-ne v3, v4, :cond_70

    .line 344
    const-string v4, "SupplicantStaIfaceCallbackAidlImpl"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " because previous authentication is not valid."

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 347
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget v4, v0, Landroid/net/wifi/WifiConfiguration;->networkId:I

    invoke-virtual {v1, v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->removePmkCacheEntry(I)V

    .line 349
    :cond_70
    iget v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStateBeforeDisconnect:I

    const/4 v4, 0x7

    if-ne v1, v4, :cond_8b

    .line 350
    invoke-static {v0, p2, v3}, Lcom/android/server/wifi/util/NativeUtil;->isEapol4WayHandshakeFailureDueToWrongPassword(Landroid/net/wifi/WifiConfiguration;ZI)Z

    move-result v1

    if-eqz v1, :cond_8b

    .line 352
    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v11, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 354
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v12

    const/4 v9, 0x2

    const/4 v10, -0x1

    .line 352
    invoke-virtual/range {v7 .. v12}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    goto :goto_ad

    .line 355
    :cond_8b
    iget v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStateBeforeDisconnect:I

    const/4 v4, 0x6

    if-ne v1, v4, :cond_ad

    .line 356
    invoke-static {v0}, Lcom/android/server/wifi/WifiConfigurationUtil;->isConfigForEnterpriseNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-eqz v1, :cond_ad

    iget-object v0, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    .line 357
    invoke-virtual {v0}, Landroid/net/wifi/WifiEnterpriseConfig;->isTrustOnFirstUseEnabled()Z

    move-result v0

    if-nez v0, :cond_ad

    .line 358
    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v8, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v11, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 360
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v12

    const/4 v9, 0x3

    const/4 v10, -0x1

    .line 358
    invoke-virtual/range {v7 .. v12}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V

    .line 363
    :cond_ad
    :goto_ad
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 365
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v5

    move v2, p2

    .line 363
    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkDisconnectionEvent(Ljava/lang/String;ZILjava/lang/String;Ljava/lang/String;)V

    .line 366
    monitor-exit v6

    return-void

    :goto_bd
    monitor-exit v6
    :try_end_be
    .catchall {:try_start_9 .. :try_end_be} :catchall_3c

    throw p0
.end method

.method public onDppConfigReceived(Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;)V
    .registers 9

    .line 547
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;->ssid:[B

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;->password:Ljava/lang/String;

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;->psk:[B

    iget v4, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;->securityAkm:I

    iget-object v5, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;->dppConnectionKeys:Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;

    iget-boolean v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/DppConfigurationData;->connStatusRequested:Z

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->processDppConfigReceivedEvent([BLjava/lang/String;[BILcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;Z)V

    return-void
.end method

.method public onDppConnectionStatusResultSent(I)V
    .registers 3

    .line 612
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 613
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object p0

    invoke-interface {p0, p1}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onConnectionStatusResultSent(I)V

    return-void

    .line 615
    :cond_12
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "onConnectionStatusResultSent callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDppFailure(ILjava/lang/String;Ljava/lang/String;[C)V
    .registers 8

    .line 631
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_27

    if-eqz p4, :cond_18

    .line 636
    array-length v0, p4

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 638
    :goto_e
    array-length v2, p4

    if-ge v1, v2, :cond_19

    .line 639
    aget-char v2, p4, v1

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    :cond_18
    const/4 v0, 0x0

    .line 642
    :cond_19
    iget-object p4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object p4

    .line 643
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkDppFailureCode(I)I

    move-result p0

    .line 642
    invoke-interface {p4, p0, p2, p3, v0}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onFailure(ILjava/lang/String;Ljava/lang/String;[I)V

    return-void

    .line 645
    :cond_27
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "onDppFailure callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDppProgress(I)V
    .registers 3

    .line 622
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 623
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkDppProgressCode(I)I

    move-result p0

    invoke-interface {v0, p0}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onProgress(I)V

    return-void

    .line 625
    :cond_16
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "onDppProgress callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDppSuccess(I)V
    .registers 3

    .line 682
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 683
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkDppEventType(I)I

    move-result p0

    invoke-interface {v0, p0}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onSuccess(I)V

    return-void

    .line 685
    :cond_16
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "onDppSuccess callback is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onDppSuccessConfigReceived([BLjava/lang/String;[BILcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;)V
    .registers 13

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    .line 541
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->processDppConfigReceivedEvent([BLjava/lang/String;[BILcom/android/wifi/x/android/hardware/wifi/supplicant/DppConnectionKeys;Z)V

    return-void
.end method

.method public onDppSuccessConfigSent()V
    .registers 2

    .line 602
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 603
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    invoke-virtual {p0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getDppCallback()Lcom/android/server/wifi/WifiNative$DppEventCallback;

    move-result-object p0

    const/4 v0, 0x0

    invoke-interface {p0, v0}, Lcom/android/server/wifi/WifiNative$DppEventCallback;->onSuccess(I)V

    return-void

    .line 606
    :cond_13
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string v0, "onSuccessConfigSent callback is null"

    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onEapFailure([BI)V
    .registers 12

    .line 483
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 484
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onEapFailure"

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_1a

    .line 486
    :try_start_a
    iget-object v3, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v4, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mCurrentSsid:Ljava/lang/String;

    .line 488
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v8

    const/4 v5, 0x3

    move v6, p2

    .line 486
    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wifi/WifiMonitor;->broadcastAuthenticationFailureEvent(Ljava/lang/String;IILjava/lang/String;Landroid/net/MacAddress;)V
    :try_end_19
    .catch Ljava/lang/IllegalArgumentException; {:try_start_a .. :try_end_19} :catch_1d
    .catchall {:try_start_a .. :try_end_19} :catchall_1a

    goto :goto_24

    :catchall_1a
    move-exception v0

    move-object p0, v0

    goto :goto_26

    .line 490
    :catch_1d
    :try_start_1d
    const-string p0, "SupplicantStaIfaceCallbackAidlImpl"

    const-string p1, "Invalid bssid received"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 492
    :goto_24
    monitor-exit v1

    return-void

    :goto_26
    monitor-exit v1
    :try_end_27
    .catchall {:try_start_1d .. :try_end_27} :catchall_1a

    throw p0
.end method

.method public onExtRadioWorkStart(I)V
    .registers 3

    .line 526
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 527
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v0, "onExtRadioWorkStart"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 528
    monitor-exit p1

    return-void

    :catchall_c
    move-exception p0

    monitor-exit p1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public onExtRadioWorkTimeout(I)V
    .registers 3

    .line 533
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 534
    :try_start_3
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v0, "onExtRadioWorkTimeout"

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 535
    monitor-exit p1

    return-void

    :catchall_c
    move-exception p0

    monitor-exit p1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw p0
.end method

.method public onHs20DeauthImminentNotice([BIILjava/lang/String;)V
    .registers 9

    .line 321
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 322
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onHs20DeauthImminentNotice"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 323
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 325
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    const/4 p1, 0x1

    if-ne p2, p1, :cond_1a

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x0

    :goto_1b
    invoke-static {v2, v3, p4, p1, p3}, Lcom/android/server/wifi/hotspot2/WnmData;->createDeauthImminentEvent(JLjava/lang/String;ZI)Lcom/android/server/wifi/hotspot2/WnmData;

    move-result-object p1

    .line 323
    invoke-virtual {v1, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastWnmEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/WnmData;)V

    .line 327
    monitor-exit v0

    return-void

    :catchall_24
    move-exception p0

    monitor-exit v0
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_24

    throw p0
.end method

.method public onHs20IconQueryDone([BLjava/lang/String;[B)V
    .registers 12

    .line 299
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 300
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onHs20IconQueryDone"

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 301
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    new-instance v2, Lcom/android/server/wifi/hotspot2/IconEvent;

    .line 303
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    array-length v6, p3

    move-object v5, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/hotspot2/IconEvent;-><init>(JLjava/lang/String;I[B)V

    .line 301
    invoke-virtual {v0, p0, v2}, Lcom/android/server/wifi/WifiMonitor;->broadcastIconDoneEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/IconEvent;)V

    .line 304
    monitor-exit v1

    return-void

    :catchall_23
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_26
    .catchall {:try_start_3 .. :try_end_26} :catchall_23

    throw p0
.end method

.method public onHs20SubscriptionRemediation([BBLjava/lang/String;)V
    .registers 8

    .line 309
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 310
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onHs20SubscriptionRemediation"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 311
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 313
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3, p3, p2}, Lcom/android/server/wifi/hotspot2/WnmData;->createRemediationEvent(JLjava/lang/String;I)Lcom/android/server/wifi/hotspot2/WnmData;

    move-result-object p1

    .line 311
    invoke-virtual {v1, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastWnmEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/WnmData;)V

    .line 315
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method public onHs20TermsAndConditionsAcceptanceRequestedNotification([BLjava/lang/String;)V
    .registers 7

    .line 1412
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1413
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onHs20TermsAndConditionsAcceptanceRequestedNotification"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 1414
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 1416
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressToLong([B)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    .line 1415
    invoke-static {v2, v3, p2}, Lcom/android/server/wifi/hotspot2/WnmData;->createTermsAndConditionsAccetanceRequiredEvent(JLjava/lang/String;)Lcom/android/server/wifi/hotspot2/WnmData;

    move-result-object p1

    .line 1414
    invoke-virtual {v1, p0, p1}, Lcom/android/server/wifi/WifiMonitor;->broadcastWnmEvent(Ljava/lang/String;Lcom/android/server/wifi/hotspot2/WnmData;)V

    .line 1417
    monitor-exit v0

    return-void

    :catchall_1f
    move-exception p0

    monitor-exit v0
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_1f

    throw p0
.end method

.method public onMloLinksInfoChanged(I)V
    .registers 6

    .line 1516
    const-string v0, "onMloLinksInfoChanged: reason "

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1517
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1518
    invoke-static {p1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1519
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->getMloLinksInfoChangedReasonStr(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1517
    invoke-virtual {v2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 1520
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 1521
    invoke-direct {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->convertMloLinkInfoChangedReason(I)Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;

    move-result-object p0

    .line 1520
    invoke-virtual {v0, v2, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastMloLinksInfoChanged(Ljava/lang/String;Lcom/android/server/wifi/WifiMonitor$MloLinkInfoChangeReason;)V

    .line 1522
    monitor-exit v1

    return-void

    :catchall_38
    move-exception p0

    monitor-exit v1
    :try_end_3a
    .catchall {:try_start_5 .. :try_end_3a} :catchall_38

    throw p0
.end method

.method public onNetworkAdded(I)V
    .registers 5

    .line 129
    const-string v0, "onNetworkAdded id="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 130
    :try_start_5
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 131
    monitor-exit v1

    return-void

    :catchall_18
    move-exception p0

    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_5 .. :try_end_1a} :catchall_18

    throw p0
.end method

.method public onNetworkNotFound([B)V
    .registers 5

    .line 1422
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v1, "onNetworkNotFoundNotification"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 1423
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->shouldIgnoreNetworkNotFound(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    goto :goto_1c

    .line 1426
    :cond_12
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->connectToFallbackSsid(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1d

    :goto_1c
    return-void

    .line 1429
    :cond_1d
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 1431
    invoke-static {p1}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    .line 1430
    invoke-virtual {v2, p1, p0}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidForStaIface(Landroid/net/wifi/WifiSsid;Ljava/lang/String;)Landroid/net/wifi/WifiSsid;

    move-result-object p0

    .line 1431
    invoke-virtual {p0}, Landroid/net/wifi/WifiSsid;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1429
    invoke-virtual {v0, v1, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastNetworkNotFoundEvent(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onNetworkRemoved(I)V
    .registers 6

    .line 136
    const-string v0, "onNetworkRemoved id="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 137
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    const/4 p1, 0x2

    .line 139
    iput p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStateBeforeDisconnect:I

    .line 140
    monitor-exit v1

    return-void

    :catchall_1b
    move-exception p0

    monitor-exit v1
    :try_end_1d
    .catchall {:try_start_5 .. :try_end_1d} :catchall_1b

    throw p0
.end method

.method public onPmkCacheAdded(J[B)V
    .registers 5

    const/4 v0, 0x0

    .line 651
    invoke-direct {p0, v0, p1, p2, p3}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->handlePmkSaCacheAddedEvent([BJ[B)V

    return-void
.end method

.method public onPmkSaCacheAdded(Lcom/android/wifi/x/android/hardware/wifi/supplicant/PmkSaCacheData;)V
    .registers 5

    .line 656
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PmkSaCacheData;->bssid:[B

    iget-wide v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PmkSaCacheData;->expirationTimeInSec:J

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/PmkSaCacheData;->serializedEntry:[B

    invoke-direct {p0, v0, v1, v2, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->handlePmkSaCacheAddedEvent([BJ[B)V

    return-void
.end method

.method public onQosPolicyRequest(I[Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;)V
    .registers 8

    .line 1444
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1445
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onQosPolicyRequest"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 1447
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p2, :cond_23

    .line 1449
    array-length v2, p2

    const/4 v3, 0x0

    :goto_13
    if-ge v3, v2, :cond_23

    aget-object v4, p2, v3

    .line 1451
    invoke-static {v4}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->halToFrameworkQosPolicy(Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyData;)Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyRequest;

    move-result-object v4

    .line 1450
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    :catchall_21
    move-exception p0

    goto :goto_2c

    .line 1454
    :cond_23
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {p2, p0, p1, v1}, Lcom/android/server/wifi/WifiMonitor;->broadcastQosPolicyRequestEvent(Ljava/lang/String;ILjava/util/List;)V

    .line 1456
    monitor-exit v0

    return-void

    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_21

    throw p0
.end method

.method public onQosPolicyReset()V
    .registers 4

    .line 1436
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1437
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onQosPolicyReset"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 1438
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastQosPolicyResetEvent(Ljava/lang/String;)V

    .line 1439
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public onQosPolicyResponseForScs([Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsResponseStatus;)V
    .registers 10

    .line 1576
    const-string v0, "onQosPolicyResponseForScs: size="

    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1577
    :try_start_5
    iget-object v2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v0, p1

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 1579
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    .line 1580
    invoke-virtual {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->getQosScsResponseCallback()Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;

    move-result-object v0

    if-nez v0, :cond_23

    .line 1581
    monitor-exit v1

    return-void

    :catchall_21
    move-exception p0

    goto :goto_48

    .line 1583
    :cond_23
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1584
    array-length v3, p1

    const/4 v4, 0x0

    :goto_2a
    if-ge v4, v3, :cond_41

    aget-object v5, p1, v4

    .line 1585
    new-instance v6, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;

    iget-byte v7, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsResponseStatus;->policyId:B

    iget v5, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/QosPolicyScsResponseStatus;->qosPolicyScsResponseStatusCode:I

    .line 1587
    invoke-static {v5}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->halToFrameworkQosPolicyScsResponseStatusCode(I)I

    move-result v5

    invoke-direct {v6, v7, v5}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosPolicyStatus;-><init>(II)V

    .line 1585
    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2a

    .line 1590
    :cond_41
    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-interface {v0, p0, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHal$QosScsResponseCallback;->onApResponse(Ljava/lang/String;Ljava/util/List;)V

    .line 1591
    monitor-exit v1

    return-void

    :goto_48
    monitor-exit v1
    :try_end_49
    .catchall {:try_start_5 .. :try_end_49} :catchall_21

    throw p0
.end method

.method public onStateChanged(I[BI[BZ)V
    .registers 14

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    .line 176
    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->handleSupplicantStateChangedEvent(I[BI[BZII)V

    return-void
.end method

.method public onSupplicantStateChanged(Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;)V
    .registers 10

    .line 181
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;->newState:I

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;->bssid:[B

    iget v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;->id:I

    iget-object v4, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;->ssid:[B

    iget-boolean v5, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;->filsHlpSent:Z

    iget v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;->keyMgmtMask:I

    iget v7, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/SupplicantStateChangeData;->frequencyMhz:I

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->handleSupplicantStateChangedEvent(I[BI[BZII)V

    return-void
.end method

.method public onUsdMessageReceived(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;)V
    .registers 4

    .line 851
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdMessageInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onUsdPublishConfigFailed(II)V
    .registers 5

    .line 713
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onUsdPublishReplied(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V
    .registers 4

    .line 783
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onUsdPublishStarted(II)V
    .registers 5

    .line 691
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onUsdPublishTerminated(II)V
    .registers 5

    .line 737
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onUsdServiceDiscovered(Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V
    .registers 4

    .line 796
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;Lcom/android/wifi/x/android/hardware/wifi/supplicant/UsdServiceDiscoveryInfo;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onUsdSubscribeConfigFailed(II)V
    .registers 5

    .line 725
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onUsdSubscribeStarted(II)V
    .registers 5

    .line 702
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onUsdSubscribeTerminated(II)V
    .registers 5

    .line 771
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mEventHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;II)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onWpsEventFail([BII)V
    .registers 6

    .line 505
    iget-object p1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter p1

    .line 506
    :try_start_3
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v1, "onWpsEventFail"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    const/16 v0, 0x10

    if-ne p2, v0, :cond_1a

    if-nez p3, :cond_1a

    .line 509
    iget-object p2, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {p2, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastWpsTimeoutEvent(Ljava/lang/String;)V

    goto :goto_21

    :catchall_18
    move-exception p0

    goto :goto_23

    .line 511
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v0, p0, p2, p3}, Lcom/android/server/wifi/WifiMonitor;->broadcastWpsFailEvent(Ljava/lang/String;II)V

    .line 513
    :goto_21
    monitor-exit p1

    return-void

    :goto_23
    monitor-exit p1
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_18

    throw p0
.end method

.method public onWpsEventPbcOverlap()V
    .registers 4

    .line 518
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 519
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onWpsEventPbcOverlap"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 520
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastWpsOverlapEvent(Ljava/lang/String;)V

    .line 521
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public onWpsEventSuccess()V
    .registers 4

    .line 497
    iget-object v0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 498
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mStaIfaceHal:Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;

    const-string v2, "onWpsEventSuccess"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/SupplicantStaIfaceHalAidlBase;->logCallback(Ljava/lang/String;)V

    .line 499
    iget-object v1, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mWifiMonitor:Lcom/android/server/wifi/WifiMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/SupplicantStaIfaceCallbackAidlImpl;->mIfaceName:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/WifiMonitor;->broadcastWpsSuccessEvent(Ljava/lang/String;)V

    .line 500
    monitor-exit v0

    return-void

    :catchall_13
    move-exception p0

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_13

    throw p0
.end method
