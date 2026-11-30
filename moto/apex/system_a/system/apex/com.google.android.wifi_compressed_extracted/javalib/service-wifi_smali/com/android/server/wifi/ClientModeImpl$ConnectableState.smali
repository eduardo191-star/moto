.class Lcom/android/server/wifi/ClientModeImpl$ConnectableState;
.super Lcom/android/server/wifi/RunnerState;
.source "ClientModeImpl.java"


# instance fields
.field private mIsScreenStateChangeReceiverRegistered:Z

.field mScreenStateChangeReceiver:Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;

.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 3

    .line 4981
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 4982
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    const/4 p1, 0x0

    .line 4968
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->mIsScreenStateChangeReceiverRegistered:Z

    .line 4969
    new-instance p1, Lcom/android/server/wifi/ClientModeImpl$ConnectableState$1;

    invoke-direct {p1, p0}, Lcom/android/server/wifi/ClientModeImpl$ConnectableState$1;-><init>(Lcom/android/server/wifi/ClientModeImpl$ConnectableState;)V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->mScreenStateChangeReceiver:Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;

    return-void
.end method

.method private continueEnterSetup(Lcom/android/wifi/x/android/net/ip/IpClientManager;)V
    .registers 4

    .line 5003
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetIpClientManager(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/wifi/x/android/net/ip/IpClientManager;)V

    .line 5004
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetupClientMode(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 5006
    iget-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->mIsScreenStateChangeReceiverRegistered:Z

    if-nez p1, :cond_1c

    .line 5007
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDeviceStateChangeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->mScreenStateChangeReceiver:Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->registerStateChangeCallback(Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;)V

    const/4 p1, 0x1

    .line 5009
    iput-boolean p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->mIsScreenStateChangeReceiverRegistered:Z

    .line 5013
    :cond_1c
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    const-class v1, Landroid/os/PowerManager;

    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiContext;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    invoke-virtual {v0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result v0

    invoke-static {p1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 5015
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiNative;->removeAllNetworks(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4a

    .line 5016
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v0, "Failed to remove networks on entering connect mode"

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    .line 5018
    :cond_4a
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/ExtendedWifiInfo;->reset()V

    .line 5019
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object p1

    sget-object v0, Landroid/net/wifi/SupplicantState;->DISCONNECTED:Landroid/net/wifi/SupplicantState;

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setSupplicantState(Landroid/net/wifi/SupplicantState;)V

    .line 5021
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    sget-object v0, Landroid/net/NetworkInfo$DetailedState;->DISCONNECTED:Landroid/net/NetworkInfo$DetailedState;

    invoke-static {p1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msendNetworkChangeBroadcast(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/NetworkInfo$DetailedState;)V

    .line 5024
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/WifiMetrics;->setWifiState(Ljava/lang/String;I)V

    .line 5025
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x12

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;I)V

    .line 5026
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/android/server/wifi/WifiScoreCard;->noteSupplicantStateChanged(Lcom/android/server/wifi/ExtendedWifiInfo;)V

    .line 5027
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 6

    .line 4987
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "entering ConnectableState: ifaceName = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 4988
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, 0x2

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetSuspendOptimizationsNative(Lcom/android/server/wifi/ClientModeImpl;IZ)V

    .line 4989
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiGlobals;->isConnectedMacRandomizationEnabled()Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 4990
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    .line 4991
    invoke-static {}, Lcom/android/wifi/x/com/android/net/module/util/MacAddressUtils;->createRandomUnicastAddress()Landroid/net/MacAddress;

    move-result-object v4

    .line 4990
    invoke-virtual {v1, v3, v4}, Lcom/android/server/wifi/WifiNative;->setStaMacAddress(Ljava/lang/String;Landroid/net/MacAddress;)Z

    move-result v1

    xor-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFailedToResetMacAddress(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 4992
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmFailedToResetMacAddress(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_5b

    .line 4993
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Failed to set random MAC address on ClientMode creation"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 4996
    :cond_5b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMacAddress(Ljava/lang/String;)V

    .line 4997
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 4998
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiStateTracker(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiStateTracker;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiStateTracker;->updateState(Ljava/lang/String;I)V

    .line 4999
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mmakeIpClient(Lcom/android/server/wifi/ClientModeImpl;)V

    return-void
.end method

.method public exitImpl()V
    .registers 4

    .line 5033
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->setWifiState(Ljava/lang/String;I)V

    .line 5034
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x13

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;I)V

    .line 5036
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->removeAllNetworks(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 5037
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "Failed to remove networks on exiting connect mode"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    .line 5039
    :cond_3a
    iget-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->mIsScreenStateChangeReceiverRegistered:Z

    if-eqz v0, :cond_4c

    .line 5040
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiDeviceStateChangeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiDeviceStateChangeManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->mScreenStateChangeReceiver:Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiDeviceStateChangeManager;->unregisterStateChangeCallback(Lcom/android/server/wifi/WifiDeviceStateChangeManager$StateChangeCallback;)V

    const/4 v0, 0x0

    .line 5042
    iput-boolean v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->mIsScreenStateChangeReceiverRegistered:Z

    .line 5045
    :cond_4c
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mstopClientMode(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 5046
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/WifiScoreCard;->doWrites()I

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 5051
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;

    .line 5052
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 16

    .line 5057
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x7f020028

    const/4 v2, 0x5

    const/16 v3, 0xd

    const v4, 0x20049

    const-string v5, "WifiClientModeImpl"

    const-string v6, "any"

    const/4 v7, 0x1

    const/4 v8, 0x0

    sparse-switch v0, :sswitch_data_69c

    .line 5469
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Error! unhandled message"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_695

    .line 5346
    :sswitch_29
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/MboOceController$BtmFrameData;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleBssTransitionRequest(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/MboOceController$BtmFrameData;)V

    goto/16 :goto_695

    .line 5329
    :sswitch_34
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    .line 5330
    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementTotalNumberOfPasspointConnectionsWithTermsAndConditionsUrl()V

    .line 5331
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v1

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, Lcom/android/server/wifi/hotspot2/WnmData;

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5333
    invoke-static {v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v5

    .line 5332
    invoke-virtual {v1, v2, v5}, Lcom/android/server/wifi/hotspot2/PasspointManager;->handleTermsAndConditionsEvent(Lcom/android/server/wifi/hotspot2/WnmData;Landroid/net/wifi/WifiConfiguration;)Ljava/net/URL;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTermsAndConditionsUrl(Lcom/android/server/wifi/ClientModeImpl;Ljava/net/URL;)V

    .line 5334
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTermsAndConditionsUrl(Lcom/android/server/wifi/ClientModeImpl;)Ljava/net/URL;

    move-result-object v0

    if-nez v0, :cond_695

    .line 5335
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "Disconnecting from Passpoint network due to an issue with the Terms and Conditions URL"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    .line 5337
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/16 v1, 0x2724

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 5338
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v4, v3}, Lcom/android/server/wifi/ClientModeImpl;->access$1300(Lcom/android/server/wifi/ClientModeImpl;II)V

    goto/16 :goto_695

    .line 5325
    :sswitch_71
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/hotspot2/WnmData;

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5326
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    .line 5325
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/hotspot2/PasspointManager;->handleDeauthImminentEvent(Lcom/android/server/wifi/hotspot2/WnmData;Landroid/net/wifi/WifiConfiguration;)V

    goto/16 :goto_695

    .line 5343
    :sswitch_86
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/hotspot2/WnmData;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->receivedWnmFrame(Lcom/android/server/wifi/hotspot2/WnmData;)V

    goto/16 :goto_695

    .line 5321
    :sswitch_95
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/hotspot2/IconEvent;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->notifyIconDone(Lcom/android/server/wifi/hotspot2/IconEvent;)V

    goto/16 :goto_695

    .line 5309
    :sswitch_a4
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmPasspointManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/hotspot2/PasspointManager;

    move-result-object v0

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/wifi/hotspot2/AnqpEvent;

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/hotspot2/PasspointManager;->notifyANQPDone(Lcom/android/server/wifi/hotspot2/AnqpEvent;)V

    goto/16 :goto_695

    .line 5076
    :sswitch_b3
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    .line 5081
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v0, :cond_c4

    .line 5077
    const-string v0, "IpClient is not ready, WifiP2pServiceImpl.DISCONNECT_WIFI_REQUEST dropped"

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    goto/16 :goto_695

    .line 5081
    :cond_c4
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiP2pConnection(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiP2pConnection;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiP2pConnection;->shouldTemporarilyDisconnectWifi()Z

    move-result v0

    .line 5086
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_dc

    const/16 v0, 0x271d

    .line 5082
    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 5083
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(II)V
    invoke-static {v0, v4, v2}, Lcom/android/server/wifi/ClientModeImpl;->access$900(Lcom/android/server/wifi/ClientModeImpl;II)V

    goto/16 :goto_695

    .line 5086
    :cond_dc
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->reconnect(Ljava/lang/String;)Z

    goto/16 :goto_695

    .line 5418
    :sswitch_eb
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleP2pConnectionStateChanged(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)V

    goto/16 :goto_695

    .line 5447
    :sswitch_f2
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misTrustOnFirstUseSupported(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-nez v0, :cond_fc

    goto/16 :goto_695

    .line 5450
    :cond_fc
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "User accepted TOFU provided certificate"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5451
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v1, p1, Landroid/os/Message;->arg1:I

    const/16 v2, 0x3f2

    invoke-virtual {v0, v1, v2, v6}, Lcom/android/server/wifi/ClientModeImpl;->startConnectToNetwork(IILjava/lang/String;)V

    goto/16 :goto_695

    .line 5059
    :sswitch_10e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_118

    goto/16 :goto_695

    .line 5060
    :cond_118
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    if-eqz v0, :cond_129

    .line 5061
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "Setup connectable state again when IpClient is ready?"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_695

    .line 5063
    :cond_129
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/wifi/x/android/net/ip/IpClientManager;

    .line 5064
    invoke-direct {p0, v0}, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->continueEnterSetup(Lcom/android/wifi/x/android/net/ip/IpClientManager;)V

    goto/16 :goto_695

    .line 5190
    :sswitch_132
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_13c

    goto/16 :goto_695

    .line 5191
    :cond_13c
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    .line 5195
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v0, :cond_14d

    .line 5192
    const-string v0, "IpClient is not ready, START_FILS_CONNECTION dropped"

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    goto/16 :goto_695

    .line 5195
    :cond_14d
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WifiMetrics;->incrementConnectRequestWithFilsAkmCount()V

    .line 5197
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/util/List;

    .line 5198
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v1

    if-eqz v1, :cond_16b

    .line 5199
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Send HLP IEs to supplicant"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5201
    :cond_16b
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->addLayer2PacketsToHlpReq(Ljava/util/List;)V

    .line 5202
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    .line 5203
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mconnectToNetwork(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    goto/16 :goto_695

    .line 5224
    :sswitch_17d
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;

    .line 5225
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v1

    if-nez v1, :cond_197

    .line 5226
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v2, "IpClient is not ready, SAVE_NETWORK dropped"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5227
    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->listener:Lcom/android/server/wifi/util/ActionListenerWrapper;

    invoke-virtual {v0, v8}, Lcom/android/server/wifi/util/ActionListenerWrapper;->sendFailure(I)V

    goto/16 :goto_695

    .line 5230
    :cond_197
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->result:Lcom/android/server/wifi/NetworkUpdateResult;

    .line 5231
    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v2

    .line 5232
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v3

    const-string v4, "CMD_SAVE_NETWORK credential changed for nid="

    if-ne v3, v2, :cond_22f

    .line 5233
    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkUpdateResult;->hasCredentialChanged()Z

    move-result v3

    if-eqz v3, :cond_1d0

    .line 5236
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ". Reconnecting."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V
    invoke-static {v1, v3}, Lcom/android/server/wifi/ClientModeImpl;->access$1000(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 5238
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v3, p1, Landroid/os/Message;->sendingUid:I

    invoke-virtual {v1, v2, v3, v6}, Lcom/android/server/wifi/ClientModeImpl;->startConnectToNetwork(IILjava/lang/String;)V

    goto/16 :goto_2ac

    .line 5240
    :cond_1d0
    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkUpdateResult;->hasProxyChanged()Z

    move-result v2

    if-eqz v2, :cond_204

    .line 5241
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v2

    if-eqz v2, :cond_204

    .line 5242
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v3, "Reconfiguring proxy on connection"

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 5243
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5244
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    .line 5248
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v2, :cond_1fb

    .line 5246
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v3

    invoke-virtual {v2}, Landroid/net/wifi/WifiConfiguration;->getHttpProxy()Landroid/net/ProxyInfo;

    move-result-object v2

    invoke-virtual {v3, v2}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->setHttpProxy(Landroid/net/ProxyInfo;)Z

    goto :goto_204

    .line 5248
    :cond_1fb
    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "CMD_SAVE_NETWORK proxy change - but no current Wi-Fi config"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 5254
    :cond_204
    :goto_204
    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkUpdateResult;->hasIpChanged()Z

    move-result v1

    if-eqz v1, :cond_2ac

    .line 5258
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v2, "Reconfiguring IP on connection"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->log(Ljava/lang/String;)V

    .line 5259
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5260
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 5264
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v1, :cond_224

    .line 5262
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmL3ProvisioningState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_2ac

    .line 5264
    :cond_224
    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "CMD_SAVE_NETWORK Ip change - but no current Wi-Fi config"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2ac

    .line 5269
    :cond_22f
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v3

    invoke-virtual {v3}, Landroid/net/wifi/WifiInfo;->getNetworkId()I

    move-result v3

    const/4 v5, -0x1

    if-ne v3, v5, :cond_282

    .line 5270
    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkUpdateResult;->hasCredentialChanged()Z

    move-result v3

    if-eqz v3, :cond_282

    .line 5271
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " while disconnected. Connecting."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V
    invoke-static {v1, v3}, Lcom/android/server/wifi/ClientModeImpl;->access$1100(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 5273
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v1

    .line 5274
    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 5275
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v3

    invoke-virtual {v3, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isAdminRestrictedNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v3

    if-nez v3, :cond_2ac

    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v3

    .line 5276
    invoke-virtual {v3, v1}, Lcom/android/server/wifi/WifiGlobals;->isDeprecatedSecurityTypeNetwork(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v1

    if-nez v1, :cond_2ac

    .line 5277
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v3, p1, Landroid/os/Message;->sendingUid:I

    invoke-virtual {v1, v2, v3, v6}, Lcom/android/server/wifi/ClientModeImpl;->startConnectToNetwork(IILjava/lang/String;)V

    goto :goto_2ac

    .line 5279
    :cond_282
    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkUpdateResult;->hasCredentialChanged()Z

    move-result v1

    if-eqz v1, :cond_2ac

    .line 5280
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5281
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetConnectedWifiConfigurationInternal(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v1

    .line 5282
    iget-object v3, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v3

    .line 5283
    invoke-virtual {v3, v2}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v2

    if-eqz v1, :cond_2ac

    .line 5284
    invoke-virtual {v1, v2}, Landroid/net/wifi/WifiConfiguration;->isLinked(Landroid/net/wifi/WifiConfiguration;)Z

    move-result v2

    if-eqz v2, :cond_2ac

    .line 5285
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v3, "current network linked config saved, update linked networks"

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->logi(Ljava/lang/String;)V
    invoke-static {v2, v3}, Lcom/android/server/wifi/ClientModeImpl;->access$1200(Lcom/android/server/wifi/ClientModeImpl;Ljava/lang/String;)V

    .line 5286
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLinkedNetworks(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    .line 5289
    :cond_2ac
    :goto_2ac
    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->listener:Lcom/android/server/wifi/util/ActionListenerWrapper;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/ActionListenerWrapper;->sendSuccess()V

    goto/16 :goto_695

    .line 5207
    :sswitch_2b3
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;

    .line 5208
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v1

    if-nez v1, :cond_2cd

    .line 5209
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v2, "IpClient is not ready, CONNECT_NETWORK dropped"

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5210
    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->listener:Lcom/android/server/wifi/util/ActionListenerWrapper;

    invoke-virtual {v0, v8}, Lcom/android/server/wifi/util/ActionListenerWrapper;->sendFailure(I)V

    goto/16 :goto_695

    .line 5213
    :cond_2cd
    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->result:Lcom/android/server/wifi/NetworkUpdateResult;

    .line 5214
    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkUpdateResult;->getNetworkId()I

    move-result v9

    .line 5215
    iget-object v8, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v10, p1, Landroid/os/Message;->sendingUid:I

    .line 5216
    invoke-virtual {v1}, Lcom/android/server/wifi/NetworkUpdateResult;->hasCredentialChanged()Z

    move-result v11

    iget-object v12, v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->packageName:Ljava/lang/String;

    iget-object v13, v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->attributionTag:Ljava/lang/String;

    .line 5215
    invoke-static/range {v8 .. v13}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mconnectToUserSelectNetwork(Lcom/android/server/wifi/ClientModeImpl;IIZLjava/lang/String;Ljava/lang/String;)V

    .line 5218
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v4

    .line 5219
    invoke-virtual {v4, v9}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetwork(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    .line 5218
    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;ILandroid/net/wifi/WifiConfiguration;)V

    .line 5220
    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl$ConnectNetworkMessage;->listener:Lcom/android/server/wifi/util/ActionListenerWrapper;

    invoke-virtual {v0}, Lcom/android/server/wifi/util/ActionListenerWrapper;->sendSuccess()V

    goto/16 :goto_695

    .line 5406
    :sswitch_302
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_30c

    goto/16 :goto_695

    .line 5407
    :cond_30c
    iget v0, p1, Landroid/os/Message;->arg2:I

    .line 5408
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v2

    .line 5409
    invoke-virtual {v1, v2, v0}, Lcom/android/server/wifi/WifiNative;->setDtimMultiplier(Ljava/lang/String;I)Z

    move-result v1

    .line 5410
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v2

    if-eqz v2, :cond_695

    .line 5411
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Set maximum DTIM Multiplier to "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-eqz v1, :cond_335

    .line 5412
    const-string v0, " SUCCESS"

    goto :goto_337

    :cond_335
    const-string v0, " FAIL"

    :goto_337
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 5411
    invoke-static {v5, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_695

    .line 5382
    :sswitch_343
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_34d

    goto/16 :goto_695

    .line 5384
    :cond_34d
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_36d

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5386
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_366

    goto :goto_36d

    .line 5389
    :cond_366
    const-string v0, "APF not supported on non primary CMM - return null"

    invoke-static {v5, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    goto :goto_37d

    .line 5387
    :cond_36d
    :goto_36d
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->readPacketFilter(Ljava/lang/String;)[B

    move-result-object v0

    .line 5391
    :goto_37d
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v1

    if-eqz v1, :cond_695

    .line 5392
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/wifi/x/android/net/ip/IpClientManager;->readPacketFilterComplete([B)Z

    goto/16 :goto_695

    .line 5350
    :sswitch_390
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_39a

    goto/16 :goto_695

    .line 5351
    :cond_39a
    iget v0, p1, Landroid/os/Message;->arg2:I

    if-lez v0, :cond_39f

    move v8, v7

    .line 5352
    :cond_39f
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v8}, Lcom/android/server/wifi/WifiNative;->configureNeighborDiscoveryOffload(Ljava/lang/String;Z)Z

    goto/16 :goto_695

    .line 5397
    :sswitch_3b0
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_3ba

    goto/16 :goto_695

    .line 5398
    :cond_3ba
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 5401
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz v0, :cond_3d5

    .line 5399
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->startFilteringMulticastV4Packets(Ljava/lang/String;)Z

    goto/16 :goto_695

    .line 5401
    :cond_3d5
    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->stopFilteringMulticastV4Packets(Ljava/lang/String;)Z

    goto/16 :goto_695

    .line 5371
    :sswitch_3e4
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_3ee

    goto/16 :goto_695

    .line 5372
    :cond_3ee
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiContext;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/wifi/WifiContext;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-nez v0, :cond_40e

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5374
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_407

    goto :goto_40e

    .line 5377
    :cond_407
    const-string v0, "Not applying packet filter on non primary CMM"

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_695

    .line 5375
    :cond_40e
    :goto_40e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v2, [B

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiNative;->installPacketFilter(Ljava/lang/String;[B)Z

    goto/16 :goto_695

    .line 5313
    :sswitch_423
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 5314
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mstopWifiIPPacketOffload(Lcom/android/server/wifi/ClientModeImpl;I)I

    move-result v1

    .line 5315
    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v2, v2, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz v2, :cond_695

    .line 5316
    invoke-virtual {v2, v0, v1}, Landroid/net/NetworkAgent;->sendSocketKeepaliveEvent(II)V

    goto/16 :goto_695

    .line 5364
    :sswitch_436
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v0, v0, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-eqz v0, :cond_695

    .line 5365
    iget v1, p1, Landroid/os/Message;->arg1:I

    const/16 v2, -0x14

    invoke-virtual {v0, v1, v2}, Landroid/net/NetworkAgent;->sendSocketKeepaliveEvent(II)V

    goto/16 :goto_695

    .line 5104
    :sswitch_445
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    if-nez v0, :cond_456

    .line 5105
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "IpClient is not ready, START_CONNECT dropped"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    goto/16 :goto_695

    .line 5110
    :cond_456
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 5111
    iget v1, p1, Landroid/os/Message;->arg2:I

    .line 5112
    iget-object v3, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    .line 5113
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmSentHLPs(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 5117
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmClientModeManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ConcreteClientModeManager;

    move-result-object v4

    invoke-virtual {v4, v8}, Lcom/android/server/wifi/ConcreteClientModeManager;->setShouldReduceNetworkScore(Z)V

    .line 5119
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhasConnectionRequests(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v4

    if-nez v4, :cond_494

    .line 5120
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v5, v4, Lcom/android/server/wifi/ClientModeImpl;->mNetworkAgent:Lcom/android/server/wifi/WifiNetworkAgent;

    if-nez v5, :cond_481

    .line 5121
    const-string v0, "CMD_START_CONNECT but no requests and not connected, bailing"

    invoke-virtual {v4, v0}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_695

    .line 5124
    :cond_481
    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v4

    invoke-virtual {v4, v1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNetworkSettingsPermission(I)Z

    move-result v4

    if-nez v4, :cond_494

    .line 5125
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "CMD_START_CONNECT but no requests and connected, but app does not have sufficient permissions, bailing"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_695

    .line 5130
    :cond_494
    iget-object v4, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v4

    .line 5131
    invoke-virtual {v4, v0}, Lcom/android/server/wifi/WifiConfigManager;->getConfiguredNetworkWithoutMasking(I)Landroid/net/wifi/WifiConfiguration;

    move-result-object v4

    .line 5132
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "CMD_START_CONNECT  my state "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 5133
    invoke-virtual {v9}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object v9

    invoke-interface {v9}, Lcom/android/wifi/x/com/android/internal/util/IState;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " nid="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " roam="

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIsAutoRoaming(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v9

    invoke-virtual {v6, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 5132
    invoke-virtual {v5, v6}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5140
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-nez v4, :cond_4dc

    .line 5137
    const-string v0, "CMD_START_CONNECT and no config, bail out..."

    invoke-virtual {v5, v0}, Lcom/android/server/wifi/ClientModeImpl;->loge(Ljava/lang/String;)V

    goto/16 :goto_695

    .line 5140
    :cond_4dc
    invoke-static {v5, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmCurrentConnectionDetectedCaptivePortal(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 5141
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v5, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmCurrentConnectionReportedCertificateExpired(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 5142
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v5, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetNetworkId(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 5144
    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConfigManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConfigManager;

    move-result-object v6

    iget-object v9, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v9}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiHealthMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiHealthMonitor;

    move-result-object v9

    .line 5145
    invoke-virtual {v9}, Lcom/android/server/wifi/WifiHealthMonitor;->getScanRssiValidTimeMs()I

    move-result v9

    .line 5144
    invoke-virtual {v6, v0, v9}, Lcom/android/server/wifi/WifiConfigManager;->findScanRssi(II)I

    move-result v0

    invoke-static {v5, v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmLastScanRssi(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 5146
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiScoreCard(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiScoreCard;

    move-result-object v0

    iget-object v5, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v5}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v5

    iget-object v6, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v6}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmLastScanRssi(Lcom/android/server/wifi/ClientModeImpl;)I

    move-result v6

    iget-object v9, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    invoke-virtual {v0, v5, v6, v9}, Lcom/android/server/wifi/WifiScoreCard;->noteConnectionAttempt(Lcom/android/server/wifi/ExtendedWifiInfo;ILjava/lang/String;)V

    .line 5147
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misPrimary(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-eqz v0, :cond_53b

    .line 5148
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v0

    iget-object v5, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 5149
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 5148
    invoke-virtual {v0, v5, v6}, Lcom/android/server/wifi/WifiBlocklistMonitor;->setAllowlistSsids(Ljava/lang/String;Ljava/util/List;)V

    .line 5150
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiBlocklistMonitor(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiBlocklistMonitor;

    move-result-object v0

    iget-object v5, v4, Landroid/net/wifi/WifiConfiguration;->SSID:Ljava/lang/String;

    .line 5151
    invoke-static {v5}, Ljava/util/Set;->of(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v5

    .line 5150
    invoke-virtual {v0, v5}, Lcom/android/server/wifi/WifiBlocklistMonitor;->updateFirmwareRoamingConfiguration(Ljava/util/Set;)V

    .line 5154
    :cond_53b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v0, v4, v3}, Lcom/android/server/wifi/ClientModeImpl;->updateWifiConfigOnStartConnection(Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;)V

    .line 5155
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetBssid(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v4, v3, v2, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mreportConnectionAttemptStart(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Ljava/lang/String;II)V

    .line 5158
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->getMacAddress(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5159
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInfo(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ExtendedWifiInfo;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/ExtendedWifiInfo;->setMacAddress(Ljava/lang/String;)V

    .line 5160
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateCurrentConnectionInfo(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 5161
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v1

    if-eqz v1, :cond_58b

    .line 5162
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Connecting with "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " as the mac address"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 5165
    :cond_58b
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiPseudonymManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiPseudonymManager;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/android/server/wifi/WifiPseudonymManager;->enableStrictConservativePeerModeIfSupported(Landroid/net/wifi/WifiConfiguration;)V

    .line 5166
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    .line 5167
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmNetworkNotFoundEventCount(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 5169
    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->isFilsSha256Enabled()Z

    move-result v0

    if-nez v0, :cond_5aa

    invoke-virtual {v4}, Landroid/net/wifi/WifiConfiguration;->isFilsSha384Enabled()Z

    move-result v0

    if-eqz v0, :cond_5c2

    .line 5170
    :cond_5aa
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v4, v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mstartIpClient(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;Z)Z

    move-result v0

    if-eqz v0, :cond_5c2

    .line 5172
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmIpClientWithPreConnection(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 5173
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmL2ConnectingState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_695

    .line 5177
    :cond_5c2
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetSelectedRcoiForPasspoint(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    .line 5180
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mInsecureEapNetworkHandler:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmTargetWifiConfiguration(Lcom/android/server/wifi/ClientModeImpl;)Landroid/net/wifi/WifiConfiguration;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->prepareConnection(Landroid/net/wifi/WifiConfiguration;)V

    .line 5181
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iput-boolean v8, v0, Lcom/android/server/wifi/ClientModeImpl;->mLeafCertSent:Z

    .line 5182
    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misTrustOnFirstUseSupported(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    if-nez v0, :cond_5e7

    .line 5183
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, v0, Lcom/android/server/wifi/ClientModeImpl;->mInsecureEapNetworkHandler:Lcom/android/server/wifi/InsecureEapNetworkHandler;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIsUserSelected(Lcom/android/server/wifi/ClientModeImpl;)Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/InsecureEapNetworkHandler;->startUserApprovalIfNecessary(Z)Z

    .line 5185
    :cond_5e7
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmFrameworkDisconnectReasonOverride(Lcom/android/server/wifi/ClientModeImpl;I)V

    .line 5186
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v4}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mconnectToNetwork(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/wifi/WifiConfiguration;)V

    goto/16 :goto_695

    .line 5357
    :sswitch_5f3
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_5fd

    goto/16 :goto_695

    .line 5358
    :cond_5fd
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/net/LinkProperties;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mupdateLinkProperties(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/LinkProperties;)V

    goto/16 :goto_695

    .line 5459
    :sswitch_608
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, -0x5

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmMessageHandlingStatus(Lcom/android/server/wifi/ClientModeImpl;I)V

    goto/16 :goto_695

    .line 5072
    :sswitch_610
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v1, p1, Landroid/os/Message;->arg1:I

    if-eqz v1, :cond_617

    move v8, v7

    :cond_617
    invoke-static {v0, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleScreenStateChanged(Lcom/android/server/wifi/ClientModeImpl;Z)V

    goto/16 :goto_695

    .line 5298
    :sswitch_61c
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 5304
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v2, 0x4

    if-ne v0, v7, :cond_634

    .line 5299
    invoke-static {v1, v2, v7}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetSuspendOptimizationsNative(Lcom/android/server/wifi/ClientModeImpl;IZ)V

    .line 5300
    iget v0, p1, Landroid/os/Message;->arg2:I

    if-ne v0, v7, :cond_695

    .line 5301
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmSuspendWakeLock(Lcom/android/server/wifi/ClientModeImpl;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    goto :goto_695

    .line 5304
    :cond_634
    invoke-static {v1, v2, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetSuspendOptimizationsNative(Lcom/android/server/wifi/ClientModeImpl;IZ)V

    goto :goto_695

    .line 5068
    :sswitch_638
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v1, p1, Landroid/os/Message;->arg1:I

    if-ne v1, v7, :cond_63f

    move v8, v7

    :cond_63f
    invoke-static {v0, v8}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fputmEnableRssiPolling(Lcom/android/server/wifi/ClientModeImpl;Z)V

    goto :goto_695

    .line 5096
    :sswitch_643
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClient(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/android/net/ip/IpClientManager;

    move-result-object v0

    if-eqz v0, :cond_695

    .line 5097
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const-string v1, "IpClient is not ready, REASSOCIATE dropped"

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->logd(Ljava/lang/String;)V

    .line 5099
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->reassociate(Ljava/lang/String;)Z

    goto :goto_695

    .line 5091
    :sswitch_662
    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/os/WorkSource;

    .line 5092
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiConnectivityManager(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiConnectivityManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/server/wifi/WifiConnectivityManager;->forceConnectivityScan(Landroid/os/WorkSource;)V

    goto :goto_695

    .line 5293
    :sswitch_670
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object v2

    .line 5294
    invoke-virtual {v2}, Lcom/android/server/wifi/WifiGlobals;->isBluetoothConnected()Z

    move-result v2

    .line 5293
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiNative;->setBluetoothCoexistenceScanMode(Ljava/lang/String;Z)Z

    goto :goto_695

    .line 5465
    :sswitch_68a
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Error! empty message encountered"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 5474
    :cond_695
    :goto_695
    :sswitch_695
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$ConnectableState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    return v7

    nop

    :sswitch_data_69c
    .sparse-switch
        0x0 -> :sswitch_68a
        0x2001f -> :sswitch_670
        0x2004a -> :sswitch_662
        0x2004b -> :sswitch_643
        0x20052 -> :sswitch_638
        0x20053 -> :sswitch_695
        0x20054 -> :sswitch_695
        0x20056 -> :sswitch_61c
        0x2005e -> :sswitch_695
        0x2005f -> :sswitch_610
        0x20060 -> :sswitch_695
        0x20065 -> :sswitch_695
        0x2008a -> :sswitch_608
        0x2008b -> :sswitch_608
        0x2008c -> :sswitch_5f3
        0x2008f -> :sswitch_445
        0x20090 -> :sswitch_695
        0x20091 -> :sswitch_608
        0x20095 -> :sswitch_608
        0x20096 -> :sswitch_608
        0x200a0 -> :sswitch_436
        0x200a1 -> :sswitch_423
        0x200ca -> :sswitch_3e4
        0x200cb -> :sswitch_3b0
        0x200cc -> :sswitch_390
        0x200d0 -> :sswitch_343
        0x200d1 -> :sswitch_436
        0x200d2 -> :sswitch_436
        0x200d3 -> :sswitch_302
        0x200ff -> :sswitch_695
        0x20100 -> :sswitch_695
        0x20101 -> :sswitch_695
        0x20102 -> :sswitch_2b3
        0x20103 -> :sswitch_17d
        0x20106 -> :sswitch_132
        0x2012c -> :sswitch_10e
        0x2012d -> :sswitch_f2
        0x2012e -> :sswitch_608
        0x2300b -> :sswitch_eb
        0x2300c -> :sswitch_b3
        0x24003 -> :sswitch_695
        0x24004 -> :sswitch_695
        0x24006 -> :sswitch_695
        0x24007 -> :sswitch_695
        0x2400f -> :sswitch_695
        0x24010 -> :sswitch_695
        0x2402b -> :sswitch_695
        0x2402c -> :sswitch_a4
        0x2402d -> :sswitch_695
        0x2402e -> :sswitch_695
        0x2402f -> :sswitch_695
        0x24035 -> :sswitch_95
        0x2403d -> :sswitch_86
        0x2403e -> :sswitch_71
        0x2403f -> :sswitch_34
        0x24047 -> :sswitch_29
        0x24048 -> :sswitch_695
    .end sparse-switch
.end method
