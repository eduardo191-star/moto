.class abstract Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;
.super Landroid/net/connectivity/com/android/internal/util/State;
.source "VcnGatewayConnection.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x402
    name = "BaseState"
.end annotation


# instance fields
.field final synthetic this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;


# direct methods
.method private constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V
    .registers 2

    .line 1449
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-direct {p0}, Landroid/net/connectivity/com/android/internal/util/State;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;-><init>(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    return-void
.end method


# virtual methods
.method public enter()V
    .registers 4

    .line 1453
    :try_start_0
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->enterState()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    .line 1455
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string v2, "Uncaught exception"

    invoke-static {v1, v2, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1456
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Uncaught exception: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1457
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 1456
    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendDisconnectRequestedAndAcquireWakelock(Ljava/lang/String;Z)V

    return-void
.end method

.method protected abstract enterState()V
.end method

.method public exit()V
    .registers 4

    .line 1510
    :try_start_0
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->exitState()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    .line 1512
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string v2, "Uncaught exception"

    invoke-static {v1, v2, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1513
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Uncaught exception: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1514
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    .line 1513
    invoke-virtual {p0, v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendDisconnectRequestedAndAcquireWakelock(Ljava/lang/String;Z)V

    return-void
.end method

.method protected exitState()V
    .registers 1

    .line 0
    return-void
.end method

.method protected handleDisconnectRequested(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;)V
    .registers 5

    .line 1555
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Tearing down. Cause: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;->reason:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; quitting = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;->shouldQuit:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 1556
    iget-boolean v0, p1, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;->shouldQuit:Z

    if-eqz v0, :cond_2c

    .line 1557
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$EventDisconnectRequestedInfo;->getGatewayTeardownReason()I

    move-result p1

    invoke-static {v0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mmarkQuitting(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;I)V

    .line 1560
    :cond_2c
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->teardownNetwork()V

    .line 1562
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIkeSession(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnIkeSession;

    move-result-object p1

    .line 1567
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    if-nez p1, :cond_3f

    .line 1564
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectedState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectedState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void

    .line 1567
    :cond_3f
    iget-object p1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->mDisconnectingState:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$DisconnectingState;

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/internal/util/StateMachine;->transitionTo(Landroid/net/connectivity/com/android/internal/util/IState;)V

    return-void
.end method

.method protected handleSafeModeTimeoutExceeded()V
    .registers 3

    .line 1572
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmSafeModeTimeoutAlarm(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/internal/util/WakeupMessage;)V

    .line 1573
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string v1, "Entering safe mode after timeout exceeded"

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogInfo(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    .line 1576
    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->teardownNetwork()V

    .line 1577
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmIsInSafeMode(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Z

    move-result v0

    if-nez v0, :cond_27

    .line 1578
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logEnterSafeMode(I)V

    .line 1580
    :cond_27
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmIsInSafeMode(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Z)V

    .line 1581
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmGatewayStatusCallback(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;

    move-result-object p0

    invoke-interface {p0}, Landroid/net/connectivity/com/android/server/vcn/Vcn$VcnGatewayStatusCallback;->onSafeModeStatusChanged()V

    return-void
.end method

.method protected isValidToken(I)Z
    .registers 2

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method protected logUnexpectedEvent(I)V
    .registers 5

    .line 1585
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unexpected event code "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " in state "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1589
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1585
    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogVdbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    return-void
.end method

.method protected logUnhandledMessage(Landroid/os/Message;)V
    .registers 2

    .line 1522
    iget p1, p1, Landroid/os/Message;->what:I

    packed-switch p1, :pswitch_data_e

    .line 1539
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->logWtfUnknownEvent(I)V

    return-void

    .line 1536
    :pswitch_9
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->logUnexpectedEvent(I)V

    return-void

    nop

    :pswitch_data_e
    .packed-switch 0x1
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
        :pswitch_9
    .end packed-switch
.end method

.method protected logWtfUnknownEvent(I)V
    .registers 5

    .line 1593
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown event code "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " in state "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    return-void
.end method

.method public final processMessage(Landroid/os/Message;)Z
    .registers 6

    .line 1485
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 1486
    invoke-virtual {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->isValidToken(I)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_27

    .line 1487
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Message called with obsolete token: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "; what: "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogDbg(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;)V

    return v2

    .line 1492
    :cond_27
    :try_start_27
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->processStateMsg(Landroid/os/Message;)V
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2a} :catch_2b

    goto :goto_4a

    :catch_2b
    move-exception p1

    .line 1494
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const-string v1, "Uncaught exception"

    invoke-static {v0, v1, p1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mlogWtf(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 1495
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Uncaught exception: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1496
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1495
    invoke-virtual {v0, p1, v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->sendDisconnectRequestedAndAcquireWakelock(Ljava/lang/String;Z)V

    .line 1500
    :goto_4a
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {p0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$mmaybeReleaseWakeLock(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)V

    return v2
.end method

.method protected abstract processStateMsg(Landroid/os/Message;)V
.end method

.method protected teardownNetwork()V
    .registers 4

    .line 1545
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object v0

    if-eqz v0, :cond_30

    .line 1546
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmVcnMetrics(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;

    move-result-object v0

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v1}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmId(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)I

    move-result v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->getIdentityHashCode()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/net/connectivity/com/android/server/vcn/metrics/VcnMetrics;->logVcnNetworkNotConnected(II)V

    .line 1547
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    invoke-static {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fgetmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;)Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;->unregister()V

    .line 1548
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$BaseState;->this$0:Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;->-$$Nest$fputmNetworkAgent(Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection;Landroid/net/connectivity/com/android/server/vcn/VcnGatewayConnection$VcnNetworkAgent;)V

    :cond_30
    return-void
.end method
