.class Lcom/android/server/scheduling/RebootReadinessShellCommand;
.super Lcom/android/scheduling/BasicShellCommandHandler;
.source "RebootReadinessShellCommand.java"


# instance fields
.field final mContext:Landroid/content/Context;

.field private mListBlocking:Z

.field final mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

.field private mTimeoutSecs:J


# direct methods
.method constructor <init>(Lcom/android/server/scheduling/RebootReadinessManagerService;Landroid/content/Context;)V
    .registers 6

    .line 55
    invoke-direct {p0}, Lcom/android/scheduling/BasicShellCommandHandler;-><init>()V

    .line 42
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MINUTES:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x5

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->toSeconds(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mTimeoutSecs:J

    .line 56
    iput-object p1, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    .line 57
    iput-object p2, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mContext:Landroid/content/Context;

    return-void
.end method

.method private handleOptions()V
    .registers 6

    .line 87
    :goto_0
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getNextArg()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_ae

    .line 88
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v1, :sswitch_data_b4

    goto/16 :goto_6c

    :sswitch_15
    const-string v1, "--disable-app-activity-check"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    goto :goto_6c

    :cond_1e
    const/4 v4, 0x7

    goto :goto_6c

    :sswitch_20
    const-string v1, "disable-interactivity-check"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    goto :goto_6c

    :cond_29
    const/4 v4, 0x6

    goto :goto_6c

    :sswitch_2b
    const-string v1, "--polling-interval-ms"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_34

    goto :goto_6c

    :cond_34
    const/4 v4, 0x5

    goto :goto_6c

    :sswitch_36
    const-string v1, "--disable-interactivity-check"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f

    goto :goto_6c

    :cond_3f
    const/4 v4, 0x4

    goto :goto_6c

    :sswitch_41
    const-string v1, "--disable-subsystems-check"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a

    goto :goto_6c

    :cond_4a
    const/4 v4, 0x3

    goto :goto_6c

    :sswitch_4c
    const-string v1, "--interactivity-threshold-ms"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_55

    goto :goto_6c

    :cond_55
    const/4 v4, 0x2

    goto :goto_6c

    :sswitch_57
    const-string v1, "--list-blocking"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_60

    goto :goto_6c

    :cond_60
    move v4, v2

    goto :goto_6c

    :sswitch_62
    const-string v1, "--timeout-secs"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b

    goto :goto_6c

    :cond_6b
    move v4, v3

    :goto_6c
    const-string v0, "true"

    const-string v1, "reboot_readiness"

    packed-switch v4, :pswitch_data_d6

    goto :goto_0

    .line 104
    :pswitch_74
    const-string v2, "disable_app_activity_check"

    invoke-static {v1, v2, v0, v3}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    goto :goto_0

    .line 96
    :pswitch_7a
    const-string v0, "active_polling_interval_ms"

    .line 97
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 96
    invoke-static {v1, v0, v2, v3}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    goto/16 :goto_0

    .line 113
    :pswitch_85
    const-string v2, "disable_interactivity_check"

    invoke-static {v1, v2, v0, v3}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    goto/16 :goto_0

    .line 108
    :pswitch_8c
    const-string v2, "disable_subsystems_check"

    invoke-static {v1, v2, v0, v3}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    goto/16 :goto_0

    .line 100
    :pswitch_93
    const-string v0, "interactivity_threshold_ms"

    .line 101
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v2

    .line 100
    invoke-static {v1, v0, v2, v3}, Landroid/provider/DeviceConfig;->setProperty(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Z

    goto/16 :goto_0

    .line 93
    :pswitch_9e
    iput-boolean v2, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mListBlocking:Z

    goto/16 :goto_0

    .line 90
    :pswitch_a2
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getNextArgRequired()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mTimeoutSecs:J

    goto/16 :goto_0

    :cond_ae
    const-wide/16 v0, 0x3e8

    .line 122
    :try_start_b0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_b3
    .catch Ljava/lang/Exception; {:try_start_b0 .. :try_end_b3} :catch_b3

    :catch_b3
    return-void

    :sswitch_data_b4
    .sparse-switch
        -0x4dec9332 -> :sswitch_62
        -0x3cdfd11c -> :sswitch_57
        -0x3af76d76 -> :sswitch_4c
        -0x29cd3e3c -> :sswitch_41
        0x3149ca1 -> :sswitch_36
        0x2031af04 -> :sswitch_2b
        0x6b4b2641 -> :sswitch_20
        0x73e6029b -> :sswitch_15
    .end sparse-switch

    :pswitch_data_d6
    .packed-switch 0x0
        :pswitch_a2
        :pswitch_9e
        :pswitch_93
        :pswitch_8c
        :pswitch_85
        :pswitch_7a
        :pswitch_85
        :pswitch_74
    .end packed-switch
.end method

.method private runCheckAppActivityState()V
    .registers 4

    .line 185
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessShellCommand;->handleOptions()V

    .line 186
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "App activity state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-virtual {v2}, Lcom/android/server/scheduling/RebootReadinessManagerService;->checkBackgroundAppActivity()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 187
    iget-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mListBlocking:Z

    if-eqz v0, :cond_2e

    .line 188
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->writeBlockingUids(Ljava/io/PrintWriter;)V

    :cond_2e
    return-void
.end method

.method private runCheckInteractivityState()V
    .registers 4

    .line 163
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessShellCommand;->handleOptions()V

    .line 164
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Interactivity state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-virtual {p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->checkDeviceInteractivity()Z

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method

.method private runCheckSubsystemsState()V
    .registers 4

    .line 173
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessShellCommand;->handleOptions()V

    .line 174
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Subsystem state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-virtual {v2}, Lcom/android/server/scheduling/RebootReadinessManagerService;->checkSystemComponentsState()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 175
    iget-boolean v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mListBlocking:Z

    if-eqz v0, :cond_2e

    .line 176
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->writeBlockingSubsystems(Ljava/io/PrintWriter;)V

    :cond_2e
    return-void
.end method

.method private runStartReadinessChecks()V
    .registers 5

    .line 132
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessShellCommand;->handleOptions()V

    .line 133
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.scheduling.action.REBOOT_READY"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 134
    new-instance v1, Lcom/android/server/scheduling/RebootReadinessShellCommand$1;

    invoke-direct {v1, p0}, Lcom/android/server/scheduling/RebootReadinessShellCommand$1;-><init>(Lcom/android/server/scheduling/RebootReadinessShellCommand;)V

    .line 145
    :try_start_f
    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v1, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 146
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Initial state: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    invoke-virtual {v2}, Lcom/android/server/scheduling/RebootReadinessManagerService;->isReadyToReboot()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 147
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/PrintWriter;->flush()V

    .line 148
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/scheduling/RebootReadinessManagerService;->markRebootPending(Ljava/lang/String;)V

    .line 149
    :goto_44
    iget-wide v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mTimeoutSecs:J

    const-wide/16 v2, 0x1

    sub-long v2, v0, v2

    iput-wide v2, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mTimeoutSecs:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_5a

    const-wide/16 v0, 0x3e8

    .line 150
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_57} :catch_5a
    .catchall {:try_start_f .. :try_end_57} :catchall_58

    goto :goto_44

    :catchall_58
    move-exception v0

    goto :goto_66

    .line 154
    :catch_5a
    :cond_5a
    iget-object v0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->cancelPendingReboot(Ljava/lang/String;)V

    return-void

    :goto_66
    iget-object v1, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mService:Lcom/android/server/scheduling/RebootReadinessManagerService;

    iget-object p0, p0, Lcom/android/server/scheduling/RebootReadinessShellCommand;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lcom/android/server/scheduling/RebootReadinessManagerService;->cancelPendingReboot(Ljava/lang/String;)V

    .line 155
    throw v0
.end method


# virtual methods
.method public onCommand(Ljava/lang/String;)I
    .registers 5

    if-nez p1, :cond_7

    .line 63
    invoke-virtual {p0, p1}, Lcom/android/scheduling/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 66
    :cond_7
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, -0x1

    sparse-switch v0, :sswitch_data_58

    goto :goto_3f

    :sswitch_14
    const-string v0, "check-subsystems-state"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto :goto_3f

    :cond_1d
    const/4 v2, 0x3

    goto :goto_3f

    :sswitch_1f
    const-string v0, "check-interactivity-state"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    goto :goto_3f

    :cond_28
    const/4 v2, 0x2

    goto :goto_3f

    :sswitch_2a
    const-string v0, "start-readiness-checks"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_33

    goto :goto_3f

    :cond_33
    move v2, v1

    goto :goto_3f

    :sswitch_35
    const-string v0, "check-app-activity-state"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e

    goto :goto_3f

    :cond_3e
    const/4 v2, 0x0

    :goto_3f
    packed-switch v2, :pswitch_data_6a

    .line 80
    invoke-virtual {p0, p1}, Lcom/android/scheduling/BasicShellCommandHandler;->handleDefaultCommands(Ljava/lang/String;)I

    move-result p0

    return p0

    .line 71
    :pswitch_47
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessShellCommand;->runCheckSubsystemsState()V

    goto :goto_56

    .line 68
    :pswitch_4b
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessShellCommand;->runCheckInteractivityState()V

    goto :goto_56

    .line 77
    :pswitch_4f
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessShellCommand;->runStartReadinessChecks()V

    goto :goto_56

    .line 74
    :pswitch_53
    invoke-direct {p0}, Lcom/android/server/scheduling/RebootReadinessShellCommand;->runCheckAppActivityState()V

    :goto_56
    return v1

    nop

    :sswitch_data_58
    .sparse-switch
        -0xca7919c -> :sswitch_35
        0x27996b39 -> :sswitch_2a
        0x56e177ea -> :sswitch_1f
        0x6f9b3d8d -> :sswitch_14
    .end sparse-switch

    :pswitch_data_6a
    .packed-switch 0x0
        :pswitch_53
        :pswitch_4f
        :pswitch_4b
        :pswitch_47
    .end packed-switch
.end method

.method public onHelp()V
    .registers 2

    .line 194
    invoke-virtual {p0}, Lcom/android/scheduling/BasicShellCommandHandler;->getOutPrintWriter()Ljava/io/PrintWriter;

    move-result-object p0

    .line 195
    const-string v0, "Reboot readiness (reboot_readiness) commands: "

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 196
    const-string v0, "    help: "

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 197
    const-string v0, "        Prints this help text."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 198
    const-string v0, "    check-interactivity-state:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 199
    const-string v0, "        Checks interactivity state."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 200
    const-string v0, "    check-app-activity-state [--list-blocking]:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 201
    const-string v0, "        Checks background app activity state. If --list-blocking is passed, a"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 202
    const-string v0, "        list of blocking uids will be printed if any exist."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 203
    const-string v0, "    check-subsystems-state [--list-blocking]:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 204
    const-string v0, "        Checks subsystems state. If --list-blocking is passed, a list of"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 205
    const-string v0, "        blocking subsystems will be printed if any exist."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 206
    const-string v0, "    start-readiness-checks [--timeout-secs <TIMEOUT-SECS>]:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 207
    const-string v0, "        Performs reboot readiness checks for either 5 minutes, or the"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 208
    const-string v0, "        number of seconds declared by TIMEOUT-SECS. Prints the new reboot"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 209
    const-string v0, "        readiness state along with a timestamp whenever the state changes."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 210
    invoke-virtual {p0}, Ljava/io/PrintWriter;->println()V

    .line 211
    const-string v0, "Additional flags that may be passed:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 212
    const-string v0, "    --polling-interval-ms <POLLING-INTERVAL-MS>:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 213
    const-string v0, "        How frequently the reboot readiness state is polled, in milliseconds."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 214
    const-string v0, "    --interactivity-threshold-ms <INTERACTIVITY-THRESHOLD-MS>:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 215
    const-string v0, "        How long the device must not have been interacted with before"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 216
    const-string v0, "        being deemed ready to reboot."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 217
    const-string v0, "    --disable-interactivity-check / disable-interactivity-check:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 218
    const-string v0, "        Disable interactivity checks."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 219
    const-string v0, "    --disable-subsystems-check:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 220
    const-string v0, "        Disable subsystems checks:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 221
    const-string v0, "    --disable-app-activity-check:"

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 222
    const-string v0, "        Disable app activity checks."

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    return-void
.end method
