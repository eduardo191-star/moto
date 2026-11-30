.class public Lcom/android/server/wifi/hal/WifiChipHidlImpl;
.super Ljava/lang/Object;
.source "WifiChipHidlImpl.java"

# interfaces
.implements Lcom/android/server/wifi/hal/IWifiChip;


# static fields
.field private static final IFACE_TYPE_TO_CONCURRENCY_TYPE_MAP:Landroid/util/SparseIntArray;

.field private static final sChipFeatureCapabilityTranslation:[[I

.field private static final sChipFeatureCapabilityTranslation13:[[I

.field private static final sChipFeatureCapabilityTranslation15:[[I


# instance fields
.field private mContext:Landroid/content/Context;

.field private mFrameworkCallback:Lcom/android/server/wifi/hal/WifiChip$Callback;

.field private mHalCallback10:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;

.field private mHalCallback12:Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;

.field private mHalCallback14:Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback;

.field private mIsBridgedSoftApSupported:Z

.field private mIsStaWithBridgedSoftApConcurrencySupported:Z

.field private mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

.field private mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;


# direct methods
.method public static synthetic $r8$lambda$0TkLsluZkyywhH1q1c8TgktZ86Q(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getNanIfaceNamesInternal$66(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1XpB8zlOzo6tnUOwMb1p_uh1ptY(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$removeStaIface$32(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$20jcWlrOxmdaWvu2vvhI3VS_EnQ(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getNanIfaceNames$20(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$29Ex4FBB988l_G9vPa7ieQjkmc4(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getStaIface$23(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$4lLCXHnBulmJbZrkbDa2g9WM36I(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getP2pIfaceNamesInternal$68(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5J-eCfLCYIFSP-_xbhnDI4pzcQw(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$stopLoggingToDebugRingBuffer$43(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$5NErwy5JbTZOMP9L4YHfSQ0Va5c(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getDebugHostWakeReasonStats$15(Ljava/lang/String;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$6ad5CoWYr6Uxpdho4568oXJOioI(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getApIfaceInternal$53(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$7hN495go3ogCbXYLhvviyxCcCLY(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createApIface$1(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$7l9Lm6_9BerGAohsC_Mdq52CaY0(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getCapabilitiesBeforeIfacesExist$13(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$9o_Bwr1CBW_P1t_5_LylSUYBgO0(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;[B)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$setCountryCode$38(Ljava/lang/String;[B)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$A8kAZUIlXVlYzJiYMi3pQYqBBJo(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getCapabilitiesAfterIfacesExistInternal$58(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$BBxC5odTuMy6J7iXuQ0zDDTO7OY(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getDebugHostWakeReasonStatsInternal$61(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;)V

    return-void
.end method

.method public static synthetic $r8$lambda$C3jgXH5QetkUkx0KCvN-rRi0F4s(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getAvailableModes$12(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Cvt3eT5reHVa-VBNioPZQAt2ODw(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getSupportedRadioCombinations$25(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$D-GvBTL_0HdjkgQZRTi6ULEY9yQ(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createNanIfaceInternal$47(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$EWb6tGDGTXARtZVLG3C4B1zOzHg(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getP2pIface$21(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$FpXQAH91NFNQ8LsfpiaGehWcQPk(Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombinationMatrix;)V
    .registers 3

    if-eqz p2, :cond_a

    .line 1026
    iget-object p1, p2, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombinationMatrix;->radioCombinations:Ljava/util/ArrayList;

    .line 1027
    invoke-static {p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkRadioCombinations(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_a
    return-void
.end method

.method public static synthetic $r8$lambda$FvNj_LO1MIOFvI8kj4aggCb-XfY(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/util/List;I)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$setCoexUnsafeChannels$37(Ljava/lang/String;Ljava/util/List;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GIj3HJHzEL4KpNZvJmMvJx84ZGE(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;III)Ljava/util/List;
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getUsableChannels$26(Ljava/lang/String;III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$GY8ol0P4lG2Ww8qVlUSbgMZOcfs(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getStaIfaceNames$24(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$HgdyuZ49FTfIrQa5wIFbBSBgpFU(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$requestDriverDebugDumpInternal$75(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$J9wzNSzpQ5ERZWPBgfP6jzcGC3o(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/lang/Integer;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getId$17(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$Jhmv42xvR341B6PTF4AgtQ8XKrs(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getApIface$10(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$JyKorBYHefBx0Y-GgANgHgenHUg(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getApIfaceNamesInternal$54(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LKi2q_R9Pa0GqlVEcZZ2YSltol0(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getAvailableModesInternal$55(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$LyPVBixTSwk1nRnhhbGPw-4jwJ0(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getCapabilitiesAfterIfacesExistInternal$59(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$MAk_C2yWVp7Jq1i3Ui1WI_L9gWs(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$removeNanIface$30(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$MuJ9OBfXLpIxz24U9wslLchyehc(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$requestFirmwareDebugDumpInternal$76(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$NvTGejqUV_jUAcP9KjTGZuEdNGA(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Z)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$enableDebugErrorAlerts$7(Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$OCw-wv-fGy2-aWl9LzFzL9YLlFQ(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createRttControllerInternal$49(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PDaMyGTtqqABh3w_B5z3nXT30II(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createRttControllerInternal$51(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PjP9AmKBatJNi-lYN0nUTjVBo-A(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getIdInternal$63(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$SCwToOJ4C8IL6vzJFSvRKsxZB0I(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$configureChip$0(Ljava/lang/String;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$StTUXuDEhWC3DPXdTmPMGxEM2IA(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createBridgedApIface$2(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$TBPIdcCHaokBtbt4IgEqDy_5ejY(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getUsableChannelsInternal$73(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VUUmI-ljOjAi45BwRfGpGR7PJ5A(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Callback;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$registerCallback$27(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Callback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$VaRTA7aMh4gd6OOJBb2AXYoVyKI(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$removeIfaceInstanceFromBridgedApIface$29(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$W05kz2VX2rCQNWh-7v2g1o8ORv4(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getCapabilitiesAfterIfacesExist$14(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$XHIg4342mO0jCTO20-THZ4649cw(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getNanIface$19(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_9DFIuNoakFp26SB7G_B5W-363w(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createApIfaceInternal$45(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$_FOuuWXJ8Jm7521_orG5-TaLViU(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getDebugRingBuffersStatus$16(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$_lWhxDTvo6fyl1-kcpn77TuAKng(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getP2pIfaceNames$22(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$c2EppbQ-FsQ2Tzts_ETK-hmJdRA(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getCapabilitiesAfterIfacesExistInternal$60(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$c49n-77rwrH3vHsEXZCt2SfQ7lQ(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getNanIfaceInternal$65(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fu9dhAQH3oAia4hbdJr7v_TypJk(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$removeApIface$28(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$gEQ80FhtY9QB3RGeb-1DUVo_lEA(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$selectTxPowerScenario$36(Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$hV4BN58JsigAXw8h9MHhUMehyPQ(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$requestChipDebugInfo$33(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$iVupaxHGBEujxFIlktiejCU6BqU(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$flushRingBufferToFile$8(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jR0KskaClkRKzJG-pqxEHCDa0Es(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getApIfaceNames$11(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jigM1sOnZ9JjutLV3V3squDHoUw(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiRttController;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createRttController$5(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$jqtMfPbeGW3soP3wnSX67ZXfizg(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createP2pIfaceInternal$48(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kPvdQ7YCuh4umL9XD84QBpkQAl4(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createStaIface$6(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$kosLEYnQyBDK67_SnenwqlIrBIE(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)[B
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$requestFirmwareDebugDump$35(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$l9-vLBAIsEXyquqTXIn_dtWLRIw(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getDebugRingBuffersStatusInternal$62(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$m5-hpBu3tKOApj9Fais8kBIm5U4(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$setMultiStaPrimaryConnection$40(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mJ0IlmUV-nlwOJS_10s0Hcv43cc(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createNanIface$3(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$mh2bRFJjXjnJ5oxEBrVB7Fj2nuM(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createBridgedApIfaceInternal$46(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nCJ5pSUxWsy4sKfFcHbQIR80jDc(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;III)Ljava/lang/Boolean;
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$startLoggingToDebugRingBuffer$42(Ljava/lang/String;Ljava/lang/String;III)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$nSIa6cHXw_Hn14gWYt64zzrrWOU(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Z)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$setLowLatencyMode$39(Ljava/lang/String;Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oBt5GElttOVeHxbuDdDS3e1hayE(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$forceDumpToDebugRingBuffer$9(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$oVU3Lid7iuIqY5cTrS1rBJm-0p8(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getUsableChannelsInternal$72(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pMH7N0nwBElUCm2_K7GxB8u9ftY(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)[B
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$requestDriverDebugDump$34(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$q_tCiFxc_geuOyf0stjOEqbV3Xs(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$setMultiStaUseCase$41(Ljava/lang/String;I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qoZDdoy_UWl2z2HnK_UK0hmBqSk(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$removeP2pIface$31(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$qsuRe_mjvAXoWFqSeIbZFS1FusQ(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getCapabilitiesBeforeIfacesExistInternal$57(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$r0joxUBbjBJCDtQPkD_4CXOOpJM(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getAvailableModesInternal$56(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rVbsbX-xdhLSbVxx45OMO5kAgXA(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getModeInternal$64(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$rqW6YdY5Liz84l9pGotlNW0TFfA(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$requestChipDebugInfoInternal$74(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$s6ZmwJRSuzxfZPSwnMHfWRj_gWI(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getP2pIfaceInternal$67(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sF6Wqw0_fv2OusX8yEVctGJRE5g(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$triggerSubsystemRestart$44(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$sT4IHJX1jMkjRj0qp0y31tEuevo(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getMode$18(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$u8BD6x2qZhzTO-meq1Tl1LVQNPI(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createRttControllerInternal$50(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uOtShWtAlw3fs7EXo-tMEO5t2ls(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getStaIfaceInternal$69(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$vOCZimPN8hPaZBcWTxI3B2h4Il4(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createP2pIface$4(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$vdniGDXHYxDS1aEU9sNy7ziWytw(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$createStaIfaceInternal$52(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$w9-XqZvnrlZaVm_WHZFOFQ_C8N0(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->lambda$getStaIfaceNamesInternal$70(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmFrameworkCallback(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/server/wifi/hal/WifiChip$Callback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiChip$Callback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHalCallback10(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mHalCallback10:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmHalCallback12(Lcom/android/server/wifi/hal/WifiChipHidlImpl;)Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mHalCallback12:Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smhalToFrameworkIfaceType(I)I
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkIfaceType(I)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smhalToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 1593
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$1;

    invoke-direct {v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$1;-><init>()V

    sput-object v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->IFACE_TYPE_TO_CONCURRENCY_TYPE_MAP:Landroid/util/SparseIntArray;

    const/16 v0, 0x1a

    const/16 v1, 0x100

    .line 1752
    filled-new-array {v0, v1}, [I

    move-result-object v0

    const/4 v1, 0x7

    const/16 v2, 0x200

    filled-new-array {v1, v2}, [I

    move-result-object v1

    const/16 v2, 0x8

    const/16 v3, 0x400

    filled-new-array {v2, v3}, [I

    move-result-object v2

    filled-new-array {v0, v1, v2}, [[I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->sChipFeatureCapabilityTranslation:[[I

    const/16 v0, 0x2b

    const/16 v1, 0x4000

    .line 1768
    filled-new-array {v0, v1}, [I

    move-result-object v0

    filled-new-array {v0}, [[I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->sChipFeatureCapabilityTranslation15:[[I

    const/16 v0, 0x1e

    const/16 v1, 0x1000

    .line 1778
    filled-new-array {v0, v1}, [I

    move-result-object v0

    const/16 v1, 0x20

    const/16 v2, 0x2000

    filled-new-array {v1, v2}, [I

    move-result-object v1

    filled-new-array {v0, v1}, [[I

    move-result-object v0

    sput-object v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->sChipFeatureCapabilityTranslation13:[[I

    return-void
.end method

.method public constructor <init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V
    .registers 4

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    .line 89
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mContext:Landroid/content/Context;

    .line 90
    iput-object p3, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    .line 91
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f02001a

    .line 92
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p2

    iput-boolean p2, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mIsBridgedSoftApSupported:Z

    const p2, 0x7f02006d

    .line 94
    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mIsStaWithBridgedSoftApConcurrencySupported:Z

    return-void
.end method

.method private static bitmapContains(II)Z
    .registers 2

    .line 0
    and-int/2addr p0, p1

    if-eqz p0, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    const/4 p0, 0x0

    return p0
.end method

.method private configureChipInternal(Ljava/lang/String;I)Z
    .registers 4

    .line 612
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->configureChip(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 613
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 615
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private createApIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 5

    .line 621
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 623
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda53;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda53;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->createApIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createApIfaceCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 629
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 631
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    return-object p0
.end method

.method private createBridgedApIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 5

    .line 635
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 637
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 639
    :cond_d
    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda52;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda52;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->createBridgedApIface(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$createBridgedApIfaceCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v1

    .line 645
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 647
    :goto_1a
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    return-object p0
.end method

.method private createNanIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 5

    .line 651
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 653
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda65;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda65;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->createNanIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createNanIfaceCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 659
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 661
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiNanIface;

    return-object p0
.end method

.method private createP2pIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 5

    .line 665
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 667
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda60;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda60;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->createP2pIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createP2pIfaceCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 673
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 675
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    return-object p0
.end method

.method private createRttControllerInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiRttController;
    .registers 6

    .line 679
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 681
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_6Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;

    move-result-object v1

    .line 682
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_4Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v1, :cond_1b

    .line 684
    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda54;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda54;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v3, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;->createRttController_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$createRttController_1_6Callback;)V

    goto :goto_34

    :catch_19
    move-exception v1

    goto :goto_31

    :cond_1b
    if-eqz v2, :cond_26

    .line 690
    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda55;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda55;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v2, v3, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip;->createRttController_1_4(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip$createRttController_1_4Callback;)V

    goto :goto_34

    .line 696
    :cond_26
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda56;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda56;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v3, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->createRttController(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiIface;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createRttControllerCallback;)V
    :try_end_30
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_30} :catch_19

    goto :goto_34

    .line 703
    :goto_31
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 705
    :goto_34
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiRttController;

    return-object p0
.end method

.method private createStaIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 5

    .line 709
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 711
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda42;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->createStaIface(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$createStaIfaceCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 717
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 719
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiStaIface;

    return-object p0
.end method

.method private enableDebugErrorAlertsInternal(Ljava/lang/String;Z)Z
    .registers 4

    .line 724
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->enableDebugErrorAlerts(Z)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 725
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 727
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private flushRingBufferToFileInternal(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 734
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 736
    :cond_8
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip;->flushRingBufferToFile()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v1

    .line 737
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_10} :catch_11

    return p0

    :catch_11
    move-exception v1

    .line 739
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private forceDumpToDebugRingBufferInternal(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 746
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->forceDumpToDebugRingBuffer(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 747
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 749
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private frameworkCoexRestrictionsToHidl(I)I
    .registers 3

    .line 2170
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    const/4 v0, 0x0

    if-nez p0, :cond_8

    return v0

    :cond_8
    and-int/lit8 p0, p1, 0x1

    if-eqz p0, :cond_d

    const/4 v0, 0x1

    :cond_d
    and-int/lit8 p0, p1, 0x2

    if-eqz p0, :cond_13

    or-int/lit8 v0, v0, 0x2

    :cond_13
    and-int/lit8 p0, p1, 0x4

    if-eqz p0, :cond_1a

    or-int/lit8 p0, v0, 0x4

    return p0

    :cond_1a
    return v0
.end method

.method private frameworkCoexUnsafeChannelsToHidl(Ljava/util/List;)Ljava/util/ArrayList;
    .registers 6

    .line 2129
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 2131
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_6e

    .line 2134
    :cond_c
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/CoexUnsafeChannel;

    .line 2135
    new-instance v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;

    invoke-direct {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;-><init>()V

    .line 2137
    invoke-virtual {v0}, Landroid/net/wifi/CoexUnsafeChannel;->getBand()I

    move-result v2

    const/4 v3, 0x1

    if-eq v2, v3, :cond_54

    const/4 v3, 0x2

    if-eq v2, v3, :cond_51

    const/16 v3, 0x8

    if-eq v2, v3, :cond_4e

    const/16 v3, 0x10

    if-eq v2, v3, :cond_4b

    .line 2151
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Tried to set unsafe channel with unknown band: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2152
    invoke-virtual {v0}, Landroid/net/wifi/CoexUnsafeChannel;->getBand()I

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2151
    const-string v1, "WifiChipHidlImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10

    .line 2148
    :cond_4b
    iput v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;->band:I

    goto :goto_56

    .line 2145
    :cond_4e
    iput v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;->band:I

    goto :goto_56

    .line 2142
    :cond_51
    iput v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;->band:I

    goto :goto_56

    .line 2139
    :cond_54
    iput v3, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;->band:I

    .line 2155
    :goto_56
    invoke-virtual {v0}, Landroid/net/wifi/CoexUnsafeChannel;->getChannel()I

    move-result v2

    iput v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;->channel:I

    .line 2156
    invoke-virtual {v0}, Landroid/net/wifi/CoexUnsafeChannel;->getPowerCapDbm()I

    move-result v0

    const v2, 0x7fffffff

    if-eq v0, v2, :cond_68

    .line 2158
    iput v0, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;->powerCapDbm:I

    goto :goto_6a

    .line 2160
    :cond_68
    iput v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$CoexUnsafeChannel;->powerCapDbm:I

    .line 2163
    :goto_6a
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_6e
    :goto_6e
    return-object p0
.end method

.method private frameworkMultiStaUseCaseToHidl(I)B
    .registers 2

    if-eqz p1, :cond_d

    const/4 p0, 0x1

    if-ne p1, p0, :cond_6

    return p0

    .line 2195
    :cond_6
    const-string p0, "Invalid use case "

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiServiceImpl$$ExternalSyntheticBUOutline6;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0

    :cond_d
    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkRingBufferFlagsFromHal(I)I
    .registers 3

    .line 1909
    new-instance v0, Lcom/android/server/wifi/util/BitMask;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/BitMask;-><init>(I)V

    const/4 p0, 0x1

    .line 1911
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result p0

    const/4 v1, 0x2

    .line 1914
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v1

    if-eqz v1, :cond_13

    or-int/lit8 p0, p0, 0x2

    :cond_13
    const/4 v1, 0x4

    .line 1917
    invoke-virtual {v0, v1}, Lcom/android/server/wifi/util/BitMask;->testAndClear(I)Z

    move-result v1

    if-eqz v1, :cond_1c

    or-int/lit8 p0, p0, 0x4

    .line 1920
    :cond_1c
    iget v1, v0, Lcom/android/server/wifi/util/BitMask;->value:I

    if-nez v1, :cond_21

    return p0

    .line 1921
    :cond_21
    const-string p0, "Unknown WifiDebugRingBufferFlag "

    iget v0, v0, Lcom/android/server/wifi/util/BitMask;->value:I

    invoke-static {p0, v0}, Lcom/android/server/wifi/util/NativeUtil$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;I)V

    const/4 p0, 0x0

    return p0
.end method

.method private frameworkToHalIfaceMode(I)I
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

    or-int/lit8 p0, p0, 0x8

    :cond_13
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_19

    or-int/lit8 p0, p0, 0x10

    :cond_19
    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_1f

    or-int/lit8 p0, p0, 0x20

    :cond_1f
    and-int/lit8 p1, p1, 0x20

    if-eqz p1, :cond_25

    or-int/lit16 p0, p0, 0x80

    :cond_25
    return p0
.end method

.method private static frameworkToHalTxPowerScenario_1_1(Lcom/android/server/wifi/SarInfo;)I
    .registers 2

    .line 2224
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarVoiceCallSupported:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    if-nez v0, :cond_c

    iget-boolean p0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eqz p0, :cond_e

    :cond_c
    const/4 p0, 0x0

    return p0

    .line 2227
    :cond_e
    const-string p0, "bad scenario: voice call not active/supported"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static frameworkToHalTxPowerScenario_1_2(Lcom/android/server/wifi/SarInfo;)I
    .registers 2

    .line 2256
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarSapSupported:Z

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarVoiceCallSupported:Z

    if-eqz v0, :cond_20

    .line 2257
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eqz v0, :cond_11

    goto :goto_1e

    .line 2260
    :cond_11
    iget-boolean p0, p0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    if-eqz p0, :cond_17

    const/4 p0, 0x4

    return p0

    .line 2264
    :cond_17
    const-string p0, "bad scenario: no voice call/softAP active"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :goto_1c
    const/4 p0, 0x0

    return p0

    :cond_1e
    :goto_1e
    const/4 p0, 0x2

    return p0

    .line 2266
    :cond_20
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarVoiceCallSupported:Z

    if-eqz v0, :cond_35

    .line 2268
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    if-nez v0, :cond_33

    iget-boolean p0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eqz p0, :cond_2d

    goto :goto_33

    .line 2271
    :cond_2d
    const-string p0, "bad scenario: voice call not active"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_1c

    :cond_33
    :goto_33
    const/4 p0, 0x0

    return p0

    .line 2274
    :cond_35
    const-string p0, "Invalid case: voice call not supported"

    invoke-static {p0}, Lcom/android/server/wifi/coex/RatType$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    goto :goto_1c
.end method

.method private frameworkToHalUsableFilter(I)I
    .registers 2

    .line 0
    and-int/lit8 p0, p1, 0x2

    if-eqz p0, :cond_6

    const/4 p0, 0x2

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    and-int/lit8 p1, p1, 0x1

    if-eqz p1, :cond_d

    or-int/lit8 p0, p0, 0x1

    :cond_d
    return p0
.end method

.method private frameworkToHalUsableFilter_1_6(I)I
    .registers 3

    .line 0
    and-int/lit8 p0, p1, 0x2

    if-eqz p0, :cond_6

    const/4 p0, 0x2

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    and-int/lit8 v0, p1, 0x1

    if-eqz v0, :cond_d

    or-int/lit8 p0, p0, 0x1

    :cond_d
    and-int/lit8 p1, p1, 0x4

    if-eqz p1, :cond_13

    or-int/lit8 p0, p0, 0x4

    :cond_13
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

    .line 1990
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

.method private getApIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 6

    .line 755
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 757
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda48;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda48;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, p2, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getApIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getApIfaceCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception p2

    .line 763
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 765
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    return-object p0
.end method

.method private getApIfaceNamesInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 769
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 771
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda49;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda49;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getApIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getApIfaceNamesCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 777
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 779
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getAvailableModesInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 783
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 785
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_6Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;

    move-result-object v1

    if-eqz v1, :cond_16

    .line 787
    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda63;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda63;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;->getAvailableModes_1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$getAvailableModes_1_6Callback;)V

    goto :goto_24

    :catch_14
    move-exception v1

    goto :goto_21

    .line 793
    :cond_16
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda64;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda64;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getAvailableModes(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getAvailableModesCallback;)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_20} :catch_14

    goto :goto_24

    .line 800
    :goto_21
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 802
    :goto_24
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getCapabilitiesAfterIfacesExistInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 5

    .line 829
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    .line 831
    :try_start_a
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    .line 832
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip;

    move-result-object v2

    if-eqz v1, :cond_1f

    .line 834
    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda74;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda74;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->getCapabilities_1_5(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getCapabilities_1_5Callback;)V

    return-object v0

    :catch_1d
    move-exception v1

    goto :goto_35

    :cond_1f
    if-eqz v2, :cond_2a

    .line 844
    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda75;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;)V

    invoke-interface {v2, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip;->getCapabilities_1_3(Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip$getCapabilities_1_3Callback;)V

    return-object v0

    .line 854
    :cond_2a
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda76;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda76;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getCapabilities(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getCapabilitiesCallback;)V
    :try_end_34
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_34} :catch_1d

    return-object v0

    .line 865
    :goto_35
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 866
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-object v0
.end method

.method private getCapabilitiesBeforeIfacesExistInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 5

    .line 806
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    .line 809
    :try_start_a
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    if-eqz v1, :cond_1b

    .line 811
    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda43;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda43;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->getCapabilities_1_5(Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getCapabilities_1_5Callback;)V
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_18} :catch_19

    return-object v0

    :catch_19
    move-exception v1

    goto :goto_1c

    :cond_1b
    return-object v0

    .line 822
    :goto_1c
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 823
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-object v0
.end method

.method private getDebugHostWakeReasonStatsInternal(Ljava/lang/String;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 5

    .line 872
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 874
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda61;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda61;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getDebugHostWakeReasonStats(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getDebugHostWakeReasonStatsCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 880
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 882
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    return-object p0
.end method

.method private getDebugRingBuffersStatusInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 886
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 888
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda62;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda62;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getDebugRingBuffersStatus(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getDebugRingBuffersStatusCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 896
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 898
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getIdInternal(Ljava/lang/String;)I
    .registers 5

    .line 902
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>(Ljava/lang/Object;)V

    .line 904
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda59;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda59;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getId(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getIdCallback;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_15

    goto :goto_19

    :catch_15
    move-exception v1

    .line 910
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 912
    :goto_19
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method private getModeInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 5

    .line 916
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    .line 918
    :try_start_a
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda58;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda58;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getMode(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getModeCallback;)V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_a .. :try_end_14} :catch_15

    return-object v0

    :catch_15
    move-exception v1

    .line 928
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/16 p0, 0xa

    .line 929
    invoke-virtual {v0, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-object v0
.end method

.method private getNanIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 6

    .line 935
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 937
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda39;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, p2, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getNanIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getNanIfaceCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception p2

    .line 943
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 945
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiNanIface;

    return-object p0
.end method

.method private getNanIfaceNamesInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 949
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 951
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda44;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda44;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getNanIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getNanIfaceNamesCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 957
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 959
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getP2pIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 6

    .line 963
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 965
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda50;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda50;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, p2, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getP2pIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getP2pIfaceCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception p2

    .line 971
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 973
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    return-object p0
.end method

.method private getP2pIfaceNamesInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 977
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 979
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda40;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda40;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getP2pIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getP2pIfaceNamesCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 985
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 987
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getStaIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 6

    .line 991
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 993
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda45;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda45;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, p2, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getStaIface(Ljava/lang/String;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getStaIfaceCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception p2

    .line 999
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1001
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiStaIface;

    return-object p0
.end method

.method private getStaIfaceNamesInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 1005
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 1007
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda51;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda51;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->getStaIfaceNames(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$getStaIfaceNamesCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 1013
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1015
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getSupportedRadioCombinationsInternal(Ljava/lang/String;)Ljava/util/List;
    .registers 5

    .line 1020
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 1022
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_6Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_d

    const/4 p0, 0x0

    return-object p0

    .line 1024
    :cond_d
    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda57;

    invoke-direct {v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda57;-><init>(Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;->getSupportedRadioCombinationsMatrix(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$getSupportedRadioCombinationsMatrixCallback;)V
    :try_end_15
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v1

    .line 1031
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1033
    :goto_1a
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private getUsableChannelsInternal(Ljava/lang/String;III)Ljava/util/List;
    .registers 8

    .line 1039
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 1041
    :try_start_5
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    .line 1042
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_6Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;

    move-result-object v2

    if-nez v1, :cond_13

    if-nez v2, :cond_13

    const/4 p0, 0x0

    return-object p0

    :cond_13
    if-eqz v2, :cond_2c

    .line 1046
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkToHalWifiBand(I)I

    move-result p2

    .line 1047
    invoke-direct {p0, p3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkToHalIfaceMode(I)I

    move-result p3

    .line 1048
    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkToHalUsableFilter_1_6(I)I

    move-result p4

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda66;

    invoke-direct {v1, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda66;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    .line 1045
    invoke-interface {v2, p2, p3, p4, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;->getUsableChannels_1_6(IIILcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$getUsableChannels_1_6Callback;)V

    goto :goto_44

    :catch_2a
    move-exception p2

    goto :goto_41

    .line 1061
    :cond_2c
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkToHalWifiBand(I)I

    move-result p2

    .line 1062
    invoke-direct {p0, p3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkToHalIfaceMode(I)I

    move-result p3

    .line 1063
    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkToHalUsableFilter(I)I

    move-result p4

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda67;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda67;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    .line 1060
    invoke-interface {v1, p2, p3, p4, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->getUsableChannels(IIILcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip$getUsableChannelsCallback;)V
    :try_end_40
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_40} :catch_2a

    goto :goto_44

    .line 1076
    :goto_41
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1078
    :goto_44
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method private static halToFrameworkAntennaMode(I)I
    .registers 3

    if-eqz p0, :cond_24

    const/4 v0, 0x1

    if-eq p0, v0, :cond_23

    const/4 v0, 0x2

    if-eq p0, v0, :cond_23

    const/4 v0, 0x3

    if-eq p0, v0, :cond_23

    const/4 v0, 0x4

    if-eq p0, v0, :cond_23

    .line 2031
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid WifiAntennaMode: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiChipHidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_23
    return v0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkChannelWidth(I)I
    .registers 2

    .line 0
    const/4 p0, 0x1

    if-eq p1, p0, :cond_12

    const/4 p0, 0x2

    if-eq p1, p0, :cond_12

    const/4 p0, 0x3

    if-eq p1, p0, :cond_12

    const/4 p0, 0x4

    if-eq p1, p0, :cond_12

    const/4 p0, 0x7

    if-eq p1, p0, :cond_11

    const/4 p0, 0x0

    return p0

    :cond_11
    const/4 p0, 0x5

    :cond_12
    return p0
.end method

.method private static halToFrameworkChipConcurrencyCombinationLimitV1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;
    .registers 6

    .line 1711
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1712
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_26

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    .line 1713
    invoke-static {v4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkIfaceConcurrencyType(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 1715
    :cond_26
    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;-><init>(ILjava/util/List;)V

    return-object v1
.end method

.method private static halToFrameworkChipConcurrencyCombinationV1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;
    .registers 5

    .line 1700
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1702
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_1e

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;

    .line 1703
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkChipConcurrencyCombinationLimitV1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombinationLimit;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 1705
    :cond_1e
    new-instance p0, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method private halToFrameworkChipModeListV1_0(Ljava/util/List;)Ljava/util/List;
    .registers 2

    .line 1675
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->upgradeV1_0ChipModesToV1_6(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    .line 1676
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkChipModeListV1_6(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static halToFrameworkChipModeListV1_6(Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 1681
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1682
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;

    .line 1683
    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkChipModeV1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;)Lcom/android/server/wifi/hal/WifiChip$ChipMode;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1d
    return-object v0
.end method

.method private static halToFrameworkChipModeV1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;)Lcom/android/server/wifi/hal/WifiChip$ChipMode;
    .registers 6

    .line 1690
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1692
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;->availableCombinations:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1e

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;

    .line 1693
    invoke-static {v4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkChipConcurrencyCombinationV1_6(Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;)Lcom/android/server/wifi/hal/WifiChip$ChipConcurrencyCombination;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 1695
    :cond_1e
    new-instance v1, Lcom/android/server/wifi/hal/WifiChip$ChipMode;

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;->id:I

    invoke-direct {v1, p0, v0}, Lcom/android/server/wifi/hal/WifiChip$ChipMode;-><init>(ILjava/util/List;)V

    return-object v1
.end method

.method private static halToFrameworkIfaceConcurrencyType(I)I
    .registers 3

    if-eqz p0, :cond_24

    const/4 v0, 0x1

    if-eq p0, v0, :cond_23

    const/4 v0, 0x2

    if-eq p0, v0, :cond_23

    const/4 v0, 0x3

    if-eq p0, v0, :cond_23

    const/4 v0, 0x4

    if-eq p0, v0, :cond_23

    .line 1731
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid IfaceConcurrencyType received: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiChipHidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_23
    return v0

    :cond_24
    const/4 p0, 0x0

    return p0
.end method

.method private halToFrameworkIfaceMode(I)I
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
    and-int/lit8 v0, p1, 0x8

    if-eqz v0, :cond_13

    or-int/lit8 p0, p0, 0x4

    :cond_13
    and-int/lit8 v0, p1, 0x10

    if-eqz v0, :cond_19

    or-int/lit8 p0, p0, 0x8

    :cond_19
    and-int/lit8 v0, p1, 0x20

    if-eqz v0, :cond_1f

    or-int/lit8 p0, p0, 0x10

    :cond_1f
    and-int/lit16 p1, p1, 0x80

    if-eqz p1, :cond_25

    or-int/lit8 p0, p0, 0x20

    :cond_25
    return p0
.end method

.method private static halToFrameworkIfaceType(I)I
    .registers 3

    if-eqz p0, :cond_21

    const/4 v0, 0x1

    if-eq p0, v0, :cond_20

    const/4 v0, 0x2

    if-eq p0, v0, :cond_20

    const/4 v0, 0x3

    if-eq p0, v0, :cond_20

    .line 1747
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid IfaceType received: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "WifiChipHidlImpl"

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, -0x1

    return p0

    :cond_20
    return v0

    :cond_21
    const/4 p0, 0x0

    return p0
.end method

.method private static halToFrameworkRadioCombination(Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombination;)Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;
    .registers 5

    .line 1937
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1938
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombination;->radioConfigurations:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_c
    if-ge v2, v1, :cond_1e

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;

    .line 1939
    invoke-static {v3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkRadioConfiguration(Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;)Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_c

    .line 1941
    :cond_1e
    new-instance p0, Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;

    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;-><init>(Ljava/util/List;)V

    return-object p0
.end method

.method private static halToFrameworkRadioCombinations(Ljava/util/List;)Ljava/util/List;
    .registers 3

    .line 1928
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1929
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombination;

    .line 1930
    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkRadioCombination(Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioCombination;)Lcom/android/server/wifi/hal/WifiChip$WifiRadioCombination;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1d
    return-object v0
.end method

.method private static halToFrameworkRadioConfiguration(Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;)Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;
    .registers 3

    .line 1946
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;

    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->bandInfo:I

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkWifiBand(I)I

    move-result v1

    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiRadioConfiguration;->antennaMode:I

    .line 1947
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkAntennaMode(I)I

    move-result p0

    invoke-direct {v0, v1, p0}, Lcom/android/server/wifi/hal/WifiChip$WifiRadioConfiguration;-><init>(II)V

    return-object v0
.end method

.method private static halToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;
    .registers 3

    .line 1892
    new-instance v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    invoke-direct {v0}, Lcom/android/server/wifi/WifiNative$RingBufferStatus;-><init>()V

    .line 1893
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;->ringName:Ljava/lang/String;

    iput-object v1, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->name:Ljava/lang/String;

    .line 1894
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;->flags:I

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkRingBufferFlagsFromHal(I)I

    move-result v1

    iput v1, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->flag:I

    .line 1895
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;->ringId:I

    iput v1, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->ringBufferId:I

    .line 1896
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;->sizeInBytes:I

    iput v1, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->ringBufferByteSize:I

    .line 1897
    iget p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;->verboseLevel:I

    iput p0, v0, Lcom/android/server/wifi/WifiNative$RingBufferStatus;->verboseLevel:I

    return-object v0
.end method

.method private static halToFrameworkWakeReasons(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 4

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 1854
    :cond_4
    new-instance v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    invoke-direct {v0}, Lcom/android/server/wifi/WlanWakeReasonAndCounts;-><init>()V

    .line 1855
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;->totalCmdEventWakeCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->totalCmdEventWake:I

    .line 1856
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;->totalDriverFwLocalWakeCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->totalDriverFwLocalWake:I

    .line 1857
    iget v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;->totalRxPacketWakeCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->totalRxDataWake:I

    .line 1858
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;->rxPktWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxPacketDetails;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxPacketDetails;->rxUnicastCnt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->rxUnicast:I

    .line 1859
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxPacketDetails;->rxMulticastCnt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->rxMulticast:I

    .line 1860
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxPacketDetails;->rxBroadcastCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->rxBroadcast:I

    .line 1861
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;->rxIcmpPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxIcmpPacketDetails;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmpPkt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp:I

    .line 1862
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmp6Pkt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6:I

    .line 1863
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmp6Ra:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6Ra:I

    .line 1864
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmp6Na:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6Na:I

    .line 1865
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxIcmpPacketDetails;->icmp6Ns:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->icmp6Ns:I

    .line 1866
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;->rxMulticastPkWakeDetails:Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxMulticastPacketDetails;

    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxMulticastPacketDetails;->ipv4RxMulticastAddrCnt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->ipv4RxMulticast:I

    .line 1867
    iget v2, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxMulticastPacketDetails;->ipv6RxMulticastAddrCnt:I

    iput v2, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->ipv6Multicast:I

    .line 1868
    iget v1, v1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonRxMulticastPacketDetails;->otherRxMulticastAddrCnt:I

    iput v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->otherRxMulticast:I

    .line 1869
    iget-object v1, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;->cmdEventWakeCntPerType:Ljava/util/ArrayList;

    invoke-static {v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->intsFromArrayList(Ljava/util/ArrayList;)[I

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->cmdEventWakeCntArray:[I

    .line 1870
    iget-object p0, p0, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;->driverFwLocalWakeCntPerType:Ljava/util/ArrayList;

    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->intsFromArrayList(Ljava/util/ArrayList;)[I

    move-result-object p0

    iput-object p0, v0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;->driverFWLocalWakeCntArray:[I

    return-object v0
.end method

.method private static halToFrameworkWifiBand(I)I
    .registers 3

    const/4 v0, 0x1

    .line 2000
    invoke-static {p0, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->bitmapContains(II)Z

    move-result v0

    const/4 v1, 0x2

    .line 2003
    invoke-static {p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->bitmapContains(II)Z

    move-result v1

    if-eqz v1, :cond_e

    or-int/lit8 v0, v0, 0x2

    :cond_e
    const/4 v1, 0x4

    .line 2006
    invoke-static {p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->bitmapContains(II)Z

    move-result v1

    if-eqz v1, :cond_17

    or-int/lit8 v0, v0, 0x4

    :cond_17
    const/16 v1, 0x8

    .line 2009
    invoke-static {p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->bitmapContains(II)Z

    move-result v1

    if-eqz v1, :cond_21

    or-int/lit8 v0, v0, 0x8

    :cond_21
    const/16 v1, 0x10

    .line 2012
    invoke-static {p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->bitmapContains(II)Z

    move-result p0

    if-eqz p0, :cond_2c

    or-int/lit8 p0, v0, 0x10

    return p0

    :cond_2c
    return v0
.end method

.method private handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V
    .registers 4

    .line 2317
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with remote exception: "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "WifiChipHidlImpl"

    invoke-static {p2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x0

    .line 2318
    iput-object p1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    return-void
.end method

.method private static intsFromArrayList(Ljava/util/ArrayList;)[I
    .registers 7

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 2304
    :cond_4
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    .line 2306
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_10
    if-ge v3, v1, :cond_24

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljava/lang/Integer;

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    aput v4, v0, v2

    move v2, v5

    goto :goto_10

    :cond_24
    return-object v0
.end method

.method private isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z
    .registers 3

    .line 2311
    iget p0, p1, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    if-nez p0, :cond_6

    const/4 p0, 0x1

    return p0

    .line 2312
    :cond_6
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " failed with status: "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiChipHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method private synthetic lambda$configureChip$0(Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 3

    .line 104
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->configureChipInternal(Ljava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createApIface$1(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 2

    .line 115
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->createApIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createApIfaceInternal$45(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V
    .registers 5

    .line 624
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 625
    new-instance p0, Lcom/android/server/wifi/hal/WifiApIface;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiApIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$createBridgedApIface$2(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 2

    .line 127
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->createBridgedApIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createBridgedApIfaceInternal$46(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiApIface;)V
    .registers 5

    .line 640
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 641
    new-instance p0, Lcom/android/server/wifi/hal/WifiApIface;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiApIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$createNanIface$3(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 2

    .line 138
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->createNanIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createNanIfaceInternal$47(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V
    .registers 5

    .line 654
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 655
    new-instance p0, Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiNanIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$createP2pIface$4(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 2

    .line 149
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->createP2pIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createP2pIfaceInternal$48(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V
    .registers 5

    .line 668
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 669
    new-instance p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiP2pIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$createRttController$5(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiRttController;
    .registers 2

    .line 160
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->createRttControllerInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createRttControllerInternal$49(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiRttController;)V
    .registers 5

    .line 685
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 686
    new-instance p0, Lcom/android/server/wifi/hal/WifiRttController;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiRttController;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$createRttControllerInternal$50(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiRttController;)V
    .registers 5

    .line 691
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 692
    new-instance p0, Lcom/android/server/wifi/hal/WifiRttController;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiRttController;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$createRttControllerInternal$51(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V
    .registers 5

    .line 697
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 698
    new-instance p0, Lcom/android/server/wifi/hal/WifiRttController;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiRttController;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiRttController;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$createStaIface$6(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 2

    .line 171
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->createStaIfaceInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$createStaIfaceInternal$52(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;)V
    .registers 5

    .line 712
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 713
    new-instance p1, Lcom/android/server/wifi/hal/WifiStaIface;

    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-direct {p1, p4, p3, p0}, Lcom/android/server/wifi/hal/WifiStaIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    iput-object p1, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_11
    return-void
.end method

.method private synthetic lambda$enableDebugErrorAlerts$7(Ljava/lang/String;Z)Ljava/lang/Boolean;
    .registers 3

    .line 181
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->enableDebugErrorAlertsInternal(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$flushRingBufferToFile$8(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 191
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->flushRingBufferToFileInternal(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$forceDumpToDebugRingBuffer$9(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 201
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->forceDumpToDebugRingBufferInternal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getApIface$10(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 3

    .line 212
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getApIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getApIfaceInternal$53(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V
    .registers 5

    .line 758
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 759
    new-instance p0, Lcom/android/server/wifi/hal/WifiApIface;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiApIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiApIface;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$getApIfaceNames$11(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 223
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getApIfaceNamesInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getApIfaceNamesInternal$54(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 772
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 773
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private synthetic lambda$getAvailableModes$12(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 234
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getAvailableModesInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getAvailableModesInternal$55(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 788
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 789
    invoke-static {p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkChipModeListV1_6(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$getAvailableModesInternal$56(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 794
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c

    .line 795
    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkChipModeListV1_0(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$getCapabilitiesAfterIfacesExist$14(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 2

    .line 254
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getCapabilitiesAfterIfacesExistInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCapabilitiesAfterIfacesExistInternal$58(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 835
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 836
    invoke-virtual {p0, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->wifiFeatureMaskFromChipCapabilities_1_5(I)Ljava/util/BitSet;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 837
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void

    .line 839
    :cond_12
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    .line 840
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p0

    .line 839
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void
.end method

.method private synthetic lambda$getCapabilitiesAfterIfacesExistInternal$59(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 845
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 846
    invoke-virtual {p0, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->wifiFeatureMaskFromChipCapabilities_1_3(I)Ljava/util/BitSet;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 847
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void

    .line 849
    :cond_12
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    .line 850
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p0

    .line 849
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void
.end method

.method private synthetic lambda$getCapabilitiesAfterIfacesExistInternal$60(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 855
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 856
    invoke-virtual {p0, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->wifiFeatureMaskFromChipCapabilities(I)Ljava/util/BitSet;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 857
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void

    .line 859
    :cond_12
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    .line 860
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p0

    .line 859
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void
.end method

.method private synthetic lambda$getCapabilitiesBeforeIfacesExist$13(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 2

    .line 244
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getCapabilitiesBeforeIfacesExistInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getCapabilitiesBeforeIfacesExistInternal$57(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 812
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 813
    invoke-virtual {p0, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->wifiFeatureMaskFromChipCapabilities_1_5(I)Ljava/util/BitSet;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 814
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void

    .line 816
    :cond_12
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    .line 817
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p0

    .line 816
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void
.end method

.method private synthetic lambda$getDebugHostWakeReasonStats$15(Ljava/lang/String;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 2

    .line 265
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getDebugHostWakeReasonStatsInternal(Ljava/lang/String;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDebugHostWakeReasonStatsInternal$61(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;)V
    .registers 5

    .line 875
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 876
    invoke-static {p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkWakeReasons(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugHostWakeReasonStats;)Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$getDebugRingBuffersStatus$16(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 276
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getDebugRingBuffersStatusInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getDebugRingBuffersStatusInternal$62(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 889
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    .line 891
    invoke-static {p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->makeRingBufferStatusArray(Ljava/util/ArrayList;)[Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    move-result-object p0

    .line 892
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_10
    return-void
.end method

.method private synthetic lambda$getId$17(Ljava/lang/String;)Ljava/lang/Integer;
    .registers 2

    .line 285
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getIdInternal(Ljava/lang/String;)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getIdInternal$63(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 905
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 906
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$getMode$18(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 2

    .line 295
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getModeInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$Response;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getModeInternal$64(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Response;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;I)V
    .registers 5

    .line 919
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    .line 920
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setValue(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 921
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void

    .line 923
    :cond_12
    iget p0, p3, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;->code:I

    .line 924
    invoke-static {p0}, Lcom/android/server/wifi/hal/WifiHalHidlImpl;->halToFrameworkWifiStatusCode(I)I

    move-result p0

    .line 923
    invoke-virtual {p2, p0}, Lcom/android/server/wifi/hal/WifiChip$Response;->setStatusCode(I)V

    return-void
.end method

.method private synthetic lambda$getNanIface$19(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 3

    .line 306
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getNanIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getNanIfaceInternal$65(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V
    .registers 5

    .line 938
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 939
    new-instance p0, Lcom/android/server/wifi/hal/WifiNanIface;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiNanIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiNanIface;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$getNanIfaceNames$20(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 317
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getNanIfaceNamesInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getNanIfaceNamesInternal$66(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 952
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 953
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private synthetic lambda$getP2pIface$21(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 3

    .line 328
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getP2pIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getP2pIfaceInternal$67(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V
    .registers 5

    .line 966
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_d

    .line 967
    new-instance p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    invoke-direct {p0, p4}, Lcom/android/server/wifi/hal/WifiP2pIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiP2pIface;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_d
    return-void
.end method

.method private synthetic lambda$getP2pIfaceNames$22(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 339
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getP2pIfaceNamesInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getP2pIfaceNamesInternal$68(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 980
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 981
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private synthetic lambda$getStaIface$23(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 3

    .line 350
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getStaIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getStaIfaceInternal$69(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;)V
    .registers 5

    .line 994
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_11

    .line 995
    new-instance p1, Lcom/android/server/wifi/hal/WifiStaIface;

    iget-object p3, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mContext:Landroid/content/Context;

    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mSsidTranslator:Lcom/android/server/wifi/SsidTranslator;

    invoke-direct {p1, p4, p3, p0}, Lcom/android/server/wifi/hal/WifiStaIface;-><init>(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiStaIface;Landroid/content/Context;Lcom/android/server/wifi/SsidTranslator;)V

    iput-object p1, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_11
    return-void
.end method

.method private synthetic lambda$getStaIfaceNames$24(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 361
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getStaIfaceNamesInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getStaIfaceNamesInternal$70(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 1008
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    .line 1009
    iput-object p4, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_8
    return-void
.end method

.method private synthetic lambda$getSupportedRadioCombinations$25(Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 372
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getSupportedRadioCombinationsInternal(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getUsableChannels$26(Ljava/lang/String;III)Ljava/util/List;
    .registers 5

    .line 391
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getUsableChannelsInternal(Ljava/lang/String;III)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$getUsableChannelsInternal$72(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 10

    .line 1050
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_37

    .line 1051
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 1052
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p3, 0x0

    :goto_12
    if-ge p3, p1, :cond_37

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p3, p3, 0x1

    check-cast v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiUsableChannel;

    .line 1053
    iget-object v1, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    new-instance v2, Landroid/net/wifi/WifiAvailableChannel;

    iget v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiUsableChannel;->channel:I

    iget v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiUsableChannel;->ifaceModeMask:I

    .line 1054
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkIfaceMode(I)I

    move-result v4

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/WifiUsableChannel;->channelBandwidth:I

    .line 1055
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkChannelWidth(I)I

    move-result v0

    invoke-direct {v2, v3, v4, v0}, Landroid/net/wifi/WifiAvailableChannel;-><init>(III)V

    .line 1053
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_37
    return-void
.end method

.method private synthetic lambda$getUsableChannelsInternal$73(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 10

    .line 1065
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_37

    .line 1066
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    .line 1067
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/4 p3, 0x0

    :goto_12
    if-ge p3, p1, :cond_37

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 p3, p3, 0x1

    check-cast v0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;

    .line 1068
    iget-object v1, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast v1, Ljava/util/List;

    new-instance v2, Landroid/net/wifi/WifiAvailableChannel;

    iget v3, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channel:I

    iget v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->ifaceModeMask:I

    .line 1069
    invoke-direct {p0, v4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkIfaceMode(I)I

    move-result v4

    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_5/WifiUsableChannel;->channelBandwidth:I

    .line 1070
    invoke-direct {p0, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkChannelWidth(I)I

    move-result v0

    invoke-direct {v2, v3, v4, v0}, Landroid/net/wifi/WifiAvailableChannel;-><init>(III)V

    .line 1068
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_37
    return-void
.end method

.method private synthetic lambda$registerCallback$27(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Callback;)Ljava/lang/Boolean;
    .registers 3

    .line 401
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->registerCallbackInternal(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Callback;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeApIface$28(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 411
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->removeApIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeIfaceInstanceFromBridgedApIface$29(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4

    .line 421
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->removeIfaceInstanceFromBridgedApIfaceInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeNanIface$30(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 432
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->removeNanIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeP2pIface$31(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 442
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->removeP2pIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$removeStaIface$32(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 452
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->removeStaIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$requestChipDebugInfo$33(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
    .registers 2

    .line 463
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->requestChipDebugInfoInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$requestChipDebugInfoInternal$74(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;)V
    .registers 5

    .line 1189
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_11

    .line 1190
    new-instance p0, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    iget-object p1, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->driverDescription:Ljava/lang/String;

    iget-object p3, p4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipDebugInfo;->firmwareDescription:Ljava/lang/String;

    invoke-direct {p0, p1, p3}, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_11
    return-void
.end method

.method private synthetic lambda$requestDriverDebugDump$34(Ljava/lang/String;)[B
    .registers 2

    .line 474
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->requestDriverDebugDumpInternal(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$requestDriverDebugDumpInternal$75(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 1204
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 1205
    invoke-static {p4}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$requestFirmwareDebugDump$35(Ljava/lang/String;)[B
    .registers 2

    .line 485
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->requestFirmwareDebugDumpInternal(Ljava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$requestFirmwareDebugDumpInternal$76(Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/util/ArrayList;)V
    .registers 5

    .line 1218
    invoke-direct {p0, p3, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_c

    .line 1219
    invoke-static {p4}, Lcom/android/server/wifi/util/NativeUtil;->byteArrayFromArrayList(Ljava/util/ArrayList;)[B

    move-result-object p0

    iput-object p0, p2, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    :cond_c
    return-void
.end method

.method private synthetic lambda$selectTxPowerScenario$36(Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)Ljava/lang/Boolean;
    .registers 3

    .line 495
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->selectTxPowerScenarioInternal(Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setCoexUnsafeChannels$37(Ljava/lang/String;Ljava/util/List;I)Ljava/lang/Boolean;
    .registers 4

    .line 505
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->setCoexUnsafeChannelsInternal(Ljava/lang/String;Ljava/util/List;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setCountryCode$38(Ljava/lang/String;[B)Ljava/lang/Boolean;
    .registers 3

    .line 516
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->setCountryCodeInternal(Ljava/lang/String;[B)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setLowLatencyMode$39(Ljava/lang/String;Z)Ljava/lang/Boolean;
    .registers 3

    .line 526
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->setLowLatencyModeInternal(Ljava/lang/String;Z)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setMultiStaPrimaryConnection$40(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 3

    .line 536
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->setMultiStaPrimaryConnectionInternal(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$setMultiStaUseCase$41(Ljava/lang/String;I)Ljava/lang/Boolean;
    .registers 3

    .line 546
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->setMultiStaUseCaseInternal(Ljava/lang/String;I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$startLoggingToDebugRingBuffer$42(Ljava/lang/String;Ljava/lang/String;III)Ljava/lang/Boolean;
    .registers 6

    .line 557
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->startLoggingToDebugRingBufferInternal(Ljava/lang/String;Ljava/lang/String;III)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$stopLoggingToDebugRingBuffer$43(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 568
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->stopLoggingToDebugRingBufferInternal(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private synthetic lambda$triggerSubsystemRestart$44(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 578
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->triggerSubsystemRestartInternal(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method private static makeRingBufferStatusArray(Ljava/util/ArrayList;)[Lcom/android/server/wifi/WifiNative$RingBufferStatus;
    .registers 7

    .line 1879
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    .line 1881
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_c
    if-ge v3, v1, :cond_20

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;

    add-int/lit8 v5, v2, 0x1

    .line 1882
    invoke-static {v4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->halToFrameworkRingBufferStatus(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiDebugRingBufferStatus;)Lcom/android/server/wifi/WifiNative$RingBufferStatus;

    move-result-object v4

    aput-object v4, v0, v2

    move v2, v5

    goto :goto_c

    :cond_20
    return-object v0
.end method

.method private registerCallbackInternal(Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Callback;)Z
    .registers 8

    .line 1099
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiChip$Callback;

    const-string v1, "WifiChipHidlImpl"

    const/4 v2, 0x0

    if-eqz v0, :cond_d

    .line 1100
    const-string p0, "Framework callback is already registered"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    :cond_d
    if-nez p2, :cond_15

    .line 1103
    const-string p0, "Cannot register a null callback"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1108
    :cond_15
    :try_start_15
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_2Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChip;

    move-result-object v0

    .line 1109
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_4Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip;

    move-result-object v1

    .line 1110
    new-instance v3, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallback;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Lcom/android/server/wifi/hal/WifiChipHidlImpl-IA;)V

    iput-object v3, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mHalCallback10:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;

    if-eqz v1, :cond_3c

    .line 1113
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV12;

    invoke-direct {v0, p0, v4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV12;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Lcom/android/server/wifi/hal/WifiChipHidlImpl-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mHalCallback12:Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;

    .line 1114
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;

    invoke-direct {v0, p0, v4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV14;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Lcom/android/server/wifi/hal/WifiChipHidlImpl-IA;)V

    iput-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mHalCallback14:Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback;

    .line 1115
    invoke-interface {v1, v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip;->registerEventCallback_1_4(Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChipEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto :goto_50

    :catch_3a
    move-exception p2

    goto :goto_5b

    :cond_3c
    if-eqz v0, :cond_4a

    .line 1117
    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV12;

    invoke-direct {v1, p0, v4}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$ChipEventCallbackV12;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Lcom/android/server/wifi/hal/WifiChipHidlImpl-IA;)V

    iput-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mHalCallback12:Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;

    .line 1118
    invoke-interface {v0, v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChip;->registerEventCallback_1_2(Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChipEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    goto :goto_50

    .line 1120
    :cond_4a
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0, v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->registerEventCallback(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChipEventCallback;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    .line 1122
    :goto_50
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_57

    return v2

    .line 1123
    :cond_57
    iput-object p2, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mFrameworkCallback:Lcom/android/server/wifi/hal/WifiChip$Callback;
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_59} :catch_3a

    const/4 p0, 0x1

    return p0

    .line 1126
    :goto_5b
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method private removeApIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 1133
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->removeApIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1134
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 1136
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private removeIfaceInstanceFromBridgedApIfaceInternal(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    .line 1144
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 1147
    :cond_8
    invoke-interface {v1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1148
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_10} :catch_11

    return p0

    :catch_11
    move-exception p2

    .line 1150
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private removeNanIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 1157
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->removeNanIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1158
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 1160
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private removeP2pIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 1167
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->removeP2pIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1168
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 1170
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private removeStaIfaceInternal(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 4

    .line 1177
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->removeStaIface(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1178
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 1180
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private requestChipDebugInfoInternal(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
    .registers 5

    .line 1186
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 1188
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda46;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda46;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->requestChipDebugInfo(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestChipDebugInfoCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 1195
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1197
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    return-object p0
.end method

.method private requestDriverDebugDumpInternal(Ljava/lang/String;)[B
    .registers 5

    .line 1201
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 1203
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda47;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda47;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->requestDriverDebugDump(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestDriverDebugDumpCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 1209
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1211
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, [B

    return-object p0
.end method

.method private requestFirmwareDebugDumpInternal(Ljava/lang/String;)[B
    .registers 5

    .line 1215
    new-instance v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;

    invoke-direct {v0}, Lcom/android/server/wifi/util/GeneralUtil$Mutable;-><init>()V

    .line 1217
    :try_start_5
    iget-object v1, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    new-instance v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda41;

    invoke-direct {v2, p0, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda41;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/util/GeneralUtil$Mutable;)V

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->requestFirmwareDebugDump(Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$requestFirmwareDebugDumpCallback;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_5 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception v1

    .line 1223
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    .line 1225
    :goto_14
    iget-object p0, v0, Lcom/android/server/wifi/util/GeneralUtil$Mutable;->value:Ljava/lang/Object;

    check-cast p0, [B

    return-object p0
.end method

.method private static sarPowerBackoffRequired_1_1(Lcom/android/server/wifi/SarInfo;)Z
    .registers 3

    .line 2209
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarVoiceCallSupported:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    .line 2210
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    if-nez v0, :cond_f

    iget-boolean p0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eqz p0, :cond_e

    goto :goto_f

    :cond_e
    return v1

    :cond_f
    :goto_f
    const/4 p0, 0x1

    return p0

    :cond_11
    return v1
.end method

.method private static sarPowerBackoffRequired_1_2(Lcom/android/server/wifi/SarInfo;)Z
    .registers 3

    .line 2236
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarSapSupported:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isWifiSapEnabled:Z

    if-eqz v0, :cond_a

    return v1

    .line 2239
    :cond_a
    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->sarVoiceCallSupported:Z

    if-eqz v0, :cond_17

    iget-boolean v0, p0, Lcom/android/server/wifi/SarInfo;->isVoiceCall:Z

    if-nez v0, :cond_16

    iget-boolean p0, p0, Lcom/android/server/wifi/SarInfo;->isEarPieceActive:Z

    if-eqz p0, :cond_17

    :cond_16
    return v1

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method private selectTxPowerScenarioInternal(Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)Z
    .registers 4

    .line 1229
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_2Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChip;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 1230
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->selectTxPowerScenarioInternal_1_2(Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)Z

    move-result p0

    return p0

    .line 1231
    :cond_b
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_1Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_1/IWifiChip;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 1232
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->selectTxPowerScenarioInternal_1_1(Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)Z

    move-result p0

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method private selectTxPowerScenarioInternal_1_1(Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)Z
    .registers 9

    .line 1238
    const-string v0, "WifiChipHidlImpl"

    const-string v1, "Attempting to set SAR scenario to "

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_1_1"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    .line 1241
    :try_start_16
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_1Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_1/IWifiChip;

    move-result-object v3

    .line 1243
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->sarPowerBackoffRequired_1_1(Lcom/android/server/wifi/SarInfo;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_46

    .line 1246
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkToHalTxPowerScenario_1_1(Lcom/android/server/wifi/SarInfo;)I

    move-result v4

    .line 1247
    invoke-virtual {p2, v4}, Lcom/android/server/wifi/SarInfo;->setSarScenarioNeeded(I)Z

    move-result p2

    if-eqz p2, :cond_45

    .line 1248
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1249
    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_1/IWifiChip;->selectTxPowerScenario(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1250
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    return p0

    :catch_43
    move-exception p2

    goto :goto_65

    :cond_45
    return v5

    .line 1258
    :cond_46
    invoke-virtual {p2}, Lcom/android/server/wifi/SarInfo;->resetSarScenarioNeeded()Z

    move-result p2

    if-eqz p2, :cond_5a

    .line 1259
    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_1/IWifiChip;->resetTxPowerScenario()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1260
    const-string v1, "Attempting to reset the SAR scenario"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1261
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_59} :catch_43
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_59} :catch_5b

    return p0

    :cond_5a
    return v5

    .line 1270
    :catch_5b
    const-string p0, "IllegalArgumentException in "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1267
    :goto_65
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method private selectTxPowerScenarioInternal_1_2(Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)Z
    .registers 9

    .line 1276
    const-string v0, "WifiChipHidlImpl"

    const-string v1, "Attempting to set SAR scenario to "

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "_1_2"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    .line 1279
    :try_start_16
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_2Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChip;

    move-result-object v3

    .line 1281
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->sarPowerBackoffRequired_1_2(Lcom/android/server/wifi/SarInfo;)Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_46

    .line 1284
    invoke-static {p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkToHalTxPowerScenario_1_2(Lcom/android/server/wifi/SarInfo;)I

    move-result v4

    .line 1285
    invoke-virtual {p2, v4}, Lcom/android/server/wifi/SarInfo;->setSarScenarioNeeded(I)Z

    move-result p2

    if-eqz p2, :cond_45

    .line 1286
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1287
    invoke-interface {v3, v4}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChip;->selectTxPowerScenario_1_2(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1288
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0

    return p0

    :catch_43
    move-exception p2

    goto :goto_65

    :cond_45
    return v5

    .line 1296
    :cond_46
    invoke-virtual {p2}, Lcom/android/server/wifi/SarInfo;->resetSarScenarioNeeded()Z

    move-result p2

    if-eqz p2, :cond_5a

    .line 1297
    invoke-interface {v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_1/IWifiChip;->resetTxPowerScenario()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1298
    const-string v1, "Attempting to reset the SAR scenario"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_59
    .catch Landroid/os/RemoteException; {:try_start_16 .. :try_end_59} :catch_43
    .catch Ljava/lang/IllegalArgumentException; {:try_start_16 .. :try_end_59} :catch_5b

    return p0

    :cond_5a
    return v5

    .line 1308
    :catch_5b
    const-string p0, "IllegalArgumentException in "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1305
    :goto_65
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v2
.end method

.method private setCoexUnsafeChannelsInternal(Ljava/lang/String;Ljava/util/List;I)Z
    .registers 6

    const/4 v0, 0x0

    .line 1316
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 1319
    :cond_8
    invoke-direct {p0, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkCoexUnsafeChannelsToHidl(Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object p2

    .line 1320
    invoke-direct {p0, p3}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkCoexRestrictionsToHidl(I)I

    move-result p3

    .line 1318
    invoke-interface {v1, p2, p3}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->setCoexUnsafeChannels(Ljava/util/ArrayList;I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1321
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_18
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_18} :catch_19

    return p0

    :catch_19
    move-exception p2

    .line 1323
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private setCountryCodeInternal(Ljava/lang/String;[B)Z
    .registers 5

    const/4 v0, 0x0

    .line 1330
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 1332
    :cond_8
    invoke-interface {v1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->setCountryCode([B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1333
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_10} :catch_11

    return p0

    :catch_11
    move-exception p2

    .line 1335
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private setLowLatencyModeInternal(Ljava/lang/String;Z)Z
    .registers 5

    const/4 v0, 0x0

    .line 1342
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 1350
    :cond_8
    invoke-interface {v1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip;->setLatencyMode(I)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1351
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_10} :catch_11

    return p0

    :catch_11
    move-exception p2

    .line 1353
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private setMultiStaPrimaryConnectionInternal(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 5

    const/4 v0, 0x0

    .line 1360
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 1362
    :cond_8
    invoke-interface {v1, p2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->setMultiStaPrimaryConnection(Ljava/lang/String;)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1363
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_10} :catch_11

    return p0

    :catch_11
    move-exception p2

    .line 1365
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private setMultiStaUseCaseInternal(Ljava/lang/String;I)Z
    .registers 6

    const/4 v0, 0x0

    .line 1373
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 1375
    :cond_8
    invoke-direct {p0, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->frameworkMultiStaUseCaseToHidl(I)B

    move-result v2

    invoke-interface {v1, v2}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->setMultiStaUseCase(B)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v1

    .line 1376
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_14} :catch_15
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_14} :catch_17

    return p0

    :catch_15
    move-exception p2

    goto :goto_33

    .line 1380
    :catch_17
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "Invalid argument "

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " in "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiChipHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_36

    .line 1378
    :goto_33
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    :goto_36
    return v0
.end method

.method private startLoggingToDebugRingBufferInternal(Ljava/lang/String;Ljava/lang/String;III)Z
    .registers 7

    .line 1388
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0, p2, p3, p4, p5}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->startLoggingToDebugRingBuffer(Ljava/lang/String;III)Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object p2

    .line 1390
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception p2

    .line 1392
    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private stopLoggingToDebugRingBufferInternal(Ljava/lang/String;)Z
    .registers 3

    .line 1399
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-interface {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;->stopLoggingToDebugRingBuffer()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v0

    .line 1400
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_a
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_a} :catch_b

    return p0

    :catch_b
    move-exception v0

    .line 1402
    invoke-direct {p0, v0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method private triggerSubsystemRestartInternal(Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    .line 1409
    :try_start_1
    invoke-virtual {p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    .line 1411
    :cond_8
    invoke-interface {v1}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->triggerSubsystemRestart()Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;

    move-result-object v1

    .line 1412
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isOk(Lcom/android/wifi/x/android/hardware/wifi/V1_0/WifiStatus;Ljava/lang/String;)Z

    move-result p0
    :try_end_10
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_10} :catch_11

    return p0

    :catch_11
    move-exception v1

    .line 1414
    invoke-direct {p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->handleRemoteException(Landroid/os/RemoteException;Ljava/lang/String;)V

    return v0
.end method

.method private upgradeV1_0ChipModesToV1_6(Ljava/util/List;)Ljava/util/List;
    .registers 22

    const/4 v0, 0x0

    .line 1651
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1602
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1603
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_148

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipMode;

    .line 1604
    new-instance v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;

    invoke-direct {v5}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;-><init>()V

    .line 1606
    iget v6, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipMode;->id:I

    iput v6, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;->id:I

    .line 1607
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    iput-object v6, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;->availableCombinations:Ljava/util/ArrayList;

    .line 1609
    iget-object v4, v4, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipMode;->availableCombinations:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    move v7, v0

    :goto_31
    if-ge v7, v6, :cond_140

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipIfaceCombination;

    .line 1611
    new-instance v9, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;

    invoke-direct {v9}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;-><init>()V

    .line 1613
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    iput-object v10, v9, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    .line 1616
    new-instance v10, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;

    invoke-direct {v10}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;-><init>()V

    .line 1618
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    iput-object v11, v10, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    .line 1620
    new-instance v11, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;

    invoke-direct {v11}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;-><init>()V

    const/4 v12, 0x1

    .line 1622
    iput v12, v11, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    .line 1623
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    iput-object v13, v11, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    const/4 v14, 0x2

    .line 1624
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1625
    iget-object v13, v10, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    invoke-virtual {v13, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1630
    iget-object v8, v8, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipIfaceCombination;->limits:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v11

    move v13, v0

    move v14, v13

    :goto_77
    if-ge v14, v11, :cond_11f

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v14, v14, 0x1

    check-cast v15, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipIfaceCombinationLimit;

    .line 1631
    new-instance v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;

    invoke-direct {v0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;-><init>()V

    move/from16 p1, v12

    .line 1634
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    iput-object v12, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    .line 1635
    iget v12, v15, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipIfaceCombinationLimit;->maxIfaces:I

    iput v12, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    .line 1636
    iget-object v12, v15, Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip$ChipIfaceCombinationLimit;->types:Ljava/util/ArrayList;

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v15

    move-object/from16 v16, v3

    const/4 v3, 0x0

    :goto_9c
    if-ge v3, v15, :cond_c6

    invoke-virtual {v12, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    add-int/lit8 v3, v3, 0x1

    check-cast v17, Ljava/lang/Integer;

    move/from16 v18, v3

    invoke-virtual/range {v17 .. v17}, Ljava/lang/Integer;->intValue()I

    move-result v3

    move-object/from16 v17, v4

    .line 1637
    iget-object v4, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    move/from16 v19, v6

    sget-object v6, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->IFACE_TYPE_TO_CONCURRENCY_TYPE_MAP:Landroid/util/SparseIntArray;

    invoke-virtual {v6, v3}, Landroid/util/SparseIntArray;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v4, v17

    move/from16 v3, v18

    move/from16 v6, v19

    goto :goto_9c

    :cond_c6
    move-object/from16 v17, v4

    move/from16 v19, v6

    .line 1639
    iget-object v3, v9, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1642
    new-instance v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;

    invoke-direct {v3}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;-><init>()V

    .line 1644
    new-instance v4, Ljava/util/ArrayList;

    iget-object v6, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v4, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    .line 1645
    iget v0, v0, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    iput v0, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->maxIfaces:I

    .line 1646
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ee

    move/from16 v13, p1

    goto :goto_114

    .line 1650
    :cond_ee
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isStaWithBridgedSoftApConcurrencySupportedMockable()Z

    move-result v0

    if-nez v0, :cond_10f

    iget-object v0, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    .line 1651
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10f

    .line 1654
    iget-object v0, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1655
    iget-object v0, v3, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombinationLimit;->types:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_114

    .line 1656
    iget-object v0, v10, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_114

    .line 1659
    :cond_10f
    iget-object v0, v10, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipConcurrencyCombination;->limits:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_114
    :goto_114
    move/from16 v12, p1

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move/from16 v6, v19

    const/4 v0, 0x0

    goto/16 :goto_77

    :cond_11f
    move-object/from16 v16, v3

    move-object/from16 v17, v4

    move/from16 v19, v6

    .line 1662
    iget-object v0, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;->availableCombinations:Ljava/util/ArrayList;

    invoke-virtual {v0, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1663
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->isBridgedSoftApSupportedMockable()Z

    move-result v0

    if-eqz v0, :cond_137

    if-eqz v13, :cond_137

    .line 1664
    iget-object v0, v5, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip$ChipMode;->availableCombinations:Ljava/util/ArrayList;

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_137
    move-object/from16 v3, v16

    move-object/from16 v4, v17

    move/from16 v6, v19

    const/4 v0, 0x0

    goto/16 :goto_31

    :cond_140
    move-object/from16 v16, v3

    .line 1667
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x0

    goto/16 :goto_e

    :cond_148
    return-object v2
.end method

.method private validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;
    .registers 4

    .line 2322
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    if-nez p0, :cond_1d

    .line 2323
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p3, "Cannot call "

    invoke-direct {p0, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " because mWifiChip is null"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "WifiChipHidlImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object p2

    .line 2326
    :cond_1d
    invoke-interface {p3}, Ljava/util/function/Supplier;->get()Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public configureChip(I)Z
    .registers 5

    .line 103
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda7;

    const-string v2, "configureChip"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;I)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public createApIface(Ljava/util/List;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 4

    .line 114
    new-instance p1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda14;

    const-string v0, "createApIface"

    invoke-direct {p1, p0, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    return-object p0
.end method

.method public createBridgedApIface(Ljava/util/List;Z)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 4

    .line 126
    new-instance p1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda24;

    const-string p2, "createBridgedApIface"

    invoke-direct {p1, p0, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda24;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, p2, v0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    return-object p0
.end method

.method public createNanIface()Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 4

    .line 137
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda12;

    const-string v1, "createNanIface"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiNanIface;

    return-object p0
.end method

.method public createP2pIface()Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 4

    .line 148
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda13;

    const-string v1, "createP2pIface"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    return-object p0
.end method

.method public createRttController()Lcom/android/server/wifi/hal/WifiRttController;
    .registers 4

    .line 159
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda17;

    const-string v1, "createRttController"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiRttController;

    return-object p0
.end method

.method public createStaIface()Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 4

    .line 170
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda26;

    const-string v1, "createStaIface"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda26;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiStaIface;

    return-object p0
.end method

.method public enableDebugErrorAlerts(Z)Z
    .registers 5

    .line 180
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda69;

    const-string v2, "enableDebugErrorAlerts"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda69;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Z)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public enableStaChannelForPeerNetwork(ZZ)Z
    .registers 3

    .line 595
    const-string p0, "WifiChipHidlImpl"

    const-string p1, "enableStaChannelForPeerNetwork() is not implemented in hidl."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public flushRingBufferToFile()Z
    .registers 4

    .line 190
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda23;

    const-string v2, "flushRingBufferToFile"

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda23;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public forceDumpToDebugRingBuffer(Ljava/lang/String;)Z
    .registers 5

    .line 200
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda4;

    const-string v2, "forceDumpToDebugRingBuffer"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getApIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiApIface;
    .registers 4

    .line 211
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda38;

    const-string v1, "getApIface"

    invoke-direct {v0, p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda38;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiApIface;

    return-object p0
.end method

.method public getApIfaceNames()Ljava/util/List;
    .registers 4

    .line 222
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda20;

    const-string v1, "getApIfaceNames"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda20;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getAvailableModes()Ljava/util/List;
    .registers 4

    .line 233
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda15;

    const-string v1, "getAvailableModes"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getCapabilitiesAfterIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 4

    .line 253
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda73;

    const-string v2, "getCapabilitiesAfterIfacesExist"

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda73;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$Response;

    return-object p0
.end method

.method public getCapabilitiesBeforeIfacesExist()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 4

    .line 243
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    new-instance v1, Ljava/util/BitSet;

    invoke-direct {v1}, Ljava/util/BitSet;-><init>()V

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda30;

    const-string v2, "getCapabilitiesBeforeIfacesExist"

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda30;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$Response;

    return-object p0
.end method

.method public getDebugHostWakeReasonStats()Lcom/android/server/wifi/WlanWakeReasonAndCounts;
    .registers 4

    .line 264
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda2;

    const-string v1, "getDebugHostWakeReasonStats"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/WlanWakeReasonAndCounts;

    return-object p0
.end method

.method public getDebugRingBuffersStatus()Ljava/util/List;
    .registers 4

    .line 275
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda33;

    const-string v1, "getDebugRingBuffersStatus"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda33;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getId()I
    .registers 4

    const/4 v0, -0x1

    .line 285
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda6;

    const-string v2, "getId"

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method public getMode()Lcom/android/server/wifi/hal/WifiChip$Response;
    .registers 4

    .line 294
    new-instance v0, Lcom/android/server/wifi/hal/WifiChip$Response;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/server/wifi/hal/WifiChip$Response;-><init>(Ljava/lang/Object;)V

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda21;

    const-string v2, "getMode"

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda21;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$Response;

    return-object p0
.end method

.method public getNanIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiNanIface;
    .registers 4

    .line 305
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda34;

    const-string v1, "getNanIface"

    invoke-direct {v0, p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda34;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiNanIface;

    return-object p0
.end method

.method public getNanIfaceNames()Ljava/util/List;
    .registers 4

    .line 316
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda10;

    const-string v1, "getNanIfaceNames"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getP2pIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiP2pIface;
    .registers 4

    .line 327
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda9;

    const-string v1, "getP2pIface"

    invoke-direct {v0, p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiP2pIface;

    return-object p0
.end method

.method public getP2pIfaceNames()Ljava/util/List;
    .registers 4

    .line 338
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda27;

    const-string v1, "getP2pIfaceNames"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda27;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getStaIface(Ljava/lang/String;)Lcom/android/server/wifi/hal/WifiStaIface;
    .registers 4

    .line 349
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda16;

    const-string v1, "getStaIface"

    invoke-direct {v0, p0, v1, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-direct {p0, v1, p1, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiStaIface;

    return-object p0
.end method

.method public getStaIfaceNames()Ljava/util/List;
    .registers 4

    .line 360
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda18;

    const-string v1, "getStaIfaceNames"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getSupportedRadioCombinations()Ljava/util/List;
    .registers 4

    .line 371
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda3;

    const-string v1, "getSupportedRadioCombinations"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getUsableChannels(III)Ljava/util/List;
    .registers 10

    .line 390
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;

    const-string v2, "getUsableChannels"

    move-object v1, p0

    move v3, p1

    move v4, p2

    move v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda29;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;III)V

    const/4 p0, 0x0

    invoke-direct {v1, v2, p0, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/List;

    return-object p0
.end method

.method public getWifiChipCapabilities()Lcom/android/server/wifi/hal/WifiChip$WifiChipCapabilities;
    .registers 1

    .line 0
    const/4 p0, 0x0

    return-object p0
.end method

.method protected getWifiChipV1_1Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_1/IWifiChip;
    .registers 1

    .line 2279
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_1/IWifiChip;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_1/IWifiChip;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiChipV1_2Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChip;
    .registers 1

    .line 2283
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChip;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_2/IWifiChip;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiChipV1_3Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip;
    .registers 1

    .line 2287
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_3/IWifiChip;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiChipV1_4Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip;
    .registers 1

    .line 2291
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_4/IWifiChip;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiChipV1_5Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;
    .registers 1

    .line 2295
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_5/IWifiChip;

    move-result-object p0

    return-object p0
.end method

.method protected getWifiChipV1_6Mockable()Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;
    .registers 1

    .line 2299
    iget-object p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mWifiChip:Lcom/android/wifi/x/android/hardware/wifi/V1_0/IWifiChip;

    invoke-static {p0}, Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;->castFrom(Landroid/os/IHwInterface;)Lcom/android/wifi/x/android/hardware/wifi/V1_6/IWifiChip;

    move-result-object p0

    return-object p0
.end method

.method protected isBridgedSoftApSupportedMockable()Z
    .registers 1

    .line 1586
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mIsBridgedSoftApSupported:Z

    return p0
.end method

.method protected isStaWithBridgedSoftApConcurrencySupportedMockable()Z
    .registers 1

    .line 1590
    iget-boolean p0, p0, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->mIsStaWithBridgedSoftApConcurrencySupported:Z

    return p0
.end method

.method public registerCallback(Lcom/android/server/wifi/hal/WifiChip$Callback;)Z
    .registers 5

    .line 400
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda72;

    const-string v2, "registerCallback"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda72;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/hal/WifiChip$Callback;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeApIface(Ljava/lang/String;)Z
    .registers 5

    .line 410
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda37;

    const-string v2, "removeApIface"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda37;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeIfaceInstanceFromBridgedApIface(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 6

    .line 420
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda25;

    const-string v2, "removeIfaceInstanceFromBridgedApIface"

    invoke-direct {v1, p0, v2, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda25;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeNanIface(Ljava/lang/String;)Z
    .registers 5

    .line 431
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda28;

    const-string v2, "removeNanIface"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda28;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeP2pIface(Ljava/lang/String;)Z
    .registers 5

    .line 441
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda19;

    const-string v2, "removeP2pIface"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda19;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public removeStaIface(Ljava/lang/String;)Z
    .registers 5

    .line 451
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda11;

    const-string v2, "removeStaIface"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public requestChipDebugInfo()Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;
    .registers 4

    .line 462
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda8;

    const-string v1, "requestChipDebugInfo"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/server/wifi/hal/WifiChip$ChipDebugInfo;

    return-object p0
.end method

.method public requestDriverDebugDump()[B
    .registers 4

    .line 473
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda32;

    const-string v1, "requestDriverDebugDump"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda32;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public requestFirmwareDebugDump()[B
    .registers 4

    .line 484
    new-instance v0, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda35;

    const-string v1, "requestFirmwareDebugDump"

    invoke-direct {v0, p0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda35;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {p0, v1, v2, v0}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    return-object p0
.end method

.method public selectTxPowerScenario(Lcom/android/server/wifi/SarInfo;)Z
    .registers 5

    .line 494
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda36;

    const-string v2, "selectTxPowerScenario"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda36;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Lcom/android/server/wifi/SarInfo;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setAfcChannelAllowance(Lcom/android/server/wifi/hal/WifiChip$AfcChannelAllowance;)Z
    .registers 2

    .line 604
    const-string p0, "WifiChipHidlImpl"

    const-string p1, "setAfcChannelAllowance() is not implemented in hidl."

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0
.end method

.method public setCoexUnsafeChannels(Ljava/util/List;I)Z
    .registers 6

    .line 504
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda22;

    const-string v2, "setCoexUnsafeChannels"

    invoke-direct {v1, p0, v2, p1, p2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/util/List;I)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setCountryCode([B)Z
    .registers 5

    .line 515
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda70;

    const-string v2, "setCountryCode"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda70;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;[B)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setLowLatencyMode(Z)Z
    .registers 5

    .line 525
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda71;

    const-string v2, "setLowLatencyMode"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda71;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Z)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setMloMode(I)I
    .registers 2

    .line 0
    const/4 p0, 0x4

    return p0
.end method

.method public setMultiStaPrimaryConnection(Ljava/lang/String;)Z
    .registers 5

    .line 535
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda1;

    const-string v2, "setMultiStaPrimaryConnection"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public setMultiStaUseCase(I)Z
    .registers 5

    .line 545
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda0;

    const-string v2, "setMultiStaUseCase"

    invoke-direct {v1, p0, v2, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;I)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public startLoggingToDebugRingBuffer(Ljava/lang/String;III)Z
    .registers 13

    .line 556
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda5;

    const-string v3, "startLoggingToDebugRingBuffer"

    move-object v2, p0

    move-object v4, p1

    move v5, p2

    move v6, p3

    move v7, p4

    invoke-direct/range {v1 .. v7}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;Ljava/lang/String;III)V

    invoke-direct {v2, v3, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public stopLoggingToDebugRingBuffer()Z
    .registers 4

    .line 567
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda68;

    const-string v2, "stopLoggingToDebugRingBuffer"

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda68;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public triggerSubsystemRestart()Z
    .registers 4

    .line 577
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda31;

    const-string v2, "triggerSubsystemRestart"

    invoke-direct {v1, p0, v2}, Lcom/android/server/wifi/hal/WifiChipHidlImpl$$ExternalSyntheticLambda31;-><init>(Lcom/android/server/wifi/hal/WifiChipHidlImpl;Ljava/lang/String;)V

    invoke-direct {p0, v2, v0, v1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->validateAndCall(Ljava/lang/String;Ljava/lang/Object;Ljava/util/function/Supplier;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method wifiFeatureMaskFromChipCapabilities(I)Ljava/util/BitSet;
    .registers 6

    .line 1796
    new-instance p0, Ljava/util/BitSet;

    invoke-direct {p0}, Ljava/util/BitSet;-><init>()V

    const/4 v0, 0x0

    move v1, v0

    .line 1797
    :goto_7
    sget-object v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->sChipFeatureCapabilityTranslation:[[I

    array-length v3, v2

    if-ge v1, v3, :cond_1c

    .line 1798
    aget-object v2, v2, v1

    const/4 v3, 0x1

    aget v3, v2, v3

    and-int/2addr v3, p1

    if-eqz v3, :cond_19

    .line 1799
    aget v2, v2, v0

    invoke-virtual {p0, v2}, Ljava/util/BitSet;->set(I)V

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1c
    return-object p0
.end method

.method wifiFeatureMaskFromChipCapabilities_1_3(I)Ljava/util/BitSet;
    .registers 6

    .line 1834
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->wifiFeatureMaskFromChipCapabilities(I)Ljava/util/BitSet;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    .line 1837
    :goto_6
    sget-object v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->sChipFeatureCapabilityTranslation13:[[I

    array-length v3, v2

    if-ge v1, v3, :cond_1b

    .line 1838
    aget-object v2, v2, v1

    const/4 v3, 0x1

    aget v3, v2, v3

    and-int/2addr v3, p1

    if-eqz v3, :cond_18

    .line 1839
    aget v2, v2, v0

    invoke-virtual {p0, v2}, Ljava/util/BitSet;->set(I)V

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1b
    return-object p0
.end method

.method wifiFeatureMaskFromChipCapabilities_1_5(I)Ljava/util/BitSet;
    .registers 6

    .line 1814
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->wifiFeatureMaskFromChipCapabilities_1_3(I)Ljava/util/BitSet;

    move-result-object p0

    const/4 v0, 0x0

    move v1, v0

    .line 1817
    :goto_6
    sget-object v2, Lcom/android/server/wifi/hal/WifiChipHidlImpl;->sChipFeatureCapabilityTranslation15:[[I

    array-length v3, v2

    if-ge v1, v3, :cond_1b

    .line 1818
    aget-object v2, v2, v1

    const/4 v3, 0x1

    aget v3, v2, v3

    and-int/2addr v3, p1

    if-eqz v3, :cond_18

    .line 1819
    aget v2, v2, v0

    invoke-virtual {p0, v2}, Ljava/util/BitSet;->set(I)V

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1b
    return-object p0
.end method
