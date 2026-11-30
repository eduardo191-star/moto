.class Lcom/android/server/alarm/AlarmManagerService$AlarmThread;
.super Ljava/lang/Thread;
.source "AlarmManagerService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/alarm/AlarmManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlarmThread"
.end annotation


# instance fields
.field private mFalseWakeups:I

.field private mWtfThreshold:I

.field final synthetic this$0:Lcom/android/server/alarm/AlarmManagerService;


# direct methods
.method constructor <init>(Lcom/android/server/alarm/AlarmManagerService;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010
        }
        names = {
            null
        }
    .end annotation

    .line 4503
    iput-object p1, p0, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    .line 4504
    const-string p1, "AlarmManager"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 4505
    const/4 p1, 0x0

    iput p1, p0, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mFalseWakeups:I

    .line 4506
    const/16 p1, 0x64

    iput p1, p0, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mWtfThreshold:I

    .line 4507
    return-void
.end method


# virtual methods
.method public run()V
    .registers 24

    .line 4510
    move-object/from16 v1, p0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v2, v0

    .line 4513
    .local v2, "triggerList":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/alarm/Alarm;>;"
    :goto_8
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v0, v0, Lcom/android/server/alarm/AlarmManagerService;->mInjector:Lcom/android/server/alarm/AlarmManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/alarm/AlarmManagerService$Injector;->waitForAlarm()I

    move-result v3

    .line 4514
    .local v3, "result":I
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v0, v0, Lcom/android/server/alarm/AlarmManagerService;->mInjector:Lcom/android/server/alarm/AlarmManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/alarm/AlarmManagerService$Injector;->getCurrentTimeMillis()J

    move-result-wide v4

    .line 4515
    .local v4, "nowRTC":J
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v0, v0, Lcom/android/server/alarm/AlarmManagerService;->mInjector:Lcom/android/server/alarm/AlarmManagerService$Injector;

    invoke-virtual {v0}, Lcom/android/server/alarm/AlarmManagerService$Injector;->getElapsedRealtimeMillis()J

    move-result-wide v6

    .line 4516
    .local v6, "nowELAPSED":J
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v0, Lcom/android/server/alarm/AlarmManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 4517
    :try_start_25
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v0, v6, v7}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$fputmLastWakeup(Lcom/android/server/alarm/AlarmManagerService;J)V

    .line 4518
    monitor-exit v8
    :try_end_2b
    .catchall {:try_start_25 .. :try_end_2b} :catchall_2fc

    .line 4519
    if-nez v3, :cond_4c

    .line 4520
    const-string v0, "AlarmManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v9, "waitForAlarm returned 0, nowRTC = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v9, ", nowElapsed = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 4523
    :cond_4c
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 4525
    const/high16 v0, 0x10000

    and-int v8, v3, v0

    const/4 v9, 0x1

    if-eqz v8, :cond_10e

    .line 4530
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 4531
    :try_start_5b
    iget-object v10, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-wide v10, v10, Lcom/android/server/alarm/AlarmManagerService;->mLastTimeChangeClockTime:J

    .line 4532
    .local v10, "lastTimeChangeClockTime":J
    iget-object v12, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-wide v12, v12, Lcom/android/server/alarm/AlarmManagerService;->mLastTimeChangeRealtime:J

    sub-long v12, v6, v12

    add-long/2addr v12, v10

    .line 4534
    .local v12, "expectedClockTime":J
    monitor-exit v8
    :try_end_67
    .catchall {:try_start_5b .. :try_end_67} :catchall_10b

    .line 4535
    const-wide/16 v14, 0x0

    cmp-long v8, v10, v14

    if-eqz v8, :cond_7a

    const-wide/16 v14, 0x3e8

    sub-long v16, v12, v14

    cmp-long v8, v4, v16

    if-ltz v8, :cond_7a

    add-long/2addr v14, v12

    cmp-long v8, v4, v14

    if-lez v8, :cond_10e

    .line 4539
    :cond_7a
    sget-boolean v8, Lcom/android/server/alarm/AlarmManagerService;->DEBUG_BATCH:Z

    if-eqz v8, :cond_85

    .line 4540
    const-string v8, "AlarmManager"

    const-string v14, "Time changed notification from kernel; rebatching"

    invoke-static {v8, v14}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 4543
    :cond_85
    const/16 v8, 0x2d

    invoke-static {v8, v4, v5}, Lcom/android/internal/util/FrameworkStatsLog;->write(IJ)V

    .line 4544
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v14, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v14, v14, Lcom/android/server/alarm/AlarmManagerService;->mTimeTickTrigger:Landroid/app/IAlarmListener;

    const/4 v15, 0x0

    invoke-virtual {v8, v15, v14}, Lcom/android/server/alarm/AlarmManagerService;->removeImpl(Landroid/app/PendingIntent;Landroid/app/IAlarmListener;)V

    .line 4545
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v14, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v14, v14, Lcom/android/server/alarm/AlarmManagerService;->mDateChangeSender:Landroid/app/PendingIntent;

    invoke-virtual {v8, v14, v15}, Lcom/android/server/alarm/AlarmManagerService;->removeImpl(Landroid/app/PendingIntent;Landroid/app/IAlarmListener;)V

    .line 4546
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v8}, Lcom/android/server/alarm/AlarmManagerService;->reevaluateRtcAlarms()V

    .line 4547
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mClockReceiver:Lcom/android/server/alarm/AlarmManagerService$ClockReceiver;

    invoke-virtual {v8}, Lcom/android/server/alarm/AlarmManagerService$ClockReceiver;->scheduleTimeTickEvent()V

    .line 4548
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mClockReceiver:Lcom/android/server/alarm/AlarmManagerService$ClockReceiver;

    invoke-virtual {v8}, Lcom/android/server/alarm/AlarmManagerService$ClockReceiver;->scheduleDateChangedEvent()V

    .line 4549
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v14, v8, Lcom/android/server/alarm/AlarmManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v14

    .line 4550
    :try_start_b5
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget v0, v8, Lcom/android/server/alarm/AlarmManagerService;->mNumTimeChanged:I

    add-int/2addr v0, v9

    iput v0, v8, Lcom/android/server/alarm/AlarmManagerService;->mNumTimeChanged:I

    .line 4551
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iput-wide v4, v0, Lcom/android/server/alarm/AlarmManagerService;->mLastTimeChangeClockTime:J

    .line 4552
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iput-wide v6, v0, Lcom/android/server/alarm/AlarmManagerService;->mLastTimeChangeRealtime:J

    .line 4553
    monitor-exit v14
    :try_end_c5
    .catchall {:try_start_b5 .. :try_end_c5} :catchall_108

    .line 4554
    new-instance v0, Landroid/content/Intent;

    const-string v8, "android.intent.action.TIME_SET"

    invoke-direct {v0, v8}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 4555
    .local v0, "intent":Landroid/content/Intent;
    const/high16 v8, 0x25200000

    invoke-virtual {v0, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 4559
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mOptsTimeBroadcast:Landroid/app/BroadcastOptions;

    iget-object v14, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v14}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$fgetmActivityManagerInternal(Lcom/android/server/alarm/AlarmManagerService;)Landroid/app/ActivityManagerInternal;

    move-result-object v14

    .line 4560
    invoke-virtual {v14}, Landroid/app/ActivityManagerInternal;->getBootTimeTempAllowListDuration()J

    move-result-wide v18

    const-string v22, ""

    .line 4559
    const/16 v20, 0x0

    const/16 v21, 0xcd

    move-object/from16 v17, v8

    invoke-virtual/range {v17 .. v22}, Landroid/app/BroadcastOptions;->setTemporaryAppAllowlist(JIILjava/lang/String;)V

    .line 4563
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mOptsTimeBroadcast:Landroid/app/BroadcastOptions;

    invoke-virtual {v8, v9}, Landroid/app/BroadcastOptions;->setDeliveryGroupPolicy(I)Landroid/app/BroadcastOptions;

    .line 4565
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v8}, Lcom/android/server/SystemService;->getContext()Landroid/content/Context;

    move-result-object v8

    sget-object v14, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    iget-object v9, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v9, v9, Lcom/android/server/alarm/AlarmManagerService;->mOptsTimeBroadcast:Landroid/app/BroadcastOptions;

    .line 4566
    invoke-virtual {v9}, Landroid/app/BroadcastOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v9

    .line 4565
    invoke-virtual {v8, v0, v14, v15, v9}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 4569
    or-int/lit8 v3, v3, 0x5

    move v9, v3

    goto :goto_10f

    .line 4553
    .end local v0    # "intent":Landroid/content/Intent;
    :catchall_108
    move-exception v0

    :try_start_109
    monitor-exit v14
    :try_end_10a
    .catchall {:try_start_109 .. :try_end_10a} :catchall_108

    throw v0

    .line 4534
    .end local v10    # "lastTimeChangeClockTime":J
    .end local v12    # "expectedClockTime":J
    :catchall_10b
    move-exception v0

    :try_start_10c
    monitor-exit v8
    :try_end_10d
    .catchall {:try_start_10c .. :try_end_10d} :catchall_10b

    throw v0

    .line 4573
    :cond_10e
    move v9, v3

    .end local v3    # "result":I
    .local v9, "result":I
    :goto_10f
    const/high16 v0, 0x10000

    if-eq v9, v0, :cond_2ea

    .line 4576
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v3, v0, Lcom/android/server/alarm/AlarmManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 4577
    :try_start_118
    sget-boolean v0, Lcom/android/server/alarm/AlarmManagerService;->localLOGV:Z
    :try_end_11a
    .catchall {:try_start_118 .. :try_end_11a} :catchall_29a

    if-eqz v0, :cond_140

    .line 4578
    :try_start_11c
    const-string v0, "AlarmManager"

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Checking for alarms... rtc="

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v10, ", elapsed="

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_13a
    .catchall {:try_start_11c .. :try_end_13a} :catchall_13b

    goto :goto_140

    .line 4661
    :catchall_13b
    move-exception v0

    move-wide/from16 v16, v4

    goto/16 :goto_2e8

    .line 4582
    :cond_140
    :goto_140
    :try_start_140
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v0}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$fgetmStartUserBeforeScheduledAlarms(Lcom/android/server/alarm/AlarmManagerService;)Z

    move-result v0
    :try_end_146
    .catchall {:try_start_140 .. :try_end_146} :catchall_29a

    if-eqz v0, :cond_16e

    .line 4583
    :try_start_148
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v0, v0, Lcom/android/server/alarm/AlarmManagerService;->mUserWakeupStore:Lcom/android/server/alarm/UserWakeupStore;

    .line 4584
    invoke-virtual {v0, v6, v7}, Lcom/android/server/alarm/UserWakeupStore;->getUserIdsToWakeup(J)[I

    move-result-object v0

    .line 4585
    .local v0, "userIds":[I
    const/4 v8, 0x0

    .local v8, "i":I
    :goto_151
    array-length v10, v0

    if-ge v8, v10, :cond_16e

    .line 4586
    iget-object v10, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v10}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$fgetmActivityManagerInternal(Lcom/android/server/alarm/AlarmManagerService;)Landroid/app/ActivityManagerInternal;

    move-result-object v10

    aget v11, v0, v8

    invoke-virtual {v10, v11}, Landroid/app/ActivityManagerInternal;->startUserInBackground(I)Z

    move-result v10

    if-nez v10, :cond_16b

    .line 4588
    iget-object v10, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v10, v10, Lcom/android/server/alarm/AlarmManagerService;->mUserWakeupStore:Lcom/android/server/alarm/UserWakeupStore;

    aget v11, v0, v8

    invoke-virtual {v10, v11}, Lcom/android/server/alarm/UserWakeupStore;->removeUserWakeup(I)V
    :try_end_16b
    .catchall {:try_start_148 .. :try_end_16b} :catchall_13b

    .line 4585
    :cond_16b
    add-int/lit8 v8, v8, 0x1

    goto :goto_151

    .line 4592
    .end local v0    # "userIds":[I
    .end local v8    # "i":I
    :cond_16e
    :try_start_16e
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v0, v6, v7}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$fputmLastTrigger(Lcom/android/server/alarm/AlarmManagerService;J)V

    .line 4593
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v0, v2, v6, v7}, Lcom/android/server/alarm/AlarmManagerService;->triggerAlarmsLocked(Ljava/util/ArrayList;J)I

    move-result v0
    :try_end_179
    .catchall {:try_start_16e .. :try_end_179} :catchall_29a

    .line 4594
    .local v0, "wakeUps":I
    if-nez v0, :cond_1c2

    :try_start_17b
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v8, v6, v7}, Lcom/android/server/alarm/AlarmManagerService;->checkAllowNonWakeupDelayLocked(J)Z

    move-result v8

    if-eqz v8, :cond_1c2

    .line 4597
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mPendingNonWakeupAlarms:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-nez v8, :cond_1a2

    .line 4598
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iput-wide v6, v8, Lcom/android/server/alarm/AlarmManagerService;->mStartCurrentDelayTime:J

    .line 4599
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v10, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    .line 4600
    invoke-virtual {v10, v6, v7}, Lcom/android/server/alarm/AlarmManagerService;->currentNonWakeupFuzzLocked(J)J

    move-result-wide v10

    const-wide/16 v12, 0x3

    mul-long/2addr v10, v12

    const-wide/16 v12, 0x2

    div-long/2addr v10, v12

    add-long/2addr v10, v6

    iput-wide v10, v8, Lcom/android/server/alarm/AlarmManagerService;->mNextNonWakeupDeliveryTime:J

    .line 4602
    :cond_1a2
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mPendingNonWakeupAlarms:Ljava/util/ArrayList;

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 4603
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget v10, v8, Lcom/android/server/alarm/AlarmManagerService;->mNumDelayedAlarms:I

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v11

    add-int/2addr v10, v11

    iput v10, v8, Lcom/android/server/alarm/AlarmManagerService;->mNumDelayedAlarms:I

    .line 4604
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v8}, Lcom/android/server/alarm/AlarmManagerService;->rescheduleKernelAlarmsLocked()V

    .line 4605
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v8}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$mupdateNextAlarmClockLocked(Lcom/android/server/alarm/AlarmManagerService;)V
    :try_end_1be
    .catchall {:try_start_17b .. :try_end_1be} :catchall_13b

    move-wide/from16 v16, v4

    goto/16 :goto_2e6

    .line 4611
    :cond_1c2
    :try_start_1c2
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mPendingNonWakeupAlarms:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8
    :try_end_1ca
    .catchall {:try_start_1c2 .. :try_end_1ca} :catchall_29a

    if-lez v8, :cond_203

    .line 4612
    :try_start_1cc
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v10, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v10, v10, Lcom/android/server/alarm/AlarmManagerService;->mPendingNonWakeupAlarms:Ljava/util/ArrayList;

    invoke-virtual {v8, v10}, Lcom/android/server/alarm/AlarmManagerService;->calculateDeliveryPriorities(Ljava/util/ArrayList;)V

    .line 4613
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mPendingNonWakeupAlarms:Ljava/util/ArrayList;

    invoke-virtual {v2, v8}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 4614
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mAlarmDispatchComparator:Ljava/util/Comparator;

    invoke-static {v2, v8}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 4615
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-wide v10, v8, Lcom/android/server/alarm/AlarmManagerService;->mStartCurrentDelayTime:J

    sub-long v10, v6, v10

    .line 4616
    .local v10, "thisDelayTime":J
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-wide v12, v8, Lcom/android/server/alarm/AlarmManagerService;->mTotalDelayTime:J

    add-long/2addr v12, v10

    iput-wide v12, v8, Lcom/android/server/alarm/AlarmManagerService;->mTotalDelayTime:J

    .line 4617
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-wide v12, v8, Lcom/android/server/alarm/AlarmManagerService;->mMaxDelayTime:J

    cmp-long v8, v12, v10

    if-gez v8, :cond_1fc

    .line 4618
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iput-wide v10, v8, Lcom/android/server/alarm/AlarmManagerService;->mMaxDelayTime:J

    .line 4620
    :cond_1fc
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v8, v8, Lcom/android/server/alarm/AlarmManagerService;->mPendingNonWakeupAlarms:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V
    :try_end_203
    .catchall {:try_start_1cc .. :try_end_203} :catchall_13b

    .line 4622
    .end local v10    # "thisDelayTime":J
    :cond_203
    :try_start_203
    iget-object v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-wide v10, v8, Lcom/android/server/alarm/AlarmManagerService;->mLastTimeChangeRealtime:J
    :try_end_207
    .catchall {:try_start_203 .. :try_end_207} :catchall_29a

    cmp-long v8, v10, v6

    if-eqz v8, :cond_24c

    :try_start_20b
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_24c

    .line 4623
    iget v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mFalseWakeups:I

    const/4 v10, 0x1

    add-int/2addr v8, v10

    iput v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mFalseWakeups:I

    iget v10, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mWtfThreshold:I

    if-lt v8, v10, :cond_24c

    .line 4624
    const-string v8, "AlarmManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Too many ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mFalseWakeups:I

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ") false wakeups, nowElapsed="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 4626
    iget v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mWtfThreshold:I

    const v10, 0x186a0

    if-ge v8, v10, :cond_249

    .line 4627
    iget v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mWtfThreshold:I

    mul-int/lit8 v8, v8, 0xa

    iput v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mWtfThreshold:I

    goto :goto_24c

    .line 4629
    :cond_249
    const/4 v8, 0x0

    iput v8, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->mFalseWakeups:I
    :try_end_24c
    .catchall {:try_start_20b .. :try_end_24c} :catchall_13b

    .line 4633
    :cond_24c
    :goto_24c
    :try_start_24c
    new-instance v8, Landroid/util/ArraySet;

    invoke-direct {v8}, Landroid/util/ArraySet;-><init>()V

    .line 4634
    .local v8, "triggerPackages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/content/pm/UserPackage;>;"
    new-instance v10, Landroid/util/IntArray;

    invoke-direct {v10}, Landroid/util/IntArray;-><init>()V

    .line 4635
    .local v10, "wakeupUids":Landroid/util/IntArray;
    new-instance v11, Landroid/util/SparseIntArray;

    invoke-direct {v11}, Landroid/util/SparseIntArray;-><init>()V

    .line 4636
    .local v11, "countsPerUid":Landroid/util/SparseIntArray;
    new-instance v12, Landroid/util/SparseIntArray;

    invoke-direct {v12}, Landroid/util/SparseIntArray;-><init>()V

    .line 4637
    .local v12, "wakeupCountsPerUid":Landroid/util/SparseIntArray;
    const/4 v13, 0x0

    .local v13, "i":I
    :goto_261
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-ge v13, v14, :cond_2a5

    .line 4638
    invoke-virtual {v2, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/android/server/alarm/Alarm;

    .line 4639
    .local v14, "a":Lcom/android/server/alarm/Alarm;
    iget v15, v14, Lcom/android/server/alarm/Alarm;->uid:I

    invoke-static {v11, v15}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$smincrement(Landroid/util/SparseIntArray;I)V

    .line 4640
    iget-boolean v15, v14, Lcom/android/server/alarm/Alarm;->wakeup:Z
    :try_end_274
    .catchall {:try_start_24c .. :try_end_274} :catchall_29a

    if-eqz v15, :cond_280

    .line 4641
    :try_start_276
    iget v15, v14, Lcom/android/server/alarm/Alarm;->uid:I

    invoke-virtual {v10, v15}, Landroid/util/IntArray;->add(I)V

    .line 4642
    iget v15, v14, Lcom/android/server/alarm/Alarm;->uid:I

    invoke-static {v12, v15}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$smincrement(Landroid/util/SparseIntArray;I)V
    :try_end_280
    .catchall {:try_start_276 .. :try_end_280} :catchall_13b

    .line 4644
    :cond_280
    :try_start_280
    invoke-static {v14}, Lcom/android/server/alarm/AlarmManagerService;->isExemptFromAppStandby(Lcom/android/server/alarm/Alarm;)Z

    move-result v15

    if-nez v15, :cond_29e

    .line 4645
    iget v15, v14, Lcom/android/server/alarm/Alarm;->creatorUid:I

    .line 4646
    invoke-static {v15}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v15
    :try_end_28c
    .catchall {:try_start_280 .. :try_end_28c} :catchall_29a

    move-wide/from16 v16, v4

    .end local v4    # "nowRTC":J
    .local v16, "nowRTC":J
    :try_start_28e
    iget-object v4, v14, Lcom/android/server/alarm/Alarm;->sourcePackage:Ljava/lang/String;

    .line 4645
    invoke-static {v15, v4}, Landroid/content/pm/UserPackage;->of(ILjava/lang/String;)Landroid/content/pm/UserPackage;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    goto :goto_2a0

    .line 4661
    .end local v0    # "wakeUps":I
    .end local v8    # "triggerPackages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/content/pm/UserPackage;>;"
    .end local v10    # "wakeupUids":Landroid/util/IntArray;
    .end local v11    # "countsPerUid":Landroid/util/SparseIntArray;
    .end local v12    # "wakeupCountsPerUid":Landroid/util/SparseIntArray;
    .end local v13    # "i":I
    .end local v14    # "a":Lcom/android/server/alarm/Alarm;
    :catchall_298
    move-exception v0

    goto :goto_2e8

    .end local v16    # "nowRTC":J
    .restart local v4    # "nowRTC":J
    :catchall_29a
    move-exception v0

    move-wide/from16 v16, v4

    .end local v4    # "nowRTC":J
    .restart local v16    # "nowRTC":J
    goto :goto_2e8

    .line 4644
    .end local v16    # "nowRTC":J
    .restart local v0    # "wakeUps":I
    .restart local v4    # "nowRTC":J
    .restart local v8    # "triggerPackages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/content/pm/UserPackage;>;"
    .restart local v10    # "wakeupUids":Landroid/util/IntArray;
    .restart local v11    # "countsPerUid":Landroid/util/SparseIntArray;
    .restart local v12    # "wakeupCountsPerUid":Landroid/util/SparseIntArray;
    .restart local v13    # "i":I
    .restart local v14    # "a":Lcom/android/server/alarm/Alarm;
    :cond_29e
    move-wide/from16 v16, v4

    .line 4637
    .end local v4    # "nowRTC":J
    .end local v14    # "a":Lcom/android/server/alarm/Alarm;
    .restart local v16    # "nowRTC":J
    :goto_2a0
    add-int/lit8 v13, v13, 0x1

    move-wide/from16 v4, v16

    goto :goto_261

    .end local v16    # "nowRTC":J
    .restart local v4    # "nowRTC":J
    :cond_2a5
    move-wide/from16 v16, v4

    .line 4649
    .end local v4    # "nowRTC":J
    .end local v13    # "i":I
    .restart local v16    # "nowRTC":J
    invoke-virtual {v10}, Landroid/util/IntArray;->size()I

    move-result v4

    if-lez v4, :cond_2c2

    iget-object v4, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v4}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$fgetmBatteryStatsInternal(Lcom/android/server/alarm/AlarmManagerService;)Landroid/os/BatteryStatsInternal;

    move-result-object v4

    if-eqz v4, :cond_2c2

    .line 4650
    iget-object v4, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v4}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$fgetmBatteryStatsInternal(Lcom/android/server/alarm/AlarmManagerService;)Landroid/os/BatteryStatsInternal;

    move-result-object v4

    .line 4651
    invoke-virtual {v10}, Landroid/util/IntArray;->toArray()[I

    move-result-object v5

    .line 4650
    invoke-virtual {v4, v6, v7, v5}, Landroid/os/BatteryStatsInternal;->noteWakingAlarmBatch(J[I)V

    .line 4653
    :cond_2c2
    iget-object v4, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v4, v2, v6, v7}, Lcom/android/server/alarm/AlarmManagerService;->deliverAlarmsLocked(Ljava/util/ArrayList;J)V

    .line 4654
    iget-object v4, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v4, v4, Lcom/android/server/alarm/AlarmManagerService;->mTemporaryQuotaReserve:Lcom/android/server/alarm/AlarmManagerService$TemporaryQuotaReserve;

    invoke-virtual {v4, v6, v7}, Lcom/android/server/alarm/AlarmManagerService$TemporaryQuotaReserve;->cleanUpExpiredQuotas(J)V

    .line 4655
    iget-object v4, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v4, v8}, Lcom/android/server/alarm/AlarmManagerService;->reorderAlarmsBasedOnStandbyBuckets(Landroid/util/ArraySet;)Z

    .line 4656
    iget-object v4, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v4}, Lcom/android/server/alarm/AlarmManagerService;->rescheduleKernelAlarmsLocked()V

    .line 4657
    iget-object v4, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-static {v4}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$mupdateNextAlarmClockLocked(Lcom/android/server/alarm/AlarmManagerService;)V

    .line 4658
    iget-object v4, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    .line 4659
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    .line 4658
    invoke-static {v4, v5, v0, v11, v12}, Lcom/android/server/alarm/AlarmManagerService;->-$$Nest$mlogAlarmBatchDelivered(Lcom/android/server/alarm/AlarmManagerService;IILandroid/util/SparseIntArray;Landroid/util/SparseIntArray;)V

    .line 4661
    .end local v0    # "wakeUps":I
    .end local v8    # "triggerPackages":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/content/pm/UserPackage;>;"
    .end local v10    # "wakeupUids":Landroid/util/IntArray;
    .end local v11    # "countsPerUid":Landroid/util/SparseIntArray;
    .end local v12    # "wakeupCountsPerUid":Landroid/util/SparseIntArray;
    :goto_2e6
    monitor-exit v3

    goto :goto_2f7

    :goto_2e8
    monitor-exit v3
    :try_end_2e9
    .catchall {:try_start_28e .. :try_end_2e9} :catchall_298

    throw v0

    .line 4666
    .end local v16    # "nowRTC":J
    .restart local v4    # "nowRTC":J
    :cond_2ea
    move-wide/from16 v16, v4

    .end local v4    # "nowRTC":J
    .restart local v16    # "nowRTC":J
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    iget-object v4, v0, Lcom/android/server/alarm/AlarmManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 4667
    :try_start_2f1
    iget-object v0, v1, Lcom/android/server/alarm/AlarmManagerService$AlarmThread;->this$0:Lcom/android/server/alarm/AlarmManagerService;

    invoke-virtual {v0}, Lcom/android/server/alarm/AlarmManagerService;->rescheduleKernelAlarmsLocked()V

    .line 4668
    monitor-exit v4

    .line 4670
    .end local v6    # "nowELAPSED":J
    .end local v9    # "result":I
    .end local v16    # "nowRTC":J
    :goto_2f7
    goto/16 :goto_8

    .line 4668
    .restart local v6    # "nowELAPSED":J
    .restart local v9    # "result":I
    .restart local v16    # "nowRTC":J
    :catchall_2f9
    move-exception v0

    monitor-exit v4
    :try_end_2fb
    .catchall {:try_start_2f1 .. :try_end_2fb} :catchall_2f9

    throw v0

    .line 4518
    .end local v9    # "result":I
    .end local v16    # "nowRTC":J
    .restart local v3    # "result":I
    .restart local v4    # "nowRTC":J
    :catchall_2fc
    move-exception v0

    move-wide/from16 v16, v4

    .end local v4    # "nowRTC":J
    .restart local v16    # "nowRTC":J
    :goto_2ff
    :try_start_2ff
    monitor-exit v8
    :try_end_300
    .catchall {:try_start_2ff .. :try_end_300} :catchall_301

    throw v0

    :catchall_301
    move-exception v0

    goto :goto_2ff
.end method
