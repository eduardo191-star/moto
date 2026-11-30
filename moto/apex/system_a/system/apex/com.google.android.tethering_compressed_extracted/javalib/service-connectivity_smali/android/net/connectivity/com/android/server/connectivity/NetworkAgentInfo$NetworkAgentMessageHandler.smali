.class Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;
.super Landroid/net/INetworkAgentRegistry$Stub;
.source "NetworkAgentInfo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "NetworkAgentMessageHandler"
.end annotation


# instance fields
.field private final mHandler:Landroid/os/Handler;

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/os/Handler;)V
    .registers 3

    .line 987
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {p0}, Landroid/net/INetworkAgentRegistry$Stub;-><init>()V

    .line 988
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/os/Handler;Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo-IA;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public sendAddDscpPolicy(Landroid/net/DscpPolicy;)V
    .registers 4

    .line 1080
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xe1

    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1081
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendEpsQosSessionAvailable(ILandroid/net/QosSession;Landroid/telephony/data/EpsBearerQosSessionAttributes;)V
    .registers 4

    .line 1046
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->-$$Nest$fgetmQosCallbackTracker(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->sendEventEpsQosSessionAvailable(ILandroid/net/QosSession;Landroid/telephony/data/EpsBearerQosSessionAttributes;)V

    return-void
.end method

.method public sendExplicitlySelected(ZZ)V
    .registers 6

    .line 1026
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    .line 1027
    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xd0

    .line 1026
    invoke-virtual {v0, p0, p1, p2, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1028
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendLingerDuration(I)V
    .registers 4

    .line 1074
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 1075
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xe0

    .line 1074
    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1075
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendLinkProperties(Landroid/net/LinkProperties;)V
    .registers 4

    .line 1000
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1001
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xcb

    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1002
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendLocalNetworkConfig(Landroid/net/connectivity/android/net/LocalNetworkConfig;)V
    .registers 4

    .line 1014
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xe6

    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1015
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendNetworkCapabilities(Landroid/net/NetworkCapabilities;)V
    .registers 4

    .line 993
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 994
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xca

    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 995
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendNetworkInfo(Landroid/net/NetworkInfo;)V
    .registers 4

    .line 1007
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xc9

    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1009
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendNrQosSessionAvailable(ILandroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;)V
    .registers 4

    .line 1052
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->-$$Nest$fgetmQosCallbackTracker(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->sendEventNrQosSessionAvailable(ILandroid/net/QosSession;Landroid/telephony/data/NrQosSessionAttributes;)V

    return-void
.end method

.method public sendQosCallbackError(II)V
    .registers 3

    .line 1063
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->-$$Nest$fgetmQosCallbackTracker(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->sendEventQosCallbackError(II)V

    return-void
.end method

.method public sendQosSessionLost(ILandroid/net/QosSession;)V
    .registers 3

    .line 1057
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;->-$$Nest$fgetmQosCallbackTracker(Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;)Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/QosCallbackTracker;->sendEventQosSessionLost(ILandroid/net/QosSession;)V

    return-void
.end method

.method public sendRemoveAllDscpPolicies()V
    .registers 4

    .line 1092
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xe3

    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1093
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendRemoveDscpPolicy(I)V
    .registers 4

    .line 1086
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 1087
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xe2

    .line 1086
    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1087
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendScore(Landroid/net/NetworkScore;)V
    .registers 4

    .line 1020
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xcc

    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1021
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendSocketKeepaliveEvent(II)V
    .registers 6

    .line 1033
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xd5

    invoke-virtual {v0, p0, p1, p2, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1034
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendTeardownDelayMs(I)V
    .registers 5

    .line 1068
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xce

    const/4 v2, 0x0

    invoke-virtual {v0, p0, p1, v2, v1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1069
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendUnderlyingNetworks(Ljava/util/List;)V
    .registers 4

    .line 1039
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xcd

    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1040
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public sendUnregisterAfterReplacement(I)V
    .registers 4

    .line 1098
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->mHandler:Landroid/os/Handler;

    new-instance v1, Landroid/util/Pair;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo$NetworkAgentMessageHandler;->this$0:Landroid/net/connectivity/com/android/server/connectivity/NetworkAgentInfo;

    .line 1099
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p0, 0xe5

    .line 1098
    invoke-virtual {v0, p0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    .line 1099
    invoke-virtual {p0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method
