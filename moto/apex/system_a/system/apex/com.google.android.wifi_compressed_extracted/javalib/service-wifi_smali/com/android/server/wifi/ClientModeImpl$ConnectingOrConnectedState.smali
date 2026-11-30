.class Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;
.super Lcom/android/server/wifi/RunnerState;
.source "ClientModeImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 3

    .line 5982
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5983
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method

.method private isValidTransitionDisableIndicationSource(Ljava/lang/String;I)Z
    .registers 5

    .line 6421
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmScanRequestProxy(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ScanRequestProxy;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_14

    return p1

    :cond_14
    and-int/lit8 v0, p2, 0x1

    const/4 v1, 0x1

    if-eqz v0, :cond_28

    .line 6426
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForSaeNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p2

    if-nez p2, :cond_27

    .line 6427
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForPskSaeTransitionNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_26

    goto :goto_27

    :cond_26
    return p1

    :cond_27
    :goto_27
    return v1

    :cond_28
    and-int/lit8 v0, p2, 0x2

    if-eqz v0, :cond_31

    .line 6431
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForSaeNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    return p0

    :cond_31
    and-int/lit8 v0, p2, 0x4

    if-eqz v0, :cond_44

    .line 6436
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForWpa3EnterpriseOnlyNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p2

    if-nez p2, :cond_43

    .line 6437
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForWpa3EnterpriseTransitionNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_42

    goto :goto_43

    :cond_42
    return p1

    :cond_43
    :goto_43
    return v1

    :cond_44
    and-int/lit8 p2, p2, 0x8

    if-eqz p2, :cond_57

    .line 6441
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForOweNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p2

    if-nez p2, :cond_56

    .line 6442
    invoke-static {p0}, Landroid/net/wifi/util/ScanResultUtil;->isScanResultForOweTransitionNetwork(Landroid/net/wifi/ScanResult;)Z

    move-result p0

    if-eqz p0, :cond_55

    goto :goto_56

    :cond_55
    return p1

    :cond_56
    :goto_56
    return v1

    :cond_57
    return p1
.end method


# virtual methods
.method public enterImpl()V
    .registers 3

    .line 5988
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Entering ConnectingOrConnectedState"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5989
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmCmiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImplMonitor;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/wifi/ClientModeImplMonitor;->onConnectionStart(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method public exitImpl()V
    .registers 5

    .line 5994
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Exiting ConnectingOrConnectedState"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 5995
    :cond_13
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmCmiMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImplMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImplMonitor;->onConnectionEnd(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 6002
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->disableNetwork(Ljava/lang/String;)Z

    .line 6003
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isConnectedMacRandomizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_69

    .line 6004
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    .line 6005
    invoke-static {}, Lcom/android/wifi/x/com/android/net/module/util/MacAddressUtils;->createRandomUnicastAddress()Landroid/net/MacAddress;

    move-result-object v3

    .line 6004
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wifi/WifiNative;->setStaMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFailedToResetMacAddress(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 6006
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFailedToResetMacAddress(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_69

    .line 6007
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to set random MAC address on disconnect"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6010
    :cond_69
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_88

    .line 6011
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getBSSID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiBlocklistMonitor;->removeAffiliatedBssids(Ljava/lang/String;)V

    .line 6013
    :cond_88
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->reset()V

    .line 6014
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    sget-object v1, Landroid/net/wifi/SupplicantState;->DISCONNECTED:Landroid/net/wifi/SupplicantState;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSupplicantState(Landroid/net/wifi/SupplicantState;)V

    .line 6015
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiScoreCard;->noteSupplicantStateChanged(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 6016
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6027
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->getRole()Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    .line 6028
    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_LONG_LIVED:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    if-eq v0, v1, :cond_c4

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SECONDARY_TRANSIENT:Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-ne v0, v1, :cond_c3

    goto :goto_c4

    :cond_c3
    return-void

    .line 6030
    :cond_c4
    :goto_c4
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_e9

    .line 6031
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Disconnected in ROLE_CLIENT_SECONDARY_*, stop ClientModeManager="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6035
    :cond_e9
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->stop()V

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 6041
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;

    .line 6042
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 14

    .line 6048
    const-string v0, "reason="

    .line 6049
    iget v1, p1, Landroid/os/Message;->what:I

    const v2, 0x20049

    const-string v3, "WifiClientModeImpl"

    const/16 v4, 0xf

    const/4 v5, 0x2

    const/4 v6, 0x6

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    sparse-switch v1, :sswitch_data_5d2

    goto/16 :goto_5c9

    .line 6388
    :sswitch_15
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_5c8

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->isQosPolicyFeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_5c8

    .line 6389
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmQosPolicyRequestHandler(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/QosPolicyRequestHandler;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Ljava/util/List;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/QosPolicyRequestHandler;->queueQosPolicyRequest(ILjava/util/List;)V

    goto/16 :goto_5c8

    .line 6381
    :sswitch_38
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result v0

    if-eqz v0, :cond_5c8

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz v1, :cond_5c8

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    .line 6382
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiNative;->isQosPolicyFeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_5c8

    .line 6383
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    invoke-virtual {v0}, Landroid/net/NetworkAgent;->sendRemoveAllDscpPolicies()V

    goto/16 :goto_5c8

    .line 6341
    :sswitch_57
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/SupplicantEventInfo;

    .line 6342
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    iget v3, v0, Lcom/android/server/wifi/SupplicantEventInfo;->eventCode:I

    iget-object v4, v0, Lcom/android/server/wifi/SupplicantEventInfo;->bssid:Landroid/net/MacAddress;

    iget-object v5, v0, Lcom/android/server/wifi/SupplicantEventInfo;->reasonString:Ljava/lang/String;

    invoke-static {v1, v2, v3, v4, v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogEventIfManagedNetwork(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;ILandroid/net/MacAddress;Ljava/lang/String;)V

    .line 6345
    iget-object v1, v0, Lcom/android/server/wifi/SupplicantEventInfo;->reasonString:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5c8

    iget-object v0, v0, Lcom/android/server/wifi/SupplicantEventInfo;->reasonString:Ljava/lang/String;

    const-string v1, "certificate has expired"

    .line 6346
    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_5c8

    .line 6348
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmCurrentConnectionReportedCertificateExpired(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 6349
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Current connection attempt detected expired certificate"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5c8

    .line 6369
    :sswitch_8e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Received TRANSITION_DISABLE_INDICATION: networkId="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", indication="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", bssid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6371
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-direct {p0, v0, v1}, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->isValidTransitionDisableIndicationSource(Ljava/lang/String;I)Z

    move-result v0

    .line 6375
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_d8

    .line 6372
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->arg1:I

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->updateNetworkTransitionDisable(II)Z

    goto/16 :goto_5c8

    .line 6375
    :cond_d8
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Drop TRANSITION_DISABLE_INDICATION event from an invalid source."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_5c8

    .line 6335
    :sswitch_e3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v0, :cond_5c8

    .line 6336
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    check-cast v0, Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    goto/16 :goto_5c8

    .line 6102
    :sswitch_f0
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_5c9

    .line 6105
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v2

    .line 6106
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v1

    if-eqz v1, :cond_11b

    .line 6108
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    .line 6109
    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ScanDetailCache;->getScanDetail(Ljava/lang/String;)Lcom/android/server/wifi/ScanDetail;

    move-result-object v1

    .line 6108
    invoke-virtual {v2, v3, v1}, Lcom/android/server/wifi/WifiMetrics;->setConnectionScanDetail(Ljava/lang/String;Lcom/android/server/wifi/ScanDetail;)V

    .line 6112
    :cond_11b
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    goto/16 :goto_5c9

    .line 6271
    :sswitch_122
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "Received SUP_REQUEST_SIM_AUTH"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 6272
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;

    if-eqz v0, :cond_147

    .line 6274
    iget v1, v0, Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;->protocol:I

    const/4 v2, 0x4

    if-ne v1, v2, :cond_13b

    .line 6275
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->handleGsmAuthRequest(Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;)V

    goto/16 :goto_5c8

    :cond_13b
    const/4 v2, 0x5

    if-eq v1, v2, :cond_140

    if-ne v1, v6, :cond_5c8

    .line 6278
    :cond_140
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->handle3GAuthRequest(Lcom/android/server/wifi/WifiCarrierInfoManager$SimAuthRequestData;)V

    goto/16 :goto_5c8

    .line 6281
    :cond_147
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "Invalid SIM auth request"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_5c8

    .line 6051
    :sswitch_150
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/StateChangeResult;

    .line 6052
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleSupplicantStateChange(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/StateChangeResult;)Landroid/net/wifi/SupplicantState;

    move-result-object v1

    .line 6058
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    if-eqz v2, :cond_175

    .line 6059
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "ConnectingOrConnectedState: Supplicant State change "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6063
    :cond_175
    sget-object v2, Lcom/android/server/wifi/ClientModeImpl$4;->$SwitchMap$android$net$wifi$SupplicantState:[I

    iget-object v4, v0, Lcom/android/server/wifi/StateChangeResult;->state:Landroid/net/wifi/SupplicantState;

    invoke-virtual {v4}, Landroid/net/wifi/SupplicantState;->ordinal()I

    move-result v4

    aget v2, v2, v4

    const/4 v4, -0x1

    if-eq v2, v9, :cond_189

    if-eq v2, v5, :cond_18a

    const/4 v5, 0x3

    if-eq v2, v5, :cond_18a

    move v5, v4

    goto :goto_18a

    :cond_189
    move v5, v8

    :cond_18a
    :goto_18a
    if-eq v5, v4, :cond_1ab

    .line 6077
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v2

    iget v4, v0, Lcom/android/server/wifi/StateChangeResult;->networkId:I

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    .line 6080
    :try_start_198
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v0, v0, Lcom/android/server/wifi/StateChangeResult;->bssid:Ljava/lang/String;

    .line 6081
    invoke-static {v0}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v0

    const-string v6, ""

    .line 6080
    invoke-static {v4, v2, v5, v0, v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogEventIfManagedNetwork(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;ILandroid/net/MacAddress;Ljava/lang/String;)V
    :try_end_1a5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_198 .. :try_end_1a5} :catch_1a6

    goto :goto_1ab

    .line 6083
    :catch_1a6
    const-string v0, "Invalid bssid received for state change event"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 6086
    :cond_1ab
    :goto_1ab
    sget-object v0, Landroid/net/wifi/SupplicantState;->DISCONNECTED:Landroid/net/wifi/SupplicantState;

    if-ne v1, v0, :cond_1d2

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v2, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz v2, :cond_1d2

    .line 6087
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_1c2

    .line 6088
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v2, "Missed CTRL-EVENT-DISCONNECTED, disconnect"

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6090
    :cond_1c2
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v2, 0x2712

    invoke-static {v0, v8, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 6092
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 6094
    :cond_1d2
    sget-object v0, Landroid/net/wifi/SupplicantState;->COMPLETED:Landroid/net/wifi/SupplicantState;

    if-ne v1, v0, :cond_5c8

    .line 6095
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreReport(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreReport;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiScoreReport;->noteNudCheck()V

    goto/16 :goto_5c8

    .line 6286
    :sswitch_1e1
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/DisconnectEventInfo;

    .line 6287
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    if-eqz v2, :cond_200

    .line 6288
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "ConnectingOrConnectedState: Network disconnection "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v2, v10}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6290
    :cond_200
    iget v2, v1, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    if-ne v2, v4, :cond_22a

    .line 6292
    iget-object v2, v1, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$smisValidBssid(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_213

    .line 6293
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    goto :goto_215

    :cond_213
    iget-object v2, v1, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    .line 6294
    :goto_215
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiLastResortWatchdog(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiLastResortWatchdog;

    move-result-object v4

    iget-object v10, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6295
    invoke-static {v10}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingSsidInternal(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v10

    iget-object v11, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6297
    invoke-virtual {v11}, Lcom/android/server/wifi/ClientModeImpl;->isConnected()Z

    move-result v11

    .line 6294
    invoke-virtual {v4, v10, v2, v5, v11}, Lcom/android/server/wifi/WifiLastResortWatchdog;->noteConnectionFailureAndTriggerIfNeeded(Ljava/lang/String;Ljava/lang/String;IZ)Z

    .line 6299
    :cond_22a
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-nez v2, :cond_238

    .line 6301
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectingWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    .line 6303
    :cond_238
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v5, v1, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-virtual {v4, v2, v5}, Lcom/android/server/wifi/ClientModeImpl;->clearNetworkCachedDataIfNeeded(Landroid/net/wifi/WifiConfiguration;I)V

    .line 6305
    :try_start_23f
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v5, v1, Lcom/android/server/wifi/DisconnectEventInfo;->bssid:Ljava/lang/String;

    .line 6307
    invoke-static {v5}, Landroid/net/MacAddress;->fromString(Ljava/lang/String;)Landroid/net/MacAddress;

    move-result-object v5

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, v1, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    .line 6308
    invoke-static {v0}, Lcom/android/server/wifi/SupplicantStaIfaceHal$StaIfaceReasonCode;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 6305
    invoke-static {v4, v2, v9, v5, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogEventIfManagedNetwork(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;ILandroid/net/MacAddress;Ljava/lang/String;)V
    :try_end_25c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_23f .. :try_end_25c} :catch_25d

    goto :goto_262

    .line 6310
    :catch_25d
    const-string v0, "Invalid bssid received for disconnection event"

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 6312
    :goto_262
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v2, v1, Lcom/android/server/wifi/DisconnectEventInfo;->ssid:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misNewConnectionInProgress(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_28c

    .line 6314
    iget-boolean v2, v1, Lcom/android/server/wifi/DisconnectEventInfo;->locallyGenerated:Z

    if-eqz v2, :cond_271

    goto :goto_272

    :cond_271
    move v8, v6

    :goto_272
    if-nez v2, :cond_285

    .line 6318
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    iget v4, v1, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-virtual {v2, v3, v4}, Lcom/android/server/wifi/WifiScoreCard;->noteNonlocalDisconnect(Ljava/lang/String;I)V

    .line 6321
    :cond_285
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v3, v1, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-static {v2, v6, v9, v8, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptEnd(Lcom/android/server/wifi/ClientModeImpl;IIII)V

    .line 6326
    :cond_28c
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v1, v1, Lcom/android/server/wifi/DisconnectEventInfo;->reasonCode:I

    invoke-static {v2, v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    if-nez v0, :cond_29e

    .line 6328
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 6330
    :cond_29e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTermsAndConditionsUrl(Lcom/android/server/wifi/ClientModeImpl;Ljava/net/URL;)V

    goto/16 :goto_5c8

    .line 6118
    :sswitch_2a5
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_2b4

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "Network connection established"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6119
    :cond_2b4
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;

    .line 6121
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v3, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->networkId:I

    invoke-static {v1, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 6122
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-boolean v3, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->isFilsConnection:Z

    invoke-static {v1, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmSentHLPs(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 6123
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmSentHLPs(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v1

    if-eqz v1, :cond_2d7

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/WifiMetrics;->incrementL2ConnectionThroughFilsAuthCount()V

    .line 6124
    :cond_2d7
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v3

    invoke-virtual {v1, v3}, Lcom/android/server/wifi/WifiConfigManager;->clearRecentFailureReason(I)V

    .line 6125
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v3, v0, Lcom/android/server/wifi/NetworkConnectionEventInfo;->bssid:Ljava/lang/String;

    invoke-static {v1, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastBssid(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 6132
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 6141
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v1, :cond_321

    .line 6134
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Connected to unknown networkId "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastNetworkId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", disconnecting..."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logw(Ljava/lang/String;)V
    invoke-static {v3, v0}, Lcom/android/server/wifi/ClientModeImpl;->access$1400(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 6136
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x2726

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 6137
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v2, v4}, Lcom/android/server/wifi/ClientModeImpl;->access$1500(Lcom/android/server/wifi/ClientModeImpl;II)V

    goto/16 :goto_5c8

    .line 6141
    :cond_321
    invoke-static {v3, v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkConnectionEventInfo(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Lcom/android/server/wifi/NetworkConnectionEventInfo;)V

    .line 6142
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMacAddress(Ljava/lang/String;)V

    .line 6144
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v0

    iget v2, v1, Landroid/net/wifi/WifiConfiguration;->networkId:I

    .line 6145
    invoke-virtual {v0, v2}, Lcom/android/server/wifi/WifiConfigManager;->getScanDetailCacheForNetwork(I)Lcom/android/server/wifi/ScanDetailCache;

    move-result-object v0

    if-eqz v0, :cond_36b

    .line 6147
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_36b

    .line 6148
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ScanDetailCache;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object v0

    if-eqz v0, :cond_36c

    .line 6150
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    iget v3, v0, Landroid/net/wifi/ScanResult;->frequency:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ExtendedWifiInfo;->setFrequency(I)V

    goto :goto_36c

    :cond_36b
    move-object v0, v7

    .line 6155
    :cond_36c
    :goto_36c
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v2, :cond_490

    .line 6156
    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v2

    if-eqz v2, :cond_490

    .line 6158
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmEapFailureNotifier(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/EapFailureNotifier;

    move-result-object v2

    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/EapFailureNotifier;->dismissEapFailureNotification(Ljava/lang/String;)V

    .line 6159
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v2

    iget v3, v1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v2

    if-eqz v2, :cond_3ad

    .line 6161
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    if-eqz v2, :cond_39e

    .line 6162
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v3, "add PseudonymUpdatingListener"

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 6164
    :cond_39e
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiPseudonymManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiPseudonymManager;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmPseudonymUpdatingListener(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiPseudonymManager;->registerPseudonymUpdatingListener(Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;)V

    .line 6167
    :cond_3ad
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getBestMatchSubscriptionId(Landroid/net/wifi/WifiConfiguration;)I

    move-result v3

    invoke-static {v2, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastSubId(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 6168
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastSubId(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v4

    .line 6169
    invoke-virtual {v3, v4}, Lcom/android/server/wifi/WifiCarrierInfoManager;->getCarrierNameForSubId(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastSimBasedConnectionCarrierName(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 6170
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    .line 6171
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiNative;->getEapAnonymousIdentity(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 6172
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_463

    .line 6174
    invoke-static {v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isAnonymousAtRealmIdentity(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_463

    .line 6175
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v3

    .line 6176
    invoke-virtual {v3, v1, v2}, Lcom/android/server/wifi/WifiCarrierInfoManager;->decoratePseudonymWith3GppRealm(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_410

    .line 6180
    invoke-virtual {v3, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_410

    .line 6185
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    if-eqz v2, :cond_40e

    .line 6186
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v4, "Update decorated pseudonym: "

    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    :cond_40e
    move-object v2, v3

    move v8, v9

    .line 6194
    :cond_410
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v3

    invoke-virtual {v3, v9}, Lcom/android/server/wifi/WifiNative;->isSupplicantAidlServiceVersionAtLeast(I)Z

    move-result v3

    if-eqz v3, :cond_42b

    .line 6195
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v2, v8}, Lcom/android/server/wifi/WifiNative;->setEapAnonymousIdentity(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 6198
    :cond_42b
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v3

    if-eqz v3, :cond_446

    .line 6199
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "EAP Pseudonym: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6202
    :cond_446
    iget-object v3, v1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v3, v2}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    .line 6203
    iget v3, v1, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 6204
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v4

    if-eqz v4, :cond_468

    .line 6206
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiPseudonymManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiPseudonymManager;

    move-result-object v4

    invoke-virtual {v4, v3, v2}, Lcom/android/server/wifi/WifiPseudonymManager;->setInBandPseudonym(ILjava/lang/String;)V

    goto :goto_468

    .line 6211
    :cond_463
    iget-object v2, v1, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    invoke-virtual {v2, v7}, Landroid/net/wifi/WifiEnterpriseConfig;->setAnonymousIdentity(Ljava/lang/String;)V

    .line 6213
    :cond_468
    :goto_468
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v2

    const/16 v3, 0x3f2

    invoke-virtual {v2, v1, v3}, Lcom/android/server/wifi/WifiConfigManager;->addOrUpdateNetwork(Landroid/net/wifi/WifiConfiguration;I)Lcom/android/server/wifi/NetworkUpdateResult;

    .line 6214
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v2

    if-eqz v2, :cond_483

    .line 6215
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->setAnonymousIdentity(Landroid/net/wifi/WifiConfiguration;)V

    goto :goto_490

    .line 6216
    :cond_483
    iget-boolean v2, v1, Landroid/net/wifi/WifiConfiguration;->fromWifiNetworkSuggestion:Z

    if-eqz v2, :cond_490

    .line 6217
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNetworkSuggestionsManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNetworkSuggestionsManager;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/wifi/WifiNetworkSuggestionsManager;->setAnonymousIdentity(Landroid/net/wifi/WifiConfiguration;)V

    .line 6221
    :cond_490
    :goto_490
    invoke-virtual {v1}, Landroid/net/wifi/WifiConfiguration;->isPasspoint()Z

    move-result v2

    if-eqz v2, :cond_4c0

    .line 6222
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2, v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTermsAndConditionsUrl(Lcom/android/server/wifi/ClientModeImpl;Ljava/net/URL;)V

    if-nez v0, :cond_4b5

    .line 6223
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4b5

    .line 6227
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmScanRequestProxy(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ScanRequestProxy;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wifi/ScanRequestProxy;->getScanResult(Ljava/lang/String;)Landroid/net/wifi/ScanResult;

    move-result-object v0

    :cond_4b5
    if-eqz v0, :cond_4c0

    .line 6230
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/android/server/wifi/hotspot2/PasspointManager;->requestVenueUrlAnqpElement(Landroid/net/wifi/ScanResult;)V

    .line 6233
    :cond_4c0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v2

    .line 6234
    invoke-virtual {v2}, Landroid/net/wifi/WifiInfo;->getCurrentSecurityType()I

    move-result v2

    .line 6233
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiConfiguration;->getNetworkKeyFromSecurityType(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setNetworkKey(Ljava/lang/String;)V

    .line 6235
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmApplicationQosPolicyRequestHandler(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->isFeatureEnabled()Z

    move-result v0

    if-eqz v0, :cond_4f8

    .line 6236
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmApplicationQosPolicyRequestHandler(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 6237
    invoke-virtual {v2}, Lcom/android/server/wifi/ClientModeImpl;->mostRecentConnectionSupports11ax()Z

    move-result v2

    .line 6236
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/ApplicationQosPolicyRequestHandler;->queueAllPoliciesOnIface(Ljava/lang/String;Z)V

    .line 6239
    :cond_4f8
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->resendMscs(Ljava/lang/String;)V

    .line 6240
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLayer2Information(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6241
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 6242
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmL3ProvisioningState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_5c8

    .line 6395
    :sswitch_51c
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "Received CMD_REJECT_EAP_INSECURE_CONNECTION event"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6396
    iget v0, p1, Landroid/os/Message;->arg2:I

    if-ne v0, v9, :cond_5c8

    .line 6402
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x271f

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 6403
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x10

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v2, v1}, Lcom/android/server/wifi/ClientModeImpl;->access$1600(Lcom/android/server/wifi/ClientModeImpl;II)V

    goto/16 :goto_5c8

    .line 6365
    :sswitch_537
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleL3MessagesWhenNotConnected(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v8

    goto/16 :goto_5c9

    .line 6246
    :sswitch_53f
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    if-nez v0, :cond_550

    .line 6248
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "OOB pseudonym is updated, but no valid connected network."

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    goto/16 :goto_5c8

    .line 6251
    :cond_550
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 6252
    iget-object v2, v0, Landroid/net/wifi/WifiConfiguration;->enterpriseConfig:Landroid/net/wifi/WifiEnterpriseConfig;

    if-eqz v2, :cond_5a0

    .line 6253
    invoke-virtual {v2}, Landroid/net/wifi/WifiEnterpriseConfig;->isAuthenticationSimBased()Z

    move-result v2

    if-eqz v2, :cond_5a0

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v2

    iget v3, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    .line 6254
    invoke-virtual {v2, v3}, Lcom/android/server/wifi/WifiCarrierInfoManager;->isOobPseudonymFeatureEnabled(I)Z

    move-result v2

    if-eqz v2, :cond_5a0

    iget v2, v0, Landroid/net/wifi/WifiConfiguration;->carrierId:I

    if-eq v1, v2, :cond_56f

    goto :goto_5a0

    .line 6260
    :cond_56f
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    invoke-virtual {v1, v9}, Lcom/android/server/wifi/WifiNative;->isSupplicantAidlServiceVersionAtLeast(I)Z

    move-result v1

    if-eqz v1, :cond_5c8

    .line 6261
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v2, "send OOB pseudonym to supplicant"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 6262
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 6263
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiCarrierInfoManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiCarrierInfoManager;

    move-result-object v4

    .line 6264
    invoke-virtual {v4, v0, v1}, Lcom/android/server/wifi/WifiCarrierInfoManager;->decoratePseudonymWith3GppRealm(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 6263
    invoke-virtual {v2, v3, v0, v9}, Lcom/android/server/wifi/WifiNative;->setEapAnonymousIdentity(Ljava/lang/String;Ljava/lang/String;Z)Z

    goto :goto_5c8

    .line 6257
    :cond_5a0
    :goto_5a0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "OOB pseudonym is not applied."

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    goto :goto_5c8

    .line 6354
    :sswitch_5a8
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {v0, v1, v4, v2}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;II)V

    .line 6356
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->disconnect(Ljava/lang/String;)Z

    :cond_5c8
    :goto_5c8
    move v8, v9

    :cond_5c9
    :goto_5c9
    if-ne v8, v9, :cond_5d0

    .line 6414
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectingOrConnectedState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    :cond_5d0
    return v8

    nop

    :sswitch_data_5d2
    .sparse-switch
        0x20049 -> :sswitch_5a8
        0x20066 -> :sswitch_53f
        0x2008a -> :sswitch_537
        0x200c8 -> :sswitch_537
        0x200c9 -> :sswitch_537
        0x200ff -> :sswitch_537
        0x20100 -> :sswitch_537
        0x20101 -> :sswitch_537
        0x2012e -> :sswitch_51c
        0x24003 -> :sswitch_2a5
        0x24004 -> :sswitch_1e1
        0x24006 -> :sswitch_150
        0x24010 -> :sswitch_122
        0x2402d -> :sswitch_f0
        0x2402e -> :sswitch_e3
        0x24048 -> :sswitch_8e
        0x2404a -> :sswitch_57
        0x2404b -> :sswitch_38
        0x2404c -> :sswitch_15
    .end sparse-switch
.end method
