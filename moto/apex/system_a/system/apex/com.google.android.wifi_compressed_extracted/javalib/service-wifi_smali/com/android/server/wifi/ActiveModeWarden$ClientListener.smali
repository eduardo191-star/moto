.class Lcom/android/server/wifi/ActiveModeWarden$ClientListener;
.super Ljava/lang/Object;
.source "ActiveModeWarden.java"

# interfaces
.implements Lcom/android/server/wifi/ActiveModeManager$Listener;


# instance fields
.field private mExternalRequestListener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

.field final synthetic this$0:Lcom/android/server/wifi/ActiveModeWarden;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;)V
    .registers 3

    const/4 v0, 0x0

    .line 1757
    invoke-direct {p0, p1, v0}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;-><init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;)V
    .registers 3

    .line 1761
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1762
    iput-object p2, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->mExternalRequestListener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    return-void
.end method

.method private configureHwForMultiStaIfNecessary()V
    .registers 3

    .line 1788
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->getMultiStatUseCase()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->setMultiStaUseCase(I)Z

    .line 1789
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {v0}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v0

    invoke-interface {v0}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_22

    .line 1794
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object p0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/WifiNative;->setMultiStaPrimaryConnection(Ljava/lang/String;)Z

    :cond_22
    return-void
.end method

.method private getMultiStatUseCase()I
    .registers 4

    .line 1770
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p0}, Lcom/android/server/wifi/ActiveModeWarden;->getClientModeManagers()Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/ClientModeManager;

    .line 1771
    invoke-interface {v0}, Lcom/android/server/wifi/ClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    .line 1772
    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-eq v0, v2, :cond_29

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-ne v0, v2, :cond_24

    goto :goto_29

    .line 1775
    :cond_24
    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v0, v2, :cond_a

    return v1

    :cond_29
    :goto_29
    const/4 p0, 0x1

    return p0

    :cond_2b
    return v1
.end method

.method private onPrimaryChangedDueToStartedOrRoleChanged(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 7

    .line 1830
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq v0, v1, :cond_1c

    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-ne p1, v0, :cond_1c

    .line 1833
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    const/4 v2, 0x0

    invoke-static {v0, p1, v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$minvokeOnPrimaryClientModeManagerChangedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1834
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fputmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    goto :goto_41

    .line 1835
    :cond_1c
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    if-ne v0, v1, :cond_41

    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-eq p1, v0, :cond_41

    .line 1838
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v2

    invoke-static {v0, v2, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$minvokeOnPrimaryClientModeManagerChangedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1840
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fputmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1841
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getCurrentNetwork()Landroid/net/Network;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ActiveModeWarden;->setCurrentNetwork(Landroid/net/Network;)V

    .line 1843
    :cond_41
    :goto_41
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    .line 1847
    invoke-virtual {v3}, Lcom/android/server/wifi/ActiveModeWarden;->getPrimaryClientModeManager()Lcom/android/server/wifi/ClientModeManager;

    move-result-object v3

    invoke-interface {v3}, Lcom/android/server/wifi/ActiveModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object v3

    .line 1846
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiNative;->getSupportedFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v3}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object v3

    .line 1848
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiNative;->isStaApConcurrencySupported()Z

    move-result v3

    iget-object v4, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v4}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object v4

    .line 1849
    invoke-virtual {v4}, Lcom/android/server/wifi/WifiNative;->isStaStaConcurrencySupported()Z

    move-result v4

    .line 1843
    invoke-static {v0, v2, v3, v4}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$msetSupportedFeatureSet(Lcom/android/server/wifi/ActiveModeWarden;Ljava/util/BitSet;ZZ)V

    .line 1850
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    if-ne v0, v1, :cond_8d

    .line 1851
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    .line 1852
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getInterfaceName()Ljava/lang/String;

    move-result-object p1

    .line 1851
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/WifiNative;->getSupportedBandsForSta(Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_88

    .line 1853
    iget-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mgetStaBandsFromConfigStore(Lcom/android/server/wifi/ActiveModeWarden;)I

    move-result p1

    .line 1854
    :cond_88
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$msetBandSupported(Lcom/android/server/wifi/ActiveModeWarden;I)V

    :cond_8d
    return-void
.end method

.method private onStartedOrRoleChanged(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 1799
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mupdateClientScanMode(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 1800
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mupdateBatteryStats(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 1801
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->configureHwForMultiStaIfNecessary()V

    .line 1802
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->mExternalRequestListener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    if-eqz v0, :cond_17

    .line 1803
    invoke-interface {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;->onAnswer(Lcom/android/server/wifi/ClientModeManager;)V

    const/4 p1, 0x0

    .line 1804
    iput-object p1, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->mExternalRequestListener:Lcom/android/server/wifi/ActiveModeWarden$ExternalClientModeManagerRequestListener;

    .line 1808
    :cond_17
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->reportWifiStateToSarManager()V

    return-void
.end method

.method private onStoppedOrStartFailure(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 6

    .line 1874
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmClientModeManagers(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1875
    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    sget-object v0, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_LOCAL_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    .line 1876
    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getPreviousRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 1877
    :cond_21
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmServiceApiLock(Lcom/android/server/wifi/ActiveModeWarden;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 1878
    :try_start_28
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmRequestWs(Lcom/android/server/wifi/ActiveModeWarden;)Landroid/util/ArraySet;

    move-result-object v1

    invoke-virtual {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRequestorWs()Landroid/os/WorkSource;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 1879
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_28 .. :try_end_36} :catchall_93

    .line 1881
    :cond_36
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmGraveyard(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeWarden$Graveyard;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden$Graveyard;->inter(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1882
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mupdateClientScanMode(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 1883
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mupdateBatteryStats(Lcom/android/server/wifi/ActiveModeWarden;)V

    .line 1884
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    if-ne p1, v0, :cond_8a

    .line 1886
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$minvokeOnPrimaryClientModeManagerChangedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1888
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fputmLastPrimaryClientModeManager(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1889
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getSupportedFeatureSet(Ljava/lang/String;)Ljava/util/BitSet;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v2}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object v2

    .line 1890
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiNative;->isStaApConcurrencySupported()Z

    move-result v2

    iget-object v3, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v3}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiNative;

    move-result-object v3

    .line 1891
    invoke-virtual {v3}, Lcom/android/server/wifi/WifiNative;->isStaStaConcurrencySupported()Z

    move-result v3

    .line 1889
    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$msetSupportedFeatureSet(Lcom/android/server/wifi/ActiveModeWarden;Ljava/util/BitSet;ZZ)V

    .line 1892
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mgetStaBandsFromConfigStore(Lcom/android/server/wifi/ActiveModeWarden;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$msetBandSupported(Lcom/android/server/wifi/ActiveModeWarden;I)V

    .line 1895
    :cond_8a
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$minvokeOnRemovedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager;)V

    .line 1898
    invoke-direct {p0}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->reportWifiStateToSarManager()V

    return-void

    :catchall_93
    move-exception p0

    .line 1879
    :try_start_94
    monitor-exit v0
    :try_end_95
    .catchall {:try_start_94 .. :try_end_95} :catchall_93

    throw p0
.end method

.method private reportWifiStateToSarManager()V
    .registers 5

    .line 1812
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mareAllClientModeManagersInScanOnlyRole(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result v0

    .line 1817
    iget-object v1, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-eqz v0, :cond_18

    .line 1814
    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSarManager()Lcom/android/server/wifi/SarManager;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/SarManager;->setScanOnlyWifiState(I)V

    goto :goto_23

    .line 1817
    :cond_18
    invoke-static {v1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiInjector;->getSarManager()Lcom/android/server/wifi/SarManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/SarManager;->setScanOnlyWifiState(I)V

    .line 1819
    :goto_23
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$mhasAnyClientModeManagerInConnectivityRole(Lcom/android/server/wifi/ActiveModeWarden;)Z

    move-result v0

    .line 1824
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    if-eqz v0, :cond_39

    .line 1821
    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSarManager()Lcom/android/server/wifi/SarManager;

    move-result-object p0

    invoke-virtual {p0, v3}, Lcom/android/server/wifi/SarManager;->setClientWifiState(I)V

    return-void

    .line 1824
    :cond_39
    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiInjector;->getSarManager()Lcom/android/server/wifi/SarManager;

    move-result-object p0

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/SarManager;->setClientWifiState(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic onRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1752
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onRoleChanged(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method public onRoleChanged(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 1868
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onStartedOrRoleChanged(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1869
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$minvokeOnRoleChangedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager;)V

    .line 1870
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onPrimaryChangedDueToStartedOrRoleChanged(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method public bridge synthetic onStartFailure(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1752
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onStartFailure(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method public onStartFailure(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 4

    .line 1909
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "ClientModeManager start failed!"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiActiveModeWarden"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1912
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onStoppedOrStartFailure(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1913
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiController(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    move-result-object p0

    const p1, 0x26010

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public bridge synthetic onStarted(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1752
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onStarted(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method public onStarted(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 3

    .line 1860
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onStartedOrRoleChanged(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1861
    iget-object v0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$minvokeOnAddedCallbacks(Lcom/android/server/wifi/ActiveModeWarden;Lcom/android/server/wifi/ActiveModeManager;)V

    .line 1863
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onPrimaryChangedDueToStartedOrRoleChanged(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method public bridge synthetic onStopped(Lcom/android/server/wifi/ActiveModeManager;)V
    .registers 2

    .line 1752
    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onStopped(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method public onStopped(Lcom/android/server/wifi/ConcreteClientModeManager;)V
    .registers 2

    .line 1903
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->onStoppedOrStartFailure(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 1904
    iget-object p0, p0, Lcom/android/server/wifi/ActiveModeWarden$ClientListener;->this$0:Lcom/android/server/wifi/ActiveModeWarden;

    invoke-static {p0}, Lcom/android/server/wifi/ActiveModeWarden;->-$$Nest$fgetmWifiController(Lcom/android/server/wifi/ActiveModeWarden;)Lcom/android/server/wifi/ActiveModeWarden$WifiController;

    move-result-object p0

    const p1, 0x26014

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method
