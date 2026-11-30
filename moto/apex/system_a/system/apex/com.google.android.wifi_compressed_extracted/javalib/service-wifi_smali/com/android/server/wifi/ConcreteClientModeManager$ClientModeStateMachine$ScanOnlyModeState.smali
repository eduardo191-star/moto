.class Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;
.super Lcom/android/server/wifi/RunnerState;
.source "ConcreteClientModeManager.java"


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;I)V
    .registers 3

    .line 1159
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    .line 1160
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
    .registers 4

    .line 1165
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "entering ScanOnlyModeState"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1167
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    .line 1171
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    if-eqz v0, :cond_2f

    .line 1168
    iget-object v0, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiInjector(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiInjector;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v2, v2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wifi/WifiInjector;->makeScanOnlyModeImpl(Ljava/lang/String;)Lcom/android/server/wifi/ScanOnlyModeImpl;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmScanOnlyModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ScanOnlyModeImpl;)V

    goto :goto_3a

    .line 1171
    :cond_2f
    iget-object v0, v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Entered ScanOnlyModeState with a null interface name!"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1174
    :goto_3a
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    sget-object v1, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    if-eq v0, v1, :cond_73

    .line 1176
    :cond_4e
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Unexpected mScanRoleChangeInfoToSetOnTransition: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WifiClientModeManager"

    invoke-static {v1, v0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1179
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    new-instance v1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    sget-object v2, Lcom/android/server/wifi/ActiveModeManager;->ROLE_CLIENT_SCAN_ONLY:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-direct {v1, v2}, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;-><init>(Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fputmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 1183
    :cond_73
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fgetmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$msetRoleInternalAndInvokeCallback(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 1186
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWakeupController(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WakeupController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WakeupController;->start()V

    .line 1187
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/WifiNative;->setScanMode(Ljava/lang/String;Z)Z

    return-void
.end method

.method public exitImpl()V
    .registers 3

    .line 1216
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmScanOnlyModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ScanOnlyModeImpl;)V

    .line 1217
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->-$$Nest$fputmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 1221
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWakeupController(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WakeupController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/WakeupController;->stop()V

    .line 1222
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmWifiNative(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/WifiNative;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientInterfaceName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wifi/WifiNative;->setScanMode(Ljava/lang/String;Z)Z

    return-void
.end method

.method public getMessageLogRec(I)Ljava/lang/String;
    .registers 5

    .line 1192
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-class v1, Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-class v2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;

    .line 1193
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    .line 1194
    invoke-virtual {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public processMessageImpl(Landroid/os/Message;)Z
    .registers 5

    .line 1199
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 1200
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1201
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/State;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " cmd = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;->this$1:Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {p0, v2}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->getWhatToString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1202
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 1200
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1204
    :cond_41
    iget p0, p1, Landroid/os/Message;->what:I

    const/4 p1, 0x1

    if-eq p0, p1, :cond_48

    const/4 p0, 0x0

    return p0

    :cond_48
    return p1
.end method
