.class Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;
.super Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;
.source "ClientModeImpl.java"


# instance fields
.field private mIpClientCallbacksIndex:I

.field private final mWaitForCreationCv:Landroid/os/ConditionVariable;

.field private final mWaitForStopCv:Landroid/os/ConditionVariable;

.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/ClientModeImpl;)V
    .registers 3

    .line 1132
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-direct {p0}, Lcom/android/wifi/x/android/net/ip/IpClientCallbacks;-><init>()V

    .line 1128
    new-instance p1, Landroid/os/ConditionVariable;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mWaitForCreationCv:Landroid/os/ConditionVariable;

    .line 1129
    new-instance p1, Landroid/os/ConditionVariable;

    invoke-direct {p1, v0}, Landroid/os/ConditionVariable;-><init>(Z)V

    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mWaitForStopCv:Landroid/os/ConditionVariable;

    .line 1133
    invoke-static {}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$sfgetsIpClientCallbacksIndex()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$sfputsIpClientCallbacksIndex(I)V

    iput p1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/server/wifi/ClientModeImpl-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;-><init>(Lcom/android/server/wifi/ClientModeImpl;)V

    return-void
.end method


# virtual methods
.method awaitCreation()Z
    .registers 3

    .line 1237
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mWaitForCreationCv:Landroid/os/ConditionVariable;

    const-wide/16 v0, 0x7d0

    invoke-virtual {p0, v0, v1}, Landroid/os/ConditionVariable;->block(J)Z

    move-result p0

    return p0
.end method

.method awaitShutdown()Z
    .registers 3

    .line 1241
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mWaitForStopCv:Landroid/os/ConditionVariable;

    const-wide/32 v0, 0xea60

    invoke-virtual {p0, v0, v1}, Landroid/os/ConditionVariable;->block(J)Z

    move-result p0

    return p0
.end method

.method getCallbackIndex()I
    .registers 1

    .line 1245
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    return p0
.end method

.method public installPacketFilter([B)V
    .registers 5

    .line 1202
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    const/4 v1, 0x0

    const v2, 0x200ca

    invoke-virtual {v0, v2, p0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onIpClientCreated(Lcom/android/wifi/x/android/net/ip/IIpClient;)V
    .registers 6

    .line 1138
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    move-result-object v0

    if-eq v0, p0, :cond_9

    return-void

    .line 1145
    :cond_9
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    new-instance v2, Lcom/android/wifi/x/android/net/ip/IpClientManager;

    .line 1146
    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p1, v3}, Lcom/android/wifi/x/android/net/ip/IpClientManager;-><init>(Lcom/android/wifi/x/android/net/ip/IIpClient;Ljava/lang/String;)V

    const p1, 0x2012c

    const/4 v3, 0x0

    .line 1145
    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessageAtFrontOfQueue(IIILjava/lang/Object;)V
    invoke-static {v0, p1, v1, v3, v2}, Lcom/android/server/wifi/ClientModeImpl;->access$000(Lcom/android/server/wifi/ClientModeImpl;IIILjava/lang/Object;)V

    .line 1147
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mWaitForCreationCv:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public onLinkPropertiesChange(Landroid/net/LinkProperties;)V
    .registers 5

    .line 1185
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$maddPasspointInfoToLinkProperties(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/LinkProperties;)V

    .line 1186
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    const/4 v1, 0x0

    const v2, 0x2008c

    invoke-virtual {v0, v2, p0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onNewDhcpResults(Lcom/android/wifi/x/android/net/DhcpResultsParcelable;)V
    .registers 5

    .line 1165
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    if-eqz p1, :cond_e

    .line 1163
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    const/4 v1, 0x0

    const v2, 0x200c8

    invoke-virtual {v0, v2, p0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void

    :cond_e
    const p1, 0x200c9

    .line 1165
    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    invoke-virtual {v0, p1, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public onPostDhcpAction()V
    .registers 3

    .line 1157
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v1, 0x20101

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    invoke-virtual {v0, v1, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public onPreDhcpAction()V
    .registers 3

    .line 1152
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v1, 0x200ff

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    invoke-virtual {v0, v1, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public onPreconnectionStart(Ljava/util/List;)V
    .registers 5

    .line 1222
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    const/4 v1, 0x0

    const v2, 0x20106

    invoke-virtual {v0, v2, p0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onProvisioningFailure(Landroid/net/LinkProperties;)V
    .registers 4

    .line 1179
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;I)V

    .line 1180
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x2008b

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    invoke-virtual {p1, v0, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public onProvisioningSuccess(Landroid/net/LinkProperties;)V
    .registers 6

    .line 1171
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$maddPasspointInfoToLinkProperties(Lcom/android/server/wifi/ClientModeImpl;Landroid/net/LinkProperties;)V

    .line 1172
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;I)V

    .line 1173
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget v1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    const/4 v2, 0x0

    const v3, 0x2008c

    invoke-virtual {v0, v3, v1, v2, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    .line 1174
    iget-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x2008a

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    invoke-virtual {p1, v0, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method

.method public onQuit()V
    .registers 2

    .line 1232
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;

    move-result-object v0

    if-eq v0, p0, :cond_9

    return-void

    .line 1233
    :cond_9
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mWaitForStopCv:Landroid/os/ConditionVariable;

    invoke-virtual {p0}, Landroid/os/ConditionVariable;->open()V

    return-void
.end method

.method public onReachabilityFailure(Lcom/android/wifi/x/android/net/networkstack/aidl/ip/ReachabilityLossInfoParcelable;)V
    .registers 5

    .line 1197
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    const/4 v1, 0x0

    const v2, 0x20096

    invoke-virtual {v0, v2, p0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public onReachabilityLost(Ljava/lang/String;)V
    .registers 5

    .line 1191
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiMetrics(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiMetrics;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmInterfaceName(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wifi/WifiMetrics;->logStaEvent(Ljava/lang/String;I)V

    .line 1192
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    const/4 v1, 0x0

    const v2, 0x20095

    invoke-virtual {v0, v2, p0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public setFallbackMulticastFilter(Z)V
    .registers 5

    .line 1212
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const v2, 0x200cb

    invoke-virtual {v0, v2, p0, v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(IIILjava/lang/Object;)V

    return-void
.end method

.method public setMaxDtimMultiplier(I)V
    .registers 4

    .line 1227
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v1, 0x200d3

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    invoke-virtual {v0, v1, p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(III)V

    return-void
.end method

.method public setNeighborDiscoveryOffload(Z)V
    .registers 4

    .line 1217
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v1, 0x200cc

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    invoke-virtual {v0, v1, p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(III)V

    return-void
.end method

.method public startReadPacketFilter()V
    .registers 3

    .line 1207
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v1, 0x200d0

    iget p0, p0, Lcom/android/server/wifi/ClientModeImpl$IpClientCallbacksImpl;->mIpClientCallbacksIndex:I

    invoke-virtual {v0, v1, p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(II)V

    return-void
.end method
