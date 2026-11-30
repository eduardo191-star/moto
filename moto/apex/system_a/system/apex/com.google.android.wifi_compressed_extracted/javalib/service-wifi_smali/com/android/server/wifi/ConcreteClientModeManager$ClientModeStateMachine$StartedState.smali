.class Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;
.super Lcom/android/server/wifi/RunnerState;
.source "ConcreteClientModeManager.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;I)V
    .registers 3

    .line 1037
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    .line 1038
    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method

.method private onUpChanged(Z)V
    .registers 5

    .line 1042
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmIfaceIsUp(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v0

    if-ne p1, v0, :cond_b

    goto :goto_55

    .line 1045
    :cond_b
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmIfaceIsUp(Lcom/android/server/wifi/ConcreteClientModeManager;Z)V

    if-nez p1, :cond_40

    .line 1048
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", interface down!"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1049
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmStateMachine(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    move-result-object v0

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(I)V

    .line 1051
    :cond_40
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object v0

    if-eqz v0, :cond_55

    .line 1052
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ClientModeImpl;->onUpChanged(Z)V

    :cond_55
    :goto_55
    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 3

    .line 1058
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "entering StartedState"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1059
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmIfaceIsUp(Lcom/android/server/wifi/ConcreteClientModeManager;Z)V

    .line 1060
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmIsStopped(Lcom/android/server/wifi/ConcreteClientModeManager;Z)V

    .line 1061
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->isInterfaceUp(Ljava/lang/String;)Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->onUpChanged(Z)V

    return-void
.end method

.method public exitImpl()V
    .registers 3

    .line 1146
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 1147
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->teardownInterface(Ljava/lang/String;)V

    .line 1148
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;)V

    .line 1149
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmIfaceIsUp(Lcom/android/server/wifi/ConcreteClientModeManager;Z)V

    .line 1152
    :cond_2d
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "StartedState.exit(), setting mRole = null"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1153
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmIsStopped(Lcom/android/server/wifi/ConcreteClientModeManager;Z)V

    .line 1154
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mcleanupOnQuitIfApplicable(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 1066
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;

    .line 1067
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    .line 1068
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 7

    .line 1073
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 1074
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1075
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " cmd = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1076
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1074
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1078
    :cond_41
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_14a

    return v2

    .line 1112
    :pswitch_4a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    .line 1113
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fputmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 1114
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmScanOnlyModeState(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto/16 :goto_148

    .line 1118
    :pswitch_5e
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1119
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", detected an interface down, reporting failure to SelfRecovery"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1118
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1121
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmSelfRecovery(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/SelfRecovery;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/android/server/wifi/SelfRecovery;->trigger(I)V

    .line 1123
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->captureObituaryAndQuitNow()V

    goto/16 :goto_148

    .line 1130
    :pswitch_90
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", interface destroyed - client mode stopping"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1131
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;)V

    .line 1133
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-virtual {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->captureObituaryAndQuitNow()V

    goto/16 :goto_148

    .line 1126
    :pswitch_bf
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v3, :cond_c4

    move v2, v3

    .line 1127
    :cond_c4
    invoke-direct {p0, v2}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->onUpChanged(Z)V

    goto/16 :goto_148

    .line 1083
    :pswitch_c9
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    .line 1084
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    iget-object v2, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-static {v0, v2, v1, v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    .line 1087
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v2, v2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->requestorWs:Landroid/os/WorkSource;

    invoke-virtual {v0, v2, v4}, Lcom/android/server/wifi/WifiNative;->switchClientInterfaceToConnectivityMode(Ljava/lang/String;Landroid/os/WorkSource;)Z

    move-result v0

    .line 1102
    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    if-nez v0, :cond_11c

    .line 1089
    iget-object v0, v2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    iget-object v2, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    const/4 v4, 0x4

    invoke-static {v0, v2, v4, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    .line 1092
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-static {v0, p1, v3, v4}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    .line 1095
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const-string v0, "Wi-Fi BugReport (STA interface failure):"

    const-string v1, "Fail to switch to connection mode in started state"

    invoke-static {p1, v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mtakeBugReportInterfaceFailureIfNeeded(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;Ljava/lang/String;)V

    .line 1098
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmModeListener(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$Listener;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-interface {p1, p0}, Lcom/android/server/wifi/ActiveModeManager$Listener;->onStartFailure(Lcom/android/server/wifi/ActiveModeManager;)V

    goto :goto_148

    .line 1102
    :cond_11c
    invoke-static {v2, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fputmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 1103
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_148

    .line 1107
    :pswitch_129
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    const/4 v1, 0x3

    invoke-static {p1, v0, v2, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    .line 1109
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmDeferStopHandler(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetWifiOffDeferringTimeMs(Lcom/android/server/wifi/ConcreteClientModeManager;)I

    move-result p0

    invoke-virtual {p1, p0}, Lcom/android/server/wifi/ConcreteClientModeManager$DeferStopHandler;->start(I)V

    :goto_148
    :pswitch_148
    return v3

    nop

    :pswitch_data_14a
    .packed-switch 0x0
        :pswitch_148
        :pswitch_129
        :pswitch_c9
        :pswitch_bf
        :pswitch_90
        :pswitch_5e
        :pswitch_4a
    .end packed-switch
.end method
