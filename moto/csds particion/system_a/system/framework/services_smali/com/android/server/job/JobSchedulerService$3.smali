.class Lcom/android/server/job/JobSchedulerService$3;
.super Landroid/content/BroadcastReceiver;
.source "JobSchedulerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/job/JobSchedulerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/job/JobSchedulerService;


# direct methods
.method constructor <init>(Lcom/android/server/job/JobSchedulerService;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/job/JobSchedulerService;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 1395
    iput-object p1, p0, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 23
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1398
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    .line 1399
    .local v3, "action":Ljava/lang/String;
    sget-boolean v0, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v0, :cond_22

    .line 1400
    const-string v0, "JobScheduler"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Receieved: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1402
    :cond_22
    invoke-static/range {p2 .. p2}, Lcom/android/server/job/JobSchedulerService;->getPackageName(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v4

    .line 1403
    .local v4, "pkgName":Ljava/lang/String;
    const-string v0, "android.intent.extra.UID"

    const/4 v5, -0x1

    invoke-virtual {v2, v0, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v13

    .line 1405
    .local v13, "pkgUid":I
    const-string v0, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v6, 0x0

    if-eqz v0, :cond_15a

    .line 1406
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v7

    monitor-enter v7

    .line 1408
    :try_start_3d
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, v13}, Landroid/util/SparseArray;->remove(I)V

    .line 1409
    monitor-exit v7
    :try_end_47
    .catchall {:try_start_3d .. :try_end_47} :catchall_157

    .line 1412
    if-eqz v4, :cond_137

    if-eq v13, v5, :cond_137

    .line 1413
    const-string v0, "android.intent.extra.changed_component_name_list"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v14

    .line 1415
    .local v14, "changedComponents":[Ljava/lang/String;
    if-eqz v14, :cond_135

    .line 1416
    array-length v0, v14

    :goto_54
    nop

    if-ge v6, v0, :cond_ee

    aget-object v15, v14, v6

    .line 1417
    .local v15, "component":Ljava/lang/String;
    invoke-virtual {v15, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e9

    .line 1418
    sget-boolean v0, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v0, :cond_79

    .line 1419
    const-string v0, "JobScheduler"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Package state change: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1422
    :cond_79
    :try_start_79
    invoke-static {v13}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    move v12, v0

    .line 1423
    .local v12, "userId":I
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    move-object v11, v0

    .line 1424
    .local v11, "pm":Landroid/content/pm/IPackageManager;
    nop

    .line 1425
    invoke-interface {v11, v4, v12}, Landroid/content/pm/IPackageManager;->getApplicationEnabledSetting(Ljava/lang/String;I)I

    move-result v0

    move v10, v0

    .line 1426
    .local v10, "state":I
    const/4 v0, 0x2

    if-eq v10, v0, :cond_8f

    const/4 v0, 0x3

    if-ne v10, v0, :cond_d9

    .line 1428
    :cond_8f
    sget-boolean v0, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v0, :cond_b4

    .line 1429
    const-string v0, "JobScheduler"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Removing jobs for package "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " in user "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b4

    .line 1445
    .end local v10    # "state":I
    .end local v11    # "pm":Landroid/content/pm/IPackageManager;
    .end local v12    # "userId":I
    :catch_b2
    move-exception v0

    goto :goto_e7

    .line 1432
    .restart local v10    # "state":I
    .restart local v11    # "pm":Landroid/content/pm/IPackageManager;
    .restart local v12    # "userId":I
    :cond_b4
    :goto_b4
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v9, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v9
    :try_end_b9
    .catch Landroid/os/RemoteException; {:try_start_79 .. :try_end_b9} :catch_b2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_79 .. :try_end_b9} :catch_b2

    .line 1437
    :try_start_b9
    iget-object v5, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    const-string v0, "app disabled"
    :try_end_bd
    .catchall {:try_start_b9 .. :try_end_bd} :catchall_dc

    const/4 v8, 0x1

    const/16 v16, 0x1

    const/16 v17, 0xd

    const/16 v18, 0x7

    move-object v6, v4

    move v7, v13

    move-object/from16 v19, v9

    move/from16 v9, v16

    move/from16 v16, v10

    .end local v10    # "state":I
    .local v16, "state":I
    move/from16 v10, v17

    move-object/from16 v17, v11

    .end local v11    # "pm":Landroid/content/pm/IPackageManager;
    .local v17, "pm":Landroid/content/pm/IPackageManager;
    move/from16 v11, v18

    move/from16 v18, v12

    .end local v12    # "userId":I
    .local v18, "userId":I
    move-object v12, v0

    :try_start_d5
    invoke-static/range {v5 .. v12}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mcancelJobsForPackageAndUidLocked(Lcom/android/server/job/JobSchedulerService;Ljava/lang/String;IZZIILjava/lang/String;)V

    .line 1443
    monitor-exit v19

    .line 1456
    .end local v16    # "state":I
    .end local v17    # "pm":Landroid/content/pm/IPackageManager;
    .end local v18    # "userId":I
    :cond_d9
    goto :goto_ee

    .line 1443
    .restart local v16    # "state":I
    .restart local v17    # "pm":Landroid/content/pm/IPackageManager;
    .restart local v18    # "userId":I
    :catchall_da
    move-exception v0

    goto :goto_e5

    .end local v16    # "state":I
    .end local v17    # "pm":Landroid/content/pm/IPackageManager;
    .end local v18    # "userId":I
    .restart local v10    # "state":I
    .restart local v11    # "pm":Landroid/content/pm/IPackageManager;
    .restart local v12    # "userId":I
    :catchall_dc
    move-exception v0

    move-object/from16 v19, v9

    move/from16 v16, v10

    move-object/from16 v17, v11

    move/from16 v18, v12

    .end local v10    # "state":I
    .end local v11    # "pm":Landroid/content/pm/IPackageManager;
    .end local v12    # "userId":I
    .restart local v16    # "state":I
    .restart local v17    # "pm":Landroid/content/pm/IPackageManager;
    .restart local v18    # "userId":I
    :goto_e5
    monitor-exit v19
    :try_end_e6
    .catchall {:try_start_d5 .. :try_end_e6} :catchall_da

    .end local v3    # "action":Ljava/lang/String;
    .end local v4    # "pkgName":Ljava/lang/String;
    .end local v13    # "pkgUid":I
    .end local v14    # "changedComponents":[Ljava/lang/String;
    .end local v15    # "component":Ljava/lang/String;
    .end local p0    # "this":Lcom/android/server/job/JobSchedulerService$3;
    .end local p1    # "context":Landroid/content/Context;
    .end local p2    # "intent":Landroid/content/Intent;
    :try_start_e6
    throw v0
    :try_end_e7
    .catch Landroid/os/RemoteException; {:try_start_e6 .. :try_end_e7} :catch_b2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e6 .. :try_end_e7} :catch_b2

    .line 1445
    .end local v16    # "state":I
    .end local v17    # "pm":Landroid/content/pm/IPackageManager;
    .end local v18    # "userId":I
    .restart local v3    # "action":Ljava/lang/String;
    .restart local v4    # "pkgName":Ljava/lang/String;
    .restart local v13    # "pkgUid":I
    .restart local v14    # "changedComponents":[Ljava/lang/String;
    .restart local v15    # "component":Ljava/lang/String;
    .restart local p0    # "this":Lcom/android/server/job/JobSchedulerService$3;
    .restart local p1    # "context":Landroid/content/Context;
    .restart local p2    # "intent":Landroid/content/Intent;
    :goto_e7
    nop

    .line 1457
    goto :goto_ee

    .line 1417
    :cond_e9
    nop

    .line 1416
    .end local v15    # "component":Ljava/lang/String;
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_54

    .line 1460
    :cond_ee
    :goto_ee
    sget-boolean v0, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v0, :cond_10d

    .line 1461
    const-string v0, "JobScheduler"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Something in "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " changed. Reevaluating controller states."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1464
    :cond_10d
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 1465
    :try_start_112
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v0, v0, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "c":I
    :goto_11c
    if-ltz v0, :cond_130

    .line 1466
    iget-object v6, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v6, v6, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v6, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/job/controllers/StateController;

    invoke-virtual {v6, v13}, Lcom/android/server/job/controllers/StateController;->reevaluateStateLocked(I)V

    .line 1465
    add-int/lit8 v0, v0, -0x1

    goto :goto_11c

    .line 1468
    .end local v0    # "c":I
    :catchall_12e
    move-exception v0

    goto :goto_133

    .line 1465
    .restart local v0    # "c":I
    :cond_130
    nop

    .line 1468
    .end local v0    # "c":I
    monitor-exit v5

    goto :goto_135

    :goto_133
    monitor-exit v5
    :try_end_134
    .catchall {:try_start_112 .. :try_end_134} :catchall_12e

    throw v0

    .line 1470
    .end local v14    # "changedComponents":[Ljava/lang/String;
    :cond_135
    :goto_135
    goto/16 :goto_3cf

    .line 1471
    :cond_137
    const-string v0, "JobScheduler"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "PACKAGE_CHANGED for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " / uid "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_3cf

    .line 1409
    :catchall_157
    move-exception v0

    :try_start_158
    monitor-exit v7
    :try_end_159
    .catchall {:try_start_158 .. :try_end_159} :catchall_157

    throw v0

    .line 1473
    :cond_15a
    const-string v0, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_192

    .line 1474
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v7

    monitor-enter v7

    .line 1476
    :try_start_169
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, v13}, Landroid/util/SparseArray;->remove(I)V

    .line 1477
    monitor-exit v7
    :try_end_173
    .catchall {:try_start_169 .. :try_end_173} :catchall_18f

    .line 1478
    const-string v0, "android.intent.extra.REPLACING"

    invoke-virtual {v2, v0, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3cf

    .line 1479
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 1480
    :try_start_180
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmUidToPackageCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseSetArray;

    move-result-object v0

    invoke-virtual {v0, v13}, Landroid/util/SparseSetArray;->remove(I)V

    .line 1481
    monitor-exit v5

    goto/16 :goto_3cf

    :catchall_18c
    move-exception v0

    monitor-exit v5
    :try_end_18e
    .catchall {:try_start_180 .. :try_end_18e} :catchall_18c

    throw v0

    .line 1477
    :catchall_18f
    move-exception v0

    :try_start_190
    monitor-exit v7
    :try_end_191
    .catchall {:try_start_190 .. :try_end_191} :catchall_18f

    throw v0

    .line 1483
    :cond_192
    const-string v0, "android.intent.action.PACKAGE_FULLY_REMOVED"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_222

    .line 1484
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v7

    monitor-enter v7

    .line 1485
    :try_start_1a1
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0, v13}, Landroid/util/SparseArray;->remove(I)V

    .line 1486
    monitor-exit v7
    :try_end_1ab
    .catchall {:try_start_1a1 .. :try_end_1ab} :catchall_21f

    .line 1487
    sget-boolean v0, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v0, :cond_1d2

    .line 1488
    const-string v0, "JobScheduler"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Removing jobs for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " (uid="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1490
    :cond_1d2
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v14, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v14

    .line 1491
    :try_start_1d7
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmUidToPackageCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseSetArray;

    move-result-object v0

    invoke-virtual {v0, v13}, Landroid/util/SparseSetArray;->remove(I)V

    .line 1495
    iget-object v5, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    const-string v12, "app uninstalled"

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/16 v10, 0xd

    const/4 v11, 0x7

    move-object v6, v4

    move v7, v13

    invoke-static/range {v5 .. v12}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mcancelJobsForPackageAndUidLocked(Lcom/android/server/job/JobSchedulerService;Ljava/lang/String;IZZIILjava/lang/String;)V

    .line 1499
    const/4 v0, 0x0

    .restart local v0    # "c":I
    :goto_1ef
    iget-object v5, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v5, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_20b

    .line 1500
    iget-object v5, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v5, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/job/controllers/StateController;

    invoke-virtual {v5, v4, v13}, Lcom/android/server/job/controllers/StateController;->onAppRemovedLocked(Ljava/lang/String;I)V

    .line 1499
    add-int/lit8 v0, v0, 0x1

    goto :goto_1ef

    .line 1504
    .end local v0    # "c":I
    :catchall_209
    move-exception v0

    goto :goto_21d

    .line 1499
    .restart local v0    # "c":I
    :cond_20b
    nop

    .line 1502
    .end local v0    # "c":I
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v0, v0, Lcom/android/server/job/JobSchedulerService;->mDebuggableApps:Landroid/util/ArrayMap;

    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1503
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v0, v0, Lcom/android/server/job/JobSchedulerService;->mConcurrencyManager:Lcom/android/server/job/JobConcurrencyManager;

    invoke-virtual {v0, v4, v13}, Lcom/android/server/job/JobConcurrencyManager;->onAppRemovedLocked(Ljava/lang/String;I)V

    .line 1504
    monitor-exit v14

    goto/16 :goto_3cf

    :goto_21d
    monitor-exit v14
    :try_end_21e
    .catchall {:try_start_1d7 .. :try_end_21e} :catchall_209

    throw v0

    .line 1486
    :catchall_21f
    move-exception v0

    :try_start_220
    monitor-exit v7
    :try_end_221
    .catchall {:try_start_220 .. :try_end_221} :catchall_21f

    throw v0

    .line 1505
    :cond_222
    const-string v0, "android.intent.action.UID_REMOVED"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_256

    .line 1506
    const-string v0, "android.intent.extra.REPLACING"

    invoke-virtual {v2, v0, v6}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3cf

    .line 1507
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 1508
    :try_start_237
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v0, v0, Lcom/android/server/job/JobSchedulerService;->mUidBiasOverride:Landroid/util/SparseIntArray;

    invoke-virtual {v0, v13}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1509
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmUidCapabilities(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseIntArray;

    move-result-object v0

    invoke-virtual {v0, v13}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1510
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmUidProcStates(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseIntArray;

    move-result-object v0

    invoke-virtual {v0, v13}, Landroid/util/SparseIntArray;->delete(I)V

    .line 1511
    monitor-exit v5

    goto/16 :goto_3cf

    :catchall_253
    move-exception v0

    monitor-exit v5
    :try_end_255
    .catchall {:try_start_237 .. :try_end_255} :catchall_253

    throw v0

    .line 1513
    :cond_256
    const-string v0, "android.intent.action.USER_ADDED"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_28c

    .line 1514
    const-string v0, "android.intent.extra.user_handle"

    invoke-virtual {v2, v0, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v7

    .line 1515
    .local v7, "userId":I
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v8, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 1516
    const/4 v0, 0x0

    .restart local v0    # "c":I
    :goto_26a
    :try_start_26a
    iget-object v5, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v5, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_286

    .line 1517
    iget-object v5, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v5, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/job/controllers/StateController;

    invoke-virtual {v5, v7}, Lcom/android/server/job/controllers/StateController;->onUserAddedLocked(I)V

    .line 1516
    add-int/lit8 v0, v0, 0x1

    goto :goto_26a

    .line 1519
    .end local v0    # "c":I
    :catchall_284
    move-exception v0

    goto :goto_28a

    .line 1516
    .restart local v0    # "c":I
    :cond_286
    nop

    .line 1519
    .end local v0    # "c":I
    monitor-exit v8

    .line 1520
    .end local v7    # "userId":I
    goto/16 :goto_3cf

    .line 1519
    .restart local v7    # "userId":I
    :goto_28a
    monitor-exit v8
    :try_end_28b
    .catchall {:try_start_26a .. :try_end_28b} :catchall_284

    throw v0

    .line 1520
    .end local v7    # "userId":I
    :cond_28c
    const-string v0, "android.intent.action.USER_REMOVED"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_329

    .line 1521
    const-string v0, "android.intent.extra.user_handle"

    invoke-virtual {v2, v0, v6}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v6

    .line 1522
    .local v6, "userId":I
    sget-boolean v0, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v0, :cond_2b4

    .line 1523
    const-string v0, "JobScheduler"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Removing jobs for user: "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1525
    :cond_2b4
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v7, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v7

    .line 1526
    :try_start_2b9
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmUidToPackageCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseSetArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseSetArray;->clear()V

    .line 1527
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0, v6}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mcancelJobsForUserLocked(Lcom/android/server/job/JobSchedulerService;I)V

    .line 1528
    const/4 v0, 0x0

    .restart local v0    # "c":I
    :goto_2c8
    iget-object v5, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v5, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_2e4

    .line 1529
    iget-object v5, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v5, Lcom/android/server/job/JobSchedulerService;->mControllers:Ljava/util/List;

    invoke-interface {v5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/job/controllers/StateController;

    invoke-virtual {v5, v6}, Lcom/android/server/job/controllers/StateController;->onUserRemovedLocked(I)V

    .line 1528
    add-int/lit8 v0, v0, 0x1

    goto :goto_2c8

    .line 1531
    .end local v0    # "c":I
    :catchall_2e2
    move-exception v0

    goto :goto_327

    .line 1528
    .restart local v0    # "c":I
    :cond_2e4
    nop

    .line 1531
    .end local v0    # "c":I
    monitor-exit v7
    :try_end_2e6
    .catchall {:try_start_2b9 .. :try_end_2e6} :catchall_2e2

    .line 1532
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v0, v0, Lcom/android/server/job/JobSchedulerService;->mConcurrencyManager:Lcom/android/server/job/JobConcurrencyManager;

    invoke-virtual {v0, v6}, Lcom/android/server/job/JobConcurrencyManager;->onUserRemoved(I)V

    .line 1533
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v5

    monitor-enter v5

    .line 1534
    :try_start_2f4
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v0}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "u":I
    :goto_300
    if-ltz v0, :cond_321

    .line 1535
    iget-object v7, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v7}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v7

    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v7

    .line 1536
    .local v7, "uid":I
    invoke-static {v7}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v8

    if-ne v6, v8, :cond_31e

    .line 1537
    iget-object v8, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v8}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPermissionCache(Lcom/android/server/job/JobSchedulerService;)Landroid/util/SparseArray;

    move-result-object v8

    invoke-virtual {v8, v0}, Landroid/util/SparseArray;->removeAt(I)V

    goto :goto_31e

    .line 1540
    .end local v0    # "u":I
    .end local v7    # "uid":I
    :catchall_31c
    move-exception v0

    goto :goto_325

    .line 1534
    .restart local v0    # "u":I
    :cond_31e
    :goto_31e
    add-int/lit8 v0, v0, -0x1

    goto :goto_300

    :cond_321
    nop

    .line 1540
    .end local v0    # "u":I
    monitor-exit v5

    .line 1541
    .end local v6    # "userId":I
    goto/16 :goto_3cf

    .line 1540
    .restart local v6    # "userId":I
    :goto_325
    monitor-exit v5
    :try_end_326
    .catchall {:try_start_2f4 .. :try_end_326} :catchall_31c

    throw v0

    .line 1531
    :goto_327
    :try_start_327
    monitor-exit v7
    :try_end_328
    .catchall {:try_start_327 .. :try_end_328} :catchall_2e2

    throw v0

    .line 1541
    .end local v6    # "userId":I
    :cond_329
    const-string v0, "android.intent.action.QUERY_PACKAGE_RESTART"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_38b

    .line 1544
    if-eq v13, v5, :cond_3cf

    .line 1546
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v6, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v6

    .line 1547
    :try_start_338
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v0, v0, Lcom/android/server/job/JobSchedulerService;->mJobs:Lcom/android/server/job/JobStore;

    invoke-virtual {v0, v13}, Lcom/android/server/job/JobStore;->getJobsByUid(I)Landroid/util/ArraySet;

    move-result-object v0

    .line 1548
    .local v0, "jobsForUid":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/job/controllers/JobStatus;>;"
    monitor-exit v6
    :try_end_341
    .catchall {:try_start_338 .. :try_end_341} :catchall_388

    .line 1549
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    .local v6, "i":I
    :goto_347
    if-ltz v6, :cond_387

    .line 1550
    invoke-virtual {v0, v6}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/job/controllers/JobStatus;

    invoke-virtual {v7}, Lcom/android/server/job/controllers/JobStatus;->getSourcePackageName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_384

    .line 1551
    sget-boolean v7, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v7, :cond_380

    .line 1552
    const-string v7, "JobScheduler"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Restart query: package "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " at uid "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " has jobs"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v7, v8}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1555
    :cond_380
    invoke-virtual {v1, v5}, Landroid/content/BroadcastReceiver;->setResultCode(I)V

    .line 1556
    goto :goto_387

    .line 1549
    :cond_384
    add-int/lit8 v6, v6, -0x1

    goto :goto_347

    .line 1559
    .end local v0    # "jobsForUid":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/job/controllers/JobStatus;>;"
    .end local v6    # "i":I
    :cond_387
    :goto_387
    goto :goto_3cf

    .line 1548
    :catchall_388
    move-exception v0

    :try_start_389
    monitor-exit v6
    :try_end_38a
    .catchall {:try_start_389 .. :try_end_38a} :catchall_388

    throw v0

    .line 1560
    :cond_38b
    const-string v0, "android.intent.action.PACKAGE_RESTARTED"

    invoke-virtual {v0, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3cf

    .line 1562
    if-eq v13, v5, :cond_3cf

    .line 1563
    sget-boolean v0, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v0, :cond_3b7

    .line 1564
    const-string v0, "JobScheduler"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Removing jobs for pkg "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " at uid "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1566
    :cond_3b7
    iget-object v0, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v14, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v14

    .line 1571
    :try_start_3bc
    iget-object v5, v1, Lcom/android/server/job/JobSchedulerService$3;->this$0:Lcom/android/server/job/JobSchedulerService;

    const-string v12, "app force stopped"

    const/4 v8, 0x1

    const/4 v9, 0x0

    const/16 v10, 0xd

    const/4 v11, 0x0

    move-object v6, v4

    move v7, v13

    invoke-static/range {v5 .. v12}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mcancelJobsForPackageAndUidLocked(Lcom/android/server/job/JobSchedulerService;Ljava/lang/String;IZZIILjava/lang/String;)V

    .line 1576
    monitor-exit v14

    goto :goto_3cf

    :catchall_3cc
    move-exception v0

    monitor-exit v14
    :try_end_3ce
    .catchall {:try_start_3bc .. :try_end_3ce} :catchall_3cc

    throw v0

    .line 1579
    :cond_3cf
    :goto_3cf
    return-void
.end method
