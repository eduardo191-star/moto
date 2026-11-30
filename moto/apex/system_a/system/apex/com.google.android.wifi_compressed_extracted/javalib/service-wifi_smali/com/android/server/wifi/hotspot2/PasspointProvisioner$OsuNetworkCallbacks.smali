.class Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;
.super Ljava/lang/Object;
.source "PasspointProvisioner.java"

# interfaces
.implements Lcom/android/server/wifi/hotspot2/OsuNetworkConnection$Callbacks;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;


# direct methods
.method constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)V
    .registers 2

    .line 1060
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onConnected(Landroid/net/Network;)V
    .registers 4

    .line 1064
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1065
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onConnected to "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PasspointProvisioner"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1070
    :cond_1b
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    if-nez p1, :cond_27

    .line 1068
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleDisconnect()V

    return-void

    .line 1070
    :cond_27
    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleConnectedEvent(Landroid/net/Network;)V

    return-void
.end method

.method public onDisconnected()V
    .registers 3

    .line 1076
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1077
    const-string v0, "PasspointProvisioner"

    const-string v1, "onDisconnected"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1079
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleDisconnect()V

    return-void
.end method

.method public onTimeOut()V
    .registers 3

    .line 1084
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1085
    const-string v0, "PasspointProvisioner"

    const-string v1, "Timed out waiting for connection to OSU AP"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1087
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleDisconnect()V

    return-void
.end method

.method public onWifiDisabled()V
    .registers 3

    .line 1099
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 1100
    const-string v0, "PasspointProvisioner"

    const-string v1, "onWifiDisabled"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1102
    :cond_f
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleWifiDisabled()V

    return-void
.end method

.method public onWifiEnabled()V
    .registers 2

    .line 1092
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuNetworkCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result p0

    if-eqz p0, :cond_f

    .line 1093
    const-string p0, "PasspointProvisioner"

    const-string v0, "onWifiEnabled"

    invoke-static {p0, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_f
    return-void
.end method
