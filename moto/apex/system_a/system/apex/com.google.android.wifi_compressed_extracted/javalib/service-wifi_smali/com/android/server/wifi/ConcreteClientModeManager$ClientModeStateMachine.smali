.class Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;
.super Lcom/android/wifi/x/com/android/internal/util/StateMachine;
.source "ConcreteClientModeManager.java"


# instance fields
.field private final mConnectModeState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mConnectRoleChangeInfoToSetOnTransition:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

.field private final mIdleState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mObituary:Lcom/android/server/wifi/util/StateMachineObituary;

.field private final mScanOnlyModeState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private mScanRoleChangeInfoToSetOnTransition:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

.field private final mStartedState:Lcom/android/wifi/x/com/android/internal/util/State;

.field private final mWifiNativeInterfaceCallback:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

.field private final mWifiNativeInterfaceEventCallback:Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

.field final synthetic this$0:Lcom/android/server/wifi/ConcreteClientModeManager;


# direct methods
.method static bridge synthetic -$$Nest$fgetmConnectModeState(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mConnectModeState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mConnectRoleChangeInfoToSetOnTransition:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScanOnlyModeState(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mScanOnlyModeState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mScanRoleChangeInfoToSetOnTransition:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmStartedState(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/wifi/x/com/android/internal/util/State;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mStartedState:Lcom/android/wifi/x/com/android/internal/util/State;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNativeInterfaceCallback(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/WifiNative$InterfaceCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mWifiNativeInterfaceCallback:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWifiNativeInterfaceEventCallback(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mWifiNativeInterfaceEventCallback:Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmConnectRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mConnectRoleChangeInfoToSetOnTransition:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmScanRoleChangeInfoToSetOnTransition(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mScanRoleChangeInfoToSetOnTransition:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    return-void
.end method

.method static bridge synthetic -$$Nest$msetRoleInternalAndInvokeCallback(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->setRoleInternalAndInvokeCallback(Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/ConcreteClientModeManager;Landroid/os/Looper;)V
    .registers 6

    .line 830
    iput-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 831
    const-string v0, "WifiClientModeManager"

    invoke-direct {p0, v0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;-><init>(Ljava/lang/String;Landroid/os/Looper;)V

    const/4 p2, 0x0

    .line 752
    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mScanRoleChangeInfoToSetOnTransition:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    .line 754
    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mConnectRoleChangeInfoToSetOnTransition:Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;

    .line 756
    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mObituary:Lcom/android/server/wifi/util/StateMachineObituary;

    .line 759
    new-instance p2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$1;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)V

    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mWifiNativeInterfaceEventCallback:Lcom/android/server/wifi/WifiNative$InterfaceEventCallback;

    .line 792
    new-instance p2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;

    invoke-direct {p2, p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$2;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;)V

    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mWifiNativeInterfaceCallback:Lcom/android/server/wifi/WifiNative$InterfaceCallback;

    .line 832
    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmContext(Lcom/android/server/wifi/ConcreteClientModeManager;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f050021

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p1

    .line 834
    new-instance p2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;

    invoke-direct {p2, p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$IdleState;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;I)V

    iput-object p2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mIdleState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 835
    new-instance v0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$StartedState;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;I)V

    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mStartedState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 836
    new-instance v1, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ScanOnlyModeState;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;I)V

    iput-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mScanOnlyModeState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 837
    new-instance v2, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;

    invoke-direct {v2, p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine$ConnectModeState;-><init>(Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;I)V

    iput-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mConnectModeState:Lcom/android/wifi/x/com/android/internal/util/State;

    .line 839
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 840
    invoke-virtual {p0, v0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 841
    invoke-virtual {p0, v1, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 842
    invoke-virtual {p0, v2, v0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->addState(Lcom/android/wifi/x/com/android/internal/util/State;Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 845
    invoke-virtual {p0, p2}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->setInitialState(Lcom/android/wifi/x/com/android/internal/util/State;)V

    .line 846
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->start()V

    return-void
.end method

.method private reset()V
    .registers 2

    .line 924
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->setShouldReduceNetworkScore(Z)V

    return-void
.end method

.method private setRoleInternal(Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V
    .registers 5

    .line 928
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmPreviousRole(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    .line 929
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClock(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/Clock;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmLastRoleChangeSinceBootMs(Lcom/android/server/wifi/ConcreteClientModeManager;J)V

    .line 930
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    iget-object v1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    invoke-static {v0, v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmRole(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$ClientRole;)V

    .line 931
    iget-object v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->requestorWs:Landroid/os/WorkSource;

    if-eqz v0, :cond_26

    .line 932
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1, v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmRequestorWs(Lcom/android/server/wifi/ConcreteClientModeManager;Landroid/os/WorkSource;)V

    .line 934
    :cond_26
    iget-object p1, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->modeListener:Lcom/android/server/wifi/ActiveModeManager$Listener;

    if-eqz p1, :cond_2f

    .line 935
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fputmModeListener(Lcom/android/server/wifi/ConcreteClientModeManager;Lcom/android/server/wifi/ActiveModeManager$Listener;)V

    :cond_2f
    return-void
.end method

.method private setRoleInternalAndInvokeCallback(Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V
    .registers 5

    .line 940
    iget-object v0, p1, Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;->role:Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v1

    if-ne v0, v1, :cond_c

    goto/16 :goto_9b

    .line 941
    :cond_c
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmRole(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$ClientRole;

    move-result-object v0

    .line 949
    iget-object v1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    .line 941
    const-string v2, "CurState:"

    if-nez v0, :cond_50

    .line 942
    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v0

    if-eqz v0, :cond_41

    .line 943
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetCurrentStateName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", clientModeManager started in role: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 946
    :cond_41
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->setRoleInternal(Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 947
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmModeListener(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$Listener;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-interface {p1, v0}, Lcom/android/server/wifi/ActiveModeManager$Listener;->onStarted(Lcom/android/server/wifi/ActiveModeManager;)V

    goto :goto_8a

    .line 949
    :cond_50
    invoke-static {v1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/ConcreteClientModeManager;)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 950
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetTag(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {v2}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$mgetCurrentStateName(Lcom/android/server/wifi/ConcreteClientModeManager;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", clientModeManager role changed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 953
    :cond_79
    invoke-direct {p0, p1}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->setRoleInternal(Lcom/android/server/wifi/ConcreteClientModeManager$RoleChangeInfo;)V

    .line 954
    invoke-direct {p0}, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->reset()V

    .line 955
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmModeListener(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ActiveModeManager$Listener;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-interface {p1, v0}, Lcom/android/server/wifi/ActiveModeManager$Listener;->onRoleChanged(Lcom/android/server/wifi/ActiveModeManager;)V

    .line 957
    :goto_8a
    iget-object p1, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p1}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object p1

    if-eqz p1, :cond_9b

    .line 958
    iget-object p0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->this$0:Lcom/android/server/wifi/ConcreteClientModeManager;

    invoke-static {p0}, Lcom/android/server/wifi/ConcreteClientModeManager;->-$$Nest$fgetmClientModeImpl(Lcom/android/server/wifi/ConcreteClientModeManager;)Lcom/android/server/wifi/ClientModeImpl;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/ClientModeImpl;->onRoleChanged()V

    :cond_9b
    :goto_9b
    return-void
.end method


# virtual methods
.method captureObituaryAndQuitNow()V
    .registers 2

    .line 852
    new-instance v0, Lcom/android/server/wifi/util/StateMachineObituary;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/StateMachineObituary;-><init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)V

    iput-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mObituary:Lcom/android/server/wifi/util/StateMachineObituary;

    .line 854
    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/StateMachine;->quitNow()V

    return-void
.end method

.method public dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 5

    .line 859
    iget-object v0, p0, Lcom/android/server/wifi/ConcreteClientModeManager$ClientModeStateMachine;->mObituary:Lcom/android/server/wifi/util/StateMachineObituary;

    if-nez v0, :cond_d

    .line 862
    new-instance v0, Lcom/android/server/wifi/util/StateMachineObituary;

    invoke-direct {v0, p0}, Lcom/android/server/wifi/util/StateMachineObituary;-><init>(Lcom/android/wifi/x/com/android/internal/util/StateMachine;)V

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/util/StateMachineObituary;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void

    .line 866
    :cond_d
    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wifi/util/StateMachineObituary;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method protected getLogRecString(Landroid/os/Message;)Ljava/lang/String;
    .registers 4

    .line 878
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 879
    iget v0, p1, Landroid/os/Message;->arg1:I

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 880
    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 881
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-eqz v1, :cond_20

    .line 882
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 884
    :cond_20
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method protected getWhatToString(I)Ljava/lang/String;
    .registers 3

    const/4 p0, -0x4

    if-eq p1, p0, :cond_30

    const/4 p0, -0x3

    if-eq p1, p0, :cond_2d

    packed-switch p1, :pswitch_data_34

    .line 912
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "what:"

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 906
    :pswitch_18
    const-string p0, "CMD_SWITCH_TO_SCAN_ONLY_MODE_CONTINUE"

    return-object p0

    .line 904
    :pswitch_1b
    const-string p0, "CMD_INTERFACE_DOWN"

    return-object p0

    .line 902
    :pswitch_1e
    const-string p0, "CMD_INTERFACE_DESTROYED"

    return-object p0

    .line 900
    :pswitch_21
    const-string p0, "CMD_INTERFACE_STATUS_CHANGED"

    return-object p0

    .line 898
    :pswitch_24
    const-string p0, "CMD_SWITCH_TO_CONNECT_MODE"

    return-object p0

    .line 896
    :pswitch_27
    const-string p0, "CMD_SWITCH_TO_SCAN_ONLY_MODE"

    return-object p0

    .line 894
    :pswitch_2a
    const-string p0, "CMD_START"

    return-object p0

    .line 908
    :cond_2d
    const-string p0, "Enter"

    return-object p0

    .line 910
    :cond_30
    const-string p0, "Exit"

    return-object p0

    nop

    :pswitch_data_34
    .packed-switch 0x0
        :pswitch_2a
        :pswitch_27
        :pswitch_24
        :pswitch_21
        :pswitch_1e
        :pswitch_1b
        :pswitch_18
    .end packed-switch
.end method
