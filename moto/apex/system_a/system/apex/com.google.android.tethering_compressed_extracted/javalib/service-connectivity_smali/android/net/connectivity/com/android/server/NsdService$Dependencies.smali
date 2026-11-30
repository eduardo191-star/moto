.class public Landroid/net/connectivity/com/android/server/NsdService$Dependencies;
.super Ljava/lang/Object;
.source "NsdService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/NsdService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 2527
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCallingPid()I
    .registers 1

    .line 2690
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result p0

    return p0
.end method

.method public getCallingUid()I
    .registers 1

    .line 2683
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    return p0
.end method

.method public getConnectivityResourcesPackageName(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    .line 2635
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getConnectivityResourcesPackageName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getDeviceConfigInt(Ljava/lang/String;I)I
    .registers 3

    .line 2676
    const-string p0, "tethering"

    invoke-static {p0, p1, p2}, Landroid/provider/DeviceConfig;->getInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getDeviceConfigPropertyInt(Ljava/lang/String;I)I
    .registers 3

    .line 2627
    const-string p0, "tethering"

    invoke-static {p0, p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getTypeAllowlistFlags()Ljava/lang/String;
    .registers 3

    .line 2556
    const-string p0, "mdns_type_allowlist_flags"

    const/4 v0, 0x0

    const-string v1, "tethering"

    invoke-static {v1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public isAconfigFlagEnabled(Ljava/lang/String;)Z
    .registers 5

    .line 2604
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p0

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    sparse-switch p0, :sswitch_data_5e

    goto :goto_4f

    :sswitch_e
    const-string p0, "com.android.tethering.flags.nsd_service_picker"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_17

    goto :goto_4f

    :cond_17
    const/4 v2, 0x5

    goto :goto_4f

    :sswitch_19
    const-string p0, "com.android.tethering.flags.nsd_mdns_scan_offload"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_22

    goto :goto_4f

    :cond_22
    const/4 v2, 0x4

    goto :goto_4f

    :sswitch_24
    const-string p0, "com.android.tethering.flags.nsd_use_network_callback_for_local_networks"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2d

    goto :goto_4f

    :cond_2d
    const/4 v2, 0x3

    goto :goto_4f

    :sswitch_2f
    const-string p0, "com.android.tethering.flags.nsd_query_with_known_answer"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_38

    goto :goto_4f

    :cond_38
    const/4 v2, 0x2

    goto :goto_4f

    :sswitch_3a
    const-string p0, "com.android.tethering.mainline.beta.tethering_and_p2p_go_local_agent"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_43

    goto :goto_4f

    :cond_43
    move v2, v0

    goto :goto_4f

    :sswitch_45
    const-string p0, "com.android.tethering.mainline.beta.nsd_selective_mdns_response_offload"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4e

    goto :goto_4f

    :cond_4e
    move v2, v1

    :goto_4f
    packed-switch v2, :pswitch_data_78

    .line 2619
    const-string p0, "Unknown flag "

    invoke-virtual {p0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/android/net/NetworkFactoryImpl$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    :pswitch_5b
    return v1

    :pswitch_5c
    return v0

    nop

    :sswitch_data_5e
    .sparse-switch
        -0x74202bb0 -> :sswitch_45
        -0x651edf77 -> :sswitch_3a
        -0x44c0a955 -> :sswitch_2f
        0x2897ecf -> :sswitch_24
        0x45a23365 -> :sswitch_19
        0x70894129 -> :sswitch_e
    .end sparse-switch

    :pswitch_data_78
    .packed-switch 0x0
        :pswitch_5c
        :pswitch_5c
        :pswitch_5b
        :pswitch_5b
        :pswitch_5b
        :pswitch_5b
    .end packed-switch
.end method

.method public isFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 2564
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isMdnsAdvertiserEnabled(Landroid/content/Context;)Z
    .registers 2

    .line 2546
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    if-nez p0, :cond_11

    const-string p0, "mdns_advertiser_version"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    :goto_11
    const/4 p0, 0x1

    return p0
.end method

.method public isMdnsDiscoveryManagerEnabled(Landroid/content/Context;)Z
    .registers 2

    .line 2535
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    if-nez p0, :cond_11

    const-string p0, "mdns_discovery_manager_version"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_f

    goto :goto_11

    :cond_f
    const/4 p0, 0x0

    return p0

    :cond_11
    :goto_11
    const/4 p0, 0x1

    return p0
.end method

.method public isSupportTetheringAndP2pGoLocalAgent(Landroid/content/Context;)Z
    .registers 3

    .line 2594
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 2595
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/SdkUtil;->isAtLeast25Q4()Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "tethering_and_p2p_go_local_agent"

    .line 2596
    invoke-virtual {p0, p1, v0}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1f

    goto :goto_1d

    :cond_15
    const-string p1, "com.android.tethering.mainline.beta.tethering_and_p2p_go_local_agent"

    .line 2598
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/NsdService$Dependencies;->isAconfigFlagEnabled(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1f

    :goto_1d
    const/4 p0, 0x1

    return p0

    :cond_1f
    const/4 p0, 0x0

    return p0
.end method

.method public isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 2571
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public makeClock()Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;
    .registers 1

    .line 2704
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/mdns/util/MdnsUtils$Clock;-><init>()V

    return-object p0
.end method

.method public makeMdnsAdvertiser(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;
    .registers 8

    .line 2657
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;

    invoke-direct/range {p0 .. p7}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser;-><init>(Landroid/os/Looper;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsAdvertiser$AdvertiserCallback;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/content/Context;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)V

    return-object p0
.end method

.method public makeMdnsDiscoveryManager(Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsMultinetworkSocketClient;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;
    .registers 6

    .line 2645
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;

    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsDiscoveryManager;-><init>(Landroid/net/connectivity/com/android/server/connectivity/mdns/ExecutorProvider;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketClientBase;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;Landroid/net/connectivity/com/android/server/connectivity/mdns/OffloadCallback;)V

    return-object p0
.end method

.method public makeMdnsSocketProvider(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;
    .registers 6

    .line 2668
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;

    invoke-direct/range {p0 .. p5}, Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider;-><init>(Landroid/content/Context;Landroid/os/Looper;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsSocketProvider$SocketRequestMonitor;Landroid/net/connectivity/com/android/server/connectivity/mdns/MdnsFeatureFlags;)V

    return-object p0
.end method

.method public makeNetworkNsdReportedMetrics(II)Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;
    .registers 3

    .line 2697
    new-instance p0, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/NetworkNsdReportedMetrics;-><init>(II)V

    return-object p0
.end method
