.class Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;
.super Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ActiveBaseState;
.source "VcnGatewayConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "RetryTimeoutState"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;


# direct methods
.method constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 3

    .line 2261
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ActiveBaseState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    return-void
.end method

.method private getNextRetryIntervalsMs()J
    .registers 3

    .line 2317
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmFailedAttempts(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .line 2318
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmConnectionConfig(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/VcnGatewayConnectionConfig;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/vcn/VcnGatewayConnectionConfig;->getRetryIntervalsMillis()[J

    move-result-object p0

    .line 2321
    array-length v1, p0

    if-lt v0, v1, :cond_1b

    .line 2322
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-wide v0, p0, v0

    return-wide v0

    .line 2325
    :cond_1b
    aget-wide v0, p0, v0

    return-wide v0
.end method


# virtual methods
.method protected enterState()V
    .registers 5

    .line 2265
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmFailedAttempts(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmFailedAttempts(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V

    .line 2267
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    .line 2273
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    if-nez v0, :cond_25

    .line 2268
    const-string v0, "Underlying network was null in retry state"

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 2269
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->teardownNetwork()V

    .line 2270
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectedState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectedState;

    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    .line 2273
    :cond_25
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->getNextRetryIntervalsMs()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$msetRetryTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;J)V

    return-void
.end method

.method public exitState()V
    .registers 1

    .line 2313
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mcancelRetryTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    return-void
.end method

.method protected processStateMsg(Landroid/os/Message;)V
    .registers 4

    .line 2279
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1f

    const/4 v1, 0x2

    if-eq v0, v1, :cond_56

    const/4 v1, 0x7

    if-eq v0, v1, :cond_17

    const/16 v1, 0xa

    if-eq v0, v1, :cond_13

    .line 2306
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->logUnhandledMessage(Landroid/os/Message;)V

    return-void

    .line 2303
    :cond_13
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->handleSafeModeTimeoutExceeded()V

    return-void

    .line 2300
    :cond_17
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->handleDisconnectRequested(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;)V

    return-void

    .line 2281
    :cond_1f
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    .line 2282
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventUnderlyingNetworkChangedInfo;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventUnderlyingNetworkChangedInfo;->newUnderlying:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)V

    .line 2285
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    if-nez p1, :cond_43

    .line 2286
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->teardownNetwork()V

    .line 2287
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectedState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectedState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    :cond_43
    if-eqz v0, :cond_56

    .line 2289
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    iget-object v0, v0, Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;->network:Landroid/net/Network;

    .line 2290
    invoke-virtual {p1, v0}, Landroid/net/Network;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_56

    return-void

    .line 2297
    :cond_56
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void
.end method
