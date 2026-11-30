.class public Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;
.super Ljava/lang/Object;
.source "MotoPayJoyDynamicService.java"

# interfaces
.implements Ljava/util/function/Supplier;
.implements Landroid/os/IBinder$DeathRecipient;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/payjoy/server/MotoPayJoyDynamicService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MotoRpmbHal"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/function/Supplier<",
        "Lmotorola/hardware/rpmb/IMotoRpmbHardware;",
        ">;",
        "Landroid/os/IBinder$DeathRecipient;"
    }
.end annotation


# instance fields
.field private mInstance:Lmotorola/hardware/rpmb/IMotoRpmbHardware;

.field final synthetic this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;


# direct methods
.method public constructor <init>(Lcom/payjoy/server/MotoPayJoyDynamicService;)V
    .registers 3
    .param p1, "this$0"    # Lcom/payjoy/server/MotoPayJoyDynamicService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->this$0:Lcom/payjoy/server/MotoPayJoyDynamicService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->mInstance:Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    .line 72
    invoke-virtual {p0}, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->get()Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    .line 73
    return-void
.end method


# virtual methods
.method public declared-synchronized binderDied()V
    .registers 2

    monitor-enter p0

    .line 95
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->mInstance:Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 96
    monitor-exit p0

    return-void

    .line 94
    .end local p0    # "this":Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;
    :catchall_6
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public bridge synthetic get()Ljava/lang/Object;
    .registers 2

    .line 68
    invoke-virtual {p0}, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->get()Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    move-result-object v0

    return-object v0
.end method

.method public declared-synchronized get()Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    .registers 6

    monitor-enter p0

    .line 77
    :try_start_1
    iget-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->mInstance:Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    if-nez v0, :cond_4d

    .line 78
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lmotorola/hardware/rpmb/IMotoRpmbHardware;->DESCRIPTOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/default"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    .line 79
    .local v0, "checkService":Landroid/os/IBinder;
    if-eqz v0, :cond_46

    .line 80
    invoke-static {v0}, Lmotorola/hardware/rpmb/IMotoRpmbHardware$Stub;->asInterface(Landroid/os/IBinder;)Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    move-result-object v1

    iput-object v1, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->mInstance:Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    :try_end_24
    .catchall {:try_start_1 .. :try_end_24} :catchall_29

    .line 82
    const/4 v1, 0x0

    :try_start_25
    invoke-interface {v0, p0, v1}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_28
    .catch Landroid/os/RemoteException; {:try_start_25 .. :try_end_28} :catch_2b
    .catchall {:try_start_25 .. :try_end_28} :catchall_29

    .line 85
    goto :goto_4d

    .line 76
    .end local v0    # "checkService":Landroid/os/IBinder;
    .end local p0    # "this":Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;
    :catchall_29
    move-exception v0

    goto :goto_51

    .line 83
    .restart local v0    # "checkService":Landroid/os/IBinder;
    :catch_2b
    move-exception v1

    .line 84
    .local v1, "unused":Landroid/os/RemoteException;
    :try_start_2c
    const-string v2, "MotoPayJoyDynamicService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unable to register DeathRecipient for"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->mInstance:Lmotorola/hardware/rpmb/IMotoRpmbHardware;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    nop

    .end local v1    # "unused":Landroid/os/RemoteException;
    goto :goto_4d

    .line 87
    :cond_46
    const-string v1, "MotoPayJoyDynamicService"

    const-string v2, "Get Rpmb service failure"

    invoke-static {v1, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .end local v0    # "checkService":Landroid/os/IBinder;
    :cond_4d
    :goto_4d
    iget-object v0, p0, Lcom/payjoy/server/MotoPayJoyDynamicService$MotoRpmbHal;->mInstance:Lmotorola/hardware/rpmb/IMotoRpmbHardware;
    :try_end_4f
    .catchall {:try_start_2c .. :try_end_4f} :catchall_29

    monitor-exit p0

    return-object v0

    .line 76
    :goto_51
    monitor-exit p0

    throw v0
.end method
