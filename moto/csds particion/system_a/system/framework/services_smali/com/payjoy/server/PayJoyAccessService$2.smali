.class Lcom/payjoy/server/PayJoyAccessService$2;
.super Lcom/payjoy/service/IPayJoyAccessService$Stub;
.source "PayJoyAccessService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/payjoy/server/PayJoyAccessService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/payjoy/server/PayJoyAccessService;


# direct methods
.method constructor <init>(Lcom/payjoy/server/PayJoyAccessService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/payjoy/server/PayJoyAccessService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 357
    iput-object p1, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-direct {p0}, Lcom/payjoy/service/IPayJoyAccessService$Stub;-><init>()V

    return-void
.end method


# virtual methods
.method public closeFloatingWindows([I)Z
    .registers 8
    .param p1, "modesToRemove"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 562
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 566
    .local v0, "ident":J
    :try_start_11
    invoke-static {}, Landroid/app/ActivityTaskManager;->getInstance()Landroid/app/ActivityTaskManager;

    move-result-object v2

    .line 567
    .local v2, "atm":Landroid/app/ActivityTaskManager;
    invoke-virtual {v2, p1}, Landroid/app/ActivityTaskManager;->removeRootTasksInWindowingModes([I)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_18} :catch_20
    .catchall {:try_start_11 .. :try_end_18} :catchall_1e

    .line 568
    nop

    .line 573
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 568
    const/4 v3, 0x1

    return v3

    .line 573
    .end local v2    # "atm":Landroid/app/ActivityTaskManager;
    :catchall_1e
    move-exception v2

    goto :goto_3e

    .line 569
    :catch_20
    move-exception v2

    nop

    .line 570
    .local v2, "e":Ljava/lang/Exception;
    :try_start_22
    const-string v3, "PayJoyAccessService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed in closeFloatingWindows. Exception e="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_38
    .catchall {:try_start_22 .. :try_end_38} :catchall_1e

    .line 571
    nop

    .line 573
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 571
    const/4 v3, 0x0

    return v3

    .line 573
    .end local v2    # "e":Ljava/lang/Exception;
    :goto_3e
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 574
    throw v2
.end method

.method public dumpPayJoyDataBlock()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 527
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 529
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmBlock(Lcom/payjoy/server/PayJoyAccessService;)Lcom/payjoy/server/PayJoyDataBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/payjoy/server/PayJoyDataBlock;->dumpPayJoyDataBlock()V

    .line 530
    return-void
.end method

.method public enableDebuggingFeature()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 507
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 509
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 511
    .local v0, "ident":J
    :try_start_11
    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    const-string v3, "user"

    # invokes: Lcom/android/server/SystemService;->getBinderService(Ljava/lang/String;)Landroid/os/IBinder;
    invoke-static {v2, v3}, Lcom/payjoy/server/PayJoyAccessService;->access$100(Lcom/payjoy/server/PayJoyAccessService;Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    check-cast v2, Landroid/os/IUserManager;

    .line 512
    .local v2, "userManager":Landroid/os/IUserManager;
    const-string v3, "no_debugging_features"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4, v4}, Landroid/os/IUserManager;->setUserRestriction(Ljava/lang/String;ZI)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_21} :catch_28
    .catchall {:try_start_11 .. :try_end_21} :catchall_26

    .line 516
    .end local v2    # "userManager":Landroid/os/IUserManager;
    nop

    :goto_22
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 517
    goto :goto_42

    .line 516
    :catchall_26
    move-exception v2

    goto :goto_43

    .line 513
    :catch_28
    move-exception v2

    nop

    .line 514
    .local v2, "e":Ljava/lang/Exception;
    :try_start_2a
    const-string v3, "PayJoyAccessService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed in enableAdbForDebugging. Exception e="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_40
    .catchall {:try_start_2a .. :try_end_40} :catchall_26

    .line 516
    nop

    .end local v2    # "e":Ljava/lang/Exception;
    goto :goto_22

    .line 518
    :goto_42
    return-void

    .line 516
    :goto_43
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 517
    throw v2
.end method

.method public erasePayJoyDataBlock()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 541
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 543
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmBlock(Lcom/payjoy/server/PayJoyAccessService;)Lcom/payjoy/server/PayJoyDataBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/payjoy/server/PayJoyDataBlock;->clearPayJoyDataBlock()I

    .line 544
    return-void
.end method

.method public getAppOpPermissionPackages(Ljava/lang/String;)[Ljava/lang/String;
    .registers 6
    .param p1, "permissionName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 488
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 490
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    .line 492
    .local v0, "pm":Landroid/content/pm/IPackageManager;
    const/4 v1, 0x0

    :try_start_12
    invoke-interface {v0, p1, v1}, Landroid/content/pm/IPackageManager;->getAppOpPermissionPackages(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_16} :catch_17

    return-object v1

    .line 493
    :catch_17
    move-exception v1

    .line 494
    .local v1, "e":Ljava/lang/Exception;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed in calling getAppOpPermissionPackages(). Exception e="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "PayJoyAccessService"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 495
    const/4 v2, 0x0

    return-object v2
.end method

.method public getPayJoyControlState()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 369
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 371
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmBlock(Lcom/payjoy/server/PayJoyAccessService;)Lcom/payjoy/server/PayJoyDataBlock;

    move-result-object v0

    invoke-virtual {v0}, Lcom/payjoy/server/PayJoyDataBlock;->readPayJoyControlFlag()I

    move-result v0

    .line 372
    .local v0, "state":I
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "flag in block "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "PayJoyAccessService"

    invoke-static {v2, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    const/4 v1, 0x1

    if-eq v0, v1, :cond_33

    const/4 v1, -0x1

    if-ne v0, v1, :cond_34

    :cond_33
    goto :goto_36

    .line 376
    :cond_34
    const/4 v1, 0x0

    return v1

    .line 374
    :goto_36
    return v0
.end method

.method public getPayJoyDataLocation()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 555
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 557
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmBlock(Lcom/payjoy/server/PayJoyAccessService;)Lcom/payjoy/server/PayJoyDataBlock;

    move-result-object v0

    iget v0, v0, Lcom/payjoy/server/PayJoyDataBlock;->mLocation:I

    return v0
.end method

.method public getPayJoyDataVersion()I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 548
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 550
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmBlock(Lcom/payjoy/server/PayJoyAccessService;)Lcom/payjoy/server/PayJoyDataBlock;

    move-result-object v0

    iget-byte v0, v0, Lcom/payjoy/server/PayJoyDataBlock;->mVersionCode:B

    return v0
.end method

.method public getPersistedCountryCode(I)Ljava/lang/String;
    .registers 5
    .param p1, "slot"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 402
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 404
    const/4 v0, 0x0

    if-ltz p1, :cond_16

    invoke-static {}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$sfgetMAX_COUNTRY_CODE_NUM_PERSISTENT_SUPPORTED()I

    move-result v1

    if-lt p1, v1, :cond_17

    :cond_16
    goto :goto_2b

    .line 407
    :cond_17
    iget-object v1, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v1}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmBlock(Lcom/payjoy/server/PayJoyAccessService;)Lcom/payjoy/server/PayJoyDataBlock;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/payjoy/server/PayJoyDataBlock;->readDeviceIdentifier(I)Ljava/lang/String;

    move-result-object v1

    .line 408
    .local v1, "countryCode":Ljava/lang/String;
    iget-object v2, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v2, v1}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$misValidCountryCode(Lcom/payjoy/server/PayJoyAccessService;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2a

    .line 409
    return-object v1

    .line 411
    :cond_2a
    return-object v0

    .line 405
    .end local v1    # "countryCode":Ljava/lang/String;
    :goto_2b
    return-object v0
.end method

.method public getVersion()Ljava/lang/String;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 361
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 363
    const-string v0, "5.4.0"

    return-object v0
.end method

.method public setPayJoyAppAsDeviceOwner(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .registers 14
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;
    .param p3, "ownerName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 432
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 434
    new-instance v0, Landroid/content/ComponentName;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 436
    .local v0, "component":Landroid/content/ComponentName;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 437
    .local v1, "ident":J
    const/4 v3, 0x0

    .line 438
    .local v3, "res":Z
    iget-object v4, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    const-string v5, "device_policy"

    # invokes: Lcom/android/server/SystemService;->getBinderService(Ljava/lang/String;)Landroid/os/IBinder;
    invoke-static {v4, v5}, Lcom/payjoy/server/PayJoyAccessService;->access$000(Lcom/payjoy/server/PayJoyAccessService;Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v4

    check-cast v4, Landroid/app/admin/IDevicePolicyManager;

    .line 441
    .local v4, "dpm":Landroid/app/admin/IDevicePolicyManager;
    const-string v5, "PayJoyAccessService"

    const/4 v6, 0x0

    if-eqz v4, :cond_75

    .line 442
    const/4 v7, 0x1

    :try_start_36
    invoke-interface {v4, v7}, Landroid/app/admin/IDevicePolicyManager;->getDeviceOwnerComponent(Z)Landroid/content/ComponentName;

    move-result-object v8

    .line 443
    .local v8, "deviceOwner":Landroid/content/ComponentName;
    if-eqz v8, :cond_60

    invoke-virtual {v8}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {p1, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_60

    .line 444
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " is already the Device Owner app"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v5, v7}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    const/4 v3, 0x1

    goto :goto_74

    .line 466
    .end local v8    # "deviceOwner":Landroid/content/ComponentName;
    :catchall_5c
    move-exception v5

    goto :goto_9f

    .line 461
    :catch_5e
    move-exception v7

    goto :goto_7f

    .line 447
    .restart local v8    # "deviceOwner":Landroid/content/ComponentName;
    :cond_60
    invoke-interface {v4, v0, v7, v6}, Landroid/app/admin/IDevicePolicyManager;->setActiveAdmin(Landroid/content/ComponentName;ZI)V

    .line 448
    invoke-interface {v4, v0, v6, v6}, Landroid/app/admin/IDevicePolicyManager;->setDeviceOwner(Landroid/content/ComponentName;IZ)Z

    move-result v7

    if-eqz v7, :cond_6f

    .line 449
    const/4 v7, 0x3

    invoke-interface {v4, v7, v6}, Landroid/app/admin/IDevicePolicyManager;->setUserProvisioningState(II)V

    .line 452
    const/4 v3, 0x1

    goto :goto_74

    .line 454
    :cond_6f
    const-string v7, "Error calling dpm.setDeviceOwner()"

    invoke-static {v5, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    .end local v8    # "deviceOwner":Landroid/content/ComponentName;
    :goto_74
    goto :goto_7a

    .line 458
    :cond_75
    const-string v7, "device_policy_service is not available."

    invoke-static {v5, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7a
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_7a} :catch_5e
    .catchall {:try_start_36 .. :try_end_7a} :catchall_5c

    .line 460
    :goto_7a
    nop

    .line 466
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 460
    return v3

    .line 461
    :goto_7f
    nop

    .line 462
    .local v7, "e":Ljava/lang/Exception;
    :try_start_80
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Failed to set device owner. Exception e="

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v5, v8}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 463
    invoke-interface {v4, v0, v6}, Landroid/app/admin/IDevicePolicyManager;->removeActiveAdmin(Landroid/content/ComponentName;I)V

    .line 464
    new-instance v5, Lcom/payjoy/server/AccessException;

    const-string v6, "set PayJoy app as DeviceOwner failed"

    invoke-direct {v5, v6, v7}, Lcom/payjoy/server/AccessException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "component":Landroid/content/ComponentName;
    .end local v1    # "ident":J
    .end local v3    # "res":Z
    .end local v4    # "dpm":Landroid/app/admin/IDevicePolicyManager;
    .end local p0    # "this":Lcom/payjoy/server/PayJoyAccessService$2;
    .end local p1    # "packageName":Ljava/lang/String;
    .end local p2    # "className":Ljava/lang/String;
    .end local p3    # "ownerName":Ljava/lang/String;
    throw v5
    :try_end_9f
    .catchall {:try_start_80 .. :try_end_9f} :catchall_5c

    .line 466
    .end local v7    # "e":Ljava/lang/Exception;
    .restart local v0    # "component":Landroid/content/ComponentName;
    .restart local v1    # "ident":J
    .restart local v3    # "res":Z
    .restart local v4    # "dpm":Landroid/app/admin/IDevicePolicyManager;
    .restart local p0    # "this":Lcom/payjoy/server/PayJoyAccessService$2;
    .restart local p1    # "packageName":Ljava/lang/String;
    .restart local p2    # "className":Ljava/lang/String;
    .restart local p3    # "ownerName":Ljava/lang/String;
    :goto_9f
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 467
    throw v5
.end method

.method public setPayJoyControlState(I)I
    .registers 7
    .param p1, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 382
    iget-object v0, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmContext(Lcom/payjoy/server/PayJoyAccessService;)Landroid/content/Context;

    move-result-object v0

    const-string v1, "com.payjoy.permission.ACCESS"

    const-string v2, "The caller does not have PayJoy Access permission."

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->enforceCallingOrSelfPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "set flag "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "PayJoyAccessService"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 386
    const/4 v0, 0x1

    if-eq p1, v0, :cond_2a

    const/4 v1, -0x1

    if-eq p1, v1, :cond_2a

    .line 387
    return v1

    .line 389
    :cond_2a
    iget-object v1, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    invoke-static {v1}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$fgetmBlock(Lcom/payjoy/server/PayJoyAccessService;)Lcom/payjoy/server/PayJoyDataBlock;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/payjoy/server/PayJoyDataBlock;->writePayJoyControlFlag(I)I

    move-result v1

    .line 391
    .local v1, "ret":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 393
    .local v2, "ident":J
    :try_start_38
    iget-object v4, p0, Lcom/payjoy/server/PayJoyAccessService$2;->this$0:Lcom/payjoy/server/PayJoyAccessService;

    if-ne p1, v0, :cond_3d

    goto :goto_3e

    :cond_3d
    const/4 v0, 0x0

    :goto_3e
    invoke-static {v4, v0}, Lcom/payjoy/server/PayJoyAccessService;->-$$Nest$msetPayJoySecurityRestrictions(Lcom/payjoy/server/PayJoyAccessService;Z)V
    :try_end_41
    .catchall {:try_start_38 .. :try_end_41} :catchall_45

    .line 395
    :goto_41
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 396
    return v1

    .line 395
    :catchall_45
    move-exception v0

    goto :goto_41
.end method
