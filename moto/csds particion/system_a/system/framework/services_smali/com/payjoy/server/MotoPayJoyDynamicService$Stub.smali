.class final Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;
.super Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub;
.source "MotoPayJoyDynamicService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/payjoy/server/MotoPayJoyDynamicService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Stub"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;


# direct methods
.method constructor <init>(Lcom/payjoy/server/MotoPayJoyDynamicService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 100
    iput-object p1, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;->this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;

    invoke-direct {p0}, Lcom/payjoy/service/IMotoPayJoyDynamicManager$Stub;-><init>()V

    .line 102
    return-void
.end method


# virtual methods
.method public enableAccess()V
    .registers 5

    .line 116
    const-string v0, "@@@ calling into IMotoPayJoyDynamicManager.Stub###enableAccess()..."

    const-string v1, "MotoPayJoyDynamicService"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    iget-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;->this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;

    invoke-virtual {v0}, Lcom/payjoy/server/MotoPayJoyDynamicService;->hasAccessPrivilege()Z

    move-result v0

    if-eqz v0, :cond_26

    .line 121
    iget-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;->this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;

    invoke-static {v0}, Lcom/payjoy/server/MotoPayJoyDynamicService;->-$$Nest$fgetmMotoRpmbHal(Lcom/payjoy/server/MotoPayJoyDynamicService;)Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;

    move-result-object v0

    invoke-virtual {v0}, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->get()Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    move-result-object v0

    .line 122
    .local v0, "iMotoRpmbHardware":Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    if-eqz v0, :cond_25

    .line 124
    :try_start_1b
    invoke-interface {v0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware;->enablePayJoyAccess()V
    :try_end_1e
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_1e} :catch_1f

    .line 127
    goto :goto_25

    .line 125
    :catch_1f
    move-exception v2

    .line 126
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "Exception in calling enablePayJoyAccess"

    invoke-static {v1, v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    .end local v2    # "e":Landroid/os/RemoteException;
    :cond_25
    :goto_25
    return-void

    .line 118
    .end local v0    # "iMotoRpmbHardware":Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    :cond_26
    const-string v0, "@@@ calling into IMotoPayJoyDynamicManager.Stub###enableAccess()...NO permission to access MOTO API!!!"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected caller "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;->this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;

    invoke-virtual {v2}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " does not have permission to access MOTO API"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isAccessSupported()Z
    .registers 4

    .line 106
    const-string v0, "@@@ calling into IMotoPayJoyDynamicManager.Stub###isAccessSupported()..."

    const-string v1, "MotoPayJoyDynamicService"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    iget-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;->this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;

    invoke-virtual {v0}, Lcom/payjoy/server/MotoPayJoyDynamicService;->hasAccessPrivilege()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 108
    iget-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;->this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;

    invoke-virtual {v0}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x11101f3

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    return v0

    .line 110
    :cond_21
    const-string v0, "@@@ calling into IMotoPayJoyDynamicManager.Stub###isAccessSupported()...NO permission to access MOTO API!!!"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 111
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected caller "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$Stub;->this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;

    invoke-virtual {v2}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " does not have permission to access MOTO API"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
