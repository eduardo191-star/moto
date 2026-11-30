.class Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;
.super Ljava/lang/Object;
.source "BatteryExternalStatsWorker.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/power/stats/BatteryExternalStatsWorker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;


# direct methods
.method constructor <init>(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)V
    .registers 2
    .param p1, "this$0"    # Lcom/android/server/power/stats/BatteryExternalStatsWorker;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 450
    iput-object p1, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 13

    .line 461
    iget-object v0, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    monitor-enter v0

    .line 462
    :try_start_3
    iget-object v1, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v1}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmUpdateFlags(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)I

    move-result v1

    .line 463
    .local v1, "updateFlags":I
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmCurrentReason(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)Ljava/lang/String;

    move-result-object v3

    .line 464
    .local v3, "reason":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmOnBattery(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)Z

    move-result v5

    .line 465
    .local v5, "onBattery":Z
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmOnBatteryScreenOff(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)Z

    move-result v6

    .line 466
    .local v6, "onBatteryScreenOff":Z
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmScreenState(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)I

    move-result v7

    .line 467
    .local v7, "screenState":I
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmPerDisplayScreenStates(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)[I

    move-result-object v8

    .line 468
    .local v8, "displayScreenStates":[I
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmUseLatestStates(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)Z

    move-result v9

    .line 469
    .local v9, "useLatestStates":Z
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fputmUpdateFlags(Lcom/android/server/power/stats/BatteryExternalStatsWorker;I)V

    .line 470
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    const/4 v4, 0x0

    invoke-static {v2, v4}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fputmCurrentReason(Lcom/android/server/power/stats/BatteryExternalStatsWorker;Ljava/lang/String;)V

    .line 471
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v2, v4}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fputmCurrentFuture(Lcom/android/server/power/stats/BatteryExternalStatsWorker;Ljava/util/concurrent/Future;)V

    .line 472
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    const/4 v4, 0x1

    invoke-static {v2, v4}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fputmUseLatestStates(Lcom/android/server/power/stats/BatteryExternalStatsWorker;Z)V

    .line 473
    and-int/lit8 v2, v1, 0x7f

    const/16 v10, 0x7f

    if-ne v2, v10, :cond_53

    .line 474
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$mcancelSyncDueToBatteryLevelChangeLocked(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)V

    goto :goto_53

    .line 482
    .end local v1    # "updateFlags":I
    .end local v3    # "reason":Ljava/lang/String;
    .end local v5    # "onBattery":Z
    .end local v6    # "onBatteryScreenOff":Z
    .end local v7    # "screenState":I
    .end local v8    # "displayScreenStates":[I
    .end local v9    # "useLatestStates":Z
    :catchall_50
    move-exception v1

    goto/16 :goto_d4

    .line 476
    .restart local v1    # "updateFlags":I
    .restart local v3    # "reason":Ljava/lang/String;
    .restart local v5    # "onBattery":Z
    .restart local v6    # "onBatteryScreenOff":Z
    .restart local v7    # "screenState":I
    .restart local v8    # "displayScreenStates":[I
    .restart local v9    # "useLatestStates":Z
    :cond_53
    :goto_53
    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_5c

    .line 477
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-virtual {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->cancelCpuSyncDueToWakelockChange()V

    .line 479
    :cond_5c
    and-int/lit8 v2, v1, 0xe

    const/16 v4, 0xe

    if-ne v2, v4, :cond_67

    .line 480
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-virtual {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->cancelSyncDueToProcessStateChange()V

    .line 482
    :cond_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_3 .. :try_end_68} :catchall_50

    .line 485
    :try_start_68
    iget-object v0, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v0}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmWorkerLock(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0
    :try_end_6f
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_6f} :catch_85

    .line 490
    :try_start_6f
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    move v4, v1

    invoke-static/range {v2 .. v9}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$mupdateExternalStatsLocked(Lcom/android/server/power/stats/BatteryExternalStatsWorker;Ljava/lang/String;IZZI[IZ)V
    :try_end_75
    .catchall {:try_start_6f .. :try_end_75} :catchall_9e

    .line 497
    nop

    .line 498
    :try_start_76
    monitor-exit v0
    :try_end_77
    .catchall {:try_start_76 .. :try_end_77} :catchall_9c

    .line 500
    and-int/lit8 v0, v1, 0x1

    if-eqz v0, :cond_87

    .line 501
    :try_start_7b
    iget-object v0, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v0}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmStats(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)Lcom/android/server/power/stats/BatteryStatsImpl;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/power/stats/BatteryStatsImpl;->updateCpuTimesForAllUids()V

    goto :goto_87

    .line 508
    :catch_85
    move-exception v0

    goto :goto_a3

    .line 505
    :cond_87
    :goto_87
    iget-object v0, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v0}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmStats(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)Lcom/android/server/power/stats/BatteryStatsImpl;

    move-result-object v0

    monitor-enter v0
    :try_end_8e
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_8e} :catch_85

    .line 506
    :try_start_8e
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {v2}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fgetmStats(Lcom/android/server/power/stats/BatteryExternalStatsWorker;)Lcom/android/server/power/stats/BatteryStatsImpl;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/power/stats/BatteryStatsImpl;->clearPendingRemovedUidsLocked()V

    .line 507
    monitor-exit v0

    .line 510
    goto :goto_ab

    .line 507
    :catchall_99
    move-exception v2

    monitor-exit v0
    :try_end_9b
    .catchall {:try_start_8e .. :try_end_9b} :catchall_99

    .end local v1    # "updateFlags":I
    .end local v3    # "reason":Ljava/lang/String;
    .end local v5    # "onBattery":Z
    .end local v6    # "onBatteryScreenOff":Z
    .end local v7    # "screenState":I
    .end local v8    # "displayScreenStates":[I
    .end local v9    # "useLatestStates":Z
    .end local p0    # "this":Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;
    :try_start_9b
    throw v2
    :try_end_9c
    .catch Ljava/lang/Exception; {:try_start_9b .. :try_end_9c} :catch_85

    .line 498
    .restart local v1    # "updateFlags":I
    .restart local v3    # "reason":Ljava/lang/String;
    .restart local v5    # "onBattery":Z
    .restart local v6    # "onBatteryScreenOff":Z
    .restart local v7    # "screenState":I
    .restart local v8    # "displayScreenStates":[I
    .restart local v9    # "useLatestStates":Z
    .restart local p0    # "this":Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;
    :catchall_9c
    move-exception v2

    goto :goto_a1

    .line 494
    :catchall_9e
    move-exception v2

    .line 497
    nop

    .end local v1    # "updateFlags":I
    .end local v3    # "reason":Ljava/lang/String;
    .end local v5    # "onBattery":Z
    .end local v6    # "onBatteryScreenOff":Z
    .end local v7    # "screenState":I
    .end local v8    # "displayScreenStates":[I
    .end local v9    # "useLatestStates":Z
    .end local p0    # "this":Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;
    :try_start_a0
    throw v2

    .line 498
    .restart local v1    # "updateFlags":I
    .restart local v3    # "reason":Ljava/lang/String;
    .restart local v5    # "onBattery":Z
    .restart local v6    # "onBatteryScreenOff":Z
    .restart local v7    # "screenState":I
    .restart local v8    # "displayScreenStates":[I
    .restart local v9    # "useLatestStates":Z
    .restart local p0    # "this":Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;
    :goto_a1
    monitor-exit v0
    :try_end_a2
    .catchall {:try_start_a0 .. :try_end_a2} :catchall_9c

    .end local v1    # "updateFlags":I
    .end local v3    # "reason":Ljava/lang/String;
    .end local v5    # "onBattery":Z
    .end local v6    # "onBatteryScreenOff":Z
    .end local v7    # "screenState":I
    .end local v8    # "displayScreenStates":[I
    .end local v9    # "useLatestStates":Z
    .end local p0    # "this":Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;
    :try_start_a2
    throw v2
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_a3} :catch_85

    .line 508
    .restart local v1    # "updateFlags":I
    .restart local v3    # "reason":Ljava/lang/String;
    .restart local v5    # "onBattery":Z
    .restart local v6    # "onBatteryScreenOff":Z
    .restart local v7    # "screenState":I
    .restart local v8    # "displayScreenStates":[I
    .restart local v9    # "useLatestStates":Z
    .restart local p0    # "this":Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;
    :goto_a3
    nop

    .line 509
    .local v0, "e":Ljava/lang/Exception;
    const-string v2, "BatteryExternalStatsWorker"

    const-string v4, "Error updating external stats: "

    invoke-static {v2, v4, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 512
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_ab
    and-int/lit16 v0, v1, 0x80

    if-eqz v0, :cond_be

    .line 513
    iget-object v0, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    monitor-enter v0

    .line 514
    :try_start_b2
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    const-wide/16 v10, 0x0

    invoke-static {v2, v10, v11}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fputmLastCollectionTimeStamp(Lcom/android/server/power/stats/BatteryExternalStatsWorker;J)V

    .line 515
    monitor-exit v0

    goto :goto_d3

    :catchall_bb
    move-exception v2

    monitor-exit v0
    :try_end_bd
    .catchall {:try_start_b2 .. :try_end_bd} :catchall_bb

    throw v2

    .line 516
    :cond_be
    and-int/lit8 v0, v1, 0x7f

    if-ne v0, v10, :cond_d3

    .line 517
    iget-object v0, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    monitor-enter v0

    .line 518
    :try_start_c5
    iget-object v2, p0, Lcom/android/server/power/stats/BatteryExternalStatsWorker$1;->this$0:Lcom/android/server/power/stats/BatteryExternalStatsWorker;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v10

    invoke-static {v2, v10, v11}, Lcom/android/server/power/stats/BatteryExternalStatsWorker;->-$$Nest$fputmLastCollectionTimeStamp(Lcom/android/server/power/stats/BatteryExternalStatsWorker;J)V

    .line 519
    monitor-exit v0

    goto :goto_d3

    :catchall_d0
    move-exception v2

    monitor-exit v0
    :try_end_d2
    .catchall {:try_start_c5 .. :try_end_d2} :catchall_d0

    throw v2

    .line 521
    :cond_d3
    :goto_d3
    return-void

    .line 482
    .end local v1    # "updateFlags":I
    .end local v3    # "reason":Ljava/lang/String;
    .end local v5    # "onBattery":Z
    .end local v6    # "onBatteryScreenOff":Z
    .end local v7    # "screenState":I
    .end local v8    # "displayScreenStates":[I
    .end local v9    # "useLatestStates":Z
    :goto_d4
    :try_start_d4
    monitor-exit v0
    :try_end_d5
    .catchall {:try_start_d4 .. :try_end_d5} :catchall_50

    throw v1
.end method
