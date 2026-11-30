.class Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;
.super Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ActiveBaseState;
.source "VcnGatewayConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "DisconnectingState"
.end annotation


# instance fields
.field private mSkipRetryTimeout:Z

.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 3

    .line 1661
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ActiveBaseState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V

    const/4 p1, 0x0

    .line 1669
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->mSkipRetryTimeout:Z

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    return-void
.end method


# virtual methods
.method protected enterState()V
    .registers 3

    .line 1678
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object v0

    .line 1685
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    if-nez v0, :cond_1a

    .line 1679
    const-string v0, "IKE session was already closed when entering Disconnecting state."

    invoke-static {v1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 1680
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v0, 0x4

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmCurrentToken(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v1

    invoke-static {p0, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$msendMessageAndAcquireWakeLock(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;II)V

    return-void

    .line 1685
    :cond_1a
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object v0

    .line 1691
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    if-nez v0, :cond_2a

    .line 1687
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->kill()V

    return-void

    .line 1691
    :cond_2a
    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->close()V

    .line 1694
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$msetTeardownTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    return-void
.end method

.method protected exitState()V
    .registers 2

    const/4 v0, 0x0

    .line 1753
    iput-boolean v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->mSkipRetryTimeout:Z

    .line 1755
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mcancelTeardownTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    return-void
.end method

.method protected processStateMsg(Landroid/os/Message;)V
    .registers 4

    .line 1699
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_77

    const/4 v1, 0x4

    if-eq v0, v1, :cond_43

    const/16 v1, 0xa

    if-eq v0, v1, :cond_3f

    const/4 v1, 0x7

    if-eq v0, v1, :cond_17

    const/16 v1, 0x8

    if-eq v0, v1, :cond_8b

    .line 1746
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->logUnhandledMessage(Landroid/os/Message;)V

    return-void

    .line 1715
    :cond_17
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;

    .line 1716
    iget-boolean v0, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;->shouldQuit:Z

    if-eqz v0, :cond_28

    .line 1717
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;->getGatewayTeardownReason()I

    move-result v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mmarkQuitting(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V

    .line 1720
    :cond_28
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->teardownNetwork()V

    .line 1722
    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;->reason:Ljava/lang/String;

    const-string v0, "Underlying Network lost"

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8a

    .line 1726
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->kill()V

    return-void

    .line 1743
    :cond_3f
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->handleSafeModeTimeoutExceeded()V

    return-void

    .line 1733
    :cond_43
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;)V

    .line 1735
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIsQuitting(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/vcn/util/OneWayBoolean;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/vcn/util/OneWayBoolean;->getValue()Z

    move-result p1

    if-nez p1, :cond_6c

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    if-eqz p1, :cond_6c

    .line 1736
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-boolean p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->mSkipRetryTimeout:Z

    if-eqz p0, :cond_66

    iget-object p0, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mConnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$ConnectingState;

    goto :goto_68

    :cond_66
    iget-object p0, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mRetryTimeoutState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$RetryTimeoutState;

    :goto_68
    invoke-virtual {p1, p0}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    .line 1738
    :cond_6c
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->teardownNetwork()V

    .line 1739
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectedState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectedState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    .line 1701
    :cond_77
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventUnderlyingNetworkChangedInfo;

    iget-object p1, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventUnderlyingNetworkChangedInfo;->newUnderlying:Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;)V

    .line 1704
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmUnderlying(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/routeselection/UnderlyingNetworkRecord;

    move-result-object p1

    if-eqz p1, :cond_8b

    :cond_8a
    return-void

    .line 1711
    :cond_8b
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object p0

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;->kill()V

    return-void
.end method

.method public setSkipRetryTimeout(Z)V
    .registers 2

    .line 1673
    iput-boolean p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;->mSkipRetryTimeout:Z

    return-void
.end method
