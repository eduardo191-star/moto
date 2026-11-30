.class public abstract Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback$Stub;
.source "SupplicantP2pIfaceCallbackHidlImpl.java"


# static fields
.field private static sVerboseLoggingEnabled:Z = true


# instance fields
.field private final mInterface:Ljava/lang/String;

.field private final mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

.field private final mP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pMonitor;)V
    .registers 4

    .line 53
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/V1_0/ISupplicantP2pIfaceCallback$Stub;-><init>()V

    .line 54
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mP2pIfaceHal:Lcom/android/server/wifi/p2p/SupplicantP2pIfaceHalHidlImpl;

    .line 55
    iput-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    .line 56
    iput-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    return-void
.end method

.method private convertHalProvDiscStatusToFrameworkStatus(I)I
    .registers 2

    .line 0
    if-eqz p1, :cond_10

    const/4 p0, 0x1

    if-eq p1, p0, :cond_f

    const/4 p0, 0x2

    if-eq p1, p0, :cond_f

    const/4 p0, 0x3

    if-eq p1, p0, :cond_f

    const/4 p0, 0x4

    if-eq p1, p0, :cond_f

    const/4 p0, 0x5

    :cond_f
    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method private createStaEventDevice([B[B)Landroid/net/wifi/p2p/WifiP2pDevice;
    .registers 4

    .line 494
    new-instance p0, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p0}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 498
    sget-object v0, Lcom/android/server/wifi/util/NativeUtil;->ANY_MAC_BYTES:[B

    invoke-static {v0, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_f

    :cond_e
    move-object p2, p1

    .line 504
    :goto_f
    :try_start_f
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 505
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/wifi/p2p/WifiP2pDevice;->setInterfaceMacAddress(Landroid/net/MacAddress;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1c} :catch_1d

    return-object p0

    :catch_1d
    move-exception p0

    .line 507
    const-string p1, "SupplicantP2pIfaceCallbackImpl"

    const-string p2, "Could not decode MAC address"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static enableVerboseLogging(ZZ)V
    .registers 2

    .line 63
    sput-boolean p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->sVerboseLoggingEnabled:Z

    return-void
.end method

.method private static halStatusToP2pStatus(I)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;
    .registers 2

    .line 546
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->UNKNOWN:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    packed-switch p0, :pswitch_data_2a

    return-object v0

    .line 595
    :pswitch_6
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->REJECTED_BY_USER:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 591
    :pswitch_9
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->INCOMPATIBLE_PROVISIONING_METHOD:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 587
    :pswitch_c
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->BOTH_GO_INTENT_15:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 583
    :pswitch_f
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->UNKNOWN_P2P_GROUP:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 579
    :pswitch_12
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->NO_COMMON_CHANNEL:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 575
    :pswitch_15
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->PREVIOUS_PROTOCOL_ERROR:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 571
    :pswitch_18
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->UNABLE_TO_ACCOMMODATE_REQUEST:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 567
    :pswitch_1b
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->INVALID_PARAMETER:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 563
    :pswitch_1e
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->LIMIT_REACHED:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 559
    :pswitch_21
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->INCOMPATIBLE_PARAMETERS:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 555
    :pswitch_24
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->INFORMATION_IS_CURRENTLY_UNAVAILABLE:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 551
    :pswitch_27
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->SUCCESS:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    :pswitch_data_2a
    .packed-switch 0x0
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
        :pswitch_15
        :pswitch_12
        :pswitch_f
        :pswitch_c
        :pswitch_9
        :pswitch_6
        :pswitch_27
    .end packed-switch
.end method

.method protected static logd(Ljava/lang/String;)V
    .registers 3

    .line 67
    sget-boolean v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->sVerboseLoggingEnabled:Z

    if-eqz v0, :cond_a

    const-string v0, "SupplicantP2pIfaceCallbackImpl"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    return-void
.end method


# virtual methods
.method public onDeviceFound([B[B[BLjava/lang/String;SBI[B)V
    .registers 10

    .line 109
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 110
    iput-object p4, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    .line 111
    const-string v0, "SupplicantP2pIfaceCallbackImpl"

    if-nez p4, :cond_11

    .line 112
    const-string p0, "Missing device name."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 117
    :cond_11
    :try_start_11
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_17} :catch_83

    .line 124
    :try_start_17
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->wpsDevTypeStringFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->primaryDeviceType:Ljava/lang/String;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1d} :catch_7c

    .line 130
    iput p6, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceCapability:I

    .line 131
    iput p7, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->groupCapability:I

    .line 132
    iput p5, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wpsConfigMethodsSupported:I

    const/4 p2, 0x3

    .line 133
    iput p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    if-eqz p8, :cond_59

    .line 135
    array-length p3, p8

    const/4 p4, 0x6

    if-lt p3, p4, :cond_59

    .line 136
    new-instance p3, Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    const/4 p4, 0x0

    aget-byte p4, p8, p4

    and-int/lit16 p4, p4, 0xff

    shl-int/lit8 p4, p4, 0x8

    const/4 p5, 0x1

    aget-byte p5, p8, p5

    and-int/lit16 p5, p5, 0xff

    add-int/2addr p4, p5

    const/4 p5, 0x2

    aget-byte p5, p8, p5

    and-int/lit16 p5, p5, 0xff

    shl-int/lit8 p5, p5, 0x8

    aget-byte p2, p8, p2

    and-int/lit16 p2, p2, 0xff

    add-int/2addr p5, p2

    const/4 p2, 0x4

    aget-byte p2, p8, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    const/4 p6, 0x5

    aget-byte p6, p8, p6

    and-int/lit16 p6, p6, 0xff

    add-int/2addr p2, p6

    invoke-direct {p3, p4, p5, p2}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;-><init>(III)V

    iput-object p3, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    .line 142
    :cond_59
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Device discovered on "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 143
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pDeviceFound(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void

    :catch_7c
    move-exception p0

    .line 126
    const-string p1, "Could not encode device primary type."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_83
    move-exception p0

    .line 119
    const-string p1, "Could not decode device address."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onDeviceLost([B)V
    .registers 4

    .line 152
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 155
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_b} :catch_31

    const/4 p1, 0x4

    .line 161
    iput p1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    .line 163
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Device lost on "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 164
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pDeviceLost(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void

    :catch_31
    move-exception p0

    .line 157
    const-string p1, "SupplicantP2pIfaceCallbackImpl"

    const-string v0, "Could not decode device address."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onFindStopped()V
    .registers 3

    .line 172
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Search stopped on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 173
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pFindStopped(Ljava/lang/String;)V

    return-void
.end method

.method public onGoNegotiationCompleted(I)V
    .registers 4

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Group Owner negotiation completed with status: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 226
    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->halStatusToP2pStatus(I)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    move-result-object p1

    .line 228
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->SUCCESS:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    .line 231
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    if-ne p1, v0, :cond_21

    .line 229
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGoNegotiationSuccess(Ljava/lang/String;)V

    return-void

    .line 231
    :cond_21
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v1, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGoNegotiationFailure(Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;)V

    return-void
.end method

.method public onGoNegotiationRequest([BS)V
    .registers 6

    .line 185
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;-><init>()V

    .line 188
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_b} :catch_4b

    .line 194
    new-instance p1, Landroid/net/wifi/WpsInfo;

    invoke-direct {p1}, Landroid/net/wifi/WpsInfo;-><init>()V

    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    const/4 v1, 0x1

    if-eq p2, v1, :cond_26

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-eq p2, v1, :cond_23

    const/4 v1, 0x5

    if-eq p2, v1, :cond_1f

    .line 210
    iput v2, p1, Landroid/net/wifi/WpsInfo;->setup:I

    goto :goto_28

    :cond_1f
    const/4 p2, 0x2

    .line 206
    iput p2, p1, Landroid/net/wifi/WpsInfo;->setup:I

    goto :goto_28

    .line 202
    :cond_23
    iput v2, p1, Landroid/net/wifi/WpsInfo;->setup:I

    goto :goto_28

    .line 198
    :cond_26
    iput v1, p1, Landroid/net/wifi/WpsInfo;->setup:I

    .line 214
    :goto_28
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Group Owner negotiation initiated on "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 215
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGoNegotiationRequest(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pConfig;)V

    return-void

    :catch_4b
    move-exception p0

    .line 190
    const-string p1, "SupplicantP2pIfaceCallbackImpl"

    const-string p2, "Could not decode device address."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onGroupFormationFailure(Ljava/lang/String;)V
    .registers 4

    .line 252
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Group formation failed on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 253
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGroupFormationFailure(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onGroupFormationSuccess()V
    .registers 3

    .line 240
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Group formation successful on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 241
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGroupFormationSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onGroupRemoved(Ljava/lang/String;Z)V
    .registers 5

    if-nez p1, :cond_a

    .line 322
    const-string p0, "SupplicantP2pIfaceCallbackImpl"

    const-string p1, "Missing group name."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 326
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Group "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " removed from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 327
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>()V

    .line 328
    invoke-virtual {v0, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setInterface(Ljava/lang/String;)V

    .line 329
    invoke-virtual {v0, p2}, Landroid/net/wifi/p2p/WifiP2pGroup;->setIsGroupOwner(Z)V

    .line 330
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGroupRemoved(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void
.end method

.method public onGroupStarted(Ljava/lang/String;ZLjava/util/ArrayList;I[BLjava/lang/String;[BZ)V
    .registers 11

    .line 272
    const-string p5, "SupplicantP2pIfaceCallbackImpl"

    if-nez p1, :cond_a

    .line 273
    const-string p0, "Missing group interface name."

    invoke-static {p5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 277
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Group "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " started on "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 279
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>()V

    .line 280
    invoke-virtual {v0, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setInterface(Ljava/lang/String;)V

    .line 283
    :try_start_2d
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->encodeSsid(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p1

    .line 284
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkName(Ljava/lang/String;)V
    :try_end_38
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_38} :catch_69

    .line 290
    invoke-virtual {v0, p4}, Landroid/net/wifi/p2p/WifiP2pGroup;->setFrequency(I)V

    .line 291
    invoke-virtual {v0, p2}, Landroid/net/wifi/p2p/WifiP2pGroup;->setIsGroupOwner(Z)V

    .line 292
    invoke-virtual {v0, p6}, Landroid/net/wifi/p2p/WifiP2pGroup;->setPassphrase(Ljava/lang/String;)V

    if-eqz p8, :cond_48

    const/4 p1, -0x2

    .line 295
    invoke-virtual {v0, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkId(I)V

    goto :goto_4c

    :cond_48
    const/4 p1, -0x1

    .line 297
    invoke-virtual {v0, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkId(I)V

    .line 300
    :goto_4c
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 303
    :try_start_51
    invoke-static {p7}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_57} :catch_62

    .line 309
    invoke-virtual {v0, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setOwner(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 310
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGroupStarted(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void

    :catch_62
    move-exception p0

    .line 305
    const-string p1, "Could not decode Group Owner address."

    invoke-static {p5, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_69
    move-exception p0

    .line 286
    const-string p1, "Could not encode SSID."

    invoke-static {p5, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onInvitationReceived([B[B[BII)V
    .registers 6

    .line 345
    const-string p3, "SupplicantP2pIfaceCallbackImpl"

    new-instance p5, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {p5}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>()V

    .line 346
    invoke-virtual {p5, p4}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkId(I)V

    .line 348
    new-instance p4, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p4}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 351
    :try_start_f
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p4, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_15} :catch_50

    .line 357
    invoke-virtual {p5, p4}, Landroid/net/wifi/p2p/WifiP2pGroup;->addClient(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 359
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 362
    :try_start_1d
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_23} :catch_49

    .line 368
    invoke-virtual {p5, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setOwner(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 370
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Invitation received on "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 371
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p5}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pInvitationReceived(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void

    :catch_49
    move-exception p0

    .line 364
    const-string p1, "Could not decode Group Owner MAC address."

    invoke-static {p3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_50
    move-exception p0

    .line 353
    const-string p1, "Could not decode MAC address."

    invoke-static {p3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onInvitationResult([BI)V
    .registers 4

    .line 382
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invitation completed with status: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 383
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->halStatusToP2pStatus(I)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pInvitationResult(Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;)V

    return-void
.end method

.method public onNetworkAdded(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public onNetworkRemoved(I)V
    .registers 2

    .line 0
    return-void
.end method

.method public onProvisionDiscoveryCompleted([BZBSLjava/lang/String;)V
    .registers 9

    .line 416
    const-string v0, "SupplicantP2pIfaceCallbackImpl"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Provision discovery "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_e

    const-string v2, "request"

    goto :goto_10

    :cond_e
    const-string v2, "response"

    :goto_10
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for WPS Config method: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " status: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 420
    new-instance v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;

    invoke-direct {v1}, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;-><init>()V

    .line 421
    new-instance v2, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v2}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    iput-object v2, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 424
    :try_start_36
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_3c} :catch_3d

    goto :goto_48

    :catch_3d
    move-exception p1

    .line 426
    const-string v2, "Could not decode MAC address."

    invoke-static {v0, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 427
    iget-object p1, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    const/4 v2, 0x0

    iput-object v2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    :goto_48
    if-eqz p3, :cond_67

    .line 431
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Provision discovery failed, status code: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 432
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    .line 433
    invoke-direct {p0, p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->convertHalProvDiscStatusToFrameworkStatus(I)I

    move-result p0

    .line 432
    invoke-virtual {p1, p2, p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryFailure(Ljava/lang/String;ILandroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    .line 437
    :cond_67
    iget-object p1, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    iget-object p1, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_73

    goto/16 :goto_e8

    :cond_73
    and-int/lit16 p1, p4, 0x80

    if-eqz p1, :cond_8f

    if-eqz p2, :cond_84

    const/4 p1, 0x1

    .line 441
    iput p1, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 442
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryPbcRequest(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    goto :goto_e8

    :cond_84
    const/4 p1, 0x2

    .line 444
    iput p1, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 445
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryPbcResponse(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    goto :goto_e8

    :cond_8f
    const/4 p1, 0x4

    if-nez p2, :cond_a2

    and-int/lit16 p3, p4, 0x100

    if-eqz p3, :cond_a2

    .line 448
    iput p1, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 449
    iput-object p5, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->wpsPin:Ljava/lang/String;

    .line 450
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryShowPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    goto :goto_e8

    :cond_a2
    const/4 p3, 0x3

    if-nez p2, :cond_b5

    and-int/lit8 v2, p4, 0x8

    if-eqz v2, :cond_b5

    .line 452
    iput p3, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 453
    iput-object p5, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->wpsPin:Ljava/lang/String;

    .line 454
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryEnterPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    goto :goto_e8

    :cond_b5
    if-eqz p2, :cond_c7

    and-int/lit8 v2, p4, 0x8

    if-eqz v2, :cond_c7

    .line 456
    iput p1, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 457
    iput-object p5, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->wpsPin:Ljava/lang/String;

    .line 458
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryShowPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    goto :goto_e8

    :cond_c7
    if-eqz p2, :cond_d7

    and-int/lit16 p1, p4, 0x100

    if-eqz p1, :cond_d7

    .line 460
    iput p3, v1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 461
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryEnterPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    goto :goto_e8

    .line 463
    :cond_d7
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unsupported config methods: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_e8
    return-void
.end method

.method public onServiceDiscoveryResponse([BSLjava/util/ArrayList;)V
    .registers 5

    .line 480
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Service discovery response received on "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 482
    :try_start_13
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    .line 485
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p2

    .line 484
    invoke-static {p1, p2}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;->newInstance(Ljava/lang/String;[B)Ljava/util/List;

    move-result-object p1
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1f} :catch_27

    .line 490
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pServiceDiscoveryResponse(Ljava/lang/String;Ljava/util/List;)V

    return-void

    :catch_27
    move-exception p0

    .line 487
    const-string p1, "SupplicantP2pIfaceCallbackImpl"

    const-string p2, "Could not process service discovery response."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onStaAuthorized([B[B)V
    .registers 5

    .line 520
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "STA authorized on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 521
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->createStaEventDevice([B[B)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p1

    if-nez p1, :cond_1a

    return-void

    .line 525
    :cond_1a
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pApStaConnected(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void
.end method

.method public onStaDeauthorized([B[B)V
    .registers 5

    .line 536
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "STA deauthorized on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->logd(Ljava/lang/String;)V

    .line 537
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->createStaEventDevice([B[B)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p1

    if-nez p1, :cond_1a

    return-void

    .line 541
    :cond_1a
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackHidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pApStaDisconnected(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void
.end method
