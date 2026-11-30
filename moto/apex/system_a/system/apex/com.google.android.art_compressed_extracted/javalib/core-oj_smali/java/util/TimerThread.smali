.class Ljava/util/TimerThread;
.super Ljava/lang/Thread;
.source "Timer.java"


# instance fields
.field greylist-max-o newTasksMayBeScheduled:Z

.field private greylist-max-o queue:Ljava/util/TaskQueue;


# direct methods
.method constructor greylist-max-o <init>(Ljava/util/TaskQueue;)V
    .registers 3
    .param p1, "queue"    # Ljava/util/TaskQueue;

    .line 571
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 561
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljava/util/TimerThread;->newTasksMayBeScheduled:Z

    .line 572
    iput-object p1, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    .line 573
    return-void
.end method

.method private greylist-max-o mainLoop()V
    .registers 16

    .line 596
    nop

    :goto_1
    :try_start_1
    iget-object v0, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    monitor-enter v0
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_4} :catch_92

    .line 598
    :goto_4
    :try_start_4
    iget-object v1, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    invoke-virtual {v1}, Ljava/util/TaskQueue;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_19

    iget-boolean v1, p0, Ljava/util/TimerThread;->newTasksMayBeScheduled:Z

    if-eqz v1, :cond_19

    .line 599
    iget-object v1, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V

    goto :goto_4

    .line 632
    :catchall_16
    move-exception v1

    goto/16 :goto_97

    .line 600
    :cond_19
    iget-object v1, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    invoke-virtual {v1}, Ljava/util/TaskQueue;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_23

    .line 601
    monitor-exit v0

    .line 638
    return-void

    .line 605
    :cond_23
    iget-object v1, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    invoke-virtual {v1}, Ljava/util/TaskQueue;->getMin()Ljava/util/TimerTask;

    move-result-object v1

    .line 606
    .local v1, "task":Ljava/util/TimerTask;
    iget-object v2, v1, Ljava/util/TimerTask;->lock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_2c
    .catchall {:try_start_4 .. :try_end_2c} :catchall_16

    .line 607
    :try_start_2c
    iget v3, v1, Ljava/util/TimerTask;->state:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_3b

    .line 608
    iget-object v3, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    invoke-virtual {v3}, Ljava/util/TaskQueue;->removeMin()V

    .line 609
    monitor-exit v2
    :try_end_37
    .catchall {:try_start_2c .. :try_end_37} :catchall_39

    :try_start_37
    monitor-exit v0
    :try_end_38
    .catchall {:try_start_37 .. :try_end_38} :catchall_16

    goto :goto_1

    .line 629
    :catchall_39
    move-exception v3

    goto :goto_95

    .line 611
    :cond_3b
    :try_start_3b
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 612
    .local v3, "now":J
    iget-wide v5, v1, Ljava/util/TimerTask;->nextExecutionTime:J

    .line 613
    .local v5, "execTime":J
    cmp-long v7, v5, v3

    if-gtz v7, :cond_47

    const/4 v7, 0x1

    goto :goto_48

    :cond_47
    const/4 v7, 0x0

    :goto_48
    move v8, v7

    .local v8, "taskFired":Z
    if-eqz v7, :cond_81

    .line 614
    iget-wide v9, v1, Ljava/util/TimerTask;->period:J

    .line 615
    .local v9, "p":J
    const-wide/16 v11, 0x0

    cmp-long v7, v9, v11

    if-nez v7, :cond_5c

    .line 616
    iget-object v7, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    invoke-virtual {v7}, Ljava/util/TaskQueue;->removeMin()V

    .line 617
    const/4 v7, 0x2

    iput v7, v1, Ljava/util/TimerTask;->state:I

    goto :goto_81

    .line 618
    :cond_5c
    cmp-long v7, v9, v11

    if-gez v7, :cond_68

    .line 619
    iget-object v7, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    sub-long v11, v3, v9

    invoke-virtual {v7, v11, v12}, Ljava/util/TaskQueue;->rescheduleMin(J)V

    goto :goto_81

    .line 621
    :cond_68
    add-long v11, v5, v9

    .line 622
    .local v11, "newTime":J
    invoke-static {}, Ljava/util/Timer;->skipMultipleMissedPeriodicTasks()Z

    move-result v7

    if-eqz v7, :cond_7c

    sub-long v13, v3, v9

    cmp-long v7, v11, v13

    if-gez v7, :cond_7c

    .line 624
    sub-long v13, v3, v5

    add-long/2addr v13, v9

    rem-long/2addr v13, v9

    add-long v11, v3, v13

    .line 626
    :cond_7c
    iget-object v7, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    invoke-virtual {v7, v11, v12}, Ljava/util/TaskQueue;->rescheduleMin(J)V

    .line 629
    .end local v9    # "p":J
    .end local v11    # "newTime":J
    :cond_81
    :goto_81
    monitor-exit v2
    :try_end_82
    .catchall {:try_start_3b .. :try_end_82} :catchall_39

    .line 630
    if-nez v8, :cond_8b

    .line 631
    :try_start_84
    iget-object v2, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    sub-long v9, v5, v3

    invoke-virtual {v2, v9, v10}, Ljava/lang/Object;->wait(J)V

    .line 632
    .end local v3    # "now":J
    .end local v5    # "execTime":J
    :cond_8b
    monitor-exit v0
    :try_end_8c
    .catchall {:try_start_84 .. :try_end_8c} :catchall_16

    .line 633
    if-eqz v8, :cond_93

    .line 634
    :try_start_8e
    invoke-virtual {v1}, Ljava/util/TimerTask;->run()V
    :try_end_91
    .catch Ljava/lang/InterruptedException; {:try_start_8e .. :try_end_91} :catch_92

    goto :goto_93

    .line 635
    .end local v1    # "task":Ljava/util/TimerTask;
    .end local v8    # "taskFired":Z
    :catch_92
    move-exception v0

    .line 636
    :cond_93
    :goto_93
    goto/16 :goto_1

    .line 629
    .restart local v1    # "task":Ljava/util/TimerTask;
    :goto_95
    :try_start_95
    monitor-exit v2
    :try_end_96
    .catchall {:try_start_95 .. :try_end_96} :catchall_39

    .end local p0    # "this":Ljava/util/TimerThread;
    :try_start_96
    throw v3

    .line 632
    .end local v1    # "task":Ljava/util/TimerTask;
    .restart local p0    # "this":Ljava/util/TimerThread;
    :goto_97
    monitor-exit v0
    :try_end_98
    .catchall {:try_start_96 .. :try_end_98} :catchall_16

    .end local p0    # "this":Ljava/util/TimerThread;
    :try_start_98
    throw v1
    :try_end_99
    .catch Ljava/lang/InterruptedException; {:try_start_98 .. :try_end_99} :catch_92
.end method


# virtual methods
.method public whitelist test-api run()V
    .registers 4

    .line 577
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0}, Ljava/util/TimerThread;->mainLoop()V
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_14

    .line 580
    iget-object v1, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    monitor-enter v1

    .line 581
    :try_start_7
    iput-boolean v0, p0, Ljava/util/TimerThread;->newTasksMayBeScheduled:Z

    .line 582
    iget-object v0, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    invoke-virtual {v0}, Ljava/util/TaskQueue;->clear()V

    .line 583
    monitor-exit v1

    .line 584
    nop

    .line 585
    return-void

    .line 583
    :catchall_11
    move-exception v0

    monitor-exit v1
    :try_end_13
    .catchall {:try_start_7 .. :try_end_13} :catchall_11

    throw v0

    .line 580
    :catchall_14
    move-exception v1

    iget-object v2, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    monitor-enter v2

    .line 581
    :try_start_18
    iput-boolean v0, p0, Ljava/util/TimerThread;->newTasksMayBeScheduled:Z

    .line 582
    iget-object v0, p0, Ljava/util/TimerThread;->queue:Ljava/util/TaskQueue;

    invoke-virtual {v0}, Ljava/util/TaskQueue;->clear()V

    .line 583
    monitor-exit v2
    :try_end_20
    .catchall {:try_start_18 .. :try_end_20} :catchall_21

    .line 584
    throw v1

    .line 583
    :catchall_21
    move-exception v0

    :try_start_22
    monitor-exit v2
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    throw v0
.end method
