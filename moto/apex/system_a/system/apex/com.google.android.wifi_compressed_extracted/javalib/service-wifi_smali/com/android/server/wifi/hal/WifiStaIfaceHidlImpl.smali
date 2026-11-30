.class public Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;
.super Ljava/lang/Object;
.source "WifiStaIfaceHidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiStaIface;


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFrameworkCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

.field private mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIfaceEventCallback;

.field private mIfaceName:Ljava/lang/String;

.field private mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private final mWifiLinkLayerAllRadiosStatsAggregationEnabled:Z

.field private mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;


# direct methods
.method public static synthetic $r8$lambda$1-O5tPRcNcDwnEYFxk9DrDh0yHg(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerStats;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getLinkLayerStatsV1_5Internal$34(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerStats;)V

    return-void
.end method

.method public static synthetic $r8$lambda$199MUyvm5sOKQsDP7fj3ppLS0gw(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaApfPacketFilterCapabilities;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getApfPacketFilterCapabilitiesInternal$26(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaApfPacketFilterCapabilities;)V

    return-void
.end method

.method public static synthetic $r8$lambda$2pk_CHU1cIpGLGeQr2waYZ_JTNY(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Ljava/util/BitSet;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getCapabilities$7()Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5FCNkwUONZL2Oufynkktws9uibQ(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerStats;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getLinkLayerStatsV1_3Internal$33(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerStats;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7wa-_v0pmnxkinVFRmisOb_swVs(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getNameInternal$25(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$A_LNCCWJcUyHN24JaChl5moQau4(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getName$1()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$A_yVXM2EgwdNywErcv3TeLSriGc(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$stopRssiMonitoring$23(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Ads4dW6PAZfKWLbRzONBoqV6Kh4(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Ljava/util/List;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getDebugTxPacketFatesInternal$30(Ljava/lang/String;Ljava/util/List;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$F5-FqNlHb4JPIXwQnWVy-LZRUwM(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/WifiNative$ScanCapabilities;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getBackgroundScanCapabilities$6()Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FRAfXhavVgTKIh-UCRSomh2__RY(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanCapabilities;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getBackgroundScanCapabilitiesInternal$27(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanCapabilities;)V

    return-void
.end method

.method public static synthetic $r8$lambda$GEIYG2QnOKUIl4SO-Ox2Wq08N5A(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Landroid/net/apf/ApfCapabilities;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getApfPacketFilterCapabilities$5()Landroid/net/apf/ApfCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GQ92zN3MJ3omajEltudVZ4ezM5U(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Landroid/net/MacAddress;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$setMacAddress$15(Landroid/net/MacAddress;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$KiFWoRTeFHnMBY7-0LSxPQnvLWg(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerStats;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getLinkLayerStatsV1_0Internal$32(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerStats;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LkCfN1fzFfIA2rO7c8U9cbzeuuI(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getDebugRxPacketFates$8()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LusIymMrSg5f2rsLCyBalHj9wLM(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getRoamingCapabilities$12()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$M6ct9CiuDM23F9H4vZ5LcWvE9O4(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$readApfPacketFilterDataInternal$37(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NmbRyQXCzyFnshW7xe-aPk8WQMM(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$stopSendingKeepAlivePackets$24(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OEcSAYz-inE6RUIQLTsNGHBN9gM(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Ljava/lang/Boolean;
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$startSendingKeepAlivePackets$21(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QlqX5iLqwXCfxdd5rwrNQWDBwis(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/util/List;Ljava/util/List;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$configureRoaming$2(Ljava/util/List;Ljava/util/List;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$QsCu1--NC3vTb3Lz3Ch6P3qzHdg(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getLinkLayerStatsV1_6Internal$35(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;)V

    return-void
.end method

.method public static synthetic $r8$lambda$R4w31pxFPVhUV5gdCZkadRWfPeA(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getLinkLayerStats$11()Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VKHZN95VgMBGwAm5S5rIVhT520E(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$stopBackgroundScan$22(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VpDaJV6nVSzphq1Ont67EcFXHnU(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$setRoamingState$16(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$W5yXmmQ3um9sAB35C8rt_g2AfYE(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$startDebugPacketFateMonitoring$19()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Z18eEJ3R8SzFom1R_OYyvhK7ZJI(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Z)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$enableLinkLayerStatsCollection$3(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$cKCxktJNfSDcM7WXS8TAywXG0ls(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;[B)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getFactoryMacAddressInternal$31(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;[B)V

    return-void
.end method

.method public static synthetic $r8$lambda$hKQXesCyF0PGv3RfcW-Ozn8jzLs(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Landroid/net/MacAddress;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getFactoryMacAddress$10()Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$j_OQ8fAVogkzMeQ-Sv_mVafm6Zs(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;III)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$startRssiMonitoring$20(III)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ltxJVjWlN-fF5KCK47wCJp4n5E4(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingCapabilities;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getRoamingCapabilitiesInternal$36(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingCapabilities;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nHtAlzxFwvELlGqT67pNw0wA0pQ(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)[B
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$readApfPacketFilterData$14()[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$noIRQBS5kuCeJPdfIfpSaII96y0(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;[B)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$installApfPacketFilter$13([B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qYRK9OTqT30U8D8oCgYMEpHF6e8(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$startBackgroundScan$18(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rN7QaW-WigvWG8vZOLQyrowzXic(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getCapabilitiesInternal$28(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$s7e_Fz3ZpTGOXzuHR8SkGMJ_Okc(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Ljava/util/List;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getDebugRxPacketFatesInternal$29(Ljava/lang/String;Ljava/util/List;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sELwwqiyMlBoaEF7Pnlh_03XrM0(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Z)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$setScanMode$17(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$tU5R60D7IL_P-tyBFuVAiSSCQuw(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$registerFrameworkCallback$0(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ucpZ2_iWrwqOaBLVKw4Zp6nB8Fo(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Z)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$enableNdOffload$4(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xWIqAXME2Gw6g3_vgbQsbT_EGuU(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->lambda$getDebugTxPacketFates$9()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)Lcom/android/server/wifi/hal/WifiStaIface$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhidlToFrameworkScanDatas(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;ILjava/util/ArrayList;)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hidlToFrameworkScanDatas(ILjava/util/ArrayList;)[Landroid/net/wifi/WifiScanner$ScanData;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mhidlToFrameworkScanResult(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;)Landroid/net/wifi/ScanResult;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hidlToFrameworkScanResult(Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;)Landroid/net/wifi/ScanResult;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 4

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    .line 87
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mContext:Landroid/content/Context;

    .line 88
    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 89
    new-instance p1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$StaIfaceEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl-IA;)V

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIfaceEventCallback;

    .line 90
    iget-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f020034

    .line 91
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiLinkLayerAllRadiosStatsAggregationEnabled:Z

    return-void
.end method

.method private aggregateFrameworkRadioStatsFromHidl_1_3(ILcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;)V
    .registers 8

    .line 1292
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiLinkLayerAllRadiosStatsAggregationEnabled:Z

    if-nez p0, :cond_7

    if-lez p1, :cond_7

    return-void

    .line 1296
    :cond_7
    iget p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    iget-object p1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMs:I

    add-int/2addr p0, v0

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    .line 1297
    iget p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time:I

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMs:I

    add-int/2addr p0, v0

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time:I

    .line 1301
    iget-object p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    if-nez p0, :cond_25

    .line 1302
    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMsPerLevel:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [I

    iput-object p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    :cond_25
    const/4 p0, 0x0

    move p1, p0

    .line 1305
    :goto_27
    iget-object v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget-object v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMsPerLevel:Ljava/util/ArrayList;

    .line 1304
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_4c

    iget-object v0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    array-length v1, v0

    if-ge p1, v1, :cond_4c

    .line 1306
    aget v1, v0, p1

    iget-object v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMsPerLevel:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/2addr v1, v2

    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_27

    .line 1308
    :cond_4c
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->rx_time:I

    iget-object v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->rxTimeInMs:I

    add-int/2addr p1, v1

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->rx_time:I

    .line 1309
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_scan:I

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_scan:I

    .line 1310
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_nan_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_nan_scan:I

    .line 1311
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_background_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_background_scan:I

    .line 1312
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_roam_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_roam_scan:I

    .line 1313
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_pno_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_pno_scan:I

    .line 1314
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_hs20_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_hs20_scan:I

    .line 1317
    iget-object p1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    :goto_85
    if-ge p0, p3, :cond_bc

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p0, p0, 0x1

    check-cast v0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;

    .line 1318
    iget-object v1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;

    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->centerFreq:I

    .line 1319
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    if-nez v1, :cond_ad

    .line 1321
    new-instance v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;-><init>()V

    .line 1322
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;

    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->centerFreq:I

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequency:I

    .line 1323
    iget-object v3, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1325
    :cond_ad
    iget v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    iget v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;->onTimeInMs:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    .line 1326
    iget v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;->ccaBusyTimeInMs:I

    add-int/2addr v2, v0

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    goto :goto_85

    .line 1328
    :cond_bc
    iget p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->numRadios:I

    add-int/lit8 p0, p0, 0x1

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->numRadios:I

    return-void
.end method

.method private aggregateFrameworkRadioStatsFromHidl_1_6(ILcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;)V
    .registers 8

    .line 1339
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiLinkLayerAllRadiosStatsAggregationEnabled:Z

    if-nez p0, :cond_7

    if-lez p1, :cond_7

    return-void

    .line 1343
    :cond_7
    iget p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    iget-object p1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMs:I

    add-int/2addr p0, v0

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    .line 1344
    iget p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time:I

    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMs:I

    add-int/2addr p0, v0

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time:I

    .line 1348
    iget-object p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    if-nez p0, :cond_25

    .line 1349
    iget-object p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMsPerLevel:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [I

    iput-object p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    :cond_25
    const/4 p0, 0x0

    move p1, p0

    .line 1352
    :goto_27
    iget-object v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget-object v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMsPerLevel:Ljava/util/ArrayList;

    .line 1351
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p1, v0, :cond_4c

    iget-object v0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    array-length v1, v0

    if-ge p1, v1, :cond_4c

    .line 1353
    aget v1, v0, p1

    iget-object v2, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget-object v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMsPerLevel:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    add-int/2addr v1, v2

    aput v1, v0, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_27

    .line 1355
    :cond_4c
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->rx_time:I

    iget-object v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->rxTimeInMs:I

    add-int/2addr p1, v1

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->rx_time:I

    .line 1356
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_scan:I

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_scan:I

    .line 1357
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_nan_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_nan_scan:I

    .line 1358
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_background_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_background_scan:I

    .line 1359
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_roam_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_roam_scan:I

    .line 1360
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_pno_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_pno_scan:I

    .line 1361
    iget p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_hs20_scan:I

    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    add-int/2addr p1, v0

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_hs20_scan:I

    .line 1364
    iget-object p1, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    :goto_85
    if-ge p0, p3, :cond_bc

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p0, p0, 0x1

    check-cast v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;

    .line 1365
    iget-object v1, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    .line 1366
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    if-nez v1, :cond_ad

    .line 1368
    new-instance v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;-><init>()V

    .line 1369
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequency:I

    .line 1370
    iget-object v3, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 1372
    :cond_ad
    iget v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    iget v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->onTimeInMs:I

    add-int/2addr v2, v3

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    .line 1373
    iget v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->ccaBusyTimeInMs:I

    add-int/2addr v2, v0

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    goto :goto_85

    .line 1375
    :cond_bc
    iget p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->numRadios:I

    add-int/lit8 p0, p0, 0x1

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats;->numRadios:I

    return-void
.end method

.method private configureRoamingInternal(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z
    .registers 6

    .line 398
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingConfig;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingConfig;-><init>()V

    .line 399
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingConfig;->ssidWhitelist:Ljava/util/ArrayList;

    .line 400
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    iput-object p3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingConfig;->bssidBlacklist:Ljava/util/ArrayList;

    .line 401
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_17
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_2d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/net/MacAddress;

    .line 402
    iget-object v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingConfig;->bssidBlacklist:Ljava/util/ArrayList;

    invoke-virtual {p3}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p3

    invoke-virtual {v1, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_17

    .line 405
    :cond_2d
    :try_start_2d
    iget-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {p2, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->configureRoaming(Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingConfig;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 406
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_2d .. :try_end_37} :catch_38

    return p0

    :catch_38
    move-exception p2

    .line 408
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private enableLinkLayerStatsCollectionInternal(Ljava/lang/String;Z)Z
    .registers 4

    .line 415
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->enableLinkLayerStatsCollection(Z)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 416
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 418
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private enableNdOffloadInternal(Ljava/lang/String;Z)Z
    .registers 4

    .line 425
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->enableNdOffload(Z)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 426
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 428
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalBackgroundScanParams(Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;
    .registers 4

    .line 1380
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;-><init>()V

    .line 1381
    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->basePeriodInMs:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->basePeriodInMs:I

    .line 1382
    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->maxApPerScan:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->maxApPerScan:I

    .line 1383
    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->reportThresholdPercent:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdPercent:I

    .line 1384
    iget v1, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->reportThresholdNumScans:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->reportThresholdNumScans:I

    .line 1385
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;->buckets:Ljava/util/List;

    if-eqz p0, :cond_33

    .line 1386
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiNative$BucketSettings;

    .line 1387
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;->buckets:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->frameworkToHalBucketParams(Lcom/android/server/wifi/WifiNative$BucketSettings;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1d

    :cond_33
    return-object v0
.end method

.method private static frameworkToHalBucketParams(Lcom/android/server/wifi/WifiNative$BucketSettings;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;
    .registers 7

    .line 1395
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;-><init>()V

    .line 1396
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->bucket:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->bucketIdx:I

    .line 1397
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->band:I

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->frameworkToHalWifiBand(I)I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->band:I

    .line 1398
    iget-object v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->channels:[Lcom/android/server/wifi/WifiNative$ChannelSettings;

    if-eqz v1, :cond_29

    .line 1399
    array-length v2, v1

    const/4 v3, 0x0

    :goto_17
    if-ge v3, v2, :cond_29

    aget-object v4, v1, v3

    .line 1400
    iget-object v5, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->frequencies:Ljava/util/ArrayList;

    iget v4, v4, Lcom/android/server/wifi/WifiNative$ChannelSettings;->frequency:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_17

    .line 1403
    :cond_29
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->period_ms:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->periodInMs:I

    .line 1404
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->report_events:I

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->frameworkToHalReportSchemeMask(I)I

    move-result v1

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->eventReportScheme:I

    .line 1405
    iget v1, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->max_period_ms:I

    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialMaxPeriodInMs:I

    const/4 v1, 0x2

    .line 1410
    iput v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialBase:I

    .line 1411
    iget p0, p0, Lcom/android/server/wifi/WifiNative$BucketSettings;->step_count:I

    iput p0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanBucketParameters;->exponentialStepCount:I

    return-object v0
.end method

.method private static frameworkToHalReportSchemeMask(I)I
    .registers 4

    .line 1468
    new-instance v0, Lcom/android/server/wifi/util/BitMask;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/BitMask;-><init>(I)V

    const/4 v1, 0x1

    .line 1469
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v1

    const/4 v2, 0x2

    .line 1472
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v2

    if-eqz v2, :cond_13

    or-int/lit8 v1, v1, 0x2

    :cond_13
    const/4 v2, 0x4

    .line 1475
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v2

    if-eqz v2, :cond_1c

    or-int/lit8 v1, v1, 0x4

    .line 1478
    :cond_1c
    iget v0, v0, Lcom/android/server/wifi/util/BitMask;->value:I

    if-nez v0, :cond_21

    return v1

    :cond_21
    const-string v0, "bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalStaRoamingState(I)B
    .registers 3

    if-eqz p0, :cond_1b

    const/4 v0, 0x1

    if-eq p0, v0, :cond_1a

    .line 814
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid firmware roaming state enum: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiStaIfaceHidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_1a
    return v0

    :cond_1b
    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalWifiBand(I)I
    .registers 2

    if-eqz p0, :cond_35

    const/4 v0, 0x1

    if-eq p0, v0, :cond_34

    const/4 v0, 0x2

    if-eq p0, v0, :cond_34

    const/4 v0, 0x3

    if-eq p0, v0, :cond_34

    const/4 v0, 0x4

    if-eq p0, v0, :cond_34

    const/4 v0, 0x6

    if-eq p0, v0, :cond_34

    const/4 v0, 0x7

    if-eq p0, v0, :cond_34

    const/16 v0, 0x8

    if-eq p0, v0, :cond_34

    const/16 v0, 0xb

    if-eq p0, v0, :cond_34

    const/16 v0, 0x1b

    if-eq p0, v0, :cond_34

    const/16 v0, 0x1f

    if-eq p0, v0, :cond_34

    const/16 v0, 0xf

    if-eq p0, v0, :cond_34

    const/16 v0, 0x10

    if-ne p0, v0, :cond_2d

    return v0

    .line 1455
    :cond_2d
    const-string v0, "bad band "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_34
    return v0

    :cond_35
    const/4 p0, 0x0

    return p0
.end method

.method private getApfPacketFilterCapabilitiesInternal(Ljava/lang/String;)Landroid/net/apf/ApfCapabilities;
    .registers 5

    .line 434
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    new-instance v1, Landroid/net/apf/ApfCapabilities;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2, v2}, Landroid/net/apf/ApfCapabilities;-><init>(III)V

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 437
    :try_start_b
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda34;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->getApfPacketFilterCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getApfPacketFilterCapabilitiesCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_b .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v1

    .line 446
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 448
    :goto_1a
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Landroid/net/apf/ApfCapabilities;

    return-object p0
.end method

.method private getBackgroundScanCapabilitiesInternal(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ScanCapabilities;
    .registers 5

    .line 452
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 454
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->getBackgroundScanCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getBackgroundScanCapabilitiesCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 466
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 468
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    return-object p0
.end method

.method private getCapabilitiesInternal(Ljava/lang/String;)Ljava/util/BitSet;
    .registers 5

    .line 472
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 474
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda33;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda33;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->getCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getCapabilitiesCallback;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_15

    goto :goto_19

    :catch_15
    move-exception v1

    .line 480
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 482
    :goto_19
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/BitSet;

    return-object p0
.end method

.method private getDebugRxPacketFatesInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 487
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 488
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda28;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->getDebugRxPacketFates(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getDebugRxPacketFatesCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_f} :catch_10

    return-object v0

    :catch_10
    move-exception v0

    .line 502
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 503
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private getDebugTxPacketFatesInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 509
    :try_start_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 510
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda29;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda29;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Ljava/util/List;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->getDebugTxPacketFates(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getDebugTxPacketFatesCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_f} :catch_10

    return-object v0

    :catch_10
    move-exception v0

    .line 524
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 525
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0
.end method

.method private getFactoryMacAddressInternal(Ljava/lang/String;)Landroid/net/MacAddress;
    .registers 5

    .line 530
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 532
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface;

    move-result-object v1

    if-nez v1, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 534
    :cond_d
    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface;->getFactoryMacAddress(Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface$getFactoryMacAddressCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v1

    .line 540
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 542
    :goto_1a
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Landroid/net/MacAddress;

    return-object p0
.end method

.method private getLinkLayerStatsInternal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 3

    .line 546
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_6Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiStaIface;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 547
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getLinkLayerStatsV1_6Internal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0

    .line 548
    :cond_b
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiStaIface;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 549
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getLinkLayerStatsV1_5Internal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0

    .line 550
    :cond_16
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 551
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getLinkLayerStatsV1_3Internal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0

    .line 553
    :cond_21
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getLinkLayerStatsV1_0Internal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0
.end method

.method private getLinkLayerStatsV1_0Internal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 5

    .line 558
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "V1_0"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 559
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 561
    :try_start_16
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->getLinkLayerStats(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getLinkLayerStatsCallback;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_20} :catch_29

    .line 570
    iget-object p1, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerStats;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->frameworkFromHalLinkLayerStats(Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0

    :catch_29
    move-exception v0

    .line 567
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private getLinkLayerStatsV1_3Internal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 6

    .line 574
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "V1_3"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 575
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    const/4 v1, 0x0

    .line 578
    :try_start_17
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface;

    move-result-object v2

    if-nez v2, :cond_1e

    return-object v1

    .line 580
    :cond_1e
    new-instance v3, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda8;

    invoke-direct {v3, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface;->getLinkLayerStats_1_3(Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface$getLinkLayerStats_1_3Callback;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_26} :catch_2f

    .line 589
    iget-object p1, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerStats;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->frameworkFromHalLinkLayerStats_1_3(Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0

    :catch_2f
    move-exception v0

    .line 586
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return-object v1
.end method

.method private getLinkLayerStatsV1_5Internal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 6

    .line 593
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "V1_5"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 594
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    const/4 v1, 0x0

    .line 597
    :try_start_17
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiStaIface;

    move-result-object v2

    if-nez v2, :cond_1e

    return-object v1

    .line 599
    :cond_1e
    new-instance v3, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda13;

    invoke-direct {v3, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiStaIface;->getLinkLayerStats_1_5(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiStaIface$getLinkLayerStats_1_5Callback;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_26} :catch_2f

    .line 608
    iget-object p1, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerStats;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->frameworkFromHalLinkLayerStats_1_5(Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0

    :catch_2f
    move-exception v0

    .line 605
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return-object v1
.end method

.method private getLinkLayerStatsV1_6Internal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 6

    .line 612
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "V1_6"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 613
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    const/4 v1, 0x0

    .line 616
    :try_start_17
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_6Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiStaIface;

    move-result-object v2

    if-nez v2, :cond_1e

    return-object v1

    .line 618
    :cond_1e
    new-instance v3, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda12;

    invoke-direct {v3, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v2, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiStaIface;->getLinkLayerStats_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiStaIface$getLinkLayerStats_1_6Callback;)V
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_17 .. :try_end_26} :catch_31
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_26} :catch_2f

    .line 630
    iget-object p1, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->frameworkFromHalLinkLayerStats_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0

    :catch_2f
    move-exception v0

    goto :goto_33

    :catch_31
    move-exception v0

    goto :goto_37

    .line 627
    :goto_33
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleException(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v1

    .line 624
    :goto_37
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return-object v1
.end method

.method private getNameInternal(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 381
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mIfaceName:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    .line 382
    :cond_5
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 384
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;->getName(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface$getNameCallback;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_15

    goto :goto_19

    :catch_15
    move-exception v1

    .line 391
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 393
    :goto_19
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method private getRoamingCapabilitiesInternal(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 5

    .line 634
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 636
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->getRoamingCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface$getRoamingCapabilitiesCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 645
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 647
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    return-object p0
.end method

.method private static halToFrameworkPktFateFrameType(I)B
    .registers 2

    if-eqz p0, :cond_11

    const/4 v0, 0x1

    if-eq p0, v0, :cond_10

    const/4 v0, 0x2

    if-ne p0, v0, :cond_9

    return v0

    .line 828
    :cond_9
    const-string v0, "bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_10
    return v0

    :cond_11
    const/4 p0, 0x0

    return p0
.end method

.method private static halToFrameworkRxPktFate(I)B
    .registers 2

    packed-switch p0, :pswitch_data_24

    .line 857
    const-string v0, "bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :pswitch_a
    const/16 p0, 0xa

    return p0

    :pswitch_d
    const/16 p0, 0x9

    return p0

    :pswitch_10
    const/16 p0, 0x8

    return p0

    :pswitch_13
    const/4 p0, 0x7

    return p0

    :pswitch_15
    const/4 p0, 0x6

    return p0

    :pswitch_17
    const/4 p0, 0x5

    return p0

    :pswitch_19
    const/4 p0, 0x4

    return p0

    :pswitch_1b
    const/4 p0, 0x3

    return p0

    :pswitch_1d
    const/4 p0, 0x2

    return p0

    :pswitch_1f
    const/4 p0, 0x1

    return p0

    :pswitch_21
    const/4 p0, 0x0

    return p0

    nop

    :pswitch_data_24
    .packed-switch 0x0
        :pswitch_21
        :pswitch_1f
        :pswitch_1d
        :pswitch_1b
        :pswitch_19
        :pswitch_17
        :pswitch_15
        :pswitch_13
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method

.method private static halToFrameworkTxPktFate(I)B
    .registers 2

    packed-switch p0, :pswitch_data_20

    .line 884
    const-string v0, "bad "

    invoke-static {v0, p0}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :pswitch_a
    const/16 p0, 0x9

    return p0

    :pswitch_d
    const/16 p0, 0x8

    return p0

    :pswitch_10
    const/4 p0, 0x7

    return p0

    :pswitch_12
    const/4 p0, 0x6

    return p0

    :pswitch_14
    const/4 p0, 0x5

    return p0

    :pswitch_16
    const/4 p0, 0x4

    return p0

    :pswitch_18
    const/4 p0, 0x3

    return p0

    :pswitch_1a
    const/4 p0, 0x2

    return p0

    :pswitch_1c
    const/4 p0, 0x1

    return p0

    :pswitch_1e
    const/4 p0, 0x0

    return p0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
        :pswitch_18
        :pswitch_16
        :pswitch_14
        :pswitch_12
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method

.method private handleException(Ljava/lang/Exception;Ljava/lang/String;)V
    .registers 3

    .line 1571
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with exception: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    .line 1566
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiStaIfaceHidlImpl"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 1567
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    return-void
.end method

.method private static hasCapability(JJ)Z
    .registers 4

    .line 0
    and-long/2addr p0, p2

    const-wide/16 p2, 0x0

    cmp-long p0, p0, p2

    if-eqz p0, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    const/4 p0, 0x0

    return p0
.end method

.method private static hidlToFrameworkScanDataFlags(I)I
    .registers 2

    .line 0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_4

    return v0

    :cond_4
    const/4 p0, 0x0

    return p0
.end method

.method private hidlToFrameworkScanDatas(ILjava/util/ArrayList;)[Landroid/net/wifi/WifiScanner$ScanData;
    .registers 15

    const/4 v0, 0x0

    if-eqz p2, :cond_3b

    .line 1530
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_3b

    .line 1531
    :cond_a
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Landroid/net/wifi/WifiScanner$ScanData;

    .line 1533
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v0

    :goto_15
    if-ge v3, v2, :cond_3a

    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;

    .line 1534
    iget v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->flags:I

    invoke-static {v5}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hidlToFrameworkScanDataFlags(I)I

    move-result v8

    .line 1535
    iget-object v5, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->results:Ljava/util/ArrayList;

    invoke-direct {p0, v5}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hidlToFrameworkScanResults(Ljava/util/ArrayList;)[Landroid/net/wifi/ScanResult;

    move-result-object v11

    add-int/lit8 v5, v0, 0x1

    .line 1536
    new-instance v6, Landroid/net/wifi/WifiScanner$ScanData;

    iget v9, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanData;->bucketsScanned:I

    const/4 v10, 0x0

    move v7, p1

    invoke-direct/range {v6 .. v11}, Landroid/net/wifi/WifiScanner$ScanData;-><init>(IIII[Landroid/net/wifi/ScanResult;)V

    aput-object v6, v1, v0

    move v0, v5

    goto :goto_15

    :cond_3a
    return-object v1

    .line 1530
    :cond_3b
    :goto_3b
    new-array p0, v0, [Landroid/net/wifi/WifiScanner$ScanData;

    return-object p0
.end method

.method private hidlToFrameworkScanResult(Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;)Landroid/net/wifi/ScanResult;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 1485
    :cond_4
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->ssid:Ljava/util/ArrayList;

    .line 1486
    invoke-static {v1}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v1

    .line 1485
    invoke-static {v1}, Landroid/net/wifi/WifiSsid;->fromBytes([B)Landroid/net/wifi/WifiSsid;

    move-result-object v1

    .line 1489
    :try_start_e
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->bssid:[B

    invoke-static {v2}, Lcom/android/server/wifi/util/NativeUtil;->macAddressFromByteArray([B)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0
    :try_end_18
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_18} :catch_39

    .line 1494
    new-instance v2, Landroid/net/wifi/ScanResult;

    invoke-direct {v2}, Landroid/net/wifi/ScanResult;-><init>()V

    .line 1495
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-virtual {p0, v1, v0}, Lcom/android/server/wifi/SsidTranslator;->getTranslatedSsidAndRecordBssidCharset(Landroid/net/wifi/WifiSsid;Landroid/net/MacAddress;)Landroid/net/wifi/WifiSsid;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/net/wifi/ScanResult;->setWifiSsid(Landroid/net/wifi/WifiSsid;)V

    .line 1497
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v2, Landroid/net/wifi/ScanResult;->BSSID:Ljava/lang/String;

    .line 1498
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->rssi:I

    iput p0, v2, Landroid/net/wifi/ScanResult;->level:I

    .line 1499
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->frequency:I

    iput p0, v2, Landroid/net/wifi/ScanResult;->frequency:I

    .line 1500
    iget-wide p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;->timeStampInUs:J

    iput-wide p0, v2, Landroid/net/wifi/ScanResult;->timestamp:J

    return-object v2

    :catch_39
    move-exception p0

    .line 1491
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "Failed to get BSSID of scan result: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0
.end method

.method private hidlToFrameworkScanResults(Ljava/util/ArrayList;)[Landroid/net/wifi/ScanResult;
    .registers 8

    const/4 v0, 0x0

    if-eqz p1, :cond_34

    .line 1505
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_34

    .line 1506
    :cond_a
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Landroid/net/wifi/ScanResult;

    .line 1508
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    move v3, v0

    :goto_15
    if-ge v3, v2, :cond_33

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;

    .line 1509
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hidlToFrameworkScanResult(Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaScanResult;)Landroid/net/wifi/ScanResult;

    move-result-object v4

    if-nez v4, :cond_2d

    .line 1511
    const-string v4, "WifiStaIfaceHidlImpl"

    const-string v5, "hidlToFrameworkScanResults: unable to convert hidl to framework scan result!"

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_15

    :cond_2d
    add-int/lit8 v5, v0, 0x1

    .line 1515
    aput-object v4, v1, v0

    move v0, v5

    goto :goto_15

    :cond_33
    return-object v1

    .line 1505
    :cond_34
    :goto_34
    new-array p0, v0, [Landroid/net/wifi/ScanResult;

    return-object p0
.end method

.method private installApfPacketFilterInternal(Ljava/lang/String;[B)Z
    .registers 5

    const/4 v0, 0x0

    .line 653
    :try_start_1
    invoke-static {p2}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object p2

    .line 654
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v1, v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->installApfPacketFilter(ILjava/util/ArrayList;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 655
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_f} :catch_10

    return p0

    :catch_10
    move-exception p2

    .line 657
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z
    .registers 3

    .line 1560
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    .line 1561
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with status: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$configureRoaming$2(Ljava/util/List;Ljava/util/List;)Ljava/lang/Boolean;
    .registers 4

    .line 120
    const-string v0, "configureRoaming"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->configureRoamingInternal(Ljava/lang/String;Ljava/util/List;Ljava/util/List;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$enableLinkLayerStatsCollection$3(Z)Ljava/lang/Boolean;
    .registers 3

    .line 129
    const-string v0, "enableLinkLayerStatsCollection"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->enableLinkLayerStatsCollectionInternal(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$enableNdOffload$4(Z)Ljava/lang/Boolean;
    .registers 3

    .line 138
    const-string v0, "enableNdOffload"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->enableNdOffloadInternal(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getApfPacketFilterCapabilities$5()Landroid/net/apf/ApfCapabilities;
    .registers 2

    .line 147
    const-string v0, "getApfPacketFilterCapabilities"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getApfPacketFilterCapabilitiesInternal(Ljava/lang/String;)Landroid/net/apf/ApfCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getApfPacketFilterCapabilitiesInternal$26(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaApfPacketFilterCapabilities;)V
    .registers 5

    .line 438
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_13

    .line 439
    new-instance p0, Landroid/net/apf/ApfCapabilities;

    iget p1, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaApfPacketFilterCapabilities;->version:I

    iget p3, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaApfPacketFilterCapabilities;->maxLength:I

    sget p4, Landroid/system/OsConstants;->ARPHRD_ETHER:I

    invoke-direct {p0, p1, p3, p4}, Landroid/net/apf/ApfCapabilities;-><init>(III)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_13
    return-void
.end method

.method private synthetic lambda$getBackgroundScanCapabilities$6()Lcom/android/server/wifi/WifiNative$ScanCapabilities;
    .registers 2

    .line 157
    const-string v0, "getBackgroundScanCapabilities"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getBackgroundScanCapabilitiesInternal(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getBackgroundScanCapabilitiesInternal$27(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanCapabilities;)V
    .registers 5

    .line 455
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_20

    .line 456
    new-instance p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$ScanCapabilities;-><init>()V

    .line 457
    iget p1, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanCapabilities;->maxCacheSize:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_cache_size:I

    .line 458
    iget p1, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanCapabilities;->maxApCachePerScan:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_ap_cache_per_scan:I

    .line 459
    iget p1, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanCapabilities;->maxBuckets:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_buckets:I

    const/4 p1, 0x0

    .line 460
    iput p1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_rssi_sample_size:I

    .line 461
    iget p1, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanCapabilities;->maxReportingThreshold:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;->max_scan_reporting_threshold:I

    .line 462
    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_20
    return-void
.end method

.method private synthetic lambda$getCapabilities$7()Ljava/util/BitSet;
    .registers 2

    .line 166
    const-string v0, "getCapabilities"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getCapabilitiesInternal(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCapabilitiesInternal$28(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 475
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 476
    invoke-virtual {p0, p4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->halToFrameworkStaIfaceCapability(I)Ljava/util/BitSet;

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$getDebugRxPacketFates$8()Ljava/util/List;
    .registers 2

    .line 175
    const-string v0, "getDebugRxPacketFates"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getDebugRxPacketFatesInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDebugRxPacketFatesInternal$29(Ljava/lang/String;Ljava/util/List;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 12

    .line 489
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_40

    .line 490
    :cond_7
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 p1, 0x0

    :goto_c
    if-ge p1, p0, :cond_40

    invoke-virtual {p4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    add-int/lit8 p1, p1, 0x1

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;

    .line 491
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_1f

    goto :goto_40

    .line 492
    :cond_1f
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->fate:I

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->halToFrameworkRxPktFate(I)B

    move-result v2

    .line 493
    iget-object v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    iget-wide v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    .line 494
    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameType:I

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->halToFrameworkPktFateFrameType(I)B

    move-result v5

    .line 495
    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameContent:Ljava/util/ArrayList;

    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v6

    .line 497
    new-instance v1, Lcom/android/server/wifi/WifiNative$RxFateReport;

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/WifiNative$RxFateReport;-><init>(BJB[B)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_40
    :goto_40
    return-void
.end method

.method private synthetic lambda$getDebugTxPacketFates$9()Ljava/util/List;
    .registers 2

    .line 184
    const-string v0, "getDebugTxPacketFates"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getDebugTxPacketFatesInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDebugTxPacketFatesInternal$30(Ljava/lang/String;Ljava/util/List;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 12

    .line 511
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_40

    .line 512
    :cond_7
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 p1, 0x0

    :goto_c
    if-ge p1, p0, :cond_40

    invoke-virtual {p4, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p3

    add-int/lit8 p1, p1, 0x1

    check-cast p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugTxPacketFateReport;

    .line 513
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/16 v1, 0x20

    if-lt v0, v1, :cond_1f

    goto :goto_40

    .line 514
    :cond_1f
    iget v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugTxPacketFateReport;->fate:I

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->halToFrameworkTxPktFate(I)B

    move-result v2

    .line 515
    iget-object v0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugTxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    iget-wide v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->driverTimestampUsec:J

    .line 516
    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameType:I

    invoke-static {v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->halToFrameworkPktFateFrameType(I)B

    move-result v5

    .line 517
    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugTxPacketFateReport;->frameInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;

    iget-object p3, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugPacketFateFrameInfo;->frameContent:Ljava/util/ArrayList;

    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object v6

    .line 519
    new-instance v1, Lcom/android/server/wifi/WifiNative$TxFateReport;

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/WifiNative$TxFateReport;-><init>(BJB[B)V

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    :cond_40
    :goto_40
    return-void
.end method

.method private synthetic lambda$getFactoryMacAddress$10()Landroid/net/MacAddress;
    .registers 2

    .line 194
    const-string v0, "getFactoryMacAddress"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getFactoryMacAddressInternal(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getFactoryMacAddressInternal$31(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;[B)V
    .registers 5

    .line 535
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 536
    invoke-static {p4}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$getLinkLayerStats$11()Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 2

    .line 213
    const-string v0, "getLinkLayerStats"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getLinkLayerStatsInternal(Ljava/lang/String;)Lcom/android/server/wifi/WifiLinkLayerStats;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getLinkLayerStatsV1_0Internal$32(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerStats;)V
    .registers 5

    .line 562
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 563
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private synthetic lambda$getLinkLayerStatsV1_3Internal$33(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerStats;)V
    .registers 5

    .line 581
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 582
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private synthetic lambda$getLinkLayerStatsV1_5Internal$34(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerStats;)V
    .registers 5

    .line 600
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 601
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private synthetic lambda$getLinkLayerStatsV1_6Internal$35(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;)V
    .registers 5

    .line 619
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 620
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private synthetic lambda$getName$1()Ljava/lang/String;
    .registers 2

    .line 110
    const-string v0, "getName"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getNameInternal(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getNameInternal$25(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)V
    .registers 5

    .line 385
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 386
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 387
    iput-object p4, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mIfaceName:Ljava/lang/String;

    :cond_a
    return-void
.end method

.method private synthetic lambda$getRoamingCapabilities$12()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 2

    .line 223
    const-string v0, "getRoamingCapabilities"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getRoamingCapabilitiesInternal(Ljava/lang/String;)Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getRoamingCapabilitiesInternal$36(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingCapabilities;)V
    .registers 5

    .line 637
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_15

    .line 638
    new-instance p0, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;-><init>()V

    .line 639
    iget p1, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingCapabilities;->maxBlacklistSize:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;->maxBlocklistSize:I

    .line 640
    iget p1, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaRoamingCapabilities;->maxWhitelistSize:I

    iput p1, p0, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;->maxAllowlistSize:I

    .line 641
    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_15
    return-void
.end method

.method private synthetic lambda$installApfPacketFilter$13([B)Ljava/lang/Boolean;
    .registers 3

    .line 232
    const-string v0, "installApfPacketFilter"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->installApfPacketFilterInternal(Ljava/lang/String;[B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$readApfPacketFilterData$14()[B
    .registers 2

    .line 242
    const-string v0, "readApfPacketFilterData"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->readApfPacketFilterDataInternal(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$readApfPacketFilterDataInternal$37(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 668
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 669
    invoke-static {p4}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$registerFrameworkCallback$0(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Ljava/lang/Boolean;
    .registers 3

    .line 100
    const-string v0, "registerFrameworkCallback"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->registerFrameworkCallbackInternal(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setMacAddress$15(Landroid/net/MacAddress;)Ljava/lang/Boolean;
    .registers 3

    .line 251
    const-string v0, "setMacAddress"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setMacAddressInternal(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setRoamingState$16(I)Ljava/lang/Integer;
    .registers 3

    .line 261
    const-string v0, "setRoamingState"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setRoamingStateInternal(Ljava/lang/String;I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setScanMode$17(Z)Ljava/lang/Boolean;
    .registers 3

    .line 270
    const-string v0, "setScanMode"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setScanModeInternal(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startBackgroundScan$18(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Ljava/lang/Boolean;
    .registers 4

    .line 280
    const-string v0, "startBackgroundScan"

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->startBackgroundScanInternal(Ljava/lang/String;ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startDebugPacketFateMonitoring$19()Ljava/lang/Boolean;
    .registers 2

    .line 289
    const-string v0, "startDebugPacketFateMonitoring"

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->startDebugPacketFateMonitoringInternal(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startRssiMonitoring$20(III)Ljava/lang/Boolean;
    .registers 5

    .line 299
    const-string v0, "startRssiMonitoring"

    invoke-direct {p0, v0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->startRssiMonitoringInternal(Ljava/lang/String;III)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startSendingKeepAlivePackets$21(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Ljava/lang/Boolean;
    .registers 15

    .line 310
    const-string v1, "startSendingKeepAlivePackets"

    move-object v0, p0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->startSendingKeepAlivePacketsInternal(Ljava/lang/String;I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopBackgroundScan$22(I)Ljava/lang/Boolean;
    .registers 3

    .line 320
    const-string v0, "stopBackgroundScan"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->stopBackgroundScanInternal(Ljava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopRssiMonitoring$23(I)Ljava/lang/Boolean;
    .registers 3

    .line 329
    const-string v0, "stopRssiMonitoring"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->stopRssiMonitoringInternal(Ljava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopSendingKeepAlivePackets$24(I)Ljava/lang/Boolean;
    .registers 3

    .line 338
    const-string v0, "stopSendingKeepAlivePackets"

    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->stopSendingKeepAlivePacketsInternal(Ljava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private readApfPacketFilterDataInternal(Ljava/lang/String;)[B
    .registers 5

    .line 663
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 665
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_2Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiStaIface;

    move-result-object v1

    if-nez v1, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 667
    :cond_d
    new-instance v2, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiStaIface;->readApfPacketFilterData(Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiStaIface$readApfPacketFilterDataCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v1

    .line 673
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 675
    :goto_1a
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, [B

    return-object p0
.end method

.method private registerFrameworkCallbackInternal(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Z
    .registers 6

    .line 361
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;

    const-string v1, "WifiStaIfaceHidlImpl"

    const/4 v2, 0x0

    if-eqz v0, :cond_d

    .line 362
    const-string p0, "Framework callback is already registered"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_d
    if-nez p2, :cond_15

    .line 365
    const-string p0, "Cannot register a null callback"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 370
    :cond_15
    :try_start_15
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mHalCallback:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIfaceEventCallback;

    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIfaceEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    .line 371
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    return v2

    .line 372
    :cond_24
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiStaIface$Callback;
    :try_end_26
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_26} :catch_28

    const/4 p0, 0x1

    return p0

    :catch_28
    move-exception p2

    .line 375
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method private setFrameworkPerRadioStatsFromHidl_1_3(ILcom/android/server/wifi/WifiLinkLayerStats$RadioStat;Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;)V
    .registers 8

    .line 1235
    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->radio_id:I

    .line 1236
    iget-object p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMs:I

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time:I

    .line 1237
    iget p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMs:I

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->tx_time:I

    .line 1238
    iget p1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->rxTimeInMs:I

    iput p1, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->rx_time:I

    .line 1239
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_scan:I

    .line 1240
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_nan_scan:I

    .line 1241
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_background_scan:I

    .line 1242
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_roam_scan:I

    .line 1243
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_pno_scan:I

    .line 1244
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    iput p0, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_hs20_scan:I

    .line 1247
    iget-object p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p3, 0x0

    :goto_2f
    if-ge p3, p1, :cond_52

    invoke-virtual {p0, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p3, p3, 0x1

    check-cast v0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;

    .line 1248
    new-instance v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;-><init>()V

    .line 1250
    iget-object v2, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;

    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiChannelInfo;->centerFreq:I

    iput v2, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequency:I

    .line 1251
    iget v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;->onTimeInMs:I

    iput v3, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    .line 1252
    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_3/WifiChannelStats;->ccaBusyTimeInMs:I

    iput v0, v1, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    .line 1253
    iget-object v0, p2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v0, v2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_2f

    :cond_52
    return-void
.end method

.method private setFrameworkPerRadioStatsFromHidl_1_6(Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;)V
    .registers 8

    .line 1262
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->radioId:I

    iput p0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->radio_id:I

    .line 1263
    iget-object p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMs:I

    iput v0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time:I

    .line 1264
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMs:I

    iput v0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->tx_time:I

    .line 1265
    iget v0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->rxTimeInMs:I

    iput v0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->rx_time:I

    .line 1266
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    iput p0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_scan:I

    .line 1267
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForNanScan:I

    iput p0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_nan_scan:I

    .line 1268
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForBgScan:I

    iput p0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_background_scan:I

    .line 1269
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForRoamScan:I

    iput p0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_roam_scan:I

    .line 1270
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForPnoScan:I

    iput p0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_pno_scan:I

    .line 1271
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->onTimeInMsForHs20Scan:I

    iput p0, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->on_time_hs20_scan:I

    .line 1274
    iget-object p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;->channelStats:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x0

    :goto_31
    if-ge v0, p2, :cond_54

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;

    .line 1275
    new-instance v2, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;-><init>()V

    .line 1277
    iget-object v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->channel:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;

    iget v3, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelInfo;->centerFreq:I

    iput v3, v2, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->frequency:I

    .line 1278
    iget v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->onTimeInMs:I

    iput v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->radioOnTimeMs:I

    .line 1279
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiChannelStats;->ccaBusyTimeInMs:I

    iput v1, v2, Lcom/android/server/wifi/WifiLinkLayerStats$ChannelStats;->ccaBusyTimeMs:I

    .line 1280
    iget-object v1, p1, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;->channelStatsMap:Landroid/util/SparseArray;

    invoke-virtual {v1, v3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_31

    :cond_54
    return-void
.end method

.method private static setIfaceStats(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;)V
    .registers 5

    if-nez p1, :cond_3

    return-void

    :cond_3
    const/4 v0, 0x1

    .line 1005
    new-array v0, v0, [Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    iput-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    .line 1006
    new-instance v1, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    invoke-direct {v1}, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;-><init>()V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 1007
    iget-object p0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object p0, p0, v2

    iput v2, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->link_id:I

    .line 1008
    iput v2, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->state:I

    .line 1009
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->beaconRx:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->beacon_rx:I

    .line 1011
    iput v2, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->radio_id:I

    .line 1012
    iput v2, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->frequencyMhz:I

    .line 1013
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->avgRssiMgmt:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rssi_mgmt:I

    .line 1016
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBePktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    iget-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_be:J

    .line 1017
    iget-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_be:J

    .line 1018
    iget-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_be:J

    .line 1019
    iget-wide v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_be:J

    .line 1021
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeBkPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    iget-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_bk:J

    .line 1022
    iget-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_bk:J

    .line 1023
    iget-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_bk:J

    .line 1024
    iget-wide v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_bk:J

    .line 1026
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeViPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    iget-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vi:J

    .line 1027
    iget-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vi:J

    .line 1028
    iget-wide v1, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    iput-wide v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vi:J

    .line 1029
    iget-wide v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vi:J

    .line 1031
    iget-object p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;->wmeVoPktStats:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;

    iget-wide v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->rxMpdu:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->rxmpdu_vo:J

    .line 1032
    iget-wide v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->txMpdu:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->txmpdu_vo:J

    .line 1033
    iget-wide v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->lostMpdu:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->lostmpdu_vo:J

    .line 1034
    iget-wide v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfacePacketStats;->retries:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->retries_vo:J

    return-void
.end method

.method private static setIfaceStats_1_5(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;)V
    .registers 12

    if-nez p1, :cond_4

    goto/16 :goto_ec

    .line 1040
    :cond_4
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    invoke-static {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setIfaceStats(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;)V

    .line 1041
    iget-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-byte v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->timeSliceDutyCycleInPercent:B

    int-to-short v2, v2

    iput-short v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->timeSliceDutyCycleInPercent:S

    .line 1043
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBeInUsec:J

    .line 1045
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBeInUsec:J

    .line 1047
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBeInUsec:J

    .line 1049
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBe:J

    .line 1052
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBkInUsec:J

    .line 1054
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBkInUsec:J

    .line 1056
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBkInUsec:J

    .line 1058
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBk:J

    .line 1061
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinViInUsec:J

    .line 1063
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxViInUsec:J

    .line 1065
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgViInUsec:J

    .line 1067
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVi:J

    .line 1070
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinVoInUsec:J

    .line 1072
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxVoInUsec:J

    .line 1074
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgVoInUsec:J

    .line 1076
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVo:J

    .line 1079
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    iput-object v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    move v0, v1

    .line 1080
    :goto_76
    iget-object v2, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v2, v2, v1

    iget-object v2, v2, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    array-length v2, v2

    if-ge v0, v2, :cond_ec

    .line 1081
    new-instance v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;-><init>()V

    .line 1082
    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;

    .line 1083
    iget-short v4, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->staCount:S

    iput-short v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->staCount:S

    .line 1084
    iget-short v4, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->chanUtil:S

    iput-short v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->chanUtil:S

    .line 1085
    iget-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    .line 1086
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    move v5, v1

    .line 1087
    :goto_9d
    iget-object v6, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_df

    .line 1088
    new-instance v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    invoke-direct {v6}, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;-><init>()V

    aput-object v6, v4, v5

    .line 1089
    iget-object v6, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaRateStat;

    .line 1090
    aget-object v7, v4, v5

    iget-object v8, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaRateStat;->rateInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_4/WifiRateInfo;

    iget v9, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_4/WifiRateInfo;->preamble:I

    iput v9, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->preamble:I

    .line 1091
    iget v9, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_4/WifiRateInfo;->nss:I

    iput v9, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->nss:I

    .line 1092
    iget v9, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_4/WifiRateInfo;->bw:I

    iput v9, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bw:I

    .line 1093
    iget-byte v9, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_4/WifiRateInfo;->rateMcsIdx:B

    iput v9, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rateMcsIdx:I

    .line 1094
    iget v8, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_4/WifiRateInfo;->bitRateInKbps:I

    iput v8, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bitRateInKbps:I

    .line 1095
    iget v8, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaRateStat;->txMpdu:I

    iput v8, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->txMpdu:I

    .line 1096
    iget v8, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaRateStat;->rxMpdu:I

    iput v8, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rxMpdu:I

    .line 1097
    iget v8, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaRateStat;->mpduLost:I

    iput v8, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->mpduLost:I

    .line 1098
    iget v6, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaRateStat;->retries:I

    iput v6, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->retries:I

    add-int/lit8 v5, v5, 0x1

    goto :goto_9d

    .line 1100
    :cond_df
    iput-object v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    .line 1101
    iget-object v3, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v3, v3, v1

    iget-object v3, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    aput-object v2, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_76

    :cond_ec
    :goto_ec
    return-void
.end method

.method private static setIfaceStats_1_6(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;)V
    .registers 12

    if-nez p1, :cond_4

    goto/16 :goto_ec

    .line 1108
    :cond_4
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;->V1_0:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    invoke-static {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setIfaceStats(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;)V

    .line 1109
    iget-object v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    iget-byte v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;->timeSliceDutyCycleInPercent:B

    int-to-short v2, v2

    iput-short v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->timeSliceDutyCycleInPercent:S

    .line 1111
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;->wmeBeContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBeInUsec:J

    .line 1113
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBeInUsec:J

    .line 1115
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBeInUsec:J

    .line 1117
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBe:J

    .line 1120
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;->wmeBkContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinBkInUsec:J

    .line 1122
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxBkInUsec:J

    .line 1124
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgBkInUsec:J

    .line 1126
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesBk:J

    .line 1129
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;->wmeViContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinViInUsec:J

    .line 1131
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxViInUsec:J

    .line 1133
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgViInUsec:J

    .line 1135
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVi:J

    .line 1138
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;->wmeVoContentionTimeStats:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;

    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMinInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMinVoInUsec:J

    .line 1140
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeMaxInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeMaxVoInUsec:J

    .line 1142
    iget v3, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionTimeAvgInUsec:I

    int-to-long v3, v3

    iput-wide v3, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionTimeAvgVoInUsec:J

    .line 1144
    iget v2, v2, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceContentionTimeStats;->contentionNumSamples:I

    int-to-long v2, v2

    iput-wide v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->contentionNumSamplesVo:J

    .line 1147
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    new-array v2, v2, [Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    iput-object v2, v0, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    move v0, v1

    .line 1148
    :goto_76
    iget-object v2, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v2, v2, v1

    iget-object v2, v2, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    array-length v2, v2

    if-ge v0, v2, :cond_ec

    .line 1149
    new-instance v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;-><init>()V

    .line 1150
    iget-object v3, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;->peers:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaPeerInfo;

    .line 1151
    iget-short v4, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaPeerInfo;->staCount:S

    iput-short v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->staCount:S

    .line 1152
    iget-short v4, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaPeerInfo;->chanUtil:S

    iput-short v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->chanUtil:S

    .line 1153
    iget-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    .line 1154
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    new-array v4, v4, [Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    move v5, v1

    .line 1155
    :goto_9d
    iget-object v6, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_df

    .line 1156
    new-instance v6, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    invoke-direct {v6}, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;-><init>()V

    aput-object v6, v4, v5

    .line 1157
    iget-object v6, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaPeerInfo;->rateStats:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;

    .line 1158
    aget-object v7, v4, v5

    iget-object v8, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rateInfo:Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;

    iget v9, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->preamble:I

    iput v9, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->preamble:I

    .line 1159
    iget v9, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->nss:I

    iput v9, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->nss:I

    .line 1160
    iget v9, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bw:I

    iput v9, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bw:I

    .line 1161
    iget-byte v9, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->rateMcsIdx:B

    iput v9, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rateMcsIdx:I

    .line 1162
    iget v8, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRateInfo;->bitRateInKbps:I

    iput v8, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->bitRateInKbps:I

    .line 1163
    iget v8, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->txMpdu:I

    iput v8, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->txMpdu:I

    .line 1164
    iget v8, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->rxMpdu:I

    iput v8, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->rxMpdu:I

    .line 1165
    iget v8, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->mpduLost:I

    iput v8, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->mpduLost:I

    .line 1166
    iget v6, v6, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaRateStat;->retries:I

    iput v6, v7, Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;->retries:I

    add-int/lit8 v5, v5, 0x1

    goto :goto_9d

    .line 1168
    :cond_df
    iput-object v4, v2, Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;->rateStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RateStat;

    .line 1169
    iget-object v3, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->links:[Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;

    aget-object v3, v3, v1

    iget-object v3, v3, Lcom/android/server/wifi/WifiLinkLayerStats$LinkSpecificStats;->peerInfo:[Lcom/android/server/wifi/WifiLinkLayerStats$PeerInfo;

    aput-object v2, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_76

    :cond_ec
    :goto_ec
    return-void
.end method

.method private setMacAddressInternal(Ljava/lang/String;Landroid/net/MacAddress;)Z
    .registers 5

    const/4 v0, 0x0

    .line 680
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_2Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiStaIface;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 682
    :cond_8
    invoke-virtual {p2}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object p2

    .line 683
    invoke-interface {v1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiStaIface;->setMacAddress([B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 684
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_14} :catch_15

    return p0

    :catch_15
    move-exception p2

    .line 686
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private static setRadioStats(Lcom/android/server/wifi/WifiLinkLayerStats;Ljava/util/List;)V
    .registers 5

    if-nez p1, :cond_3

    goto :goto_43

    .line 1177
    :cond_3
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_43

    const/4 v0, 0x0

    .line 1178
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;

    .line 1179
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMs:I

    iput v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time:I

    .line 1180
    iget v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMs:I

    iput v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time:I

    .line 1181
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMsPerLevel:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [I

    iput-object v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    .line 1182
    :goto_22
    iget-object v1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->tx_time_per_level:[I

    array-length v2, v1

    if-ge v0, v2, :cond_38

    .line 1183
    iget-object v2, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->txTimeInMsPerLevel:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    .line 1185
    :cond_38
    iget v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->rxTimeInMs:I

    iput v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->rx_time:I

    .line 1186
    iget p1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerRadioStats;->onTimeInMsForScan:I

    iput p1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->on_time_scan:I

    const/4 p1, 0x1

    .line 1187
    iput p1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->numRadios:I

    :cond_43
    :goto_43
    return-void
.end method

.method private setRadioStats_1_3(Lcom/android/server/wifi/WifiLinkLayerStats;Ljava/util/List;)V
    .registers 5

    if-nez p2, :cond_3

    goto :goto_1a

    .line 1195
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_8
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;

    .line 1196
    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->aggregateFrameworkRadioStatsFromHidl_1_3(ILcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_1a
    :goto_1a
    return-void
.end method

.method private setRadioStats_1_5(Lcom/android/server/wifi/WifiLinkLayerStats;Ljava/util/List;)V
    .registers 8

    if-nez p2, :cond_3

    goto :goto_34

    .line 1205
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    iput-object v0, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    .line 1206
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_10
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerRadioStats;

    .line 1207
    new-instance v2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;-><init>()V

    .line 1208
    iget v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerRadioStats;->radioId:I

    iget-object v4, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerRadioStats;->V1_3:Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;

    invoke-direct {p0, v3, v2, v4}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setFrameworkPerRadioStatsFromHidl_1_3(ILcom/android/server/wifi/WifiLinkLayerStats$RadioStat;Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;)V

    .line 1209
    iget-object v3, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    aput-object v2, v3, v0

    .line 1210
    iget-object v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerRadioStats;->V1_3:Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;

    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->aggregateFrameworkRadioStatsFromHidl_1_3(ILcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerRadioStats;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_34
    :goto_34
    return-void
.end method

.method private setRadioStats_1_6(Lcom/android/server/wifi/WifiLinkLayerStats;Ljava/util/List;)V
    .registers 7

    if-nez p2, :cond_3

    goto :goto_2e

    .line 1219
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    iput-object v0, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    .line 1220
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_10
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;

    .line 1221
    new-instance v2, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    invoke-direct {v2}, Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;-><init>()V

    .line 1222
    invoke-direct {p0, v2, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setFrameworkPerRadioStatsFromHidl_1_6(Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;)V

    .line 1223
    iget-object v3, p1, Lcom/android/server/wifi/WifiLinkLayerStats;->radioStats:[Lcom/android/server/wifi/WifiLinkLayerStats$RadioStat;

    aput-object v2, v3, v0

    .line 1224
    invoke-direct {p0, v0, p1, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->aggregateFrameworkRadioStatsFromHidl_1_6(ILcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerRadioStats;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_10

    :cond_2e
    :goto_2e
    return-void
.end method

.method private setRoamingStateInternal(Ljava/lang/String;I)I
    .registers 5

    .line 693
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->frameworkToHalStaRoamingState(I)B

    move-result p2

    const/4 v0, -0x1

    const/4 v1, 0x1

    if-ne p2, v0, :cond_9

    return v1

    .line 699
    :cond_9
    :try_start_9
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->setRoamingState(B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 700
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    const/4 p0, 0x0

    return p0

    .line 702
    :cond_17
    iget p0, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_19} :catch_20

    const/16 p1, 0x8

    if-ne p0, p1, :cond_1f

    const/4 p0, 0x2

    return p0

    :cond_1f
    return v1

    :catch_20
    move-exception p2

    .line 708
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v1
.end method

.method private setScanModeInternal(Ljava/lang/String;Z)Z
    .registers 5

    const/4 v0, 0x0

    .line 715
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->getWifiStaIfaceV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiStaIface;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 717
    :cond_8
    invoke-interface {v1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiStaIface;->setScanMode(Z)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 718
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_10} :catch_11

    return p0

    :catch_11
    move-exception p2

    .line 720
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private startBackgroundScanInternal(Ljava/lang/String;ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Z
    .registers 5

    .line 728
    :try_start_0
    invoke-static {p3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->frameworkToHalBackgroundScanParams(Lcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;

    move-result-object p3

    .line 729
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v0, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->startBackgroundScan(ILcom/android/wifi/x/android/hardware/wifi/V1_0/StaBackgroundScanParameters;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 730
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_e} :catch_f

    return p0

    :catch_f
    move-exception p2

    .line 732
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private startDebugPacketFateMonitoringInternal(Ljava/lang/String;)Z
    .registers 3

    .line 739
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->startDebugPacketFateMonitoring()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    .line 740
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception v0

    .line 742
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private startRssiMonitoringInternal(Ljava/lang/String;III)Z
    .registers 6

    .line 750
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v0, p2, p3, p4}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->startRssiMonitoring(III)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 751
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 753
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private startSendingKeepAlivePacketsInternal(Ljava/lang/String;I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Z
    .registers 15

    .line 762
    :try_start_0
    invoke-static {p3}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayToArrayList([B)Ljava/util/ArrayList;

    move-result-object v2

    .line 763
    invoke-virtual {p5}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v4

    .line 764
    invoke-virtual {p6}, Landroid/net/MacAddress;->toByteArray()[B

    move-result-object v5

    .line 765
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    int-to-short v3, p4

    move v1, p2

    move v6, p7

    invoke-interface/range {v0 .. v6}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->startSendingKeepAlivePackets(ILjava/util/ArrayList;S[B[BI)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 767
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_19
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_19} :catch_1a

    return p0

    :catch_1a
    move-exception v0

    move-object p2, v0

    .line 769
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private stopBackgroundScanInternal(Ljava/lang/String;I)Z
    .registers 4

    .line 776
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->stopBackgroundScan(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 777
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 779
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private stopRssiMonitoringInternal(Ljava/lang/String;I)Z
    .registers 4

    .line 786
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->stopRssiMonitoring(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 787
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 789
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private stopSendingKeepAlivePacketsInternal(Ljava/lang/String;I)Z
    .registers 4

    .line 796
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;->stopSendingKeepAlivePackets(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 797
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 799
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 1575
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    if-nez p0, :cond_1d

    .line 1576
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiStaIface is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiStaIfaceHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 1579
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public configureRoaming(Ljava/util/List;Ljava/util/List;)Z
    .registers 5

    .line 119
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Ljava/util/List;Ljava/util/List;)V

    const-string p1, "configureRoaming"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public enableLinkLayerStatsCollection(Z)Z
    .registers 4

    .line 128
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Z)V

    const-string p1, "enableLinkLayerStatsCollection"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public enableNdOffload(Z)Z
    .registers 4

    .line 137
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda31;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Z)V

    const-string p1, "enableNdOffload"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method frameworkFromHalLinkLayerStats(Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 950
    :cond_4
    new-instance p0, Lcom/android/server/wifi/WifiLinkLayerStats;

    invoke-direct {p0}, Lcom/android/server/wifi/WifiLinkLayerStats;-><init>()V

    .line 951
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    invoke-static {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setIfaceStats(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;)V

    .line 952
    iget-object v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    invoke-static {p0, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setRadioStats(Lcom/android/server/wifi/WifiLinkLayerStats;Ljava/util/List;)V

    .line 953
    iget-wide v0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerStats;->timeStampInMs:J

    iput-wide v0, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    .line 954
    const-string p1, "V1_0"

    iput-object p1, p0, Lcom/android/server/wifi/WifiLinkLayerStats;->version:Ljava/lang/String;

    return-object p0
.end method

.method frameworkFromHalLinkLayerStats_1_3(Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 965
    :cond_4
    new-instance v0, Lcom/android/server/wifi/WifiLinkLayerStats;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiLinkLayerStats;-><init>()V

    .line 966
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;

    invoke-static {v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setIfaceStats(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_0/StaLinkLayerIfaceStats;)V

    .line 967
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setRadioStats_1_3(Lcom/android/server/wifi/WifiLinkLayerStats;Ljava/util/List;)V

    .line 968
    iget-wide p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_3/StaLinkLayerStats;->timeStampInMs:J

    iput-wide p0, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    .line 969
    const-string p0, "V1_3"

    iput-object p0, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->version:Ljava/lang/String;

    return-object v0
.end method

.method frameworkFromHalLinkLayerStats_1_5(Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 980
    :cond_4
    new-instance v0, Lcom/android/server/wifi/WifiLinkLayerStats;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiLinkLayerStats;-><init>()V

    .line 981
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;

    invoke-static {v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setIfaceStats_1_5(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerIfaceStats;)V

    .line 982
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setRadioStats_1_5(Lcom/android/server/wifi/WifiLinkLayerStats;Ljava/util/List;)V

    .line 983
    iget-wide p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/StaLinkLayerStats;->timeStampInMs:J

    iput-wide p0, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    .line 984
    const-string p0, "V1_5"

    iput-object p0, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->version:Ljava/lang/String;

    return-object v0
.end method

.method frameworkFromHalLinkLayerStats_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;)Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 995
    :cond_4
    new-instance v0, Lcom/android/server/wifi/WifiLinkLayerStats;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiLinkLayerStats;-><init>()V

    .line 996
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->iface:Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;

    invoke-static {v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setIfaceStats_1_6(Lcom/android/server/wifi/WifiLinkLayerStats;Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerIfaceStats;)V

    .line 997
    iget-object v1, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->radios:Ljava/util/ArrayList;

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->setRadioStats_1_6(Lcom/android/server/wifi/WifiLinkLayerStats;Ljava/util/List;)V

    .line 998
    iget-wide p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/StaLinkLayerStats;->timeStampInMs:J

    iput-wide p0, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->timeStampInMs:J

    .line 999
    const-string p0, "V1_5"

    iput-object p0, v0, Lcom/android/server/wifi/WifiLinkLayerStats;->version:Ljava/lang/String;

    return-object v0
.end method

.method public getApfPacketFilterCapabilities()Landroid/net/apf/ApfCapabilities;
    .registers 4

    .line 146
    new-instance v0, Landroid/net/apf/ApfCapabilities;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Landroid/net/apf/ApfCapabilities;-><init>(III)V

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda27;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v2, "getApfPacketFilterCapabilities"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/apf/ApfCapabilities;

    return-object p0
.end method

.method public getBackgroundScanCapabilities()Lcom/android/server/wifi/WifiNative$ScanCapabilities;
    .registers 4

    .line 156
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v1, "getBackgroundScanCapabilities"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNative$ScanCapabilities;

    return-object p0
.end method

.method public getCachedScanData()Landroid/net/wifi/WifiScanner$ScanData;
    .registers 2

    .line 202
    const-string p0, "WifiStaIfaceHidlImpl"

    const-string v0, "getCachedScanData is not implemented by HIDL"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public getCapabilities()Ljava/util/BitSet;
    .registers 4

    .line 165
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v2, "getCapabilities"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/BitSet;

    return-object p0
.end method

.method public getDebugRxPacketFates()Ljava/util/List;
    .registers 4

    .line 174
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v2, "getDebugRxPacketFates"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getDebugTxPacketFates()Ljava/util/List;
    .registers 4

    .line 183
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v2, "getDebugTxPacketFates"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getFactoryMacAddress()Landroid/net/MacAddress;
    .registers 4

    .line 193
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v1, "getFactoryMacAddress"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/net/MacAddress;

    return-object p0
.end method

.method public getLinkLayerStats()Lcom/android/server/wifi/WifiLinkLayerStats;
    .registers 4

    .line 212
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v1, "getLinkLayerStats"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiLinkLayerStats;

    return-object p0
.end method

.method public getName()Ljava/lang/String;
    .registers 4

    .line 109
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v1, "getName"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0
.end method

.method public getRoamingCapabilities()Lcom/android/server/wifi/WifiNative$RoamingCapabilities;
    .registers 4

    .line 222
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v1, "getRoamingCapabilities"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WifiNative$RoamingCapabilities;

    return-object p0
.end method

.method protected getWifiStaIfaceV1_2Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiStaIface;
    .registers 1

    .line 1544
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiStaIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiStaIfaceV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface;
    .registers 1

    .line 1548
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiStaIfaceV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiStaIface;
    .registers 1

    .line 1552
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiStaIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiStaIfaceV1_6Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiStaIface;
    .registers 1

    .line 1556
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->mWifiStaIface:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiStaIface;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method halToFrameworkStaIfaceCapability(I)Ljava/util/BitSet;
    .registers 6

    .line 894
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    int-to-long v0, p1

    const-wide/16 v2, 0x100

    .line 895
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_12

    const/4 p1, 0x2

    .line 897
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_12
    const-wide/16 v2, 0x2

    .line 899
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_1e

    const/4 p1, 0x5

    .line 901
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_1e
    const-wide/16 v2, 0x200

    .line 903
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_2b

    const/16 p1, 0xa

    .line 905
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_2b
    const-wide/16 v2, 0x400

    .line 907
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_38

    const/16 p1, 0xc

    .line 909
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_38
    const-wide/16 v2, 0x800

    .line 911
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_45

    const/16 p1, 0xd

    .line 913
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_45
    const-wide/16 v2, 0x4

    .line 915
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_52

    const/16 p1, 0x10

    .line 917
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_52
    const-wide/16 v2, 0x8

    .line 919
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_5f

    const/16 p1, 0x13

    .line 921
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_5f
    const-wide/16 v2, 0x2000

    .line 923
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_6c

    const/16 p1, 0x14

    .line 925
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_6c
    const-wide/16 v2, 0x1000

    .line 927
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_79

    const/16 p1, 0x15

    .line 929
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_79
    const-wide/16 v2, 0x10

    .line 931
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_86

    const/16 p1, 0x17

    .line 933
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_86
    const-wide/16 v2, 0x20

    .line 935
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_93

    const/16 p1, 0x18

    .line 938
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_93
    const-wide/16 v2, 0x40

    .line 940
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->hasCapability(JJ)Z

    move-result p1

    if-eqz p1, :cond_a0

    const/16 p1, 0x19

    .line 942
    invoke-virtual {p0, p1}, Ljava/util/BitSet;->set(I)V

    :cond_a0
    return-object p0
.end method

.method public installApfPacketFilter([B)Z
    .registers 4

    .line 231
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda32;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;[B)V

    const-string p1, "installApfPacketFilter"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public readApfPacketFilterData()[B
    .registers 4

    .line 241
    new-instance v0, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda35;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda35;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v1, "readApfPacketFilterData"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public registerFrameworkCallback(Lcom/android/server/wifi/hal/WifiStaIface$Callback;)Z
    .registers 4

    .line 99
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Lcom/android/server/wifi/hal/WifiStaIface$Callback;)V

    const-string p1, "registerFrameworkCallback"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setDtimMultiplier(I)Z
    .registers 2

    .line 345
    const-string p0, "WifiStaIfaceHidlImpl"

    const-string p1, "setDtimMultiplier is not implemented by HIDL"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public setMacAddress(Landroid/net/MacAddress;)Z
    .registers 4

    .line 250
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda24;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Landroid/net/MacAddress;)V

    const-string p1, "setMacAddress"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setRoamingMode(I)I
    .registers 2

    .line 353
    const-string p0, "WifiStaIfaceHidlImpl"

    const-string p1, "setRoamingMode is not implemented by HIDL"

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public setRoamingState(I)I
    .registers 4

    const/4 v0, 0x1

    .line 260
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I)V

    const-string p1, "setRoamingState"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public setScanMode(Z)Z
    .registers 4

    .line 269
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;Z)V

    const-string p1, "setScanMode"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startBackgroundScan(ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)Z
    .registers 5

    .line 279
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;ILcom/android/server/wifi/hal/WifiStaIface$StaBackgroundScanParameters;)V

    const-string p1, "startBackgroundScan"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startDebugPacketFateMonitoring()Z
    .registers 4

    .line 288
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;)V

    const-string v2, "startDebugPacketFateMonitoring"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startRssiMonitoring(III)Z
    .registers 6

    .line 298
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda30;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;III)V

    const-string p1, "startRssiMonitoring"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startSendingKeepAlivePackets(I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)Z
    .registers 16

    .line 309
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda37;

    move-object v2, p0

    move v3, p1

    move-object v4, p2

    move v5, p3

    move-object v6, p4

    move-object v7, p5

    move v8, p6

    invoke-direct/range {v1 .. v8}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda37;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I[BILandroid/net/MacAddress;Landroid/net/MacAddress;I)V

    const-string p0, "startSendingKeepAlivePackets"

    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopBackgroundScan(I)Z
    .registers 4

    .line 319
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I)V

    const-string p1, "stopBackgroundScan"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopRssiMonitoring(I)Z
    .registers 4

    .line 328
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda26;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I)V

    const-string p1, "stopRssiMonitoring"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopSendingKeepAlivePackets(I)Z
    .registers 4

    .line 337
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl$$ExternalSyntheticLambda36;-><init>(Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;I)V

    const-string p1, "stopSendingKeepAlivePackets"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiStaIfaceHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
