.class Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;
.super Ljava/lang/Object;
.source "PasspointProvisioner.java"

# interfaces
.implements Lcom/android/server/wifi/hotspot2/soap/RedirectListener$RedirectCallback;


# instance fields
.field final synthetic this$1:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;


# direct methods
.method public static synthetic $r8$lambda$4RbkyISyely4TuFQd7ptv2YCVlM(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;->lambda$onRedirectReceived$0()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;)V
    .registers 2

    .line 760
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;->this$1:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private synthetic lambda$onRedirectReceived$0()V
    .registers 1

    .line 767
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;->this$1:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleRedirectResponse()V

    return-void
.end method


# virtual methods
.method public onRedirectReceived()V
    .registers 3

    .line 764
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;->this$1:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 765
    const-string v0, "PasspointProvisioningStateMachine"

    const-string v1, "Received HTTP redirect response"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 767
    :cond_11
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;->this$1:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onRedirectTimedOut()V
    .registers 3

    .line 773
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;->this$1:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    iget-object v0, v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 774
    const-string v0, "PasspointProvisioningStateMachine"

    const-string v1, "Timed out to receive a HTTP redirect response"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 776
    :cond_11
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine$1;->this$1:Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleTimeOutForRedirectResponse()V

    return-void
.end method
