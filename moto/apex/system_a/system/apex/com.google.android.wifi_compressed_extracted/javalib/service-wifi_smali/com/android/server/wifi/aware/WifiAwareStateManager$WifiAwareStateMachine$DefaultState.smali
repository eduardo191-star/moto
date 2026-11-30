.class Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;
.super Lcom/android/server/wifi/RunnerState;
.source "WifiAwareStateManager.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;I)V
    .registers 3

    .line 2491
    iput-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    .line 2492
    iget-object p1, p1, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 1

    .line 0
    return-void
.end method

.method public exitImpl()V
    .registers 1

    .line 0
    return-void
.end method

.method public getMessageLogRec(Landroid/os/Message;)Ljava/lang/String;
    .registers 5

    .line 2497
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;

    .line 2498
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 2499
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 15

    .line 2511
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVdbg(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    const-string v1, "WifiAwareStateManager"

    if-eqz v0, :cond_26

    .line 2512
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2515
    :cond_26
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-eq v0, v2, :cond_10d

    const/4 v2, 0x5

    if-eq v0, v2, :cond_107

    const/4 v2, 0x6

    if-eq v0, v2, :cond_83

    const/4 v2, 0x7

    if-eq v0, v2, :cond_63

    const/16 v2, 0x8

    if-eq v0, v2, :cond_4c

    .line 2570
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "DefaultState: should not get non-NOTIFICATION in this state: msg="

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 2560
    :cond_4c
    iget v5, p1, Landroid/os/Message;->arg1:I

    .line 2561
    iget-object p1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget-object v4, p1, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onBootstrappingConfirmNotification(IIII[B)V

    .line 2563
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->-$$Nest$fgetmBootstrappingConfirmTimeoutMessages(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, v5}, Landroid/util/SparseArray;->remove(I)V

    return v3

    .line 2552
    :cond_63
    iget v7, p1, Landroid/os/Message;->arg1:I

    .line 2553
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-virtual {v0, v7}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endPairing(I)V

    .line 2554
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget-object v6, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget v10, p1, Landroid/os/Message;->arg2:I

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    invoke-virtual/range {v6 .. v12}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->onPairingConfirmNotification(IZIIZLcom/android/server/wifi/aware/PairingConfigManager$PairingSecurityAssociationInfo;)V

    .line 2556
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->-$$Nest$fgetmPairingConfirmTimeoutMessages(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, v7}, Landroid/util/SparseArray;->remove(I)V

    return v3

    .line 2523
    :cond_83
    iget p1, p1, Landroid/os/Message;->arg1:I

    .line 2525
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Z

    move-result v0

    if-eqz v0, :cond_a0

    .line 2526
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "MESSAGE_TYPE_DATA_PATH_TIMEOUT: ndpId="

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2530
    :cond_a0
    iget-object v0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmActiveNdps(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 2546
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    if-eqz v0, :cond_f6

    .line 2532
    iget-object v2, v2, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$fgetmActiveNdps(Lcom/android/server/wifi/aware/WifiAwareStateManager;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 2533
    iget-object v2, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget-object v2, v2, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    invoke-static {v2}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mcleanupNdi(Lcom/android/server/wifi/aware/WifiAwareStateManager;)V

    .line 2534
    invoke-virtual {v0, p1}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPeerId(I)I

    move-result v2

    const/4 v4, 0x4

    .line 2535
    invoke-virtual {v0, v2, v4}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->onDataPathRequestFailure(II)V

    .line 2537
    iget-object v4, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget-object v4, v4, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    .line 2538
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getPubSubId()I

    move-result v0

    invoke-static {v4, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->-$$Nest$mgetClientSessionForPubSubId(Lcom/android/server/wifi/aware/WifiAwareStateManager;I)Landroid/util/Pair;

    move-result-object v0

    if-eqz v0, :cond_f0

    .line 2540
    iget-object v1, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    iget-object v1, v1, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v4, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/wifi/aware/WifiAwareClientState;

    invoke-virtual {v4}, Lcom/android/server/wifi/aware/WifiAwareClientState;->getClientId()I

    move-result v4

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;

    .line 2541
    invoke-virtual {v0}, Lcom/android/server/wifi/aware/WifiAwareDiscoverySessionState;->getSessionId()I

    move-result v0

    .line 2540
    invoke-virtual {v1, v2, v4, v0}, Lcom/android/server/wifi/aware/WifiAwareStateManager;->endDataPath(III)V

    goto :goto_fd

    .line 2543
    :cond_f0
    const-string v0, "Could not find client with active pubsubId?"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_fd

    .line 2546
    :cond_f6
    iget-object v0, v2, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->this$0:Lcom/android/server/wifi/aware/WifiAwareStateManager;

    iget-object v0, v0, Lcom/android/server/wifi/aware/WifiAwareStateManager;->mDataPathMgr:Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;

    invoke-virtual {v0, p1}, Lcom/android/server/wifi/aware/WifiAwareDataPathStateManager;->handleDataPathTimeout(I)V

    .line 2548
    :goto_fd
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->-$$Nest$fgetmDataPathConfirmTimeoutMessages(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)Landroid/util/SparseArray;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->remove(I)V

    return v3

    .line 2520
    :cond_107
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->-$$Nest$mprocessSendMessageTimeout(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;)V

    return v3

    .line 2517
    :cond_10d
    iget-object p0, p0, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine$DefaultState;->this$1:Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;

    invoke-static {p0, p1}, Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;->-$$Nest$mprocessNotification(Lcom/android/server/wifi/aware/WifiAwareStateManager$WifiAwareStateMachine;Landroid/os/Message;)V

    return v3
.end method
