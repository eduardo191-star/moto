.class public Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;
.super Ljava/lang/Object;
.source "PasspointProvisioner.java"


# instance fields
.field private final mSessionId:I

.field final synthetic this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;


# direct methods
.method public static synthetic $r8$lambda$Vr_JGMFtzN_2AUrJU5UY8FTbqak(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;IZ)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->lambda$onServerConnectionStatus$0(IZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$Wj93Gi48wJ3rTsGud1Ysgp4Mw4A(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->lambda$onServerValidationStatus$1(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$btmd2pdmI5IFOVZI4bVhqFVVA-A(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;ILjava/util/Map;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->lambda$onReceivedTrustRootCertificates$4(ILjava/util/Map;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pN3IVicHDGgcfOEXljT0TNnqcBs(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->lambda$onServerValidationStatus$2(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$y1MENnU3qcI3PPQnyePAgEpnK6E(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->lambda$onReceivedSoapMessage$3(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;I)V
    .registers 3

    .line 1114
    iput-object p1, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1115
    iput p2, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->mSessionId:I

    return-void
.end method

.method private synthetic lambda$onReceivedSoapMessage$3(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V
    .registers 3

    .line 1175
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleSoapMessageResponse(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V

    return-void
.end method

.method private synthetic lambda$onReceivedTrustRootCertificates$4(ILjava/util/Map;)V
    .registers 3

    .line 1192
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->installTrustRootCertificates(ILjava/util/Map;)V

    return-void
.end method

.method private synthetic lambda$onServerConnectionStatus$0(IZ)V
    .registers 3

    .line 1138
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleServerConnectionStatus(IZ)V

    return-void
.end method

.method private synthetic lambda$onServerValidationStatus$1(I)V
    .registers 2

    .line 1153
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleServerValidationSuccess(I)V

    return-void
.end method

.method private synthetic lambda$onServerValidationStatus$2(I)V
    .registers 2

    .line 1157
    iget-object p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {p0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p0

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->handleServerValidationFailure(I)V

    return-void
.end method


# virtual methods
.method public getSessionId()I
    .registers 1

    .line 1124
    iget p0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->mSessionId:I

    return p0
.end method

.method public onReceivedSoapMessage(ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V
    .registers 5

    .line 1171
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1172
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onReceivedSoapMessage with sessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PasspointProvisioner"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1174
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;ILcom/android/server/wifi/hotspot2/soap/SppResponseMessage;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onReceivedTrustRootCertificates(ILjava/util/Map;)V
    .registers 5

    .line 1188
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 1189
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onReceivedTrustRootCertificates with sessionId="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PasspointProvisioner"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1191
    :cond_1b
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;ILjava/util/Map;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServerConnectionStatus(IZ)V
    .registers 5

    .line 1134
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 1135
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OSU Server connection status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PasspointProvisioner"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1137
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;IZ)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onServerValidationStatus(IZ)V
    .registers 5

    .line 1148
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Z

    move-result v0

    if-eqz v0, :cond_23

    .line 1149
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "OSU Server Validation status="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, " sessionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PasspointProvisioner"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1156
    :cond_23
    iget-object v0, p0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;->this$0:Lcom/android/server/wifi/hotspot2/PasspointProvisioner;

    if-eqz p2, :cond_38

    .line 1152
    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 1156
    :cond_38
    invoke-static {v0}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner;->-$$Nest$fgetmProvisioningStateMachine(Lcom/android/server/wifi/hotspot2/PasspointProvisioner;)Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;

    move-result-object p2

    invoke-virtual {p2}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$ProvisioningStateMachine;->getHandler()Landroid/os/Handler;

    move-result-object p2

    new-instance v0, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wifi/hotspot2/PasspointProvisioner$OsuServerCallbacks;I)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
