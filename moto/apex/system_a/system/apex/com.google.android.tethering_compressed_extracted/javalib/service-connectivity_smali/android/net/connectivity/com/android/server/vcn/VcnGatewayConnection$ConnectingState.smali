.class Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;
.super Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ActiveBaseState;
.source "VcnGatewayConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ConnectingState"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 3

    .line 1765
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ActiveBaseState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    return-void
.end method


# virtual methods
.method protected enterState()V
    .registers 3

    .line 1768
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 1769
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string v1, "ConnectingState entered with active session"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 1772
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->kill()V

    .line 1773
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;)V

    .line 1776
    :cond_1e
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->buildIkeSession(Landroid/net/Network;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object v0

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;)V

    return-void
.end method

.method protected processStateMsg(Landroid/os/Message;)V
    .registers 5

    .line 1781
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_46

    const/16 v1, 0xa

    if-eq v0, v1, :cond_42

    const/16 v1, 0xc

    if-eq v0, v1, :cond_35

    const/4 v1, 0x3

    if-eq v0, v1, :cond_8a

    const/4 v1, 0x4

    if-eq v0, v1, :cond_28

    const/4 v1, 0x5

    if-eq v0, v1, :cond_35

    const/4 v1, 0x6

    if-eq v0, v1, :cond_35

    const/4 v1, 0x7

    if-eq v0, v1, :cond_20

    .line 1832
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->logUnhandledMessage(Landroid/os/Message;)V

    return-void

    .line 1826
    :cond_20
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->handleDisconnectRequested(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;)V

    return-void

    .line 1814
    :cond_28
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    .line 1816
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    .line 1822
    :cond_35
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {v0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    .line 1823
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectedState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectedState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    .line 1829
    :cond_42
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->handleSafeModeTimeoutExceeded()V

    return-void

    .line 1783
    :cond_46
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    .line 1784
    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventUnderlyingNetworkChangedInfo;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventUnderlyingNetworkChangedInfo;->newUnderlying:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    invoke-static {v2, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)V

    if-nez v0, :cond_60

    .line 1788
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string v2, "Old underlying network was null in connected state. Bug?"

    invoke-static {p1, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 1792
    :cond_60
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    if-nez p1, :cond_70

    .line 1793
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    :cond_70
    if-eqz v0, :cond_83

    .line 1797
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    .line 1798
    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_83

    return-void

    .line 1805
    :cond_83
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

    invoke-virtual {p1, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->setSkipRetryTimeout(Z)V

    .line 1809
    :cond_8a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void
.end method
