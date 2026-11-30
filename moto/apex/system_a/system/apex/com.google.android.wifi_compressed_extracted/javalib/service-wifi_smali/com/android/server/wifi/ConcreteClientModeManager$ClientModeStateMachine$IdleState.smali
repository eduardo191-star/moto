.class Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;
.super Lcom/android/server/wifi/RunnerState;
.source "ConcreteClientModeManager.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;I)V
    .registers 3

    .line 963
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    .line 964
    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiInjector;->getWifiHandlerLocalLog()Lcom/android/wifi/x/android/util/LocalLog;

    move-result-object p1

    invoke-direct {p0, p2, p1}, Lcom/android/server/wifi/RunnerState;-><init>(ILcom/android/wifi/x/android/util/LocalLog;)V

    return-void
.end method


# virtual methods
.method public enterImpl()V
    .registers 3

    .line 969
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "entering IdleState"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 970
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;)V

    .line 971
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmIfaceIsUp(Lcom/android/server/wifi/ConcreteClientModeManager;Z)V

    return-void
.end method

.method public exitImpl()V
    .registers 2

    .line 981
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mcleanupOnQuitIfApplicable(Lcom/android/server/wifi/ConcreteClientModeManager;)V

    .line 982
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "IdleState.exit()"

    invoke-static {p0, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 987
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;

    .line 988
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    .line 989
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 7

    .line 994
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 995
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 996
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " cmd = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 997
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 995
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 999
    :cond_41
    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_86

    .line 1025
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    const/4 v2, 0x7

    if-eq v0, v2, :cond_6d

    .line 1029
    iget-object v0, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ", received an invalid message: "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x0

    return p0

    .line 1025
    :cond_6d
    iget-object p1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "IdleState received CMD_INTERFACE_ADDED"

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1026
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmSelfRecovery(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/SelfRecovery;

    move-result-object p0

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/SelfRecovery;->trigger(I)V

    goto/16 :goto_10c

    .line 1002
    :cond_86
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    .line 1003
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmWifiNativeInterfaceCallback(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    move-result-object v2

    iget-object v3, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->requestorWs:Landroid/os/WorkSource;

    iget-object v4, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v4, v4, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/wifi/WifiNative;->setupInterfaceForClientInScanMode(Lcom/android/server/wifi/WifiNative$InterfaceCallback;Landroid/os/WorkSource;Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;)V

    .line 1006
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    .line 1014
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    if-eqz v0, :cond_db

    .line 1007
    iget-object p1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Failed to create ClientInterface. Sit in Idle"

    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1008
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const-string v0, "Wi-Fi BugReport (scan STA interface failure):"

    const-string v1, "Failed to create client interface in idle state"

    invoke-static {p1, v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mtakeBugReportInterfaceFailureIfNeeded(Lcom/android/server/wifi/ConcreteClientModeManager;Ljava/lang/String;Ljava/lang/String;)V

    .line 1011
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmModeListener(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$Listener;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-interface {p1, p0}, Lcom/android/server/wifi/ActiveModeManager$Listener;->onStartFailure(Lcom/android/server/wifi/ActiveModeManager;)V

    goto :goto_10c

    .line 1014
    :cond_db
    iget-object v0, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmWifiNativeInterfaceEventCallback(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/WifiNative;->setWifiNativeInterfaceEventCallback(Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;)V

    .line 1016
    iget-object v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    instance-of v0, v0, Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    .line 1020
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    if-eqz v0, :cond_100

    const/4 v0, 0x2

    .line 1017
    invoke-virtual {v1, v0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->sendMessage(ILjava/lang/Object;)V

    .line 1018
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmStartedState(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    goto :goto_10c

    .line 1020
    :cond_100
    invoke-static {v1, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fputmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 1021
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmScanOnlyModeState(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->transitionTo(Lcom/android/wifi/x/com/android/internal/util/IState;)V

    :goto_10c
    const/4 p0, 0x1

    return p0
.end method
