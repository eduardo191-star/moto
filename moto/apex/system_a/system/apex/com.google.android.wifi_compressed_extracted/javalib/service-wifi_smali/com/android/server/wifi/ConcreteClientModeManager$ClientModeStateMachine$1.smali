.class Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;
.super Ljava/lang/Object;
.source "ConcreteClientModeManager.java"

# interfaces
.implements Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;


# instance fields
.field mEnabling:Z

.field final synthetic this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)V
    .registers 2

    .line 760
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 762
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->mEnabling:Z

    return-void
.end method


# virtual methods
.method public onInterfaceAdded(Ljava/lang/String;)V
    .registers 4

    .line 776
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInterfaceAdded, ifaceName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " CurrentState="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 778
    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetCurrentStateName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 776
    const-string v0, "InterfaceEventCallback"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 779
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->getCurrentState()Lcom/android/wifi/x/com/android/internal/util/IState;

    move-result-object p1

    if-nez p1, :cond_45

    .line 780
    const-string p1, "WifiClientModeManager"

    const-string v0, "StateMachine not active, trigger ifaceAddedDetected"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 781
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmSelfRecovery(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/SelfRecovery;

    move-result-object p0

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->trigger(I)V

    return-void

    .line 782
    :cond_45
    iget-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->mEnabling:Z

    if-nez p1, :cond_5e

    .line 783
    const-string p1, "send CMD_INTERFACE_ADDED"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 784
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    move-result-object p1

    const/4 v0, 0x7

    invoke-virtual {p1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    const/4 p1, 0x1

    .line 785
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->mEnabling:Z

    return-void

    .line 787
    :cond_5e
    const-string p0, "wifi already in the start"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onInterfaceLinkStateChanged(Ljava/lang/String;Z)V
    .registers 5

    .line 766
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onInterfaceLinkStateChanged, ifaceName="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " up="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p1, " CurrentState="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 768
    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetCurrentStateName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 766
    const-string v0, "InterfaceEventCallback"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_30

    const/4 p1, 0x0

    .line 770
    iput-boolean p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;->mEnabling:Z

    :cond_30
    return-void
.end method
