.class public Lcom/android/server/wifi/hal/WifiStaIface;
.super Ljava/lang/Object;
.source "WifiStaIface.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiHal$WifiInterface;


# instance fields
.field private final mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;


# direct methods
.method public static synthetic $r8$lambda$-x1rt6WZcW_fAK5tWrPoPQRbKJg(Lcom/android/server/wifi/hal/WifiStaIface;Z)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$setScanMode$18(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$2oLPHyfQk0wPLa-czNRkQx6Osrg(Lcom/android/server/wifi/hal/WifiStaIface;)Landroid/net/MacAddress;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getFactoryMacAddress$10()Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$2us0amqcj8PTYpdu3CMNBUNlYr0(Lcom/android/server/wifi/hal/WifiStaIface;Landroid/net/MacAddress;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$setMacAddress$16(Landroid/net/MacAddress;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$IfApKDpdN8nEruTmwWxDmVEeQDg(Lcom/android/server/wifi/hal/WifiStaIface;II)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getStatsTwtSession$31(II)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JuuWfKKV8QJ8wNlDJ3FBJgHOMRE(Lcom/android/server/wifi/hal/WifiStaIface;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getDebugTxPacketFates$9()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LOYf0KCZQGoBMJJ-DooDEMLyBMw(Lcom/android/server/wifi/hal/WifiStaIface;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getLinkLayerStats$12()Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Opeq7C1588DszQJ_fvjJfBD3ctY(Lcom/android/server/wifi/hal/WifiStaIface;Z)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$enableNdOffload$4(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$P17f6y_iDR6uGvMjUW3X1X6qZ6w(Lcom/android/server/wifi/hal/WifiStaIface;Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$registerFrameworkCallback$0(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PcxLiGx-ZXP_QkQB7BDeKMKH90s(Lcom/android/server/wifi/hal/WifiStaIface;I)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$setRoamingState$17(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QR-LRuB1icVGwAW22BZd41WQ6z4(Lcom/android/server/wifi/hal/WifiStaIface;II)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$tearDownTwtSession$30(II)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WWwOx9lvlKFOEZy5VsaHZrx09as(Lcom/android/server/wifi/hal/WifiStaIface;)Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getRoamingCapabilities$13()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_ih0i8N0JYQbQffxwdsaNBxZ7vo(Lcom/android/server/wifi/hal/WifiStaIface;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$stopRssiMonitoring$24(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$asWw0xodKbWlp-l4D3om8knT4qQ(Lcom/android/server/wifi/hal/WifiStaIface;)Ljava/util/BitSet;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getCapabilities$7()Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$d4doy2JBl2AiCzp-hD99lcjJZ8s(Lcom/android/server/wifi/hal/WifiStaIface;Ljava/util/List;Ljava/util/List;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$configureRoaming$2(Ljava/util/List;Ljava/util/List;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$eXwQXnRTSbNhxkuI0Zqwhz_PXY4(Lcom/android/server/wifi/hal/WifiStaIface;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getName$1()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$eaoiFVASz5abvoeP3IzlazqHP48(Lcom/android/server/wifi/hal/WifiStaIface;I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Ljava/lang/Boolean;
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$startSendingKeepAlivePackets$22(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$f2B6v95yDvNJ15kIexXrbFlXtFA(Lcom/android/server/wifi/hal/WifiStaIface;)Landroid/os/Bundle;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getTwtCapabilities$28()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jCaUlBR_0MgemVGTAWg1ZrZDlko(Lcom/android/server/wifi/hal/WifiStaIface;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$setDtimMultiplier$26(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$lTsoSht14yE33KOJ865bkhf_bmc(Lcom/android/server/wifi/hal/WifiStaIface;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$stopBackgroundScan$23(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mAs18_OYxdjLlfTgL07dfLUdgWg(Lcom/android/server/wifi/hal/WifiStaIface;ILandroid/net/wifi/twt/TwtRequest;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$setupTwtSession$29(ILandroid/net/wifi/twt/TwtRequest;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$njIldv39wyAfc7ySmLVRfEwrYMA(Lcom/android/server/wifi/hal/WifiStaIface;)[B
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$readApfPacketFilterData$15()[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oykir1EXDLeIXmlxiOctF-08Tuk(Lcom/android/server/wifi/hal/WifiStaIface;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getDebugRxPacketFates$8()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qNKEkaxOUvVcQ5J_u7Rfep_BRX0(Lcom/android/server/wifi/hal/WifiStaIface;)Landroid/net/wifi/WifiScanner$ScanData;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getCachedScanData$11()Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sIWEmcdrtLY2uRXx0XxtqWLTeyA(Lcom/android/server/wifi/hal/WifiStaIface;III)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$startRssiMonitoring$21(III)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tffSATmp5L26vc8MNOURPgUEOfg(Lcom/android/server/wifi/hal/WifiStaIface;Z)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$enableLinkLayerStatsCollection$3(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uGclkNMsTpBYqMofrLc_yaiuiQ8(Lcom/android/server/wifi/hal/WifiStaIface;)Lcom/android/server/wifi/WifiNative$ScanCapabilities;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getBackgroundScanCapabilities$6()Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uVtHFkOI6G81hCZbmDNJ4WPI8p8(Lcom/android/server/wifi/hal/WifiStaIface;I)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$setRoamingMode$27(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xf2ss6JVo3EkBWQY9pahHcf0EiA(Lcom/android/server/wifi/hal/WifiStaIface;)Landroid/net/apf/ApfCapabilities;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$getApfPacketFilterCapabilities$5()Landroid/net/apf/ApfCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$y6wfm6asa8qpniYLXDQ5vcMFQpA(Lcom/android/server/wifi/hal/WifiStaIface;ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$startBackgroundScan$19(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yxkXbYloHOV8pqkqU4UZ-ya_hf8(Lcom/android/server/wifi/hal/WifiStaIface;[B)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$installApfPacketFilter$14([B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yyJlhK1kBDf941GhzfUT4LTgsm0(Lcom/android/server/wifi/hal/WifiStaIface;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$startDebugPacketFateMonitoring$20()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zSDwLpHozLfepgysv8ejShjbl9Q(Lcom/android/server/wifi/hal/WifiStaIface;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface;->lambda$stopSendingKeepAlivePackets$25(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 4

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIface;->createWifiStaIfaceAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 4

    .line 165
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 166
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIface;->createWifiStaIfaceHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    return-void
.end method

.method private synthetic lambda$configureRoaming$2(Ljava/util/List;Ljava/util/List;)Ljava/lang/Boolean;
    .registers 3

    .line 218
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiStaIface;->configureRoaming(Ljava/util/List;Ljava/util/List;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$enableLinkLayerStatsCollection$3(Z)Ljava/lang/Boolean;
    .registers 2

    .line 226
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->enableLinkLayerStatsCollection(Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$enableNdOffload$4(Z)Ljava/lang/Boolean;
    .registers 2

    .line 234
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->enableNdOffload(Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getApfPacketFilterCapabilities$5()Landroid/net/apf/ApfCapabilities;
    .registers 1

    .line 242
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getApfPacketFilterCapabilities()Landroid/net/apf/ApfCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getBackgroundScanCapabilities$6()Lcom/android/server/wifi/WifiNative$ScanCapabilities;
    .registers 1

    .line 251
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getBackgroundScanCapabilities()Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCachedScanData$11()Landroid/net/wifi/WifiScanner$ScanData;
    .registers 1

    .line 293
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getCachedScanData()Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCapabilities$7()Ljava/util/BitSet;
    .registers 1

    .line 259
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getCapabilities()Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDebugRxPacketFates$8()Ljava/util/List;
    .registers 1

    .line 267
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getDebugRxPacketFates()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDebugTxPacketFates$9()Ljava/util/List;
    .registers 1

    .line 275
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getDebugTxPacketFates()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getFactoryMacAddress$10()Landroid/net/MacAddress;
    .registers 1

    .line 284
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getFactoryMacAddress()Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getLinkLayerStats$12()Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 1

    .line 303
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getName$1()Ljava/lang/String;
    .registers 1

    .line 209
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getRoamingCapabilities$13()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 1

    .line 312
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getStatsTwtSession$31(II)Ljava/lang/Boolean;
    .registers 3

    .line 461
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiStaIface;->getStatsTwtSession(II)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getTwtCapabilities$28()Landroid/os/Bundle;
    .registers 1

    .line 437
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->getTwtCapabilities()Landroid/os/Bundle;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$installApfPacketFilter$14([B)Ljava/lang/Boolean;
    .registers 2

    .line 320
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->installApfPacketFilter([B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$readApfPacketFilterData$15()[B
    .registers 1

    .line 329
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->readApfPacketFilterData()[B

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$registerFrameworkCallback$0(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 199
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setDtimMultiplier$26(I)Ljava/lang/Boolean;
    .registers 2

    .line 421
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->setDtimMultiplier(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setMacAddress$16(Landroid/net/MacAddress;)Ljava/lang/Boolean;
    .registers 2

    .line 337
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->setMacAddress(Landroid/net/MacAddress;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setRoamingMode$27(I)Ljava/lang/Integer;
    .registers 2

    .line 429
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->setRoamingMode(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setRoamingState$17(I)Ljava/lang/Integer;
    .registers 2

    .line 346
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->setRoamingState(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setScanMode$18(Z)Ljava/lang/Boolean;
    .registers 2

    .line 354
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->setScanMode(Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setupTwtSession$29(ILandroid/net/wifi/twt/TwtRequest;)Ljava/lang/Boolean;
    .registers 3

    .line 445
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiStaIface;->setupTwtSession(ILandroid/net/wifi/twt/TwtRequest;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startBackgroundScan$19(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Ljava/lang/Boolean;
    .registers 3

    .line 362
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiStaIface;->startBackgroundScan(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startDebugPacketFateMonitoring$20()Ljava/lang/Boolean;
    .registers 1

    .line 370
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiStaIface;->startDebugPacketFateMonitoring()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startRssiMonitoring$21(III)Ljava/lang/Boolean;
    .registers 4

    .line 378
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/IWifiStaIface;->startRssiMonitoring(III)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startSendingKeepAlivePackets$22(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Ljava/lang/Boolean;
    .registers 7

    .line 388
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface/range {p0 .. p6}, Lcom/android/server/wifi/hal/IWifiStaIface;->startSendingKeepAlivePackets(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopBackgroundScan$23(I)Ljava/lang/Boolean;
    .registers 2

    .line 397
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->stopBackgroundScan(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopRssiMonitoring$24(I)Ljava/lang/Boolean;
    .registers 2

    .line 405
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->stopRssiMonitoring(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopSendingKeepAlivePackets$25(I)Ljava/lang/Boolean;
    .registers 2

    .line 413
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiStaIface;->stopSendingKeepAlivePackets(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$tearDownTwtSession$30(II)Ljava/lang/Boolean;
    .registers 3

    .line 453
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiStaIface;->tearDownTwtSession(II)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 187
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface;->mWifiStaIface:Lcom/android/server/wifi/hal/IWifiStaIface;

    if-nez p0, :cond_1d

    .line 188
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiStaIface is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIface"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 191
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public configureRoaming(Ljava/util/List;Ljava/util/List;)Z
    .registers 5

    .line 217
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;Ljava/util/List;Ljava/util/List;)V

    const-string p1, "configureRoaming"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method protected createWifiStaIfaceAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;
    .registers 4

    .line 183
    new-instance p0, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIfaceAidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    return-object p0
.end method

.method protected createWifiStaIfaceHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;
    .registers 4

    .line 177
    new-instance p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    return-object p0
.end method

.method public enableLinkLayerStatsCollection(Z)Z
    .registers 4

    .line 225
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;Z)V

    const-string p1, "enableLinkLayerStatsCollection"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public enableNdOffload(Z)Z
    .registers 4

    .line 233
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda26;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;Z)V

    const-string p1, "enableNdOffload"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getApfPacketFilterCapabilities()Landroid/net/apf/ApfCapabilities;
    .registers 4

    .line 241
    new-instance v0, Landroid/net/apf/ApfCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Landroid/net/apf/ApfCapabilities;-><init>(III)V

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v2, "getApfPacketFilterCapabilities"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/apf/ApfCapabilities;

    return-object p0
.end method

.method public getBackgroundScanCapabilities()Lcom/android/server/wifi/WifiNative$ScanCapabilities;
    .registers 4

    .line 250
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v1, "getBackgroundScanCapabilities"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    return-object p0
.end method

.method public getCachedScanData()Landroid/net/wifi/WifiScanner$ScanData;
    .registers 4

    .line 292
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v1, "getCachedScanData"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/wifi/WifiScanner$ScanData;

    return-object p0
.end method

.method public getCapabilities()Ljava/util/BitSet;
    .registers 4

    .line 258
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v2, "getCapabilities"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    return-object p0
.end method

.method public getDebugRxPacketFates()Ljava/util/List;
    .registers 4

    .line 266
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v2, "getDebugRxPacketFates"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getDebugTxPacketFates()Ljava/util/List;
    .registers 4

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v2, "getDebugTxPacketFates"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getFactoryMacAddress()Landroid/net/MacAddress;
    .registers 4

    .line 283
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v1, "getFactoryMacAddress"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/MacAddress;

    return-object p0
.end method

.method public getLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 4

    .line 302
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v1, "getLinkLayerStats"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiLinkLayerStats;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 4

    .line 208
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v1, "getName"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 4

    .line 311
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v1, "getRoamingCapabilities"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    return-object p0
.end method

.method public getStatsTwtSession(II)Z
    .registers 5

    .line 460
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;II)V

    const-string p1, "getStatsTwtSession"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getTwtCapabilities()Landroid/os/Bundle;
    .registers 4

    .line 436
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v1, "getTwtCapabilities"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Bundle;

    return-object p0
.end method

.method public installApfPacketFilter([B)Z
    .registers 4

    .line 319
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda27;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;[B)V

    const-string p1, "installApfPacketFilter"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public readApfPacketFilterData()[B
    .registers 4

    .line 328
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda30;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v1, "readApfPacketFilterData"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Z
    .registers 4

    .line 198
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;Lcom/android/server/wifi/hal/WifiStaIface$Callback;)V

    const-string p1, "registerFrameworkCallback"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setDtimMultiplier(I)Z
    .registers 4

    .line 420
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda29;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;I)V

    const-string p1, "setDtimMultiplier"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setMacAddress(Landroid/net/MacAddress;)Z
    .registers 4

    .line 336
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;Landroid/net/MacAddress;)V

    const-string p1, "setMacAddress"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setRoamingMode(I)I
    .registers 4

    const/4 v0, 0x1

    .line 428
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;I)V

    const-string p1, "setRoamingMode"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public setRoamingState(I)I
    .registers 4

    const/4 v0, 0x1

    .line 345
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;I)V

    const-string p1, "setRoamingState"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public setScanMode(Z)Z
    .registers 4

    .line 353
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;Z)V

    const-string p1, "setScanMode"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setupTwtSession(ILandroid/net/wifi/twt/TwtRequest;)Z
    .registers 5

    .line 444
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;ILandroid/net/wifi/twt/TwtRequest;)V

    const-string p1, "setupTwtSession"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startBackgroundScan(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Z
    .registers 5

    .line 361
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)V

    const-string p1, "startBackgroundScan"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startDebugPacketFateMonitoring()Z
    .registers 4

    .line 369
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda31;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;)V

    const-string v2, "startDebugPacketFateMonitoring"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startRssiMonitoring(III)Z
    .registers 6

    .line 377
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;III)V

    const-string p1, "startRssiMonitoring"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startSendingKeepAlivePackets(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Z
    .registers 16

    .line 387
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)V

    const-string p0, "startSendingKeepAlivePackets"

    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopBackgroundScan(I)Z
    .registers 4

    .line 396
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;I)V

    const-string p1, "stopBackgroundScan"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopRssiMonitoring(I)Z
    .registers 4

    .line 404
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;I)V

    const-string p1, "stopRssiMonitoring"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopSendingKeepAlivePackets(I)Z
    .registers 4

    .line 412
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda28;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;I)V

    const-string p1, "stopSendingKeepAlivePackets"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public tearDownTwtSession(II)Z
    .registers 5

    .line 452
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIface$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiStaIface;II)V

    const-string p1, "tearDownTwtSession"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
