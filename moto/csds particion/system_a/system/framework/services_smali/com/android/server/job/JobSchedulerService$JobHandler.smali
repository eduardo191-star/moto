.class final Lcom/android/server/job/JobSchedulerService$JobHandler;
.super Landroid/os/Handler;
.source "JobSchedulerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/job/JobSchedulerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "JobHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/job/JobSchedulerService;


# direct methods
.method public constructor <init>(Lcom/android/server/job/JobSchedulerService;Landroid/os/Looper;)V
    .registers 3
    .param p2, "looper"    # Landroid/os/Looper;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 3378
    iput-object p1, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    .line 3379
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 3380
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .registers 12
    .param p1, "message"    # Landroid/os/Message;

    .line 3384
    iget-object v0, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v0, v0, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3385
    :try_start_5
    iget-object v1, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-boolean v1, v1, Lcom/android/server/job/JobSchedulerService;->mReadyToRock:Z

    if-nez v1, :cond_10

    .line 3386
    monitor-exit v0

    return-void

    .line 3537
    :catchall_d
    move-exception v1

    goto/16 :goto_1d1

    .line 3388
    :cond_10
    iget v1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_1d4

    goto/16 :goto_1ca

    .line 3517
    :pswitch_19
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 3518
    .local v1, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v4, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v4, Lcom/android/server/job/JobServiceContext;

    .line 3519
    .local v4, "context":Lcom/android/server/job/JobServiceContext;
    iget-object v5, v1, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v5, Lcom/android/server/job/controllers/JobStatus;

    .line 3520
    .local v5, "jobStatus":Lcom/android/server/job/controllers/JobStatus;
    invoke-virtual {v5}, Lcom/android/server/job/controllers/JobStatus;->getUserVisibleJobSummary()Landroid/app/job/UserVisibleJobSummary;

    move-result-object v6

    .line 3521
    .local v6, "summary":Landroid/app/job/UserVisibleJobSummary;
    iget v7, v1, Lcom/android/internal/os/SomeArgs;->argi1:I

    if-ne v7, v3, :cond_2e

    move v2, v3

    .line 3522
    .local v2, "isRunning":Z
    :cond_2e
    iget-object v7, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v7}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmUserVisibleJobObservers(Lcom/android/server/job/JobSchedulerService;)Landroid/os/RemoteCallbackList;

    move-result-object v7

    invoke-virtual {v7}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v7
    :try_end_38
    .catchall {:try_start_5 .. :try_end_38} :catchall_d

    sub-int/2addr v7, v3

    .local v7, "i":I
    :goto_39
    if-ltz v7, :cond_4f

    .line 3524
    :try_start_3b
    iget-object v3, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v3}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmUserVisibleJobObservers(Lcom/android/server/job/JobSchedulerService;)Landroid/os/RemoteCallbackList;

    move-result-object v3

    invoke-virtual {v3, v7}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v3

    check-cast v3, Landroid/app/job/IUserVisibleJobObserver;

    .line 3525
    invoke-interface {v3, v6, v2}, Landroid/app/job/IUserVisibleJobObserver;->onUserVisibleJobStateChanged(Landroid/app/job/UserVisibleJobSummary;Z)V
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_3b .. :try_end_4a} :catch_4b
    .catchall {:try_start_3b .. :try_end_4a} :catchall_d

    .line 3529
    goto :goto_4c

    .line 3526
    :catch_4b
    move-exception v3

    .line 3522
    :goto_4c
    add-int/lit8 v7, v7, -0x1

    goto :goto_39

    :cond_4f
    nop

    .line 3531
    .end local v7    # "i":I
    :try_start_50
    iget-object v3, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v3}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmUserVisibleJobObservers(Lcom/android/server/job/JobSchedulerService;)Landroid/os/RemoteCallbackList;

    move-result-object v3

    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 3532
    invoke-virtual {v1}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 3533
    goto/16 :goto_1ca

    .line 3491
    .end local v1    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v2    # "isRunning":Z
    .end local v4    # "context":Lcom/android/server/job/JobServiceContext;
    .end local v5    # "jobStatus":Lcom/android/server/job/controllers/JobStatus;
    .end local v6    # "summary":Landroid/app/job/UserVisibleJobSummary;
    :pswitch_5e
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Landroid/app/job/IUserVisibleJobObserver;

    .line 3493
    .local v1, "observer":Landroid/app/job/IUserVisibleJobObserver;
    iget-object v2, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v2, v2, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_67
    .catchall {:try_start_50 .. :try_end_67} :catchall_d

    .line 3494
    :try_start_67
    iget-object v4, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v4, v4, Lcom/android/server/job/JobSchedulerService;->mConcurrencyManager:Lcom/android/server/job/JobConcurrencyManager;

    iget-object v4, v4, Lcom/android/server/job/JobConcurrencyManager;->mActiveServices:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v3

    .local v4, "i":I
    :goto_72
    if-ltz v4, :cond_9d

    .line 3496
    iget-object v5, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v5, v5, Lcom/android/server/job/JobSchedulerService;->mConcurrencyManager:Lcom/android/server/job/JobConcurrencyManager;

    iget-object v5, v5, Lcom/android/server/job/JobConcurrencyManager;->mActiveServices:Ljava/util/List;

    .line 3497
    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/job/JobServiceContext;

    .line 3498
    .local v5, "context":Lcom/android/server/job/JobServiceContext;
    invoke-virtual {v5}, Lcom/android/server/job/JobServiceContext;->getRunningJobLocked()Lcom/android/server/job/controllers/JobStatus;

    move-result-object v6

    .line 3499
    .local v6, "jobStatus":Lcom/android/server/job/controllers/JobStatus;
    if-eqz v6, :cond_9a

    invoke-virtual {v6}, Lcom/android/server/job/controllers/JobStatus;->isUserVisibleJob()Z

    move-result v7
    :try_end_8a
    .catchall {:try_start_67 .. :try_end_8a} :catchall_95

    if-eqz v7, :cond_9a

    .line 3501
    nop

    .line 3502
    :try_start_8d
    invoke-virtual {v6}, Lcom/android/server/job/controllers/JobStatus;->getUserVisibleJobSummary()Landroid/app/job/UserVisibleJobSummary;

    move-result-object v7

    .line 3501
    invoke-interface {v1, v7, v3}, Landroid/app/job/IUserVisibleJobObserver;->onUserVisibleJobStateChanged(Landroid/app/job/UserVisibleJobSummary;Z)V
    :try_end_94
    .catch Landroid/os/RemoteException; {:try_start_8d .. :try_end_94} :catch_97
    .catchall {:try_start_8d .. :try_end_94} :catchall_95

    .line 3509
    goto :goto_9a

    .line 3512
    .end local v4    # "i":I
    .end local v5    # "context":Lcom/android/server/job/JobServiceContext;
    .end local v6    # "jobStatus":Lcom/android/server/job/controllers/JobStatus;
    :catchall_95
    move-exception v3

    goto :goto_a0

    .line 3504
    .restart local v4    # "i":I
    .restart local v5    # "context":Lcom/android/server/job/JobServiceContext;
    .restart local v6    # "jobStatus":Lcom/android/server/job/controllers/JobStatus;
    :catch_97
    move-exception v3

    nop

    .line 3508
    .local v3, "e":Landroid/os/RemoteException;
    goto :goto_9d

    .line 3495
    .end local v3    # "e":Landroid/os/RemoteException;
    .end local v5    # "context":Lcom/android/server/job/JobServiceContext;
    .end local v6    # "jobStatus":Lcom/android/server/job/controllers/JobStatus;
    :cond_9a
    :goto_9a
    add-int/lit8 v4, v4, -0x1

    goto :goto_72

    .line 3512
    .end local v4    # "i":I
    :cond_9d
    :goto_9d
    :try_start_9d
    monitor-exit v2

    .line 3513
    goto/16 :goto_1ca

    .line 3512
    :goto_a0
    monitor-exit v2
    :try_end_a1
    .catchall {:try_start_9d .. :try_end_a1} :catchall_95

    .end local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .end local p1    # "message":Landroid/os/Message;
    :try_start_a1
    throw v3

    .line 3481
    .end local v1    # "observer":Landroid/app/job/IUserVisibleJobObserver;
    .restart local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .restart local p1    # "message":Landroid/os/Message;
    :pswitch_a2
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 3482
    .local v1, "args":Lcom/android/internal/os/SomeArgs;
    iget-object v2, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v2, v2, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_ab
    .catchall {:try_start_a1 .. :try_end_ab} :catchall_d

    .line 3483
    :try_start_ab
    iget-object v3, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget v4, v1, Lcom/android/internal/os/SomeArgs;->argi1:I

    iget-object v5, v1, Lcom/android/internal/os/SomeArgs;->arg1:Ljava/lang/Object;

    check-cast v5, Ljava/lang/String;

    iget-object v6, v1, Lcom/android/internal/os/SomeArgs;->arg2:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static {v3, v4, v5, v6}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mupdateMediaBackupExemptionLocked(Lcom/android/server/job/JobSchedulerService;ILjava/lang/String;Ljava/lang/String;)V

    .line 3485
    monitor-exit v2
    :try_end_bb
    .catchall {:try_start_ab .. :try_end_bb} :catchall_c0

    .line 3486
    :try_start_bb
    invoke-virtual {v1}, Lcom/android/internal/os/SomeArgs;->recycle()V
    :try_end_be
    .catchall {:try_start_bb .. :try_end_be} :catchall_d

    .line 3487
    goto/16 :goto_1ca

    .line 3485
    :catchall_c0
    move-exception v3

    :try_start_c1
    monitor-exit v2
    :try_end_c2
    .catchall {:try_start_c1 .. :try_end_c2} :catchall_c0

    .end local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .end local p1    # "message":Landroid/os/Message;
    :try_start_c2
    throw v3

    .line 3420
    .end local v1    # "args":Lcom/android/internal/os/SomeArgs;
    .restart local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .restart local p1    # "message":Landroid/os/Message;
    :pswitch_c3
    sget-boolean v1, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v1, :cond_ce

    .line 3421
    const-string v1, "JobScheduler"

    const-string v2, "MSG_CHECK_CHANGED_JOB_LIST"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3423
    :cond_ce
    iget-object v1, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v1}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mcheckChangedJobListLocked(Lcom/android/server/job/JobSchedulerService;)V

    .line 3424
    goto/16 :goto_1ca

    .line 3465
    :pswitch_d5
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 3466
    .local v1, "uid":I
    iget v4, p1, Landroid/os/Message;->arg2:I

    if-eqz v4, :cond_dc

    goto :goto_dd

    :cond_dc
    move v3, v2

    .line 3467
    .local v3, "disabled":Z
    :goto_dd
    if-eqz v3, :cond_eb

    .line 3468
    iget-object v4, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    const-string v9, "app uid idle"

    const/4 v6, 0x1

    const/16 v7, 0xb

    const/4 v8, 0x1

    move v5, v1

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/job/JobSchedulerService;->cancelJobsForUid(IZIILjava/lang/String;)Z

    .line 3474
    :cond_eb
    iget-object v4, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v4, v4, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_f0
    .catchall {:try_start_c2 .. :try_end_f0} :catchall_d

    .line 3475
    :try_start_f0
    iget-object v5, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v5}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmDeviceIdleJobsController(Lcom/android/server/job/JobSchedulerService;)Lcom/android/server/job/controllers/DeviceIdleJobsController;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Lcom/android/server/job/controllers/DeviceIdleJobsController;->setUidActiveLocked(IZ)V

    .line 3476
    monitor-exit v4

    .line 3477
    goto/16 :goto_1ca

    .line 3476
    :catchall_fc
    move-exception v2

    monitor-exit v4
    :try_end_fe
    .catchall {:try_start_f0 .. :try_end_fe} :catchall_fc

    .end local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .end local p1    # "message":Landroid/os/Message;
    :try_start_fe
    throw v2

    .line 3458
    .end local v1    # "uid":I
    .end local v3    # "disabled":Z
    .restart local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .restart local p1    # "message":Landroid/os/Message;
    :pswitch_ff
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 3459
    .restart local v1    # "uid":I
    iget-object v2, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v2, v2, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_106
    .catchall {:try_start_fe .. :try_end_106} :catchall_d

    .line 3460
    :try_start_106
    iget-object v4, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v4}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmDeviceIdleJobsController(Lcom/android/server/job/JobSchedulerService;)Lcom/android/server/job/controllers/DeviceIdleJobsController;

    move-result-object v4

    invoke-virtual {v4, v1, v3}, Lcom/android/server/job/controllers/DeviceIdleJobsController;->setUidActiveLocked(IZ)V

    .line 3461
    monitor-exit v2

    .line 3462
    goto/16 :goto_1ca

    .line 3461
    :catchall_112
    move-exception v3

    monitor-exit v2
    :try_end_114
    .catchall {:try_start_106 .. :try_end_114} :catchall_112

    .end local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .end local p1    # "message":Landroid/os/Message;
    :try_start_114
    throw v3

    .line 3441
    .end local v1    # "uid":I
    .restart local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .restart local p1    # "message":Landroid/os/Message;
    :pswitch_115
    iget v1, p1, Landroid/os/Message;->arg1:I

    .line 3442
    .restart local v1    # "uid":I
    iget v4, p1, Landroid/os/Message;->arg2:I

    if-eqz v4, :cond_11c

    goto :goto_11d

    :cond_11c
    move v3, v2

    .line 3443
    .restart local v3    # "disabled":Z
    :goto_11d
    iget-object v4, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    const/16 v5, 0x13

    invoke-virtual {v4, v1, v5, v2}, Lcom/android/server/job/JobSchedulerService;->updateUidState(III)V

    .line 3445
    if-eqz v3, :cond_133

    .line 3446
    iget-object v4, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    const-string/jumbo v9, "uid gone"

    const/4 v6, 0x1

    const/16 v7, 0xb

    const/4 v8, 0x1

    move v5, v1

    invoke-virtual/range {v4 .. v9}, Lcom/android/server/job/JobSchedulerService;->cancelJobsForUid(IZIILjava/lang/String;)Z

    .line 3452
    :cond_133
    iget-object v4, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v4, v4, Lcom/android/server/job/JobSchedulerService;->mLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_138
    .catchall {:try_start_114 .. :try_end_138} :catchall_d

    .line 3453
    :try_start_138
    iget-object v5, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v5}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmDeviceIdleJobsController(Lcom/android/server/job/JobSchedulerService;)Lcom/android/server/job/controllers/DeviceIdleJobsController;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Lcom/android/server/job/controllers/DeviceIdleJobsController;->setUidActiveLocked(IZ)V

    .line 3454
    monitor-exit v4

    .line 3455
    goto/16 :goto_1ca

    .line 3454
    :catchall_144
    move-exception v2

    monitor-exit v4
    :try_end_146
    .catchall {:try_start_138 .. :try_end_146} :catchall_144

    .end local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .end local p1    # "message":Landroid/os/Message;
    :try_start_146
    throw v2

    .line 3432
    .end local v1    # "uid":I
    .end local v3    # "disabled":Z
    .restart local p0    # "this":Lcom/android/server/job/JobSchedulerService$JobHandler;
    .restart local p1    # "message":Landroid/os/Message;
    :pswitch_147
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/internal/os/SomeArgs;

    .line 3433
    .local v1, "args":Lcom/android/internal/os/SomeArgs;
    iget v2, v1, Lcom/android/internal/os/SomeArgs;->argi1:I

    .line 3434
    .local v2, "uid":I
    iget v3, v1, Lcom/android/internal/os/SomeArgs;->argi2:I

    .line 3435
    .local v3, "procState":I
    iget v4, v1, Lcom/android/internal/os/SomeArgs;->argi3:I

    .line 3436
    .local v4, "capabilities":I
    iget-object v5, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-virtual {v5, v2, v3, v4}, Lcom/android/server/job/JobSchedulerService;->updateUidState(III)V

    .line 3437
    invoke-virtual {v1}, Lcom/android/internal/os/SomeArgs;->recycle()V

    .line 3438
    goto/16 :goto_1ca

    .line 3414
    .end local v1    # "args":Lcom/android/internal/os/SomeArgs;
    .end local v2    # "uid":I
    .end local v3    # "procState":I
    .end local v4    # "capabilities":I
    :pswitch_15b
    sget-boolean v1, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v1, :cond_166

    .line 3415
    const-string v1, "JobScheduler"

    const-string v2, "MSG_CHECK_JOB_GREEDY"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3417
    :cond_166
    iget-object v1, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v1}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mqueueReadyJobsForExecutionLocked(Lcom/android/server/job/JobSchedulerService;)V

    .line 3418
    goto :goto_1ca

    .line 3426
    :pswitch_16c
    iget-object v2, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v1

    check-cast v3, Lcom/android/server/job/controllers/JobStatus;

    iget v5, p1, Landroid/os/Message;->arg1:I

    const-string v7, "app no longer allowed to run"

    const/4 v4, 0x0

    const/4 v6, 0x1

    invoke-static/range {v2 .. v7}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mcancelJobImplLocked(Lcom/android/server/job/JobSchedulerService;Lcom/android/server/job/controllers/JobStatus;Lcom/android/server/job/controllers/JobStatus;IILjava/lang/String;)V

    .line 3429
    goto :goto_1ca

    .line 3402
    :pswitch_17d
    sget-boolean v1, Lcom/android/server/job/JobSchedulerService;->DEBUG:Z

    if-eqz v1, :cond_188

    .line 3403
    const-string v1, "JobScheduler"

    const-string v2, "MSG_CHECK_JOB"

    invoke-static {v1, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3405
    :cond_188
    iget-object v1, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-boolean v1, v1, Lcom/android/server/job/JobSchedulerService;->mReportedActive:Z

    if-eqz v1, :cond_194

    .line 3407
    iget-object v1, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v1}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mqueueReadyJobsForExecutionLocked(Lcom/android/server/job/JobSchedulerService;)V

    goto :goto_1ca

    .line 3410
    :cond_194
    iget-object v1, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v1}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$mmaybeQueueReadyJobsForExecutionLocked(Lcom/android/server/job/JobSchedulerService;)V

    .line 3412
    goto :goto_1ca

    .line 3390
    :pswitch_19a
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v1, Lcom/android/server/job/controllers/JobStatus;

    .line 3391
    .local v1, "js":Lcom/android/server/job/controllers/JobStatus;
    if-eqz v1, :cond_1c2

    .line 3392
    iget-object v2, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-virtual {v2, v1}, Lcom/android/server/job/JobSchedulerService;->isReadyToBeExecutedLocked(Lcom/android/server/job/controllers/JobStatus;)Z

    move-result v2

    if-eqz v2, :cond_1b8

    .line 3393
    iget-object v2, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    iget-object v2, v2, Lcom/android/server/job/JobSchedulerService;->mJobPackageTracker:Lcom/android/server/job/JobPackageTracker;

    invoke-virtual {v2, v1}, Lcom/android/server/job/JobPackageTracker;->notePending(Lcom/android/server/job/controllers/JobStatus;)V

    .line 3394
    iget-object v2, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v2}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmPendingJobQueue(Lcom/android/server/job/JobSchedulerService;)Lcom/android/server/job/PendingJobQueue;

    move-result-object v2

    invoke-virtual {v2, v1}, Lcom/android/server/job/PendingJobQueue;->add(Lcom/android/server/job/controllers/JobStatus;)V

    .line 3396
    :cond_1b8
    iget-object v2, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-static {v2}, Lcom/android/server/job/JobSchedulerService;->-$$Nest$fgetmChangedJobList(Lcom/android/server/job/JobSchedulerService;)Landroid/util/ArraySet;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    goto :goto_1c9

    .line 3398
    :cond_1c2
    const-string v2, "JobScheduler"

    const-string v3, "Given null job to check individually"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3400
    .end local v1    # "js":Lcom/android/server/job/controllers/JobStatus;
    :goto_1c9
    nop

    .line 3536
    :goto_1ca
    iget-object v1, p0, Lcom/android/server/job/JobSchedulerService$JobHandler;->this$0:Lcom/android/server/job/JobSchedulerService;

    invoke-virtual {v1}, Lcom/android/server/job/JobSchedulerService;->maybeRunPendingJobsLocked()V

    .line 3537
    monitor-exit v0

    .line 3538
    return-void

    .line 3537
    :goto_1d1
    monitor-exit v0
    :try_end_1d2
    .catchall {:try_start_146 .. :try_end_1d2} :catchall_d

    throw v1

    nop

    :pswitch_data_1d4
    .packed-switch 0x0
        :pswitch_19a
        :pswitch_17d
        :pswitch_16c
        :pswitch_15b
        :pswitch_147
        :pswitch_115
        :pswitch_ff
        :pswitch_d5
        :pswitch_c3
        :pswitch_a2
        :pswitch_5e
        :pswitch_19
    .end packed-switch
.end method
