.class public Lcom/android/server/wifi/hal/WifiNanIface;
.super Ljava/lang/Object;
.source "WifiNanIface.java"

# interfaces
.implements Lcom/android/server/wifi/hal/WifiHal$WifiInterface;


# static fields
.field static final SERVICE_NAME_FOR_OOB_DATA_PATH:Ljava/lang/String; = "Wi-Fi Aware Data Path"


# instance fields
.field private mIsSupplicantManaged:Z

.field private mName:Ljava/lang/String;

.field private mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;


# direct methods
.method public static synthetic $r8$lambda$0o7JeJoV9I2ex3MYV3TJCs93jgE(Lcom/android/server/wifi/hal/WifiNanIface;SB)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$resumeRequest$21(SB)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$1gRFsL2h0bl_wbBTcZ3AkTGLO9A(Lcom/android/server/wifi/hal/WifiNanIface;S)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$getCapabilities$2(S)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$29IDhhZg_nlDMY8X2_A4JwbrEf8(Lcom/android/server/wifi/hal/WifiNanIface;SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Ljava/lang/Boolean;
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p10}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$initiatePairing$15(SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$57pktizC6JTRtd-8LDUKckgz_IA(Lcom/android/server/wifi/hal/WifiNanIface;SBLandroid/net/wifi/aware/PublishConfig;[B[B)Ljava/lang/Boolean;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$publish$5(SBLandroid/net/wifi/aware/PublishConfig;[B[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$C7SHe2eD51hp8Ucgs0-RJg51IKU(Lcom/android/server/wifi/hal/WifiNanIface;SILandroid/net/MacAddress;I[BBZ[B[B)Ljava/lang/Boolean;
    .registers 10

    .line 0
    invoke-direct/range {p0 .. p9}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$initiateBootstrapping$18(SILandroid/net/MacAddress;I[BBZ[B[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ClyBfIjrH0Jw6OxELhJoq7ZATHk(Lcom/android/server/wifi/hal/WifiNanIface;SLjava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$createAwareNetworkInterface$10(SLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Dhng25wVXmHXNZObTrwwdufXkII(Lcom/android/server/wifi/hal/WifiNanIface;SBILandroid/net/MacAddress;[B[B)Ljava/lang/Boolean;
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$sendMessage$7(SBILandroid/net/MacAddress;[B[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$E05Agi1Occqdro9EgUePSNDol4g(Lcom/android/server/wifi/hal/WifiNanIface;SIZ[BZI[BLjava/lang/String;II)Ljava/lang/Boolean;
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p10}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$respondToPairingRequest$17(SIZ[BZI[BLjava/lang/String;II)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FiZ2bR9vgXtgkfzseqxDiCMxbCI(Lcom/android/server/wifi/hal/WifiNanIface;SLjava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$deleteAwareNetworkInterface$11(SLjava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$MF8ZlLcqs2Dvdyv13DgBmLu0WFQ(Lcom/android/server/wifi/hal/WifiNanIface;SB)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$stopPublish$8(SB)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XVNuG2RXqdQ1oYbzlteQfSIZgSw(Lcom/android/server/wifi/hal/WifiNanIface;SI)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$endDataPath$14(SI)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_3J_HaYsspmfZBnV0F_6CNEJtC4(Lcom/android/server/wifi/hal/WifiNanIface;SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)Ljava/lang/Boolean;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$subscribe$6(SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$c69SuVTWiV4HZbQ7tGbXhyM90XY(Lcom/android/server/wifi/hal/WifiNanIface;S)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$disable$4(S)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kQK0yAtMokp7vzDVTvx6XR4oe44(Lcom/android/server/wifi/hal/WifiNanIface;SIZBI)Ljava/lang/Boolean;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$respondToBootstrappingRequest$19(SIZBI)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kp8g2ymaVfOgKqg-BFdCQ_9Fdck(Lcom/android/server/wifi/hal/WifiNanIface;SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Ljava/lang/Boolean;
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p10}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$enableAndConfigure$3(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$l-j9zbRADcbPT52so8kjkK_22cM(Lcom/android/server/wifi/hal/WifiNanIface;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$getName$1()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mXoUcZDdkb7ba-gVe4_HMUiQHPE(Lcom/android/server/wifi/hal/WifiNanIface;SB)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$stopSubscribe$9(SB)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$nKPNFx01frFCDZY4ElOlOtXc3j8(Lcom/android/server/wifi/hal/WifiNanIface;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Ljava/lang/Boolean;
    .registers 13

    .line 0
    invoke-direct/range {p0 .. p12}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$initiateDataPath$12(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ta4mld_rPxNowhxYLB8EXYc-gEA(Lcom/android/server/wifi/hal/WifiNanIface;SI)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$endPairing$16(SI)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tg_GKixomci1S3MdyNCHDMtd0IY(Lcom/android/server/wifi/hal/WifiNanIface;Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$registerFrameworkCallback$0(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uW6g_9EMAvWfnieLfvmMnIEqad4(Lcom/android/server/wifi/hal/WifiNanIface;SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Ljava/lang/Boolean;
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p10}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$respondToDataPathRequest$13(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yOrR2zxWDSRVAJG_RZtEXHuBMO0(Lcom/android/server/wifi/hal/WifiNanIface;SB)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface;->lambda$suspendRequest$20(SB)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;)V
    .registers 2

    .line 321
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 322
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface;->createWifiNanIfaceAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;)Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V
    .registers 4

    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    const-string v0, "WifiNanIface"

    const-string v1, "Creating WifiNanIface using the HIDL implementation"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface;->createWifiNanIfaceHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 2

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mName:Ljava/lang/String;

    const/4 p1, 0x1

    .line 54
    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mIsSupplicantManaged:Z

    return-void
.end method

.method private synthetic lambda$createAwareNetworkInterface$10(SLjava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 453
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiNanIface;->createAwareNetworkInterface(SLjava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$deleteAwareNetworkInterface$11(SLjava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 461
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiNanIface;->deleteAwareNetworkInterface(SLjava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$disable$4(S)Ljava/lang/Boolean;
    .registers 2

    .line 399
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiNanIface;->disable(S)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$enableAndConfigure$3(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Ljava/lang/Boolean;
    .registers 11

    .line 388
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p10}, Lcom/android/server/wifi/hal/IWifiNanIface;->enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$endDataPath$14(SI)Ljava/lang/Boolean;
    .registers 3

    .line 499
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiNanIface;->endDataPath(SI)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$endPairing$16(SI)Ljava/lang/Boolean;
    .registers 3

    .line 519
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiNanIface;->endPairing(SI)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCapabilities$2(S)Ljava/lang/Boolean;
    .registers 2

    .line 376
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiNanIface;->getCapabilities(S)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getName$1()Ljava/lang/String;
    .registers 1

    .line 368
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiNanIface;->getName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$initiateBootstrapping$18(SILandroid/net/MacAddress;I[BBZ[B[B)Ljava/lang/Boolean;
    .registers 10

    .line 540
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p9}, Lcom/android/server/wifi/hal/IWifiNanIface;->initiateNanBootstrappingRequest(SILandroid/net/MacAddress;I[BBZ[B[B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$initiateDataPath$12(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Ljava/lang/Boolean;
    .registers 13

    .line 474
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p12}, Lcom/android/server/wifi/hal/IWifiNanIface;->initiateDataPath(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$initiatePairing$15(SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Ljava/lang/Boolean;
    .registers 11

    .line 509
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p10}, Lcom/android/server/wifi/hal/IWifiNanIface;->initiateNanPairingRequest(SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$publish$5(SBLandroid/net/wifi/aware/PublishConfig;[B[B)Ljava/lang/Boolean;
    .registers 6

    .line 408
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p5}, Lcom/android/server/wifi/hal/IWifiNanIface;->publish(SBLandroid/net/wifi/aware/PublishConfig;[B[B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$registerFrameworkCallback$0(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 357
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiNanIface;->registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$respondToBootstrappingRequest$19(SIZBI)Ljava/lang/Boolean;
    .registers 6

    .line 549
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p5}, Lcom/android/server/wifi/hal/IWifiNanIface;->respondToNanBootstrappingRequest(SIZBI)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$respondToDataPathRequest$13(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Ljava/lang/Boolean;
    .registers 11

    .line 489
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p10}, Lcom/android/server/wifi/hal/IWifiNanIface;->respondToDataPathRequest(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$respondToPairingRequest$17(SIZ[BZI[BLjava/lang/String;II)Ljava/lang/Boolean;
    .registers 11

    .line 529
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p10}, Lcom/android/server/wifi/hal/IWifiNanIface;->respondToPairingRequest(SIZ[BZI[BLjava/lang/String;II)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$resumeRequest$21(SB)Ljava/lang/Boolean;
    .registers 3

    .line 566
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiNanIface;->resume(SB)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$sendMessage$7(SBILandroid/net/MacAddress;[B[B)Ljava/lang/Boolean;
    .registers 7

    .line 428
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p6}, Lcom/android/server/wifi/hal/IWifiNanIface;->sendMessage(SBILandroid/net/MacAddress;[B[B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopPublish$8(SB)Ljava/lang/Boolean;
    .registers 3

    .line 437
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiNanIface;->stopPublish(SB)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopSubscribe$9(SB)Ljava/lang/Boolean;
    .registers 3

    .line 445
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiNanIface;->stopSubscribe(SB)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$subscribe$6(SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)Ljava/lang/Boolean;
    .registers 6

    .line 418
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface/range {p0 .. p5}, Lcom/android/server/wifi/hal/IWifiNanIface;->subscribe(SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$suspendRequest$20(SB)Ljava/lang/Boolean;
    .registers 3

    .line 558
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiNanIface;->suspend(SB)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 336
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    if-nez p0, :cond_1d

    .line 337
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiNanIface is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiNanIface"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 340
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public createAwareNetworkInterface(SLjava/lang/String;)Z
    .registers 5

    .line 452
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SLjava/lang/String;)V

    const-string p1, "createAwareNetworkInterface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method protected createWifiNanIfaceAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;)Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;
    .registers 2

    .line 332
    new-instance p0, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceAidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiNanIface;)V

    return-object p0
.end method

.method protected createWifiNanIfaceHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;
    .registers 2

    .line 327
    new-instance p0, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;

    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiNanIfaceHidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V

    return-object p0
.end method

.method public deleteAwareNetworkInterface(SLjava/lang/String;)Z
    .registers 5

    .line 460
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SLjava/lang/String;)V

    const-string p1, "deleteAwareNetworkInterface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public disable(S)Z
    .registers 4

    .line 398
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;S)V

    const-string p1, "disable"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public enableAndConfigure(SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)Z
    .registers 24

    .line 387
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move-object/from16 v12, p10

    invoke-direct/range {v1 .. v12}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SLandroid/net/wifi/aware/ConfigRequest;ZZZZIIILcom/android/server/wifi/hal/WifiNanIface$PowerParameters;)V

    const-string p1, "enableAndConfigure"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public enableVerboseLogging(Z)V
    .registers 2

    .line 347
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mWifiNanIface:Lcom/android/server/wifi/hal/IWifiNanIface;

    if-eqz p0, :cond_7

    .line 348
    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiNanIface;->enableVerboseLogging(Z)V

    :cond_7
    return-void
.end method

.method public endDataPath(SI)Z
    .registers 5

    .line 498
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SI)V

    const-string p1, "endDataPath"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public endPairing(SI)Z
    .registers 5

    .line 518
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SI)V

    const-string p1, "initiatePairing"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getCapabilities(S)Z
    .registers 4

    .line 375
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;S)V

    const-string p1, "getCapabilities"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getName()Ljava/lang/String;
    .registers 4

    .line 366
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 367
    :cond_5
    new-instance v0, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;)V

    const-string v1, "getName"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public initiateBootstrapping(SILandroid/net/MacAddress;I[BBZ[B[B)Z
    .registers 22

    .line 539
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    invoke-direct/range {v1 .. v11}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SILandroid/net/MacAddress;I[BBZ[B[B)V

    const-string p1, "initiateBootstrapping"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public initiateDataPath(SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
    .registers 28

    .line 473
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;

    move-object v2, p0

    move/from16 v3, p1

    move/from16 v4, p2

    move/from16 v5, p3

    move/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    move-object/from16 v10, p8

    move-object/from16 v11, p9

    move-object/from16 v12, p10

    move/from16 v13, p11

    move/from16 v14, p12

    invoke-direct/range {v1 .. v14}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SIIILandroid/net/MacAddress;Ljava/lang/String;Z[BLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)V

    const-string v3, "initiateDataPath"

    invoke-direct {p0, v3, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public initiatePairing(SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)Z
    .registers 24

    .line 508
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    invoke-direct/range {v1 .. v12}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SILandroid/net/MacAddress;[BZI[BLjava/lang/String;II)V

    const-string p1, "initiatePairing"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public isSupplicantManaged()Z
    .registers 1

    .line 59
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiNanIface;->mIsSupplicantManaged:Z

    return p0
.end method

.method public publish(SBLandroid/net/wifi/aware/PublishConfig;[B[B)Z
    .registers 14

    .line 407
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda17;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SBLandroid/net/wifi/aware/PublishConfig;[B[B)V

    const-string p0, "publish"

    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiNanIface$Callback;)Z
    .registers 4

    .line 356
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;Lcom/android/server/wifi/hal/WifiNanIface$Callback;)V

    const-string p1, "registerFrameworkCallback"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public respondToBootstrappingRequest(SIZBI)Z
    .registers 14

    .line 548
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SIZBI)V

    const-string p0, "initiateBootstrapping"

    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public respondToDataPathRequest(SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)Z
    .registers 24

    .line 488
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda18;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    invoke-direct/range {v1 .. v12}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SZILjava/lang/String;[BZLcom/android/server/wifi/aware/Capabilities;Landroid/net/wifi/aware/WifiAwareDataPathSecurityConfig;BZ)V

    const-string p1, "respondToDataPathRequest"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public respondToPairingRequest(SIZ[BZI[BLjava/lang/String;II)Z
    .registers 24

    .line 528
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda9;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    move-object/from16 v10, p8

    move/from16 v11, p9

    move/from16 v12, p10

    invoke-direct/range {v1 .. v12}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SIZ[BZI[BLjava/lang/String;II)V

    const-string p1, "respondToPairingRequest"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public resumeRequest(SB)Z
    .registers 5

    .line 565
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SB)V

    const-string p1, "resumeRequest"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public sendMessage(SBILandroid/net/MacAddress;[B[B)Z
    .registers 16

    .line 427
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move-object v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SBILandroid/net/MacAddress;[B[B)V

    const-string p0, "sendMessage"

    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopPublish(SB)Z
    .registers 5

    .line 436
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SB)V

    const-string p1, "stopPublish"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopSubscribe(SB)Z
    .registers 5

    .line 444
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SB)V

    const-string p1, "stopSubscribe"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public subscribe(SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)Z
    .registers 14

    .line 417
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda12;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SBLandroid/net/wifi/aware/SubscribeConfig;[B[B)V

    const-string p0, "subscribe"

    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public suspendRequest(SB)Z
    .registers 5

    .line 557
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiNanIface$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/hal/WifiNanIface;SB)V

    const-string p1, "suspendRequest"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiNanIface;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
