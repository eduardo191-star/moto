.class public Lcom/android/server/wifi/hal/WifiChip;
.super Ljava/lang/Object;
.source "WifiChip.java"


# instance fields
.field private mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;


# direct methods
.method public static synthetic $r8$lambda$0M37c3rD2vLxEvDtXjv0pl5pooM(Lcom/android/server/wifi/hal/WifiChip;Z)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$setLowLatencyMode$40(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$2NzQB5ypVMElRMMLLB91r6jI6ls(Lcom/android/server/wifi/hal/WifiChip;)[B
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$requestFirmwareDebugDump$36()[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$2iZm5GtlKV8sFtWg3R12DDVzIhE(Lcom/android/server/wifi/hal/WifiChip;Z)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$enableDebugErrorAlerts$7(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3d5a0IiC_9FreOg0_tmY1W7KnN0(Lcom/android/server/wifi/hal/WifiChip;ZZ)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip;->lambda$enableStaChannelForPeerNetwork$47(ZZ)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$49xpiOAdVv8z5egtlcXOjx8yStk(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$createStaIface$6()Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$4SwIAGMx1FBXYZ2thzjBEFcmqho(Lcom/android/server/wifi/hal/WifiChip;)Ljava/lang/Integer;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getId$17()Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5RB29TPxrjjUBDZzqEnV5agJbFI(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiRttController;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$createRttController$5()Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5e6DtQ4uKsgogqQ04I03E_lL_8Q(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getDebugRingBuffersStatus$16()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5vDqIo1dr5yDh97R5kEjMm-rCyQ(Lcom/android/server/wifi/hal/WifiChip;Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$setAfcChannelAllowance$48(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$75otPOnwMnK4xbnp5k-8_T2qZ0o(Lcom/android/server/wifi/hal/WifiChip;I)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$setMloMode$46(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7OFt4DFo90SEQWPCfnLwyiFlJjI(Lcom/android/server/wifi/hal/WifiChip;III)Ljava/util/List;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getUsableChannels$27(III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$HUpF0AoRMqAl_301znqn-HXzEbY(Lcom/android/server/wifi/hal/WifiChip;Lcom/android/server/wifi/SarInfo;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$selectTxPowerScenario$37(Lcom/android/server/wifi/SarInfo;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$KxUv2kcbtghc0lwwmnEOuV9Sbhs(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$createP2pIface$4()Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$LqcC6lFN1yPfq-DnMXjjKnBtZgU(Lcom/android/server/wifi/hal/WifiChip;)[B
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$requestDriverDebugDump$35()[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Lz7Rmu7Zu5ratvH1-RTJe3vUePc(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$removeStaIface$33(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$MOyz8j1cIGkK2kexcWUJ9gaN98g(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getStaIface$23(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$N7KPYDHOXR6OcqxAowMn3AluwX8(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;III)Ljava/lang/Boolean;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChip;->lambda$startLoggingToDebugRingBuffer$43(Ljava/lang/String;III)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$O2Erbq70FQ5-mMwr5-WeC3o9j3w(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip;->lambda$removeIfaceInstanceFromBridgedApIface$30(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OB_KjU2w6Ska7e1p6f899pE7Hxo(Lcom/android/server/wifi/hal/WifiChip;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$configureChip$0(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$PxsjgNet9PwUJ5McdztYqf_tOyU(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getApIface$10(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$R-Os3RHIYzOg1aiaH9yjFJx9s5A(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$removeApIface$29(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$UpbvWfUUQlWLJa-RwWkamr5aMNI(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$createNanIface$3()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WQ9O-L6eaJ0cpjlXaIRIHRPWYjY(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$requestChipDebugInfo$34()Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WVw-w0hU5lo9T90_o1V_qsBpQgg(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getMode$18()Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ZCWhdLZTZPp5C1rjknMFmZwDNCA(Lcom/android/server/wifi/hal/WifiChip;Lcom/android/server/wifi/hal/WifiChip$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$registerCallback$28(Lcom/android/server/wifi/hal/WifiChip$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_T5pAH3X1l3EPkAsPT_wmFUf98Q(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getWifiChipCapabilities$26()Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$aVe1E6tMb7fJytZVM4464mJNOtg(Lcom/android/server/wifi/hal/WifiChip;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$stopLoggingToDebugRingBuffer$44()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$bWQtKb_TcFs8qauGMh7XX57TCTs(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getApIfaceNames$11()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$bwukdo0H-pR3d1DZRQkhTgJD-gk(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$setMultiStaPrimaryConnection$41(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gCdc_8vqBiXUvpbwcEmky3nyyCI(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getAvailableModes$12()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gtLsl4lh_8j7UQgfVEZE6Ibjczc(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getCapabilitiesBeforeIfacesExist$13()Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hPugMG8LfVgMQqQ0lCNFC0VOExI(Lcom/android/server/wifi/hal/WifiChip;Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip;->lambda$createBridgedApIface$2(Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hQZaSS9NPc7LdsZes0rWmRX5IYY(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getP2pIfaceNames$22()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$iuc2IuOVxoQ5KL_hIhNfaMlCUu4(Lcom/android/server/wifi/hal/WifiChip;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$setMultiStaUseCase$42(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jLjvcbHV17yRugS-_-wn86czxsA(Lcom/android/server/wifi/hal/WifiChip;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$flushRingBufferToFile$8()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jSQtPL6-fE77JDNyiI__WWL3p8k(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getDebugHostWakeReasonStats$15()Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$ltK6sZQeHU6tfCH4sIj1pkxrd8M(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getNanIface$19(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$pwzuYuimIOsqPh0W9RX8vHMTfAg(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$forceDumpToDebugRingBuffer$9(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$q9ekOQJ_rLG5OYNPOUd8tnHLjVc(Lcom/android/server/wifi/hal/WifiChip;[B)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$setCountryCode$39([B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qJ32DmgnwkHpSP13hpuu11Lteq0(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$removeNanIface$31(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$rIn_eKzWKxpe2CoYkHpw_zCXIwc(Lcom/android/server/wifi/hal/WifiChip;Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$createApIface$1(Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$uouo8YDtbJPwxYwW9r5kEHcFy3U(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getNanIfaceNames$20()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$v9DSdzQcnGHrnxhpQZiFVjJXKh8(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getSupportedRadioCombinations$25()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vMIS79Z7Z211gqkwNbQb55ZbFP4(Lcom/android/server/wifi/hal/WifiChip;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getCapabilitiesAfterIfacesExist$14()Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vtEGyu5r-tbG1Gx3SixNX7ZsVbs(Lcom/android/server/wifi/hal/WifiChip;)Ljava/lang/Boolean;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$triggerSubsystemRestart$45()Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$wYzYjZROWr7inBaEaRKYSocIq08(Lcom/android/server/wifi/hal/WifiChip;Ljava/util/List;I)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip;->lambda$setCoexUnsafeChannels$38(Ljava/util/List;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$x5OtfuKxF4S94MZM-RExVD9Bqio(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getP2pIface$21(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$xrRiFttMoAhlded7GDjjnYs6gIQ(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$removeP2pIface$32(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$yuGmpH_6EpXFmI8Hph2h2jaaTBo(Lcom/android/server/wifi/hal/WifiChip;I)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChip;->lambda$setVoipMode$49(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zR7rCHSfOPkdPUg2njgcGIw2cgI(Lcom/android/server/wifi/hal/WifiChip;)Ljava/util/List;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hal/WifiChip;->lambda$getStaIfaceNames$24()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 4

    .line 513
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 514
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChip;->createWifiChipAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 4

    .line 508
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 509
    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChip;->createWifiChipHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    return-void
.end method

.method private synthetic lambda$configureChip$0(I)Ljava/lang/Boolean;
    .registers 2

    .line 542
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->configureChip(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createApIface$1(Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 2

    .line 555
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->createApIface(Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createBridgedApIface$2(Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 3

    .line 569
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiChip;->createBridgedApIface(Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createNanIface$3()Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 1

    .line 578
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->createNanIface()Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createP2pIface$4()Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 1

    .line 587
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->createP2pIface()Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createRttController$5()Lcom/android/server/wifi/hal/WifiRttController;
    .registers 1

    .line 596
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->createRttController()Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createStaIface$6()Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 1

    .line 605
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->createStaIface()Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$enableDebugErrorAlerts$7(Z)Ljava/lang/Boolean;
    .registers 2

    .line 613
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->enableDebugErrorAlerts(Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$enableStaChannelForPeerNetwork$47(ZZ)Ljava/lang/Boolean;
    .registers 3

    .line 962
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiChip;->enableStaChannelForPeerNetwork(ZZ)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$flushRingBufferToFile$8()Ljava/lang/Boolean;
    .registers 1

    .line 621
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->flushRingBufferToFile()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$forceDumpToDebugRingBuffer$9(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 629
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->forceDumpToDebugRingBuffer(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getApIface$10(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 2

    .line 638
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getApIfaceNames$11()Ljava/util/List;
    .registers 1

    .line 647
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getApIfaceNames()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getAvailableModes$12()Ljava/util/List;
    .registers 1

    .line 656
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getAvailableModes()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCapabilitiesAfterIfacesExist$14()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 1

    .line 672
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getCapabilitiesAfterIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCapabilitiesBeforeIfacesExist$13()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 1

    .line 664
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getCapabilitiesBeforeIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDebugHostWakeReasonStats$15()Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 1

    .line 681
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getDebugHostWakeReasonStats()Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDebugRingBuffersStatus$16()Ljava/util/List;
    .registers 1

    .line 690
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getDebugRingBuffersStatus()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getId$17()Ljava/lang/Integer;
    .registers 1

    .line 697
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getMode$18()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 1

    .line 704
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getMode()Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getNanIface$19(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 2

    .line 713
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->getNanIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getNanIfaceNames$20()Ljava/util/List;
    .registers 1

    .line 722
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getNanIfaceNames()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getP2pIface$21(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 2

    .line 731
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->getP2pIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getP2pIfaceNames$22()Ljava/util/List;
    .registers 1

    .line 740
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getP2pIfaceNames()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getStaIface$23(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 2

    .line 749
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getStaIfaceNames$24()Ljava/util/List;
    .registers 1

    .line 758
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getStaIfaceNames()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getSupportedRadioCombinations$25()Ljava/util/List;
    .registers 1

    .line 767
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getSupportedRadioCombinations()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getUsableChannels$27(III)Ljava/util/List;
    .registers 4

    .line 786
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/IWifiChip;->getUsableChannels(III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getWifiChipCapabilities$26()Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;
    .registers 1

    .line 776
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->getWifiChipCapabilities()Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$registerCallback$28(Lcom/android/server/wifi/hal/WifiChip$Callback;)Ljava/lang/Boolean;
    .registers 2

    .line 794
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->registerCallback(Lcom/android/server/wifi/hal/WifiChip$Callback;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeApIface$29(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 802
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->removeApIface(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeIfaceInstanceFromBridgedApIface$30(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 810
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiChip;->removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeNanIface$31(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 818
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->removeNanIface(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeP2pIface$32(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 826
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->removeP2pIface(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeStaIface$33(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 834
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->removeStaIface(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$requestChipDebugInfo$34()Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
    .registers 1

    .line 843
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->requestChipDebugInfo()Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$requestDriverDebugDump$35()[B
    .registers 1

    .line 852
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->requestDriverDebugDump()[B

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$requestFirmwareDebugDump$36()[B
    .registers 1

    .line 861
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->requestFirmwareDebugDump()[B

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$selectTxPowerScenario$37(Lcom/android/server/wifi/SarInfo;)Ljava/lang/Boolean;
    .registers 2

    .line 869
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setAfcChannelAllowance$48(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Ljava/lang/Boolean;
    .registers 2

    .line 972
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setCoexUnsafeChannels$38(Ljava/util/List;I)Ljava/lang/Boolean;
    .registers 3

    .line 877
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1, p2}, Lcom/android/server/wifi/hal/IWifiChip;->setCoexUnsafeChannels(Ljava/util/List;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setCountryCode$39([B)Ljava/lang/Boolean;
    .registers 2

    .line 891
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->setCountryCode([B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setLowLatencyMode$40(Z)Ljava/lang/Boolean;
    .registers 2

    .line 903
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->setLowLatencyMode(Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setMloMode$46(I)Ljava/lang/Integer;
    .registers 2

    .line 953
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->setMloMode(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setMultiStaPrimaryConnection$41(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 911
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->setMultiStaPrimaryConnection(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setMultiStaUseCase$42(I)Ljava/lang/Boolean;
    .registers 2

    .line 919
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->setMultiStaUseCase(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setVoipMode$49(I)Ljava/lang/Boolean;
    .registers 2

    .line 980
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1}, Lcom/android/server/wifi/hal/IWifiChip;->setVoipMode(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startLoggingToDebugRingBuffer$43(Ljava/lang/String;III)Ljava/lang/Boolean;
    .registers 5

    .line 928
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/IWifiChip;->startLoggingToDebugRingBuffer(Ljava/lang/String;III)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopLoggingToDebugRingBuffer$44()Ljava/lang/Boolean;
    .registers 1

    .line 937
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->stopLoggingToDebugRingBuffer()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$triggerSubsystemRestart$45()Ljava/lang/Boolean;
    .registers 1

    .line 945
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    invoke-interface {p0}, Lcom/android/server/wifi/hal/IWifiChip;->triggerSubsystemRestart()Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 530
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChip;->mWifiChip:Lcom/android/server/wifi/hal/IWifiChip;

    if-nez p0, :cond_1d

    .line 531
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiChip is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiChip"

    invoke-static {p1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 534
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public configureChip(I)Z
    .registers 4

    .line 541
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/hal/WifiChip;I)V

    const-string p1, "configureChip"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public createApIface(Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_b

    .line 551
    const-string p0, "WifiChip"

    const-string p1, "createApIface received null vendorData"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 554
    :cond_b
    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/util/List;)V

    const-string p1, "createApIface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    return-object p0
.end method

.method public createBridgedApIface(Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 5

    const/4 v0, 0x0

    if-nez p1, :cond_b

    .line 565
    const-string p0, "WifiChip"

    const-string p1, "createBridgedApIface received null vendorData"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    .line 568
    :cond_b
    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/util/List;Z)V

    const-string p1, "createBridgedApIface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    return-object p0
.end method

.method public createNanIface()Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 4

    .line 577
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda39;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "createNanIface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiNanIface;

    return-object p0
.end method

.method public createP2pIface()Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 4

    .line 586
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "createP2pIface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    return-object p0
.end method

.method public createRttController()Lcom/android/server/wifi/hal/WifiRttController;
    .registers 4

    .line 595
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda32;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "createRttController"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiRttController;

    return-object p0
.end method

.method public createStaIface()Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 4

    .line 604
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "createStaIface"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiStaIface;

    return-object p0
.end method

.method protected createWifiChipAidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/WifiChipAidlImpl;
    .registers 4

    .line 526
    new-instance p0, Lcom/android/server/wifi/hal/WifiChipAidlImpl;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChipAidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    return-object p0
.end method

.method protected createWifiChipHidlImplMockable(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)Lcom/android/server/wifi/hal/WifiChipHidlImpl;
    .registers 4

    .line 520
    new-instance p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;

    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    return-object p0
.end method

.method public enableDebugErrorAlerts(Z)Z
    .registers 4

    .line 612
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda45;-><init>(Lcom/android/server/wifi/hal/WifiChip;Z)V

    const-string p1, "enableDebugErrorAlerts"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public enableStaChannelForPeerNetwork(ZZ)Z
    .registers 5

    .line 961
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda47;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda47;-><init>(Lcom/android/server/wifi/hal/WifiChip;ZZ)V

    const-string p1, "enableStaChannelForPeerNetwork"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public flushRingBufferToFile()Z
    .registers 4

    .line 620
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda30;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v2, "flushRingBufferToFile"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public forceDumpToDebugRingBuffer(Ljava/lang/String;)Z
    .registers 4

    .line 628
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda35;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "forceDumpToDebugRingBuffer"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 4

    .line 637
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda36;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "getApIface"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    return-object p0
.end method

.method public getApIfaceNames()Ljava/util/List;
    .registers 4

    .line 646
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda40;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda40;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "getApIfaceNames"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getAvailableModes()Ljava/util/List;
    .registers 4

    .line 655
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "getAvailableModes"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getCapabilitiesAfterIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 4

    .line 671
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda48;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda48;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v2, "getCapabilitiesAfterIfacesExist"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$Response;

    return-object p0
.end method

.method public getCapabilitiesBeforeIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 4

    .line 663
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v2, "getCapabilitiesBeforeIfacesExist"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$Response;

    return-object p0
.end method

.method public getDebugHostWakeReasonStats()Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 4

    .line 680
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "getDebugHostWakeReasonStats"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    return-object p0
.end method

.method public getDebugRingBuffersStatus()Ljava/util/List;
    .registers 4

    .line 689
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda18;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "getDebugRingBuffersStatus"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getId()I
    .registers 4

    const/4 v0, -0x1

    .line 697
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda38;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v2, "getId"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getMode()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 4

    .line 704
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda27;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v2, "getMode"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$Response;

    return-object p0
.end method

.method public getNanIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 4

    .line 712
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "getNanIface"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiNanIface;

    return-object p0
.end method

.method public getNanIfaceNames()Ljava/util/List;
    .registers 4

    .line 721
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "getNanIfaceNames"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getP2pIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 4

    .line 730
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "getP2pIface"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    return-object p0
.end method

.method public getP2pIfaceNames()Ljava/util/List;
    .registers 4

    .line 739
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda25;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "getP2pIfaceNames"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 4

    .line 748
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda24;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "getStaIface"

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiStaIface;

    return-object p0
.end method

.method public getStaIfaceNames()Ljava/util/List;
    .registers 4

    .line 757
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda37;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda37;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "getStaIfaceNames"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getSupportedRadioCombinations()Ljava/util/List;
    .registers 4

    .line 766
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "getSupportedRadioCombinations"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getUsableChannels(III)Ljava/util/List;
    .registers 5

    .line 785
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda34;-><init>(Lcom/android/server/wifi/hal/WifiChip;III)V

    const-string p1, "getUsableChannels"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getWifiChipCapabilities()Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;
    .registers 4

    .line 775
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda49;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda49;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "getWifiChipCapabilities"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;

    return-object p0
.end method

.method public registerCallback(Lcom/android/server/wifi/hal/WifiChip$Callback;)Z
    .registers 4

    .line 793
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda46;-><init>(Lcom/android/server/wifi/hal/WifiChip;Lcom/android/server/wifi/hal/WifiChip$Callback;)V

    const-string p1, "registerCallback"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeApIface(Ljava/lang/String;)Z
    .registers 4

    .line 801
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "removeApIface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    .line 809
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "removeIfaceInstanceFromBridgedApIface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeNanIface(Ljava/lang/String;)Z
    .registers 4

    .line 817
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "removeNanIface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeP2pIface(Ljava/lang/String;)Z
    .registers 4

    .line 825
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "removeP2pIface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeStaIface(Ljava/lang/String;)Z
    .registers 4

    .line 833
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda31;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "removeStaIface"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public requestChipDebugInfo()Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
    .registers 4

    .line 842
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda41;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda41;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "requestChipDebugInfo"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    return-object p0
.end method

.method public requestDriverDebugDump()[B
    .registers 4

    .line 851
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda29;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda29;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "requestDriverDebugDump"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public requestFirmwareDebugDump()[B
    .registers 4

    .line 860
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda15;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v1, "requestFirmwareDebugDump"

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z
    .registers 4

    .line 868
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda28;-><init>(Lcom/android/server/wifi/hal/WifiChip;Lcom/android/server/wifi/SarInfo;)V

    const-string p1, "selectTxPowerScenario"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z
    .registers 4

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    .line 971
    :cond_4
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/wifi/hal/WifiChip;Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)V

    const-string p1, "setAfcChannelAllowance"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setCoexUnsafeChannels(Ljava/util/List;I)Z
    .registers 5

    .line 876
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/util/List;I)V

    const-string p1, "setCoexUnsafeChannels"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setCountryCode(Ljava/lang/String;)Z
    .registers 9

    const/4 v0, 0x0

    .line 884
    const-string v1, "Invalid country code "

    const-string v2, "WifiChip"

    if-eqz p1, :cond_40

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x2

    if-eq v3, v4, :cond_f

    goto :goto_40

    .line 889
    :cond_f
    :try_start_f
    invoke-static {p1}, Lcom/android/server/wifi/util/NativeUtil;->stringToByteArray(Ljava/lang/String;)[B

    move-result-object v3

    .line 890
    const-string v4, "setCountryCode"

    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v6, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda42;

    invoke-direct {v6, p0, v3}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda42;-><init>(Lcom/android/server/wifi/hal/WifiChip;[B)V

    invoke-direct {p0, v4, v5, v6}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0
    :try_end_26
    .catch Ljava/lang/IllegalArgumentException; {:try_start_f .. :try_end_26} :catch_27

    return p0

    :catch_27
    move-exception p0

    .line 893
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", error: "

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0

    .line 885
    :cond_40
    :goto_40
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public setLowLatencyMode(Z)Z
    .registers 4

    .line 902
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda44;-><init>(Lcom/android/server/wifi/hal/WifiChip;Z)V

    const-string p1, "setLowLatencyMode"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setMloMode(I)I
    .registers 4

    const/4 v0, 0x6

    .line 952
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda26;-><init>(Lcom/android/server/wifi/hal/WifiChip;I)V

    const-string p1, "setMloMode"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public setMultiStaPrimaryConnection(Ljava/lang/String;)Z
    .registers 4

    .line 910
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;)V

    const-string p1, "setMultiStaPrimaryConnection"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setMultiStaUseCase(I)Z
    .registers 4

    .line 918
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiChip;I)V

    const-string p1, "setMultiStaUseCase"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setVoipMode(I)Z
    .registers 4

    .line 979
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wifi/hal/WifiChip;I)V

    const-string p1, "setVoipMode"

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startLoggingToDebugRingBuffer(Ljava/lang/String;III)Z
    .registers 12

    .line 927
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda14;

    move-object v2, p0

    move-object v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/hal/WifiChip;Ljava/lang/String;III)V

    const-string p0, "startLoggingToDebugRingBuffer"

    invoke-direct {v2, p0, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopLoggingToDebugRingBuffer()Z
    .registers 4

    .line 936
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda43;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v2, "stopLoggingToDebugRingBuffer"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public triggerSubsystemRestart()Z
    .registers 4

    .line 944
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hal/WifiChip$$ExternalSyntheticLambda33;-><init>(Lcom/android/server/wifi/hal/WifiChip;)V

    const-string v2, "triggerSubsystemRestart"

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChip;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method
