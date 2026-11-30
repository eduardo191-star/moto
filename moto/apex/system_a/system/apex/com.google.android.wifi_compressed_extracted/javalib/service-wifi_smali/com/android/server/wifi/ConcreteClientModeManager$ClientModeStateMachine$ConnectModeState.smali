.class Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;
.super Lcom/android/server/wifi/RunnerState;
.source "ConcreteClientModeManager.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;I)V
    .registers 3

    .line 1227
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    .line 1228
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
    .registers 6

    .line 1233
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "entering ConnectModeState, starting ClientModeImpl"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1234
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    .line 1237
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    if-nez v0, :cond_25

    .line 1235
    iget-object v0, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Supposed to start ClientModeImpl, but iface is null!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6c

    .line 1237
    :cond_25
    iget-object v0, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object v0

    if-eqz v0, :cond_3a

    .line 1238
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConnectModeState.enter(): mClientModeImpl is already instantiated?!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1241
    :cond_3a
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v2, v2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v3, v3, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v4

    invoke-virtual {v1, v2, v3, v4}, Lcom/android/server/wifi/WifiInjector;->makeClientModeImpl(Ljava/lang/String;Lcom/android/server/wifi/ConcreteClientModeManager;Z)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ClientModeImpl;)V

    .line 1244
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmShouldReduceNetworkScore(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ClientModeImpl;->setShouldReduceNetworkScore(Z)V

    .line 1246
    :goto_6c
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v0

    if-eqz v0, :cond_80

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    instance-of v0, v0, Lcom/android/server/wifi/ActiveModeManager$ClientConnectivityRole;

    if-nez v0, :cond_a5

    .line 1249
    :cond_80
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected mConnectRoleChangeInfoToSetOnTransition: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiClientModeManager"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1252
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    new-instance v1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_PRIMARY:Lcom/android/server/wifi/ActiveModeManager$ClientInternetConnectivityRole;

    invoke-direct {v1, v2}, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;-><init>(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fputmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 1257
    :cond_a5
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$msetRoleInternalAndInvokeCallback(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 1258
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object p0

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    const/4 v1, 0x3

    const/4 v2, 0x2

    invoke-static {v0, p0, v1, v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    return-void
.end method

.method public exitImpl()V
    .registers 5

    .line 1333
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    .line 1336
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object v0

    .line 1339
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    const/4 v2, 0x0

    if-nez v0, :cond_26

    .line 1337
    iget-object v0, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConnectModeState.exit(): mClientModeImpl is already null?!"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_56

    .line 1339
    :cond_26
    iget-object v0, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "ConnectModeState.exit(): Stopping ClientModeImpl"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1340
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/ClientModeImpl;->stop()V

    .line 1341
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmGraveyard(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager$Graveyard;->inter(Lcom/android/server/wifi/ClientModeImpl;)V

    .line 1342
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0, v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ClientModeImpl;)V

    .line 1345
    :goto_56
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {p0, v2}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fputmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 1264
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;

    .line 1265
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    .line 1266
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 7

    .line 1271
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 1272
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1273
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " cmd = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget v3, p1, Landroid/os/Message;->what:I

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1274
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1272
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1276
    :cond_41
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eq v0, v2, :cond_dc

    const/4 v4, 0x2

    if-eq v0, v4, :cond_8f

    const/4 v4, 0x4

    if-eq v0, v1, :cond_60

    if-eq v0, v4, :cond_dc

    const/4 p1, 0x5

    if-eq v0, p1, :cond_54

    return v3

    .line 1299
    :cond_54
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    invoke-static {p0, p1, v3, v4}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    return v3

    .line 1303
    :cond_60
    iget p1, p1, Landroid/os/Message;->arg1:I

    if-ne p1, v2, :cond_66

    move p1, v2

    goto :goto_67

    :cond_66
    move p1, v3

    .line 1304
    :goto_67
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmIfaceIsUp(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v0

    if-ne p1, v0, :cond_72

    goto :goto_db

    :cond_72
    if-nez p1, :cond_8e

    .line 1313
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiGlobals(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiGlobals;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/WifiGlobals;->isConnectedMacRandomizationEnabled()Z

    move-result p1

    if-eqz p1, :cond_83

    return v2

    .line 1320
    :cond_83
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    invoke-static {p0, p1, v4, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    :cond_8e
    return v3

    .line 1278
    :cond_8f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    .line 1281
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->requestorWs:Landroid/os/WorkSource;

    invoke-virtual {v0, v1, v3}, Lcom/android/server/wifi/WifiNative;->replaceStaIfaceRequestorWs(Ljava/lang/String;Landroid/os/WorkSource;)Z

    move-result v0

    .line 1289
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    if-eqz v0, :cond_b1

    .line 1284
    invoke-static {v1, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$msetRoleInternalAndInvokeCallback(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    goto :goto_db

    .line 1289
    :cond_b1
    iget-object p1, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", Failed to switch ClientModeManager="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "\'s requestorWs"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_db
    return v2

    .line 1295
    :cond_dc
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object p1

    invoke-static {p0, p1, v3, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mupdateConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;II)V

    return v3
.end method
