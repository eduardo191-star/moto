.class public Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;
.super Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback$Stub;
.source "SupplicantP2pIfaceCallbackAidlImpl.java"


# static fields
.field private static sVerboseLoggingEnabled:Z = true


# instance fields
.field private final mInterface:Ljava/lang/String;

.field private final mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

.field private final mServiceVersion:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pMonitor;I)V
    .registers 4

    .line 85
    invoke-direct {p0}, Lcom/android/wifi/x/android/hardware/wifi/supplicant/ISupplicantP2pIfaceCallback$Stub;-><init>()V

    .line 86
    iput-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    .line 87
    iput-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    .line 88
    iput p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    return-void
.end method

.method private static convertAidlPairingBootstrappingMethodsToFramework(I)I
    .registers 3

    .line 0
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    and-int/lit8 v1, p0, 0x2

    if-eqz v1, :cond_d

    or-int/lit8 v0, v0, 0x2

    :cond_d
    and-int/lit8 v1, p0, 0x4

    if-eqz v1, :cond_13

    or-int/lit8 v0, v0, 0x4

    :cond_13
    and-int/lit8 v1, p0, 0x8

    if-eqz v1, :cond_19

    or-int/lit8 v0, v0, 0x8

    :cond_19
    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_20

    or-int/lit8 p0, v0, 0x10

    return p0

    :cond_20
    return v0
.end method

.method private convertHalKeyMgmtMaskToP2pGroupSecurityType(I)I
    .registers 3

    const/4 p0, 0x2

    if-ne p1, p0, :cond_5

    const/4 p0, 0x0

    return p0

    :cond_5
    const/16 v0, 0x400

    if-ne p1, v0, :cond_a

    return p0

    :cond_a
    and-int/lit16 p0, p1, 0x402

    const/16 v0, 0x402

    if-ne p0, v0, :cond_12

    const/4 p0, 0x1

    return p0

    .line 433
    :cond_12
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unknown Key management mask: "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceCallbackAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0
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

.method private createStaEventDevice([B[BLjava/net/InetAddress;)Landroid/net/wifi/p2p/WifiP2pDevice;
    .registers 5

    .line 881
    new-instance p0, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p0}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 885
    sget-object v0, Lcom/android/server/wifi/util/NativeUtil;->ANY_MAC_BYTES:[B

    invoke-static {v0, p2}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_f

    :cond_e
    move-object p2, p1

    .line 891
    :goto_f
    :try_start_f
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 892
    invoke-static {p1}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/net/wifi/p2p/WifiP2pDevice;->setInterfaceMacAddress(Landroid/net/MacAddress;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_1c} :catch_20

    .line 897
    invoke-virtual {p0, p3}, Landroid/net/wifi/p2p/WifiP2pDevice;->setIpAddress(Ljava/net/InetAddress;)V

    return-object p0

    :catch_20
    move-exception p0

    .line 894
    const-string p1, "SupplicantP2pIfaceCallbackAidlImpl"

    const-string p2, "Could not decode MAC address"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public static enableVerboseLogging(ZZ)V
    .registers 2

    .line 95
    sput-boolean p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->sVerboseLoggingEnabled:Z

    return-void
.end method

.method private static halStatusToP2pStatus(I)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;
    .registers 2

    .line 1280
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->UNKNOWN:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    packed-switch p0, :pswitch_data_2a

    return-object v0

    .line 1329
    :pswitch_6
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->REJECTED_BY_USER:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1325
    :pswitch_9
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->INCOMPATIBLE_PROVISIONING_METHOD:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1321
    :pswitch_c
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->BOTH_GO_INTENT_15:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1317
    :pswitch_f
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->UNKNOWN_P2P_GROUP:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1313
    :pswitch_12
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->NO_COMMON_CHANNEL:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1309
    :pswitch_15
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->PREVIOUS_PROTOCOL_ERROR:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1305
    :pswitch_18
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->UNABLE_TO_ACCOMMODATE_REQUEST:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1301
    :pswitch_1b
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->INVALID_PARAMETER:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1297
    :pswitch_1e
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->LIMIT_REACHED:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1293
    :pswitch_21
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->INCOMPATIBLE_PARAMETERS:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1289
    :pswitch_24
    sget-object p0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->INFORMATION_IS_CURRENTLY_UNAVAILABLE:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    return-object p0

    .line 1285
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

.method private handleDeviceFound([B[B[BLjava/lang/String;IBI[B[B[BLjava/util/List;ILandroid/net/wifi/p2p/WifiP2pDirInfo;)V
    .registers 16

    .line 1199
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 1200
    iput-object p4, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    .line 1201
    const-string v0, "SupplicantP2pIfaceCallbackAidlImpl"

    if-nez p4, :cond_11

    .line 1202
    const-string p0, "Missing device name."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1207
    :cond_11
    :try_start_11
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_17} :catch_112

    if-nez p12, :cond_27

    .line 1218
    :try_start_19
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->wpsDevTypeStringFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->primaryDeviceType:Ljava/lang/String;
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_1f} :catch_20

    goto :goto_27

    :catch_20
    move-exception p0

    .line 1221
    const-string p1, "Could not encode device primary type."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    .line 1226
    :cond_27
    :goto_27
    iput p6, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceCapability:I

    .line 1227
    iput p7, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->groupCapability:I

    .line 1228
    iput p5, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wpsConfigMethodsSupported:I

    const/4 p2, 0x3

    .line 1229
    iput p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    const/4 p3, 0x2

    const/4 p4, 0x1

    const/4 p5, 0x0

    if-eqz p8, :cond_63

    .line 1231
    array-length p6, p8

    const/4 p7, 0x6

    if-lt p6, p7, :cond_63

    .line 1232
    new-instance p6, Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    aget-byte p7, p8, p5

    and-int/lit16 p7, p7, 0xff

    shl-int/lit8 p7, p7, 0x8

    aget-byte v0, p8, p4

    and-int/lit16 v0, v0, 0xff

    add-int/2addr p7, v0

    aget-byte v0, p8, p3

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    aget-byte p2, p8, p2

    and-int/lit16 p2, p2, 0xff

    add-int/2addr v0, p2

    const/4 p2, 0x4

    aget-byte p2, p8, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    const/4 v1, 0x5

    aget-byte p8, p8, v1

    and-int/lit16 p8, p8, 0xff

    add-int/2addr p2, p8

    invoke-direct {p6, p7, v0, p2}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;-><init>(III)V

    iput-object p6, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    :cond_63
    if-eqz p9, :cond_78

    .line 1237
    array-length p2, p9

    if-lt p2, p3, :cond_78

    .line 1238
    iget-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    aget-byte p3, p9, p5

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x8

    aget-byte p4, p9, p4

    and-int/lit16 p4, p4, 0xff

    add-int/2addr p3, p4

    invoke-virtual {p2, p3}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;->setR2DeviceInfo(I)V

    :cond_78
    if-eqz p10, :cond_d9

    .line 1242
    array-length p2, p10

    if-lez p2, :cond_d9

    .line 1243
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Vendor Element Bytes: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p10}, Lcom/android/wifi/x/com/android/internal/util/HexDump;->dumpHexString([B)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 1244
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 1246
    :try_start_97
    new-instance p3, Ljava/io/ByteArrayInputStream;

    invoke-direct {p3, p10}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 1248
    :goto_9c
    invoke-virtual {p3}, Ljava/io/ByteArrayInputStream;->read()I

    move-result p4

    const/4 p6, -0x1

    if-eq p4, p6, :cond_d6

    .line 1250
    invoke-virtual {p3}, Ljava/io/ByteArrayInputStream;->read()I

    move-result p7

    if-ne p7, p6, :cond_aa

    goto :goto_d6

    .line 1252
    :cond_aa
    new-array p8, p7, [B

    .line 1253
    invoke-virtual {p3, p8, p5, p7}, Ljava/io/ByteArrayInputStream;->read([BII)I

    move-result p9

    if-eq p6, p9, :cond_d6

    if-eq p7, p9, :cond_b5

    goto :goto_d6

    :cond_b5
    const/16 p6, 0xdd

    if-eq p4, p6, :cond_ba

    goto :goto_9c

    .line 1256
    :cond_ba
    new-instance p6, Landroid/net/wifi/ScanResult$InformationElement;

    invoke-direct {p6, p4, p5, p8}, Landroid/net/wifi/ScanResult$InformationElement;-><init>(II[B)V

    invoke-interface {p2, p6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_c2
    .catch Ljava/lang/Exception; {:try_start_97 .. :try_end_c2} :catch_c3

    goto :goto_9c

    :catch_c3
    move-exception p2

    .line 1259
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Cannot parse vendor element bytes: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    const/4 p2, 0x0

    .line 1262
    :cond_d6
    :goto_d6
    invoke-virtual {p1, p2}, Landroid/net/wifi/p2p/WifiP2pDevice;->setVendorElements(Ljava/util/List;)V

    .line 1265
    :cond_d9
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p2

    if-eqz p2, :cond_e4

    if-eqz p11, :cond_e4

    .line 1266
    invoke-virtual {p1, p11}, Landroid/net/wifi/p2p/WifiP2pDevice;->setVendorData(Ljava/util/List;)V

    .line 1270
    :cond_e4
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p2

    if-eqz p2, :cond_ef

    .line 1271
    invoke-virtual {p1, p12}, Landroid/net/wifi/p2p/WifiP2pDevice;->setPairingBootStrappingMethods(I)V

    .line 1272
    iput-object p13, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->dirInfo:Landroid/net/wifi/p2p/WifiP2pDirInfo;

    .line 1275
    :cond_ef
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "Device discovered on "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 1276
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pDeviceFound(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void

    :catch_112
    move-exception p0

    .line 1209
    const-string p1, "Could not decode device address."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private handleGoNegotiationRequestEvent([BILjava/util/List;)V
    .registers 6

    .line 198
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pConfig;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pConfig;-><init>()V

    .line 201
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->deviceAddress:Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_b} :catch_56

    .line 207
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_16

    if-eqz p3, :cond_16

    .line 208
    invoke-virtual {v0, p3}, Landroid/net/wifi/p2p/WifiP2pConfig;->setVendorData(Ljava/util/List;)V

    .line 211
    :cond_16
    new-instance p1, Landroid/net/wifi/WpsInfo;

    invoke-direct {p1}, Landroid/net/wifi/WpsInfo;-><init>()V

    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pConfig;->wps:Landroid/net/wifi/WpsInfo;

    const/4 p3, 0x1

    if-eq p2, p3, :cond_31

    const/4 p3, 0x4

    const/4 v1, 0x0

    if-eq p2, p3, :cond_2e

    const/4 p3, 0x5

    if-eq p2, p3, :cond_2a

    .line 224
    iput v1, p1, Landroid/net/wifi/WpsInfo;->setup:I

    goto :goto_33

    :cond_2a
    const/4 p2, 0x2

    .line 221
    iput p2, p1, Landroid/net/wifi/WpsInfo;->setup:I

    goto :goto_33

    .line 218
    :cond_2e
    iput v1, p1, Landroid/net/wifi/WpsInfo;->setup:I

    goto :goto_33

    .line 215
    :cond_31
    iput p3, p1, Landroid/net/wifi/WpsInfo;->setup:I

    .line 228
    :goto_33
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Group Owner negotiation initiated on "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 229
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGoNegotiationRequest(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pConfig;)V

    return-void

    :catch_56
    move-exception p0

    .line 203
    const-string p1, "SupplicantP2pIfaceCallbackAidlImpl"

    const-string p2, "Could not decode device address."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private handleInvitationReceivedEvent([B[B[BIILjava/util/List;)V
    .registers 7

    .line 503
    const-string p3, "SupplicantP2pIfaceCallbackAidlImpl"

    new-instance p5, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {p5}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>()V

    .line 504
    invoke-virtual {p5, p4}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkId(I)V

    .line 506
    new-instance p4, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p4}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 509
    :try_start_f
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p4, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_15} :catch_5b

    .line 515
    invoke-virtual {p5, p4}, Landroid/net/wifi/p2p/WifiP2pGroup;->addClient(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 517
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 520
    :try_start_1d
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_23} :catch_54

    .line 526
    invoke-virtual {p5, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setOwner(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    .line 528
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_31

    if-eqz p6, :cond_31

    .line 529
    invoke-virtual {p5, p6}, Landroid/net/wifi/p2p/WifiP2pGroup;->setVendorData(Ljava/util/List;)V

    .line 532
    :cond_31
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Invitation received on "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 533
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p5}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pInvitationReceived(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void

    :catch_54
    move-exception p0

    .line 522
    const-string p1, "Could not decode Group Owner MAC address."

    invoke-static {p3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_5b
    move-exception p0

    .line 511
    const-string p1, "Could not decode MAC address."

    invoke-static {p3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private handlePairingBootstrappingProvisionDiscoveryCompletedEvent(Ljava/lang/String;ZILjava/lang/String;Ljava/util/List;Z)V
    .registers 9

    .line 728
    new-instance p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;

    invoke-direct {p4}, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;-><init>()V

    .line 729
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    iput-object v0, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 731
    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 732
    iput-boolean p6, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->isComeback:Z

    .line 734
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_1b

    if-eqz p5, :cond_1b

    .line 735
    invoke-virtual {p4, p5}, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->setVendorData(Ljava/util/List;)V

    :cond_1b
    const/4 p1, 0x1

    if-ne p3, p1, :cond_36

    if-eqz p2, :cond_2b

    const/4 p1, 0x5

    .line 741
    iput p1, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 742
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryPairingBootstrappingOpportunisticRequest(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_2b
    const/4 p1, 0x6

    .line 745
    iput p1, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 746
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryPairingBootstrappingOpportunisticResponse(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_36
    const/4 p1, 0x7

    const/16 p5, 0x8

    if-ne p3, p5, :cond_51

    if-eqz p2, :cond_47

    .line 753
    iput p5, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 754
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryShowPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    .line 757
    :cond_47
    iput p1, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 758
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryEnterPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_51
    const/16 p6, 0x10

    const/16 v0, 0x9

    const/16 v1, 0xa

    if-ne p3, p6, :cond_6f

    if-eqz p2, :cond_65

    .line 765
    iput v1, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 766
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryShowPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    .line 769
    :cond_65
    iput v0, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 770
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryEnterPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_6f
    const/4 p6, 0x2

    if-ne p3, p6, :cond_88

    if-eqz p2, :cond_7e

    .line 777
    iput p1, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 778
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryEnterPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    .line 781
    :cond_7e
    iput p5, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 782
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryShowPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_88
    const/4 p1, 0x4

    if-ne p3, p1, :cond_a1

    if-eqz p2, :cond_97

    .line 789
    iput v0, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 790
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryEnterPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    .line 793
    :cond_97
    iput v1, p4, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 794
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p4}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryShowPairingBootstrappingPinOrPassphrase(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    .line 798
    :cond_a1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unsupported bootstrapping method: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceCallbackAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleProvisionDiscoveryCompletedEvent([BZBILjava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;)V
    .registers 18

    move/from16 v4, p8

    .line 635
    const-string v1, "SupplicantP2pIfaceCallbackAidlImpl"

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Provision discovery "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-eqz p2, :cond_10

    .line 637
    const-string v2, "request"

    goto :goto_12

    :cond_10
    const-string v2, "response"

    :goto_12
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for WPS Config method: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " status: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " groupIfName: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 643
    invoke-static {p6}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_32

    const-string p6, "null"

    :cond_32
    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p6, " pairingBootstrappingMethod: "

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p6

    .line 635
    invoke-static {p6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 648
    :try_start_44
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_48} :catch_4a

    :goto_48
    move-object v2, p1

    goto :goto_53

    :catch_4a
    move-exception v0

    move-object p1, v0

    .line 650
    const-string p6, "Could not decode MAC address."

    invoke-static {v1, p6, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p1, 0x0

    goto :goto_48

    :goto_53
    const/4 p1, 0x0

    const/4 p6, 0x1

    if-eqz v4, :cond_59

    move v0, p6

    goto :goto_5a

    :cond_59
    move v0, p1

    :goto_5a
    if-eqz v0, :cond_61

    const/4 v3, 0x4

    if-ne p3, v3, :cond_61

    move v7, p6

    goto :goto_62

    :cond_61
    move v7, p1

    :goto_62
    if-nez v7, :cond_91

    if-eqz p3, :cond_91

    .line 657
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Provision discovery failed, status code: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 658
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;-><init>()V

    .line 659
    new-instance p2, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p2}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 660
    iput-object v2, p2, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 661
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p4, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    .line 662
    invoke-direct {p0, p3}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->convertHalProvDiscStatusToFrameworkStatus(I)I

    move-result p0

    .line 661
    invoke-virtual {p2, p4, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryFailure(Ljava/lang/String;ILandroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    .line 666
    :cond_91
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_98

    goto :goto_ac

    :cond_98
    if-eqz v0, :cond_a3

    move-object v1, p0

    move v3, p2

    move-object v6, p7

    move-object/from16 v5, p9

    .line 669
    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handlePairingBootstrappingProvisionDiscoveryCompletedEvent(Ljava/lang/String;ZILjava/lang/String;Ljava/util/List;Z)V

    goto :goto_ac

    :cond_a3
    move v4, p2

    move v5, p4

    move-object v6, p5

    move-object v7, p7

    move-object v3, v2

    move-object v2, p0

    .line 672
    invoke-direct/range {v2 .. v7}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleWpsProvisionDiscoveryCompletedEvent(Ljava/lang/String;ZILjava/lang/String;Ljava/util/List;)V

    :goto_ac
    return-void
.end method

.method private handleWpsProvisionDiscoveryCompletedEvent(Ljava/lang/String;ZILjava/lang/String;Ljava/util/List;)V
    .registers 8

    .line 684
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;-><init>()V

    .line 685
    new-instance v1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    iput-object v1, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->device:Landroid/net/wifi/p2p/WifiP2pDevice;

    .line 687
    iput-object p1, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;

    .line 689
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_19

    if-eqz p5, :cond_19

    .line 690
    invoke-virtual {v0, p5}, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->setVendorData(Ljava/util/List;)V

    :cond_19
    and-int/lit16 p1, p3, 0x80

    if-eqz p1, :cond_35

    if-eqz p2, :cond_2a

    const/4 p1, 0x1

    .line 695
    iput p1, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 696
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryPbcRequest(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_2a
    const/4 p1, 0x2

    .line 698
    iput p1, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 699
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryPbcResponse(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_35
    const/4 p1, 0x4

    if-nez p2, :cond_48

    and-int/lit16 p5, p3, 0x100

    if-eqz p5, :cond_48

    .line 702
    iput p1, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 703
    iput-object p4, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->wpsPin:Ljava/lang/String;

    .line 704
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryShowPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_48
    const/4 p5, 0x3

    if-nez p2, :cond_5b

    and-int/lit8 v1, p3, 0x8

    if-eqz v1, :cond_5b

    .line 706
    iput p5, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 707
    iput-object p4, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->wpsPin:Ljava/lang/String;

    .line 708
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryEnterPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_5b
    if-eqz p2, :cond_6d

    and-int/lit8 v1, p3, 0x8

    if-eqz v1, :cond_6d

    .line 710
    iput p1, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 711
    iput-object p4, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->wpsPin:Ljava/lang/String;

    .line 712
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryShowPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    :cond_6d
    if-eqz p2, :cond_7d

    and-int/lit16 p1, p3, 0x100

    if-eqz p1, :cond_7d

    .line 714
    iput p5, v0, Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;->event:I

    .line 715
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pProvisionDiscoveryEnterPin(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pProvDiscEvent;)V

    return-void

    .line 717
    :cond_7d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "Unsupported WPS config methods: "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceCallbackAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected static logd(Ljava/lang/String;)V
    .registers 3

    .line 99
    sget-boolean v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->sVerboseLoggingEnabled:Z

    if-eqz v0, :cond_a

    .line 100
    const-string v0, "SupplicantP2pIfaceCallbackAidlImpl"

    const/4 v1, 0x0

    invoke-static {v0, p0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_a
    return-void
.end method

.method private onGroupStarted(Ljava/lang/String;Z[BI[BLjava/lang/String;[BZ[BLcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;Ljava/util/List;ILcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;)V
    .registers 15

    .line 330
    const-string p5, "SupplicantP2pIfaceCallbackAidlImpl"

    if-nez p1, :cond_a

    .line 331
    const-string p0, "Missing group interface name."

    invoke-static {p5, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 335
    :cond_a
    new-instance p13, Ljava/lang/StringBuilder;

    const-string v0, "Group "

    invoke-direct {p13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p13, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " started on "

    invoke-virtual {p13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p13

    invoke-static {p13}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 337
    new-instance p13, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {p13}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>()V

    .line 338
    invoke-virtual {p13, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setInterface(Ljava/lang/String;)V

    .line 342
    :try_start_2d
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object p1

    .line 341
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->encodeSsid(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p1

    .line 343
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->removeEnclosingQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p13, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkName(Ljava/lang/String;)V
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_3c} :catch_c0

    .line 349
    invoke-virtual {p13, p4}, Landroid/net/wifi/p2p/WifiP2pGroup;->setFrequency(I)V

    .line 350
    invoke-virtual {p13, p2}, Landroid/net/wifi/p2p/WifiP2pGroup;->setIsGroupOwner(Z)V

    .line 351
    invoke-virtual {p13, p6}, Landroid/net/wifi/p2p/WifiP2pGroup;->setPassphrase(Ljava/lang/String;)V

    if-eqz p8, :cond_4c

    const/4 p1, -0x2

    .line 354
    invoke-virtual {p13, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkId(I)V

    goto :goto_50

    :cond_4c
    const/4 p1, -0x1

    .line 356
    invoke-virtual {p13, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setNetworkId(I)V

    .line 359
    :goto_50
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 362
    :try_start_55
    invoke-static {p7}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p3

    iput-object p3, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_5b
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_5b} :catch_b9

    .line 368
    iput-object p9, p13, Landroid/net/wifi/p2p/WifiP2pGroup;->interfaceAddress:[B

    .line 370
    invoke-virtual {p13, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setOwner(Landroid/net/wifi/p2p/WifiP2pDevice;)V

    const/4 p1, 0x0

    if-nez p2, :cond_94

    if-eqz p10, :cond_94

    .line 373
    :try_start_65
    new-instance p2, Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;

    iget p3, p10, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;->ipAddressClient:I

    .line 375
    invoke-static {p3}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->intToInet4AddressHTL(I)Ljava/net/Inet4Address;

    move-result-object p3

    iget p4, p10, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;->ipAddressGo:I

    .line 376
    invoke-static {p4}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->intToInet4AddressHTL(I)Ljava/net/Inet4Address;

    move-result-object p4

    iget p6, p10, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;->ipAddressMask:I

    .line 377
    invoke-static {p6}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->intToInet4AddressHTL(I)Ljava/net/Inet4Address;

    move-result-object p6

    invoke-direct {p2, p3, p4, p6}, Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;-><init>(Ljava/net/Inet4Address;Ljava/net/Inet4Address;Ljava/net/Inet4Address;)V

    iput-object p2, p13, Landroid/net/wifi/p2p/WifiP2pGroup;->p2pClientEapolIpInfo:Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;
    :try_end_7e
    .catch Ljava/lang/Exception; {:try_start_65 .. :try_end_7e} :catch_7f

    goto :goto_96

    :catch_7f
    move-exception p2

    .line 379
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "Failed to fetch group client EAPOL IP address "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p5, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    iput-object p1, p13, Landroid/net/wifi/p2p/WifiP2pGroup;->p2pClientEapolIpInfo:Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;

    goto :goto_96

    .line 383
    :cond_94
    iput-object p1, p13, Landroid/net/wifi/p2p/WifiP2pGroup;->p2pClientEapolIpInfo:Landroid/net/wifi/p2p/WifiP2pGroup$P2pGroupClientEapolIpAddressData;

    .line 386
    :goto_96
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p1

    if-eqz p1, :cond_a1

    if-eqz p11, :cond_a1

    .line 387
    invoke-virtual {p13, p11}, Landroid/net/wifi/p2p/WifiP2pGroup;->setVendorData(Ljava/util/List;)V

    .line 390
    :cond_a1
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result p1

    if-eqz p1, :cond_ae

    .line 392
    invoke-direct {p0, p12}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->convertHalKeyMgmtMaskToP2pGroupSecurityType(I)I

    move-result p1

    invoke-virtual {p13, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setSecurityType(I)V

    .line 395
    :cond_ae
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    .line 400
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p13}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGroupStarted(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void

    :catch_b9
    move-exception p0

    .line 364
    const-string p1, "Could not decode Group Owner address."

    invoke-static {p5, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_c0
    move-exception p0

    .line 345
    const-string p1, "Could not encode SSID."

    invoke-static {p5, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private onP2pApStaConnected(Ljava/lang/String;[B[BILjava/util/List;Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;)V
    .registers 8

    .line 943
    new-instance p6, Ljava/lang/StringBuilder;

    const-string v0, "STA authorized on "

    invoke-direct {p6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    :cond_f
    invoke-virtual {p6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    if-eqz p4, :cond_35

    .line 945
    invoke-static {p4}, Lcom/android/wifi/x/com/android/net/module/util/Inet4AddressUtils;->intToInet4AddressHTL(I)Ljava/net/Inet4Address;

    move-result-object p1

    .line 946
    new-instance p4, Ljava/lang/StringBuilder;

    const-string p6, "IP Address of Client: "

    invoke-direct {p4, p6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/net/InetAddress;->getHostAddress()Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p4, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-static {p4}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    goto :goto_36

    :cond_35
    const/4 p1, 0x0

    .line 948
    :goto_36
    invoke-direct {p0, p2, p3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->createStaEventDevice([B[BLjava/net/InetAddress;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p1

    if-nez p1, :cond_3d

    return-void

    .line 952
    :cond_3d
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p2

    if-eqz p2, :cond_48

    if-eqz p5, :cond_48

    .line 953
    invoke-virtual {p1, p5}, Landroid/net/wifi/p2p/WifiP2pDevice;->setVendorData(Ljava/util/List;)V

    .line 955
    :cond_48
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkNewerThanB()Z

    .line 958
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pApStaConnected(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void
.end method

.method private onP2pApStaDisconnected(Ljava/lang/String;[B[BLjava/util/List;)V
    .registers 7

    .line 996
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "STA deauthorized on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_f

    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    :cond_f
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 997
    invoke-direct {p0, p2, p3, p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->createStaEventDevice([B[BLjava/net/InetAddress;)Landroid/net/wifi/p2p/WifiP2pDevice;

    move-result-object p1

    if-nez p1, :cond_21

    return-void

    .line 1001
    :cond_21
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p2

    if-eqz p2, :cond_2c

    if-eqz p4, :cond_2c

    .line 1002
    invoke-virtual {p1, p4}, Landroid/net/wifi/p2p/WifiP2pDevice;->setVendorData(Ljava/util/List;)V

    .line 1004
    :cond_2c
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pApStaDisconnected(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void
.end method


# virtual methods
.method public getInterfaceHash()Ljava/lang/String;
    .registers 1

    .line 1372
    const-string p0, "b6b6f91847316363ec67aa204f584aa141692277"

    return-object p0
.end method

.method public getInterfaceVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public onDeviceFound([B[B[BLjava/lang/String;IBI[B)V
    .registers 23

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    .line 126
    invoke-direct/range {v0 .. v13}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleDeviceFound([B[B[BLjava/lang/String;IBI[B[B[BLjava/util/List;ILandroid/net/wifi/p2p/WifiP2pDirInfo;)V

    return-void
.end method

.method public onDeviceFoundWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;)V
    .registers 17

    move-object/from16 v2, p1

    .line 1134
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-lt v0, v3, :cond_12

    iget-object v0, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v0, :cond_12

    .line 1135
    invoke-static {v0}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v0

    move-object v12, v0

    goto :goto_13

    :cond_12
    move-object v12, v4

    .line 1139
    :goto_13
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v3, 0x4

    if-lt v0, v3, :cond_49

    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 1140
    iget v0, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->pairingBootstrappingMethods:I

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->convertAidlPairingBootstrappingMethodsToFramework(I)I

    move-result v3

    .line 1142
    iget-object v0, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->dirInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;

    if-eqz v0, :cond_46

    .line 1144
    :try_start_28
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pDirInfo;

    iget-object v5, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->dirInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;

    iget-object v5, v5, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->deviceInterfaceMacAddress:[B

    invoke-static {v5}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v5

    iget-object v6, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->dirInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;

    iget-object v7, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->nonce:[B

    iget-object v6, v6, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDirInfo;->dirTag:[B

    invoke-direct {v0, v5, v7, v6}, Landroid/net/wifi/p2p/WifiP2pDirInfo;-><init>(Landroid/net/MacAddress;[B[B)V
    :try_end_3b
    .catch Ljava/lang/IllegalArgumentException; {:try_start_28 .. :try_end_3b} :catch_3e

    move-object v14, v0

    move v13, v3

    goto :goto_4b

    :catch_3e
    move-exception v0

    .line 1149
    const-string v5, "SupplicantP2pIfaceCallbackAidlImpl"

    const-string v6, "Could not decode MAC Address from DirInfo "

    invoke-static {v5, v6, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_46
    :goto_46
    move v13, v3

    move-object v14, v4

    goto :goto_4b

    :cond_49
    const/4 v3, 0x0

    goto :goto_46

    .line 1155
    :goto_4b
    iget-object v0, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->srcAddress:[B

    iget-object v3, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->p2pDeviceAddress:[B

    iget-object v4, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->primaryDeviceType:[B

    iget-object v5, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->deviceName:Ljava/lang/String;

    iget v6, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->configMethods:I

    iget-byte v7, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->deviceCapabilities:B

    iget v8, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->groupCapabilities:I

    iget-object v9, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->wfdDeviceInfo:[B

    iget-object v10, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->wfdR2DeviceInfo:[B

    iget-object v11, v2, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pDeviceFoundEventParams;->vendorElemBytes:[B

    move-object v1, p0

    move-object v2, v0

    invoke-direct/range {v1 .. v14}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleDeviceFound([B[B[BLjava/lang/String;IBI[B[B[BLjava/util/List;ILandroid/net/wifi/p2p/WifiP2pDirInfo;)V

    return-void
.end method

.method public onDeviceFoundWithVendorElements([B[B[BLjava/lang/String;IBI[B[B[B)V
    .registers 25

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move-object/from16 v8, p8

    move-object/from16 v9, p9

    move-object/from16 v10, p10

    .line 1117
    invoke-direct/range {v0 .. v13}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleDeviceFound([B[B[BLjava/lang/String;IBI[B[B[BLjava/util/List;ILandroid/net/wifi/p2p/WifiP2pDirInfo;)V

    return-void
.end method

.method public onDeviceLost([B)V
    .registers 4

    .line 138
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 141
    :try_start_5
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_b} :catch_31

    const/4 p1, 0x4

    .line 147
    iput p1, v0, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    .line 149
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Device lost on "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 150
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pDeviceLost(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void

    :catch_31
    move-exception p0

    .line 143
    const-string p1, "SupplicantP2pIfaceCallbackAidlImpl"

    const-string v0, "Could not decode device address."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onFindStopped()V
    .registers 3

    .line 158
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Search stopped on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pFindStopped(Ljava/lang/String;)V

    return-void
.end method

.method public onGoNegotiationCompleted(I)V
    .registers 4

    .line 239
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Group Owner negotiation completed with status: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 240
    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->halStatusToP2pStatus(I)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    move-result-object p1

    .line 242
    sget-object v0, Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;->SUCCESS:Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    .line 245
    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    if-ne p1, v0, :cond_21

    .line 243
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v1, p0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGoNegotiationSuccess(Ljava/lang/String;)V

    return-void

    .line 245
    :cond_21
    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v1, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGoNegotiationFailure(Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;)V

    return-void
.end method

.method public onGoNegotiationRequest([BI)V
    .registers 4

    const/4 v0, 0x0

    .line 171
    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleGoNegotiationRequestEvent([BILjava/util/List;)V

    return-void
.end method

.method public onGoNegotiationRequestWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGoNegotiationReqEventParams;)V
    .registers 4

    .line 184
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_e

    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGoNegotiationReqEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v0, :cond_e

    .line 185
    invoke-static {v0}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v0

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 188
    :goto_f
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGoNegotiationReqEventParams;->srcAddress:[B

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGoNegotiationReqEventParams;->passwordId:I

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleGoNegotiationRequestEvent([BILjava/util/List;)V

    return-void
.end method

.method public onGroupFormationFailure(Ljava/lang/String;)V
    .registers 4

    .line 265
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Group formation failed on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 266
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGroupFormationFailure(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onGroupFormationSuccess()V
    .registers 3

    .line 254
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Group formation successful on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 255
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGroupFormationSuccess(Ljava/lang/String;)V

    return-void
.end method

.method public onGroupFrequencyChanged(Ljava/lang/String;I)V
    .registers 5

    if-nez p1, :cond_a

    .line 1082
    const-string p0, "SupplicantP2pIfaceCallbackAidlImpl"

    const-string p1, "Missing group interface name."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1086
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Frequency changed event on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". New frequency: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 1088
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pFrequencyChanged(Ljava/lang/String;I)V

    return-void
.end method

.method public onGroupRemoved(Ljava/lang/String;Z)V
    .registers 5

    if-nez p1, :cond_a

    .line 447
    const-string p0, "SupplicantP2pIfaceCallbackAidlImpl"

    const-string p1, "Missing group name."

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 451
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Group "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " removed from "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 452
    new-instance v0, Landroid/net/wifi/p2p/WifiP2pGroup;

    invoke-direct {v0}, Landroid/net/wifi/p2p/WifiP2pGroup;-><init>()V

    .line 453
    invoke-virtual {v0, p1}, Landroid/net/wifi/p2p/WifiP2pGroup;->setInterface(Ljava/lang/String;)V

    .line 454
    invoke-virtual {v0, p2}, Landroid/net/wifi/p2p/WifiP2pGroup;->setIsGroupOwner(Z)V

    .line 455
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v0}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pGroupRemoved(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pGroup;)V

    return-void
.end method

.method public onGroupStarted(Ljava/lang/String;Z[BI[BLjava/lang/String;[BZ)V
    .registers 23

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object v0, p0

    move-object v1, p1

    move/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    .line 285
    invoke-direct/range {v0 .. v13}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->onGroupStarted(Ljava/lang/String;Z[BI[BLjava/lang/String;[BZ[BLcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;Ljava/util/List;ILcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;)V

    return-void
.end method

.method public onGroupStartedWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 300
    iget v2, v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v3, 0x3

    const/4 v4, 0x0

    if-lt v2, v3, :cond_14

    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v2, :cond_14

    .line 301
    invoke-static {v2}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v2

    move-object v11, v2

    goto :goto_15

    :cond_14
    move-object v11, v4

    .line 304
    :goto_15
    iget v2, v0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v3, 0x4

    if-lt v2, v3, :cond_1e

    .line 305
    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->keyMgmtMask:I

    :goto_1c
    move v12, v3

    goto :goto_20

    :cond_1e
    const/4 v3, 0x0

    goto :goto_1c

    :goto_20
    const/4 v3, 0x5

    if-lt v2, v3, :cond_27

    .line 308
    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->p2pClientConnectionCapabilities:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;

    move-object v13, v2

    goto :goto_28

    :cond_27
    move-object v13, v4

    .line 310
    :goto_28
    iget-object v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->groupInterfaceName:Ljava/lang/String;

    move-object v3, v2

    iget-boolean v2, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isGroupOwner:Z

    move-object v5, v3

    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->ssid:[B

    move-object v6, v4

    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->frequencyMHz:I

    move-object v7, v5

    iget-object v5, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->psk:[B

    move-object v8, v6

    iget-object v6, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->passphrase:Ljava/lang/String;

    move-object v9, v7

    iget-object v7, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->goDeviceAddress:[B

    move-object v10, v8

    iget-boolean v8, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isPersistent:Z

    move-object v14, v9

    iget-object v9, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->goInterfaceAddress:[B

    .line 315
    iget-boolean v15, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->isP2pClientEapolIpAddressInfoPresent:Z

    if-eqz v15, :cond_49

    .line 316
    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pGroupStartedEventParams;->p2pClientIpInfo:Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;

    move-object v10, v1

    :cond_49
    move-object v1, v14

    .line 310
    invoke-direct/range {v0 .. v13}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->onGroupStarted(Ljava/lang/String;Z[BI[BLjava/lang/String;[BZ[BLcom/android/wifi/x/android/hardware/wifi/supplicant/P2pClientEapolIpAddressInfo;Ljava/util/List;ILcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;)V

    return-void
.end method

.method public onInvitationReceived([B[B[BII)V
    .registers 13

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    .line 470
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleInvitationReceivedEvent([B[B[BIILjava/util/List;)V

    return-void
.end method

.method public onInvitationReceivedWithParams(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;)V
    .registers 10

    .line 483
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_f

    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v0, :cond_f

    .line 485
    invoke-static {v0}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v0

    :goto_d
    move-object v7, v0

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_d

    .line 487
    :goto_11
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->srcAddress:[B

    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->goDeviceAddress:[B

    iget-object v4, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->bssid:[B

    iget v5, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->persistentNetworkId:I

    iget v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pInvitationEventParams;->operatingFrequencyMHz:I

    move-object v1, p0

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleInvitationReceivedEvent([B[B[BIILjava/util/List;)V

    return-void
.end method

.method public onInvitationResult([BI)V
    .registers 4

    .line 544
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Invitation completed with status: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 545
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->halStatusToP2pStatus(I)Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;

    move-result-object p2

    invoke-virtual {p1, p0, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pInvitationResult(Ljava/lang/String;Lcom/android/server/wifi/p2p/WifiP2pServiceImpl$P2pStatus;)V

    return-void
.end method

.method public onPeerClientDisconnected(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;)V
    .registers 5

    .line 982
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v1, 0x3

    if-lt v0, v1, :cond_e

    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v0, :cond_e

    .line 983
    invoke-static {v0}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v0

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 986
    :goto_f
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;->groupInterfaceName:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;->clientInterfaceAddress:[B

    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientDisconnectedEventParams;->clientDeviceAddress:[B

    invoke-direct {p0, v1, v2, p1, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->onP2pApStaDisconnected(Ljava/lang/String;[B[BLjava/util/List;)V

    return-void
.end method

.method public onPeerClientJoined(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;)V
    .registers 12

    .line 921
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-lt v0, v1, :cond_10

    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v0, :cond_10

    .line 922
    invoke-static {v0}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v0

    move-object v8, v0

    goto :goto_11

    :cond_10
    move-object v8, v2

    .line 925
    :goto_11
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v1, 0x5

    if-lt v0, v1, :cond_18

    .line 926
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->connectionCapabilities:Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;

    :cond_18
    move-object v9, v2

    .line 928
    iget-object v4, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->groupInterfaceName:Ljava/lang/String;

    iget-object v5, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientInterfaceAddress:[B

    iget-object v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientDeviceAddress:[B

    iget v7, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pPeerClientJoinedEventParams;->clientIpAddress:I

    move-object v3, p0

    invoke-direct/range {v3 .. v9}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->onP2pApStaConnected(Ljava/lang/String;[B[BILjava/util/List;Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;)V

    return-void
.end method

.method public onProvisionDiscoveryCompleted([BZBILjava/lang/String;)V
    .registers 16

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    .line 579
    invoke-direct/range {v0 .. v9}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleProvisionDiscoveryCompletedEvent([BZBILjava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;)V

    return-void
.end method

.method public onProvisionDiscoveryCompletedEvent(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;)V
    .registers 15

    .line 596
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-lt v0, v1, :cond_10

    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->vendorData:[Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;

    if-eqz v0, :cond_10

    .line 597
    invoke-static {v0}, Lcom/android/server/wifi/util/HalAidlUtil;->halToFrameworkOuiKeyedDataList([Lcom/android/wifi/x/android/hardware/wifi/common/OuiKeyedData;)Ljava/util/List;

    move-result-object v0

    move-object v10, v0

    goto :goto_11

    :cond_10
    move-object v10, v2

    .line 601
    :goto_11
    iget v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mServiceVersion:I

    const/4 v1, 0x4

    if-lt v0, v1, :cond_3b

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->pairingBootstrappingMethod:I

    if-eqz v0, :cond_3b

    .line 603
    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->convertAidlPairingBootstrappingMethodsToFramework(I)I

    move-result v0

    if-nez v0, :cond_36

    .line 606
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Unsupported : aidl pairing bootstrapping Method"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->pairingBootstrappingMethod:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "SupplicantP2pIfaceCallbackAidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 610
    :cond_36
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->password:Ljava/lang/String;

    :goto_38
    move v11, v0

    move-object v12, v2

    goto :goto_3d

    :cond_3b
    const/4 v0, 0x0

    goto :goto_38

    .line 613
    :goto_3d
    iget-object v4, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->p2pDeviceAddress:[B

    iget-boolean v5, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->isRequest:Z

    iget-byte v6, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->status:B

    iget v7, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->configMethods:I

    iget-object v8, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->generatedPin:Ljava/lang/String;

    iget-object v9, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pProvisionDiscoveryCompletedEventParams;->groupInterfaceName:Ljava/lang/String;

    move-object v3, p0

    invoke-direct/range {v3 .. v12}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->handleProvisionDiscoveryCompletedEvent([BZBILjava/lang/String;Ljava/lang/String;Ljava/util/List;ILjava/lang/String;)V

    return-void
.end method

.method public onR2DeviceFound([B[B[BLjava/lang/String;IBI[B[B)V
    .registers 12

    .line 1032
    new-instance p1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {p1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 1033
    iput-object p4, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceName:Ljava/lang/String;

    .line 1034
    const-string v0, "SupplicantP2pIfaceCallbackAidlImpl"

    if-nez p4, :cond_11

    .line 1035
    const-string p0, "Missing device name."

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1040
    :cond_11
    :try_start_11
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_17} :catch_a4

    .line 1047
    :try_start_17
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->wpsDevTypeStringFromByteArray([B)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->primaryDeviceType:Ljava/lang/String;
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_1d} :catch_9d

    .line 1053
    iput p6, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceCapability:I

    .line 1054
    iput p7, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->groupCapability:I

    .line 1055
    iput p5, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wpsConfigMethodsSupported:I

    const/4 p2, 0x3

    .line 1056
    iput p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->status:I

    const/4 p3, 0x2

    const/4 p4, 0x1

    const/4 p5, 0x0

    if-eqz p8, :cond_59

    .line 1058
    array-length p6, p8

    const/4 p7, 0x6

    if-lt p6, p7, :cond_59

    .line 1059
    new-instance p6, Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    aget-byte p7, p8, p5

    and-int/lit16 p7, p7, 0xff

    shl-int/lit8 p7, p7, 0x8

    aget-byte v0, p8, p4

    and-int/lit16 v0, v0, 0xff

    add-int/2addr p7, v0

    aget-byte v0, p8, p3

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x8

    aget-byte p2, p8, p2

    and-int/lit16 p2, p2, 0xff

    add-int/2addr v0, p2

    const/4 p2, 0x4

    aget-byte p2, p8, p2

    and-int/lit16 p2, p2, 0xff

    shl-int/lit8 p2, p2, 0x8

    const/4 v1, 0x5

    aget-byte p8, p8, v1

    and-int/lit16 p8, p8, 0xff

    add-int/2addr p2, p8

    invoke-direct {p6, p7, v0, p2}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;-><init>(III)V

    iput-object p6, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    :cond_59
    if-eqz p9, :cond_6e

    .line 1064
    array-length p2, p9

    if-lt p2, p3, :cond_6e

    .line 1065
    iget-object p2, p1, Landroid/net/wifi/p2p/WifiP2pDevice;->wfdInfo:Landroid/net/wifi/p2p/WifiP2pWfdInfo;

    aget-byte p3, p9, p5

    and-int/lit16 p3, p3, 0xff

    shl-int/lit8 p3, p3, 0x8

    aget-byte p4, p9, p4

    and-int/lit16 p4, p4, 0xff

    add-int/2addr p3, p4

    invoke-virtual {p2, p3}, Landroid/net/wifi/p2p/WifiP2pWfdInfo;->setR2DeviceInfo(I)V

    .line 1069
    :cond_6e
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "R2 Device discovered on "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p3, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, ": "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, " R2 Info:"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1070
    invoke-static {p9}, Ljava/util/Arrays;->toString([B)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1069
    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 1071
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pDeviceFound(Ljava/lang/String;Landroid/net/wifi/p2p/WifiP2pDevice;)V

    return-void

    :catch_9d
    move-exception p0

    .line 1049
    const-string p1, "Could not encode device primary type."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void

    :catch_a4
    move-exception p0

    .line 1042
    const-string p1, "Could not decode device address."

    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onServiceDiscoveryResponse([BC[B)V
    .registers 5

    .line 815
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Service discovery response received on "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 817
    :try_start_13
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object p1

    .line 819
    invoke-static {p1, p3}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;->newInstance(Ljava/lang/String;[B)Ljava/util/List;

    move-result-object p1
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_1b} :catch_23

    .line 824
    iget-object p2, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p2, p0, p1}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pServiceDiscoveryResponse(Ljava/lang/String;Ljava/util/List;)V

    return-void

    :catch_23
    move-exception p0

    .line 821
    const-string p1, "SupplicantP2pIfaceCallbackAidlImpl"

    const-string p2, "Could not process service discovery response."

    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method public onStaAuthorized([B[B)V
    .registers 10

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    move-object v2, p1

    move-object v3, p2

    .line 909
    invoke-direct/range {v0 .. v6}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->onP2pApStaConnected(Ljava/lang/String;[B[BILjava/util/List;Lcom/android/wifi/x/android/hardware/wifi/supplicant/ConnectionCapabilities;)V

    return-void
.end method

.method public onStaDeauthorized([B[B)V
    .registers 4

    const/4 v0, 0x0

    .line 969
    invoke-direct {p0, v0, p1, p2, v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->onP2pApStaDisconnected(Ljava/lang/String;[B[BLjava/util/List;)V

    return-void
.end method

.method public onUsdBasedServiceAdvertisementTerminated(II)V
    .registers 5

    .line 874
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Usd based service advertisement terminated on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 875
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastUsdBasedServiceAdvertisementTerminated(Ljava/lang/String;II)V

    return-void
.end method

.method public onUsdBasedServiceDiscoveryResult(Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;)V
    .registers 6

    .line 835
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Usd based service discovery result received on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 836
    invoke-static {}, Landroid/net/wifi/util/Environment;->isSdkAtLeastB()Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 837
    new-instance v0, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceResponse;

    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->serviceProtocolType:I

    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->serviceSpecificInfo:[B

    invoke-direct {v0, v1, v2}, Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceResponse;-><init>(I[B)V

    .line 840
    new-instance v1, Landroid/net/wifi/p2p/WifiP2pDevice;

    invoke-direct {v1}, Landroid/net/wifi/p2p/WifiP2pDevice;-><init>()V

    .line 842
    :try_start_27
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->peerMacAddress:[B

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Landroid/net/wifi/p2p/WifiP2pDevice;->deviceAddress:Ljava/lang/String;
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2f} :catch_46

    .line 847
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 848
    new-instance v3, Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;

    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/supplicant/P2pUsdBasedServiceDiscoveryResultParams;->sessionId:I

    invoke-direct {v3, v1, v0, p1}, Landroid/net/wifi/p2p/nsd/WifiP2pServiceResponse;-><init>(Landroid/net/wifi/p2p/WifiP2pDevice;Landroid/net/wifi/p2p/nsd/WifiP2pUsdBasedServiceResponse;I)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 850
    iget-object p1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {p1, p0, v2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastP2pServiceDiscoveryResponse(Ljava/lang/String;Ljava/util/List;)V

    return-void

    :catch_46
    move-exception p0

    .line 844
    const-string p1, "SupplicantP2pIfaceCallbackAidlImpl"

    const-string v0, "Could not decode device address."

    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_4e
    return-void
.end method

.method public onUsdBasedServiceDiscoveryTerminated(II)V
    .registers 5

    .line 862
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Usd based service discovery terminated on "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->logd(Ljava/lang/String;)V

    .line 863
    iget-object v0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mMonitor:Lcom/android/server/wifi/p2p/WifiP2pMonitor;

    iget-object p0, p0, Lcom/android/server/wifi/p2p/SupplicantP2pIfaceCallbackAidlImpl;->mInterface:Ljava/lang/String;

    invoke-virtual {v0, p0, p1, p2}, Lcom/android/server/wifi/p2p/WifiP2pMonitor;->broadcastUsdBasedServiceDiscoveryTerminated(Ljava/lang/String;II)V

    return-void
.end method
