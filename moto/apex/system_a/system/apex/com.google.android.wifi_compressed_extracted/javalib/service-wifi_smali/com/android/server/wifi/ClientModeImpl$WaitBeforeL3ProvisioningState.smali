.class Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;
.super Lcom/android/server/wifi/RunnerState;
.source "ClientModeImpl.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/ClientModeImpl;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ClientModeImpl;I)V
    .registers 3

    .line 7397
    iput-object p1, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7398
    invoke-static {p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 2

    .line 7404
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mmakeIpClient(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 7410
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x200a5

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    return-void
.end method

.method public exitImpl()V
    .registers 2

    .line 7415
    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v0, 0x200a5

    # invokes: Lcom/android/wifi/x/com/android/internal/util/StateMachine;->removeMessages(I)V
    invoke-static {p0, v0}, Lcom/android/server/wifi/ClientModeImpl;->access$2800(Lcom/android/server/wifi/ClientModeImpl;I)V

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 7454
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ClientModeImpl;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;

    .line 7455
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    .line 7456
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 6

    .line 7420
    iget v0, p1, Landroid/os/Message;->what:I

    const v1, 0x200a5

    const/4 v2, 0x1

    if-eq v0, v1, :cond_32

    .line 7422
    iget-object v1, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const v3, 0x2012c

    if-eq v0, v3, :cond_13

    .line 7445
    invoke-virtual {v1, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->deferMessage(Landroid/os/Message;)V

    goto :goto_4e

    .line 7422
    :cond_13
    invoke-static {v1, p1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$misFromCurrentIpClientCallbacks(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto :goto_4e

    .line 7423
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/wifi/x/android/net/ip/IpClientManager;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetIpClientManager(Lcom/android/server/wifi/ClientModeImpl;Lcom/android/wifi/x/android/net/ip/IpClientManager;)V

    .line 7424
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, v2}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$msetMulticastFilter(Lcom/android/server/wifi/ClientModeImpl;Z)V

    .line 7425
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmL3ProvisioningState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_4e

    .line 7430
    :cond_32
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mgetTag(Lcom/android/server/wifi/ClientModeImpl;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Fail to create an IpClient instance within 2000ms"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 7432
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    const/4 v1, 0x0

    const/16 v3, 0x271b

    invoke-static {v0, v1, v3}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mhandleNetworkDisconnect(Lcom/android/server/wifi/ClientModeImpl;ZI)V

    .line 7434
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$fgetmDisconnectedState(Lcom/android/server/wifi/ClientModeImpl;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    .line 7448
    :goto_4e
    iget-object v0, p0, Lcom/android/server/wifi/ClientModeImpl$WaitBeforeL3ProvisioningState;->this$0:Lcom/android/server/wifi/ClientModeImpl;

    invoke-static {v0, p1, p0}, Lcom/android/server/wifi/ClientModeImpl;->-$$Nest$mlogStateAndMessage(Lcom/android/server/wifi/ClientModeImpl;Landroid/os/Message;Lcom/android/wifi/x/com/android/internal/util/State;)V

    return v2
.end method
