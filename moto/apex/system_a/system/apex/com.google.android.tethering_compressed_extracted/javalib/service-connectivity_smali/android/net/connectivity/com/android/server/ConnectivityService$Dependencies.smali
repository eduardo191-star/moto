.class public Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;
.super Ljava/lang/Object;
.source "ConnectivityService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/ConnectivityService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 1580
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public destroyLiveTcpSockets(Ljava/util/Set;Ljava/util/Set;)V
    .registers 3

    .line 1994
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSockets(Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method public destroyLiveTcpSocketsByLocalAddress(Ljava/net/InetAddress;I)V
    .registers 3

    .line 2031
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSocketsByLocalAddress(Ljava/net/InetAddress;I)V

    return-void
.end method

.method public destroyLiveTcpSocketsByLocalAddress(Ljava/net/InetAddress;Ljava/util/Set;Ljava/util/Set;)V
    .registers 4

    .line 2019
    invoke-static {p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSocketsByLocalAddress(Ljava/net/InetAddress;Ljava/util/Set;Ljava/util/Set;)V

    return-void
.end method

.method public destroyLiveTcpSocketsByOwnerUids(Ljava/util/Set;)V
    .registers 2

    .line 2004
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSocketsByOwnerUids(Ljava/util/Set;)V

    return-void
.end method

.method public destroyLiveTcpSocketsLackingPermission(II)V
    .registers 3

    .line 2043
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->destroyLiveTcpSocketsLackingPermission(II)V

    return-void
.end method

.method public disableIngressRateLimit(Ljava/lang/String;)V
    .registers 5

    .line 1929
    const-string p0, "disableIngressRateLimit on "

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;->getByName(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 1932
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Failed to get interface params for interface "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlogw(Ljava/lang/String;)V

    return-void

    .line 1936
    :cond_1a
    :try_start_1a
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1938
    iget p0, v0, Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;->index:I

    sget p1, Landroid/system/OsConstants;->ETH_P_ALL:I

    int-to-short p1, p1

    const/4 v1, 0x1

    invoke-static {p0, v1, v1, p1}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->tcFilterDelDev(IZSS)V
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_36} :catch_37

    return-void

    :catch_37
    move-exception p0

    .line 1940
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "TcUtils.tcFilterDelDev(ifaceIndex="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;->index:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", ingress=true, PRIO_POLICE, ETH_P_ALL) failure: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public enableIngressRateLimit(Ljava/lang/String;J)V
    .registers 8

    .line 1903
    const-string p0, "enableIngressRateLimit on "

    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;->getByName(Ljava/lang/String;)Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;

    move-result-object v0

    if-nez v0, :cond_1a

    .line 1906
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Failed to get interface params for interface "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smlogw(Ljava/lang/String;)V

    return-void

    .line 1913
    :cond_1a
    :try_start_1a
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ": "

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, "B/s"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1915
    iget p0, v0, Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;->index:I

    sget p1, Landroid/system/OsConstants;->ETH_P_ALL:I

    int-to-short p1, p1

    long-to-int v1, p2

    const-string v2, "/sys/fs/bpf/netd_shared/prog_netd_schedact_ingress_account"

    const/4 v3, 0x1

    invoke-static {p0, v3, p1, v1, v2}, Landroid/net/connectivity/com/android/net/module/util/TcUtils;->tcFilterAddDevIngressPolice(ISSILjava/lang/String;)V
    :try_end_46
    .catch Ljava/io/IOException; {:try_start_1a .. :try_end_46} :catch_47

    return-void

    :catch_47
    move-exception p0

    .line 1918
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "TcUtils.tcFilterAddDevIngressPolice(ifaceIndex="

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v0, Landroid/net/connectivity/com/android/net/module/util/InterfaceParams;->index:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", PRIO_POLICE, ETH_P_ALL, rateInBytesPerSecond="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, ", bpfProgPath=/sys/fs/bpf/netd_shared/prog_netd_schedact_ingress_account) failure: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$smloge(Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method public flagConnectivityServiceDestroySocket()Z
    .registers 1

    .line 2073
    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/Flags;->connectivityServiceDestroySocket()Z

    move-result p0

    return p0
.end method

.method public flagConnectivityServiceModifyQdiscClsact()Z
    .registers 1

    .line 2078
    invoke-static {}, Landroid/net/connectivity/android/net/platform/flags/Flags;->connectivityServiceModifyQdiscClsact()Z

    move-result p0

    return p0
.end method

.method public getBpfNetMaps(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;)Landroid/net/connectivity/com/android/server/BpfNetMaps;
    .registers 4

    .line 1874
    new-instance p0, Landroid/net/connectivity/com/android/server/BpfNetMaps;

    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/BpfNetMaps;-><init>(Landroid/content/Context;Landroid/net/connectivity/android/net/INetd;Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;)V

    return-object p0
.end method

.method public getBpfProgramId(I)I
    .registers 2

    .line 1950
    invoke-static {p1}, Landroid/net/connectivity/com/android/net/module/util/BpfUtils;->getProgramId(I)I

    move-result p0

    return p0
.end method

.method public getCallingUid()I
    .registers 1

    .line 1582
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result p0

    return p0
.end method

.method public getCellular464XlatEnabled()Z
    .registers 2

    .line 1743
    invoke-static {}, Landroid/net/connectivity/android/sysprop/NetworkProperties;->isCellular464XlatEnabled()Ljava/util/Optional;

    move-result-object p0

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Boolean;

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    return p0
.end method

.method public getClatCoordinator(Landroid/net/connectivity/android/net/INetd;)Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;
    .registers 4

    .line 1890
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;

    new-instance v1, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies$1;

    invoke-direct {v1, p0, p1}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies$1;-><init>(Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;Landroid/net/connectivity/android/net/INetd;)V

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator;-><init>(Landroid/net/connectivity/com/android/server/connectivity/ClatCoordinator$Dependencies;)V

    return-object v0
.end method

.method public getConnectionOwnerUid(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)I
    .registers 4

    .line 1689
    invoke-static {p1, p2, p3}, Landroid/net/connectivity/com/android/net/module/util/netlink/InetDiagMessage;->getConnectionOwnerUid(ILjava/net/InetSocketAddress;Ljava/net/InetSocketAddress;)I

    move-result p0

    return p0
.end method

.method public getDefaultCellularDataInactivityTimeout()I
    .registers 3

    .line 1828
    const-string p0, "cellular_data_inactivity_timeout"

    const/16 v0, 0xa

    const-string v1, "tethering_boot"

    invoke-static {v1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getDefaultWifiDataInactivityTimeout()I
    .registers 3

    .line 1834
    const-string p0, "wifi_data_inactivity_timeout"

    const/16 v0, 0xf

    const-string v1, "tethering_boot"

    invoke-static {v1, p0, v0}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->getDeviceConfigPropertyInt(Ljava/lang/String;Ljava/lang/String;I)I

    move-result p0

    return p0
.end method

.method public getElapsedRealtime()J
    .registers 3

    .line 1616
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method

.method public getInterfaceTracker(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;
    .registers 2

    .line 1882
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/InterfaceTracker;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public getNetworkInterfaces()Ljava/util/Enumeration;
    .registers 1

    .line 2107
    invoke-static {}, Ljava/net/NetworkInterface;->getNetworkInterfaces()Ljava/util/Enumeration;

    move-result-object p0

    return-object p0
.end method

.method public getNetworkStack()Landroid/net/connectivity/android/net/networkstack/NetworkStackClientBase;
    .registers 1

    .line 1658
    invoke-static {}, Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;->getInstance()Landroid/net/connectivity/android/net/networkstack/ModuleNetworkStackClient;

    move-result-object p0

    return-object p0
.end method

.method public getNetworkSuspendedTimeoutMs()I
    .registers 1

    .line 0
    const p0, 0x493e0

    return p0
.end method

.method public getResources(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;
    .registers 2

    .line 1630
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/ConnectivityResources;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public getSystemProperties()Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;
    .registers 1

    .line 1623
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/MockableSystemProperties;-><init>()V

    return-object p0
.end method

.method public if_nametoindex(Ljava/lang/String;)I
    .registers 2

    .line 2085
    invoke-static {p1}, Landroid/system/Os;->if_nametoindex(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public intentFilterEquals(Landroid/app/PendingIntent;Landroid/app/PendingIntent;)Z
    .registers 3

    .line 1750
    invoke-virtual {p1, p2}, Landroid/app/PendingIntent;->intentFilterEquals(Landroid/app/PendingIntent;)Z

    move-result p0

    return p0
.end method

.method public isAtLeast25Q4()Z
    .registers 1

    .line 1606
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/SdkUtil;->isAtLeast25Q4()Z

    move-result p0

    return p0
.end method

.method public isAtLeast26Q2()Z
    .registers 1

    .line 1611
    invoke-static {}, Landroid/net/connectivity/com/android/net/module/util/SdkUtil;->isAtLeast26Q2()Z

    move-result p0

    return p0
.end method

.method public isAtLeastB()Z
    .registers 1

    .line 1602
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastB()Z

    move-result p0

    return p0
.end method

.method public isAtLeastS()Z
    .registers 1

    .line 1586
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastS()Z

    move-result p0

    return p0
.end method

.method public isAtLeastT()Z
    .registers 1

    .line 1590
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    return p0
.end method

.method public isAtLeastU()Z
    .registers 1

    .line 1594
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastU()Z

    move-result p0

    return p0
.end method

.method public isAtLeastV()Z
    .registers 1

    .line 1598
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result p0

    return p0
.end method

.method public isChangeEnabled(JI)Z
    .registers 4

    .line 1982
    invoke-static {p1, p2, p3}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result p0

    return p0
.end method

.method public isChangeEnabled(JLjava/lang/String;Landroid/os/UserHandle;)Z
    .registers 5

    .line 1974
    invoke-static {p1, p2, p3, p4}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JLjava/lang/String;Landroid/os/UserHandle;)Z

    move-result p0

    return p0
.end method

.method public isFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 1857
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureEnabled(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 3

    .line 1864
    invoke-static {p1, p2}, Landroid/net/connectivity/com/android/net/module/util/DeviceConfigUtils;->isTetheringFeatureNotChickenedOut(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public isLnpDeveloperOptInEnabled()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public isShortNetworkSuspensionEnforced(Landroid/content/Context;)Z
    .registers 2

    .line 1850
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string p1, "android.hardware.type.watch"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public makeAddressUpdateMonitor(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;Ljava/util/function/Consumer;)Landroid/net/connectivity/com/android/server/ConnectivityService$AddressUpdateMonitor;
    .registers 5

    .line 2116
    new-instance p0, Landroid/net/connectivity/com/android/server/ConnectivityService$AddressUpdateMonitor;

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/net/connectivity/com/android/server/ConnectivityService$AddressUpdateMonitor;-><init>(Landroid/os/Handler;Landroid/net/connectivity/com/android/net/module/util/SharedLog;Ljava/lang/String;Ljava/util/function/Consumer;)V

    return-object p0
.end method

.method public makeAppOptInDefaultNetworkController(Landroid/content/Context;Ljava/util/function/Consumer;Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;
    .registers 4

    .line 1790
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;

    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/AppOptInDefaultNetworkController;-><init>(Landroid/content/Context;Ljava/util/function/Consumer;Landroid/os/Handler;)V

    return-object p0
.end method

.method public makeAutomaticOnOffKeepaliveTracker(Landroid/content/Context;Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;
    .registers 3

    .line 1705
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/AutomaticOnOffKeepaliveTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    return-object p0
.end method

.method public makeBroadcastOptionsShim(Landroid/app/BroadcastOptions;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;
    .registers 2

    .line 1960
    invoke-static {p1}, Landroid/net/connectivity/com/android/networkstack/apishim/api34/BroadcastOptionsShimImpl;->newInstance(Landroid/app/BroadcastOptions;)Landroid/net/connectivity/com/android/networkstack/apishim/common/BroadcastOptionsShim;

    move-result-object p0

    return-object p0
.end method

.method public makeCarrierPrivilegeAuthenticator(Landroid/content/Context;Landroid/telephony/TelephonyManager;ZLjava/util/function/BiConsumer;Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;
    .registers 12

    .line 1773
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/ConnectivityService$Dependencies;->isAtLeastT()Z

    move-result p0

    if-eqz p0, :cond_11

    .line 1774
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Landroid/net/connectivity/com/android/server/connectivity/CarrierPrivilegeAuthenticator;-><init>(Landroid/content/Context;Landroid/telephony/TelephonyManager;ZLjava/util/function/BiConsumer;Landroid/os/Handler;)V

    return-object v0

    :cond_11
    const/4 p0, 0x0

    return-object p0
.end method

.method public makeDefaultNetworkRematchMetrics()Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;
    .registers 1

    .line 1809
    new-instance p0, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/metrics/DefaultNetworkRematchMetrics;-><init>()V

    return-object p0
.end method

.method public makeHandlerThread(Ljava/lang/String;)Landroid/os/HandlerThread;
    .registers 2

    .line 1637
    new-instance p0, Landroid/os/HandlerThread;

    invoke-direct {p0, p1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public makeL2capNetworkProvider(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/L2capNetworkProvider;
    .registers 2

    .line 1823
    new-instance p0, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/L2capNetworkProvider;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public makeLocationPermissionChecker(Landroid/content/Context;)Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;
    .registers 2

    .line 1757
    new-instance p0, Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/LocationPermissionChecker;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public makeMulticastRoutingCoordinatorService(Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;
    .registers 2

    .line 1711
    :try_start_0
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/MulticastRoutingCoordinatorService;-><init>(Landroid/os/Handler;)V
    :try_end_5
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_5} :catch_6

    return-object p0

    .line 1714
    :catch_6
    invoke-static {}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p0

    const-string p1, "Skipping unsupported MulticastRoutingCoordinatorService"

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return-object p0
.end method

.method public makeMultinetworkPolicyTracker(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;
    .registers 4

    .line 1697
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;

    invoke-direct {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/MultinetworkPolicyTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/Runnable;)V

    return-object p0
.end method

.method public makeNetIdManager()Landroid/net/connectivity/com/android/server/NetIdManager;
    .registers 1

    .line 1673
    new-instance p0, Landroid/net/connectivity/com/android/server/NetIdManager;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/NetIdManager;-><init>()V

    return-object p0
.end method

.method public makeNetworkRequestStateStatsMetrics(Landroid/content/Context;)Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;
    .registers 2

    .line 1725
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string p1, "android.hardware.type.watch"

    invoke-virtual {p0, p1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_12

    .line 1726
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;-><init>()V

    return-object p0

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method public makeProxyTracker(Landroid/content/Context;Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;
    .registers 4

    .line 1666
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;

    const/16 v0, 0x10

    invoke-direct {p0, p1, p2, v0}, Landroid/net/connectivity/com/android/server/connectivity/ProxyTracker;-><init>(Landroid/content/Context;Landroid/os/Handler;I)V

    return-object p0
.end method

.method public makeQuicConnectionCloser(Landroid/util/SparseArray;Landroid/os/Handler;)Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;
    .registers 3

    .line 2068
    new-instance p0, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/QuicConnectionCloser;-><init>(Landroid/util/SparseArray;Landroid/os/Handler;)V

    return-object p0
.end method

.method public makeSatelliteCoarseUsageMetricsCollector(Landroid/content/Context;)Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;
    .registers 2

    .line 1801
    new-instance p0, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;

    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/metrics/SatelliteCoarseUsageMetricsCollector;-><init>(Landroid/content/Context;)V

    return-object p0
.end method

.method public makeSatisfiedByLocalNetworkMetrics(Landroid/content/Context;Landroid/os/Handler;)Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;
    .registers 3

    .line 1818
    new-instance p0, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;

    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/metrics/SatisfiedByLocalNetworkMetrics;-><init>(Landroid/content/Context;Landroid/os/Handler;)V

    return-object p0
.end method

.method public queryUserAccess(ILandroid/net/Network;Landroid/net/connectivity/com/android/server/ConnectivityService;)Z
    .registers 4

    .line 1680
    invoke-static {p3, p1, p2}, Landroid/net/connectivity/com/android/server/ConnectivityService;->-$$Nest$mqueryUserAccess(Landroid/net/connectivity/com/android/server/ConnectivityService;ILandroid/net/Network;)Z

    move-result p0

    return p0
.end method

.method public registerContentObserver(Landroid/content/ContentResolver;Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    .registers 5

    .line 1646
    invoke-virtual {p1, p2, p3, p4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    return-void
.end method

.method public registerContentObserverAsUser(Landroid/content/ContentResolver;Landroid/net/Uri;ZLandroid/database/ContentObserver;Landroid/os/UserHandle;)V
    .registers 6

    .line 1651
    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/content/ContentResolver;->registerContentObserverAsUser(Landroid/net/Uri;ZLandroid/database/ContentObserver;Landroid/os/UserHandle;)V

    return-void
.end method

.method public reportNetworkInterfaceForTransports(Landroid/content/Context;Ljava/lang/String;[I)V
    .registers 4

    .line 1737
    const-class p0, Landroid/os/BatteryStatsManager;

    .line 1738
    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/BatteryStatsManager;

    .line 1739
    invoke-virtual {p0, p2, p3}, Landroid/os/BatteryStatsManager;->reportNetworkInterfaceForTransports(Ljava/lang/String;[I)V

    return-void
.end method

.method public scheduleEvaluationTimeout(Landroid/os/Handler;Landroid/net/Network;J)V
    .registers 5

    const/16 p0, 0x39

    .line 2060
    invoke-virtual {p1, p0, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 2059
    invoke-virtual {p1, p0, p3, p4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public sendDelRtmQdiscClsactRequest(I)Z
    .registers 2

    .line 2099
    const-string p0, "clsact"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendRtmDelQdiscRequest(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public sendNewRtmQdiscClsactRequest(I)Z
    .registers 2

    .line 2092
    const-string p0, "clsact"

    invoke-static {p1, p0}, Landroid/net/connectivity/com/android/net/module/util/netlink/NetlinkUtils;->sendRtmNewQdiscRequest(ILjava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public shouldBluetoothTetheringUseRandomAddress()Z
    .registers 1

    .line 2126
    invoke-static {}, Landroid/net/connectivity/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p0

    return p0
.end method

.method public shouldQueueNetworkAgentEventsInSystemServer()Z
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method
