.class Lcom/android/server/am/AppErrors;
.super Ljava/lang/Object;
.source "AppErrors.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/AppErrors$BadProcessInfo;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "ActivityManager"


# instance fields
.field private mAppsNotReportingCrashes:Landroid/util/ArraySet;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mBadProcessLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mBadProcessLock:Ljava/lang/Object;

.field private volatile mBadProcesses:Lcom/android/internal/app/ProcessMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/app/ProcessMap<",
            "Lcom/android/server/am/AppErrors$BadProcessInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private volatile mFatalLog:Z

.field private final mPackageWatchdog:Lcom/android/server/PackageWatchdog;

.field private final mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

.field private final mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mBadProcessLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/app/ProcessMap<",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mProcessCrashShowDialogTimes:Lcom/android/internal/app/ProcessMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mBadProcessLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/app/ProcessMap<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mBadProcessLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/app/ProcessMap<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final mProcessCrashTimesPersistent:Lcom/android/internal/app/ProcessMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mBadProcessLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/app/ProcessMap<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final mService:Lcom/android/server/am/ActivityManagerService;


# direct methods
.method public static synthetic $r8$lambda$tahYgIQkTlfUILZTTqiIS49S4Gc(Lcom/android/server/am/AppErrors;Lcom/android/server/am/ProcessRecord;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/am/AppErrors;->lambda$scheduleAppCrashLocked$0(Lcom/android/server/am/ProcessRecord;)V

    return-void
.end method

.method public static synthetic $r8$lambda$w69pU-431_pyGi3C_XWfp6yr4Mg(Lcom/android/server/am/AppErrors;Landroid/app/ApplicationErrorReport$CrashInfo;Ljava/lang/String;ILcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p8}, Lcom/android/server/am/AppErrors;->lambda$handleAppCrashInActivityController$1(Landroid/app/ApplicationErrorReport$CrashInfo;Ljava/lang/String;ILcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lcom/android/server/am/ActivityManagerService;Lcom/android/server/PackageWatchdog;)V
    .registers 5
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "service"    # Lcom/android/server/am/ActivityManagerService;
    .param p3, "watchdog"    # Lcom/android/server/PackageWatchdog;

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/am/AppErrors;->mFatalLog:Z

    .line 94
    new-instance v0, Lcom/android/internal/app/ProcessMap;

    invoke-direct {v0}, Lcom/android/internal/app/ProcessMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    .line 100
    new-instance v0, Lcom/android/internal/app/ProcessMap;

    invoke-direct {v0}, Lcom/android/internal/app/ProcessMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/AppErrors;->mProcessCrashTimesPersistent:Lcom/android/internal/app/ProcessMap;

    .line 106
    new-instance v0, Lcom/android/internal/app/ProcessMap;

    invoke-direct {v0}, Lcom/android/internal/app/ProcessMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/AppErrors;->mProcessCrashShowDialogTimes:Lcom/android/internal/app/ProcessMap;

    .line 113
    new-instance v0, Lcom/android/internal/app/ProcessMap;

    invoke-direct {v0}, Lcom/android/internal/app/ProcessMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    .line 134
    new-instance v0, Lcom/android/internal/app/ProcessMap;

    invoke-direct {v0}, Lcom/android/internal/app/ProcessMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/AppErrors;->mBadProcesses:Lcom/android/internal/app/ProcessMap;

    .line 145
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    .line 148
    invoke-virtual {p1}, Landroid/content/Context;->assertRuntimeOverlayThemable()V

    .line 149
    iput-object p2, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 150
    iget-object v0, p2, Lcom/android/server/am/ActivityManagerService;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    iput-object v0, p0, Lcom/android/server/am/AppErrors;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    .line 151
    iput-object p1, p0, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    .line 152
    iput-object p3, p0, Lcom/android/server/am/AppErrors;->mPackageWatchdog:Lcom/android/server/PackageWatchdog;

    .line 153
    return-void
.end method

.method private crashApplicationInner(Lcom/android/server/am/ProcessRecord;Landroid/app/ApplicationErrorReport$CrashInfo;II)V
    .registers 29
    .param p1, "r"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "crashInfo"    # Landroid/app/ApplicationErrorReport$CrashInfo;
    .param p3, "callingPid"    # I
    .param p4, "callingUid"    # I

    .line 590
    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    .line 591
    .local v14, "timeMillis":J
    iget-object v10, v13, Landroid/app/ApplicationErrorReport$CrashInfo;->exceptionClassName:Ljava/lang/String;

    .line 592
    .local v10, "shortMsg":Ljava/lang/String;
    iget-object v0, v13, Landroid/app/ApplicationErrorReport$CrashInfo;->exceptionMessage:Ljava/lang/String;

    .line 593
    .local v0, "longMsg":Ljava/lang/String;
    iget-object v9, v13, Landroid/app/ApplicationErrorReport$CrashInfo;->stackTrace:Ljava/lang/String;

    .line 594
    .local v9, "stackTrace":Ljava/lang/String;
    if-eqz v10, :cond_2b

    if-eqz v0, :cond_2b

    .line 595
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v0

    goto :goto_33

    .line 596
    :cond_2b
    if-eqz v10, :cond_31

    .line 597
    move-object v0, v10

    move-object/from16 v16, v0

    goto :goto_33

    .line 596
    :cond_31
    move-object/from16 v16, v0

    .line 600
    .end local v0    # "longMsg":Ljava/lang/String;
    .local v16, "longMsg":Ljava/lang/String;
    :goto_33
    const/4 v0, 0x0

    if-eqz v12, :cond_67

    .line 601
    iget-object v1, v11, Lcom/android/server/am/AppErrors;->mPackageWatchdog:Lcom/android/server/PackageWatchdog;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPackageListWithVersionCode()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v1, v2, v3}, Lcom/android/server/PackageWatchdog;->onPackageFailure(Ljava/util/List;I)V

    .line 604
    iget-object v1, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v1

    .line 605
    :try_start_46
    iget-object v2, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    const-string v3, "Native crash"

    iget-object v4, v13, Landroid/app/ApplicationErrorReport$CrashInfo;->exceptionClassName:Ljava/lang/String;

    .line 606
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_56

    .line 607
    const/4 v3, 0x5

    goto :goto_57

    .line 608
    :cond_56
    const/4 v3, 0x4

    :goto_57
    const-string v4, "crash"

    .line 605
    invoke-virtual {v2, v12, v3, v0, v4}, Lcom/android/server/am/ProcessList;->noteAppKill(Lcom/android/server/am/ProcessRecord;IILjava/lang/String;)V

    .line 611
    monitor-exit v1
    :try_end_5d
    .catchall {:try_start_46 .. :try_end_5d} :catchall_61

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    goto :goto_67

    :catchall_61
    move-exception v0

    :try_start_62
    monitor-exit v1
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_61

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v0

    .line 614
    :cond_67
    :goto_67
    if-eqz v12, :cond_72

    .line 615
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/WindowProcessController;->computeRelaunchReason()I

    move-result v1

    goto :goto_73

    :cond_72
    move v1, v0

    :goto_73
    move v7, v1

    .line 617
    .local v7, "relaunchReason":I
    new-instance v1, Lcom/android/server/am/AppErrorResult;

    invoke-direct {v1}, Lcom/android/server/am/AppErrorResult;-><init>()V

    move-object v8, v1

    .line 619
    .local v8, "result":Lcom/android/server/am/AppErrorResult;
    iget-object v6, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v6

    .line 624
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object v4, v10

    move-object/from16 v5, v16

    move-object/from16 v17, v6

    move-object v6, v9

    move v13, v7

    move-object/from16 v18, v8

    .end local v7    # "relaunchReason":I
    .end local v8    # "result":Lcom/android/server/am/AppErrorResult;
    .local v13, "relaunchReason":I
    .local v18, "result":Lcom/android/server/am/AppErrorResult;
    move-wide v7, v14

    move-object/from16 v19, v9

    .end local v9    # "stackTrace":Ljava/lang/String;
    .local v19, "stackTrace":Ljava/lang/String;
    move/from16 v9, p3

    move-object/from16 v20, v10

    .end local v10    # "shortMsg":Ljava/lang/String;
    .local v20, "shortMsg":Ljava/lang/String;
    move/from16 v10, p4

    :try_start_98
    invoke-direct/range {v1 .. v10}, Lcom/android/server/am/AppErrors;->handleAppCrashInActivityController(Lcom/android/server/am/ProcessRecord;Landroid/app/ApplicationErrorReport$CrashInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JII)Z

    move-result v1
    :try_end_9c
    .catchall {:try_start_98 .. :try_end_9c} :catchall_259

    if-eqz v1, :cond_ac

    .line 626
    :try_start_9e
    monitor-exit v17
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_a3

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 664
    :catchall_a3
    move-exception v0

    move-object/from16 v8, v18

    move/from16 v18, v13

    move-object/from16 v13, p2

    goto/16 :goto_260

    .line 631
    :cond_ac
    const/4 v1, 0x2

    if-ne v13, v1, :cond_b4

    .line 632
    :try_start_af
    monitor-exit v17
    :try_end_b0
    .catchall {:try_start_af .. :try_end_b0} :catchall_a3

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 639
    :cond_b4
    if-eqz v12, :cond_c1

    :try_start_b6
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getActiveInstrumentation()Lcom/android/server/am/ActiveInstrumentation;

    move-result-object v1

    if-eqz v1, :cond_c1

    .line 640
    monitor-exit v17
    :try_end_bd
    .catchall {:try_start_b6 .. :try_end_bd} :catchall_a3

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 644
    :cond_c1
    if-eqz v12, :cond_ce

    .line 645
    :try_start_c3
    iget-object v1, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mBatteryStatsService:Lcom/android/server/am/BatteryStatsService;

    iget-object v2, v12, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget v3, v12, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v1, v2, v3}, Lcom/android/server/am/BatteryStatsService;->noteProcessCrash(Ljava/lang/String;I)V
    :try_end_ce
    .catchall {:try_start_c3 .. :try_end_ce} :catchall_a3

    .line 648
    :cond_ce
    :try_start_ce
    new-instance v1, Lcom/android/server/am/AppErrorDialog$Data;

    invoke-direct {v1}, Lcom/android/server/am/AppErrorDialog$Data;-><init>()V
    :try_end_d3
    .catchall {:try_start_ce .. :try_end_d3} :catchall_259

    move-object v7, v1

    .line 649
    .local v7, "data":Lcom/android/server/am/AppErrorDialog$Data;
    move-object/from16 v8, v18

    .end local v18    # "result":Lcom/android/server/am/AppErrorResult;
    .restart local v8    # "result":Lcom/android/server/am/AppErrorResult;
    :try_start_d6
    iput-object v8, v7, Lcom/android/server/am/AppErrorDialog$Data;->result:Lcom/android/server/am/AppErrorResult;

    .line 650
    iput-object v12, v7, Lcom/android/server/am/AppErrorDialog$Data;->proc:Lcom/android/server/am/ProcessRecord;

    .line 654
    if-eqz v12, :cond_24e

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, v20

    move-object/from16 v4, v16

    move-object/from16 v5, v19

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/am/AppErrors;->makeAppCrashingLocked(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/am/AppErrorDialog$Data;)Z

    move-result v1

    if-nez v1, :cond_f3

    move/from16 v18, v13

    move-object/from16 v13, p2

    goto/16 :goto_252

    .line 658
    :cond_f3
    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    .line 659
    .local v1, "msg":Landroid/os/Message;
    const/4 v2, 0x1

    iput v2, v1, Landroid/os/Message;->what:I

    .line 661
    iget v2, v7, Lcom/android/server/am/AppErrorDialog$Data;->taskId:I

    move v9, v2

    .line 662
    .local v9, "taskId":I
    iput-object v7, v1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 663
    iget-object v2, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mUiHandler:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 664
    nop

    .end local v1    # "msg":Landroid/os/Message;
    .end local v7    # "data":Lcom/android/server/am/AppErrorDialog$Data;
    monitor-exit v17
    :try_end_108
    .catchall {:try_start_d6 .. :try_end_108} :catchall_248

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 666
    invoke-virtual {v8}, Lcom/android/server/am/AppErrorResult;->get()I

    move-result v1

    .line 668
    .local v1, "res":I
    const/4 v7, 0x0

    .line 669
    .local v7, "appErrorIntent":Landroid/content/Intent;
    iget-object v2, v11, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    const/16 v3, 0x13c

    invoke-static {v2, v3, v1}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/content/Context;II)V

    .line 670
    const/4 v2, 0x6

    if-eq v1, v2, :cond_11d

    const/4 v2, 0x7

    if-ne v1, v2, :cond_11e

    :cond_11d
    goto :goto_120

    :cond_11e
    move v10, v1

    goto :goto_122

    .line 671
    :goto_120
    const/4 v1, 0x1

    move v10, v1

    .line 673
    .end local v1    # "res":I
    .local v10, "res":I
    :goto_122
    packed-switch v10, :pswitch_data_266

    :pswitch_125
    move/from16 v18, v13

    move-object/from16 v13, p2

    goto/16 :goto_22c

    .line 712
    :pswitch_12b
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.APPLICATION_DETAILS_SETTINGS"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v7, v0

    .line 713
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "package:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, v12, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 714
    const/high16 v0, 0x10000000

    invoke-virtual {v7, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 715
    move/from16 v18, v13

    move-object/from16 v13, p2

    goto/16 :goto_22c

    .line 675
    :pswitch_15b
    iget-object v1, v11, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v1

    .line 676
    :try_start_15e
    invoke-direct/range {p0 .. p1}, Lcom/android/server/am/AppErrors;->stopReportingCrashesLBp(Lcom/android/server/am/ProcessRecord;)V

    .line 677
    monitor-exit v1

    .line 678
    move/from16 v18, v13

    move-object/from16 v13, p2

    goto/16 :goto_22c

    .line 677
    :catchall_168
    move-exception v0

    monitor-exit v1
    :try_end_16a
    .catchall {:try_start_15e .. :try_end_16a} :catchall_168

    throw v0

    .line 680
    :pswitch_16b
    iget-object v6, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v6

    .line 681
    :try_start_171
    iget-object v0, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v0, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    const-string v0, "crash"
    :try_end_177
    .catchall {:try_start_171 .. :try_end_177} :catchall_1bc

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x4

    move-object/from16 v2, p1

    move-object/from16 v17, v6

    move-object v6, v0

    :try_start_17f
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/am/ProcessList;->removeProcessLocked(Lcom/android/server/am/ProcessRecord;ZZILjava/lang/String;)Z

    .line 683
    monitor-exit v17
    :try_end_183
    .catchall {:try_start_17f .. :try_end_183} :catchall_1ba

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 684
    const/4 v0, -0x1

    if-eq v9, v0, :cond_1b4

    .line 686
    :try_start_189
    iget-object v0, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    .line 687
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    .line 686
    invoke-virtual {v0, v9, v1}, Lcom/android/server/am/ActivityManagerService;->startActivityFromRecents(ILandroid/os/Bundle;)I
    :try_end_196
    .catch Ljava/lang/IllegalArgumentException; {:try_start_189 .. :try_end_196} :catch_19c

    .line 692
    :goto_196
    move/from16 v18, v13

    move-object/from16 v13, p2

    goto/16 :goto_22c

    .line 688
    :catch_19c
    move-exception v0

    .line 691
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v1, "ActivityManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Could not restart taskId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    goto :goto_196

    .line 684
    :cond_1b4
    move/from16 v18, v13

    move-object/from16 v13, p2

    goto/16 :goto_22c

    .line 683
    :catchall_1ba
    move-exception v0

    goto :goto_1bf

    :catchall_1bc
    move-exception v0

    move-object/from16 v17, v6

    :goto_1bf
    :try_start_1bf
    monitor-exit v17
    :try_end_1c0
    .catchall {:try_start_1bf .. :try_end_1c0} :catchall_1ba

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v0

    .line 717
    :pswitch_1c4
    iget-object v1, v11, Lcom/android/server/am/AppErrors;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v1

    .line 718
    move/from16 v18, v13

    move-object/from16 v13, p2

    .end local v13    # "relaunchReason":I
    .local v18, "relaunchReason":I
    :try_start_1ce
    invoke-virtual {v11, v12, v14, v15, v13}, Lcom/android/server/am/AppErrors;->createAppErrorIntentLOSP(Lcom/android/server/am/ProcessRecord;JLandroid/app/ApplicationErrorReport$CrashInfo;)Landroid/content/Intent;

    move-result-object v0

    move-object v7, v0

    .line 719
    monitor-exit v1
    :try_end_1d4
    .catchall {:try_start_1ce .. :try_end_1d4} :catchall_1d8

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    goto :goto_22c

    :catchall_1d8
    move-exception v0

    :try_start_1d9
    monitor-exit v1
    :try_end_1da
    .catchall {:try_start_1d9 .. :try_end_1da} :catchall_1d8

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v0

    .line 696
    .end local v18    # "relaunchReason":I
    .restart local v13    # "relaunchReason":I
    :pswitch_1de
    move/from16 v18, v13

    move-object/from16 v13, p2

    .end local v13    # "relaunchReason":I
    .restart local v18    # "relaunchReason":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v21

    .line 699
    .local v21, "orig":J
    :try_start_1e6
    iget-object v1, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/wm/ActivityTaskManagerInternal;->onHandleAppCrash(Lcom/android/server/wm/WindowProcessController;)V

    .line 700
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->isPersistent()Z

    move-result v1

    if-nez v1, :cond_227

    .line 701
    iget-object v6, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v6
    :try_end_1fd
    .catchall {:try_start_1e6 .. :try_end_1fd} :catchall_21b

    .line 702
    :try_start_1fd
    iget-object v1, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    const-string v17, "crash"
    :try_end_203
    .catchall {:try_start_1fd .. :try_end_203} :catchall_21f

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x4

    move-object/from16 v2, p1

    move-object/from16 v23, v6

    move-object/from16 v6, v17

    :try_start_20c
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/am/ProcessList;->removeProcessLocked(Lcom/android/server/am/ProcessRecord;ZZILjava/lang/String;)Z

    .line 704
    monitor-exit v23
    :try_end_210
    .catchall {:try_start_20c .. :try_end_210} :catchall_21d

    :try_start_210
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 705
    iget-object v1, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/ActivityTaskManagerInternal;->resumeTopActivities(Z)V
    :try_end_21a
    .catchall {:try_start_210 .. :try_end_21a} :catchall_21b

    goto :goto_227

    .line 708
    :catchall_21b
    move-exception v0

    goto :goto_244

    .line 704
    :catchall_21d
    move-exception v0

    goto :goto_222

    :catchall_21f
    move-exception v0

    move-object/from16 v23, v6

    :goto_222
    :try_start_222
    monitor-exit v23
    :try_end_223
    .catchall {:try_start_222 .. :try_end_223} :catchall_21d

    :try_start_223
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .end local v7    # "appErrorIntent":Landroid/content/Intent;
    .end local v8    # "result":Lcom/android/server/am/AppErrorResult;
    .end local v9    # "taskId":I
    .end local v10    # "res":I
    .end local v14    # "timeMillis":J
    .end local v16    # "longMsg":Ljava/lang/String;
    .end local v18    # "relaunchReason":I
    .end local v19    # "stackTrace":Ljava/lang/String;
    .end local v20    # "shortMsg":Ljava/lang/String;
    .end local v21    # "orig":J
    .end local p0    # "this":Lcom/android/server/am/AppErrors;
    .end local p1    # "r":Lcom/android/server/am/ProcessRecord;
    .end local p2    # "crashInfo":Landroid/app/ApplicationErrorReport$CrashInfo;
    .end local p3    # "callingPid":I
    .end local p4    # "callingUid":I
    throw v0
    :try_end_227
    .catchall {:try_start_223 .. :try_end_227} :catchall_21b

    .line 708
    .restart local v7    # "appErrorIntent":Landroid/content/Intent;
    .restart local v8    # "result":Lcom/android/server/am/AppErrorResult;
    .restart local v9    # "taskId":I
    .restart local v10    # "res":I
    .restart local v14    # "timeMillis":J
    .restart local v16    # "longMsg":Ljava/lang/String;
    .restart local v18    # "relaunchReason":I
    .restart local v19    # "stackTrace":Ljava/lang/String;
    .restart local v20    # "shortMsg":Ljava/lang/String;
    .restart local v21    # "orig":J
    .restart local p0    # "this":Lcom/android/server/am/AppErrors;
    .restart local p1    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local p2    # "crashInfo":Landroid/app/ApplicationErrorReport$CrashInfo;
    .restart local p3    # "callingPid":I
    .restart local p4    # "callingUid":I
    :cond_227
    :goto_227
    invoke-static/range {v21 .. v22}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 709
    nop

    .line 710
    nop

    .line 723
    .end local v21    # "orig":J
    :goto_22c
    if-eqz v7, :cond_243

    .line 725
    :try_start_22e
    iget-object v0, v11, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    new-instance v1, Landroid/os/UserHandle;

    iget v2, v12, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-direct {v1, v2}, Landroid/os/UserHandle;-><init>(I)V

    invoke-virtual {v0, v7, v1}, Landroid/content/Context;->startActivityAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V
    :try_end_23a
    .catch Landroid/content/ActivityNotFoundException; {:try_start_22e .. :try_end_23a} :catch_23b

    .line 728
    goto :goto_243

    .line 726
    :catch_23b
    move-exception v0

    .line 727
    .local v0, "e":Landroid/content/ActivityNotFoundException;
    const-string v1, "ActivityManager"

    const-string v2, "bug report receiver dissappeared"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 730
    .end local v0    # "e":Landroid/content/ActivityNotFoundException;
    :cond_243
    :goto_243
    return-void

    .line 708
    .restart local v21    # "orig":J
    :goto_244
    invoke-static/range {v21 .. v22}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 709
    throw v0

    .line 664
    .end local v7    # "appErrorIntent":Landroid/content/Intent;
    .end local v9    # "taskId":I
    .end local v10    # "res":I
    .end local v18    # "relaunchReason":I
    .end local v21    # "orig":J
    .restart local v13    # "relaunchReason":I
    :catchall_248
    move-exception v0

    move/from16 v18, v13

    move-object/from16 v13, p2

    .end local v13    # "relaunchReason":I
    .restart local v18    # "relaunchReason":I
    goto :goto_260

    .line 654
    .end local v18    # "relaunchReason":I
    .local v7, "data":Lcom/android/server/am/AppErrorDialog$Data;
    .restart local v13    # "relaunchReason":I
    :cond_24e
    move/from16 v18, v13

    move-object/from16 v13, p2

    .line 655
    .end local v13    # "relaunchReason":I
    .restart local v18    # "relaunchReason":I
    :goto_252
    :try_start_252
    monitor-exit v17
    :try_end_253
    .catchall {:try_start_252 .. :try_end_253} :catchall_257

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    return-void

    .line 664
    .end local v7    # "data":Lcom/android/server/am/AppErrorDialog$Data;
    :catchall_257
    move-exception v0

    goto :goto_260

    .end local v8    # "result":Lcom/android/server/am/AppErrorResult;
    .restart local v13    # "relaunchReason":I
    .local v18, "result":Lcom/android/server/am/AppErrorResult;
    :catchall_259
    move-exception v0

    move-object/from16 v8, v18

    move/from16 v18, v13

    move-object/from16 v13, p2

    .end local v13    # "relaunchReason":I
    .restart local v8    # "result":Lcom/android/server/am/AppErrorResult;
    .local v18, "relaunchReason":I
    :goto_260
    :try_start_260
    monitor-exit v17
    :try_end_261
    .catchall {:try_start_260 .. :try_end_261} :catchall_257

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v0

    nop

    :pswitch_data_266
    .packed-switch 0x1
        :pswitch_1de
        :pswitch_1c4
        :pswitch_16b
        :pswitch_125
        :pswitch_15b
        :pswitch_125
        :pswitch_125
        :pswitch_12b
    .end packed-switch
.end method

.method private createAppErrorReportLOSP(Lcom/android/server/am/ProcessRecord;JLandroid/app/ApplicationErrorReport$CrashInfo;)Landroid/app/ApplicationErrorReport;
    .registers 10
    .param p1, "r"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "timeMillis"    # J
    .param p4, "crashInfo"    # Landroid/app/ApplicationErrorReport$CrashInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 831
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    .line 832
    .local v0, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->getErrorReportReceiver()Landroid/content/ComponentName;

    move-result-object v1

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 833
    return-object v2

    .line 836
    :cond_a
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->isCrashing()Z

    move-result v1

    if-nez v1, :cond_1d

    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->isNotResponding()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 837
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->isForceCrashReport()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 838
    return-object v2

    .line 841
    :cond_1d
    new-instance v1, Landroid/app/ApplicationErrorReport;

    invoke-direct {v1}, Landroid/app/ApplicationErrorReport;-><init>()V

    .line 842
    .local v1, "report":Landroid/app/ApplicationErrorReport;
    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iput-object v3, v1, Landroid/app/ApplicationErrorReport;->packageName:Ljava/lang/String;

    .line 843
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->getErrorReportReceiver()Landroid/content/ComponentName;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Landroid/app/ApplicationErrorReport;->installerPackageName:Ljava/lang/String;

    .line 844
    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iput-object v3, v1, Landroid/app/ApplicationErrorReport;->processName:Ljava/lang/String;

    .line 845
    iput-wide p2, v1, Landroid/app/ApplicationErrorReport;->time:J

    .line 846
    iget-object v3, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v4, 0x1

    and-int/2addr v3, v4

    if-eqz v3, :cond_42

    move v3, v4

    goto :goto_43

    :cond_42
    const/4 v3, 0x0

    :goto_43
    iput-boolean v3, v1, Landroid/app/ApplicationErrorReport;->systemApp:Z

    .line 848
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->isCrashing()Z

    move-result v3

    if-nez v3, :cond_51

    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->isForceCrashReport()Z

    move-result v3

    if-eqz v3, :cond_52

    :cond_51
    goto :goto_7d

    .line 851
    :cond_52
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->isNotResponding()Z

    move-result v3

    if-eqz v3, :cond_81

    .line 852
    nop

    .line 853
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->getNotRespondingReport()Landroid/app/ActivityManager$ProcessErrorStateInfo;

    move-result-object v3

    .line 854
    .local v3, "anrReport":Landroid/app/ActivityManager$ProcessErrorStateInfo;
    if-nez v3, :cond_60

    .line 856
    return-object v2

    .line 858
    :cond_60
    const/4 v2, 0x2

    iput v2, v1, Landroid/app/ApplicationErrorReport;->type:I

    .line 859
    new-instance v2, Landroid/app/ApplicationErrorReport$AnrInfo;

    invoke-direct {v2}, Landroid/app/ApplicationErrorReport$AnrInfo;-><init>()V

    iput-object v2, v1, Landroid/app/ApplicationErrorReport;->anrInfo:Landroid/app/ApplicationErrorReport$AnrInfo;

    .line 861
    iget-object v2, v1, Landroid/app/ApplicationErrorReport;->anrInfo:Landroid/app/ApplicationErrorReport$AnrInfo;

    iget-object v4, v3, Landroid/app/ActivityManager$ProcessErrorStateInfo;->tag:Ljava/lang/String;

    iput-object v4, v2, Landroid/app/ApplicationErrorReport$AnrInfo;->activity:Ljava/lang/String;

    .line 862
    iget-object v2, v1, Landroid/app/ApplicationErrorReport;->anrInfo:Landroid/app/ApplicationErrorReport$AnrInfo;

    iget-object v4, v3, Landroid/app/ActivityManager$ProcessErrorStateInfo;->shortMsg:Ljava/lang/String;

    iput-object v4, v2, Landroid/app/ApplicationErrorReport$AnrInfo;->cause:Ljava/lang/String;

    .line 863
    iget-object v2, v1, Landroid/app/ApplicationErrorReport;->anrInfo:Landroid/app/ApplicationErrorReport$AnrInfo;

    iget-object v4, v3, Landroid/app/ActivityManager$ProcessErrorStateInfo;->longMsg:Ljava/lang/String;

    iput-object v4, v2, Landroid/app/ApplicationErrorReport$AnrInfo;->info:Ljava/lang/String;

    goto :goto_81

    .line 849
    .end local v3    # "anrReport":Landroid/app/ActivityManager$ProcessErrorStateInfo;
    :goto_7d
    iput v4, v1, Landroid/app/ApplicationErrorReport;->type:I

    .line 850
    iput-object p4, v1, Landroid/app/ApplicationErrorReport;->crashInfo:Landroid/app/ApplicationErrorReport$CrashInfo;

    .line 866
    :cond_81
    :goto_81
    return-object v1
.end method

.method private handleAppCrashInActivityController(Lcom/android/server/am/ProcessRecord;Landroid/app/ApplicationErrorReport$CrashInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JII)Z
    .registers 31
    .param p1, "r"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "crashInfo"    # Landroid/app/ApplicationErrorReport$CrashInfo;
    .param p3, "shortMsg"    # Ljava/lang/String;
    .param p4, "longMsg"    # Ljava/lang/String;
    .param p5, "stackTrace"    # Ljava/lang/String;
    .param p6, "timeMillis"    # J
    .param p8, "callingPid"    # I
    .param p9, "callingUid"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 738
    move-object/from16 v10, p1

    if-eqz v10, :cond_8

    iget-object v0, v10, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    :goto_6
    move-object v3, v0

    goto :goto_a

    :cond_8
    const/4 v0, 0x0

    goto :goto_6

    .line 739
    .local v3, "name":Ljava/lang/String;
    :goto_a
    if-eqz v10, :cond_12

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    move v4, v0

    goto :goto_14

    :cond_12
    move/from16 v4, p8

    .line 740
    .local v4, "pid":I
    :goto_14
    if-eqz v10, :cond_1c

    iget-object v0, v10, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    move v9, v0

    goto :goto_1e

    :cond_1c
    move/from16 v9, p9

    .line 742
    .local v9, "uid":I
    :goto_1e
    move-object/from16 v11, p0

    iget-object v0, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v12, v0, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    move-object/from16 v15, p2

    iget-object v14, v15, Landroid/app/ApplicationErrorReport$CrashInfo;->stackTrace:Ljava/lang/String;

    new-instance v20, Lcom/android/server/am/AppErrors$$ExternalSyntheticLambda1;

    move-object/from16 v0, v20

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v5, p1

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    invoke-direct/range {v0 .. v9}, Lcom/android/server/am/AppErrors$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/am/AppErrors;Landroid/app/ApplicationErrorReport$CrashInfo;Ljava/lang/String;ILcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    move-object v13, v3

    move-object v0, v14

    move v14, v4

    move-object/from16 v15, p3

    move-object/from16 v16, p4

    move-wide/from16 v17, p6

    move-object/from16 v19, v0

    invoke-virtual/range {v12 .. v20}, Lcom/android/server/wm/ActivityTaskManagerInternal;->handleAppCrashInActivityController(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/lang/Runnable;)Z

    move-result v0

    return v0
.end method

.method private handleAppCrashLSPB(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/am/AppErrorDialog$Data;)Z
    .registers 34
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "reason"    # Ljava/lang/String;
    .param p3, "shortMsg"    # Ljava/lang/String;
    .param p4, "longMsg"    # Ljava/lang/String;
    .param p5, "stackTrace"    # Ljava/lang/String;
    .param p6, "data"    # Lcom/android/server/am/AppErrorDialog$Data;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock",
            "mBadProcessLock"
        }
    .end annotation

    .line 872
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p6

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v9

    .line 873
    .local v9, "now":J
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, v0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    .line 875
    invoke-virtual {v2}, Lcom/android/server/am/UserController;->getCurrentUserId()I

    move-result v2

    .line 873
    const-string v3, "anr_show_background"

    const/4 v11, 0x0

    invoke-static {v1, v3, v11, v2}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v1

    if-eqz v1, :cond_23

    const/4 v1, 0x1

    goto :goto_24

    :cond_23
    move v1, v11

    :goto_24
    move v13, v1

    .line 879
    .local v13, "showBackground":Z
    iget-object v14, v7, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    .line 880
    .local v14, "processName":Ljava/lang/String;
    iget v15, v7, Lcom/android/server/am/ProcessRecord;->uid:I

    .line 881
    .local v15, "uid":I
    iget v6, v7, Lcom/android/server/am/ProcessRecord;->userId:I

    .line 882
    .local v6, "userId":I
    iget-boolean v5, v7, Lcom/android/server/am/ProcessRecord;->isolated:Z

    .line 883
    .local v5, "isolated":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->isPersistent()Z

    move-result v16

    .line 884
    .local v16, "persistent":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v4

    .line 885
    .local v4, "proc":Lcom/android/server/wm/WindowProcessController;
    iget-object v2, v7, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    .line 887
    .local v2, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    iget-boolean v1, v7, Lcom/android/server/am/ProcessRecord;->isolated:Z

    if-nez v1, :cond_50

    .line 888
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1, v14, v15}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 889
    .local v1, "crashTime":Ljava/lang/Long;
    iget-object v3, v0, Lcom/android/server/am/AppErrors;->mProcessCrashTimesPersistent:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v3, v14, v15}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    move-object/from16 v17, v1

    move-object/from16 v18, v3

    .local v3, "crashTimePersistent":Ljava/lang/Long;
    goto :goto_56

    .line 891
    .end local v1    # "crashTime":Ljava/lang/Long;
    .end local v3    # "crashTimePersistent":Ljava/lang/Long;
    :cond_50
    const/4 v1, 0x0

    move-object v3, v1

    .restart local v3    # "crashTimePersistent":Ljava/lang/Long;
    move-object/from16 v17, v1

    move-object/from16 v18, v3

    .line 895
    .end local v3    # "crashTimePersistent":Ljava/lang/Long;
    .local v17, "crashTime":Ljava/lang/Long;
    .local v18, "crashTimePersistent":Ljava/lang/Long;
    :goto_56
    iget-object v1, v7, Lcom/android/server/am/ProcessRecord;->mServices:Lcom/android/server/am/ProcessServiceRecord;

    invoke-virtual {v1, v9, v10}, Lcom/android/server/am/ProcessServiceRecord;->incServiceCrashCountLocked(J)Z

    move-result v19

    .line 897
    .local v19, "tryAgain":Z
    if-eqz v17, :cond_6d

    .line 898
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Long;->longValue()J

    move-result-wide v20

    sget v1, Lcom/android/server/am/ActivityManagerConstants;->MIN_CRASH_INTERVAL:I

    int-to-long v11, v1

    add-long v20, v20, v11

    cmp-long v1, v9, v20

    if-gez v1, :cond_6d

    const/4 v1, 0x1

    goto :goto_6e

    :cond_6d
    const/4 v1, 0x0

    :goto_6e
    move v11, v1

    .line 899
    .local v11, "quickCrash":Z
    if-nez v11, :cond_d4

    invoke-direct {v0, v7, v9, v10}, Lcom/android/server/am/AppErrors;->isProcOverCrashLimitLBp(Lcom/android/server/am/ProcessRecord;J)Z

    move-result v1

    if-eqz v1, :cond_7d

    move-object/from16 v12, p2

    move-object/from16 v23, v2

    goto/16 :goto_d8

    .line 953
    :cond_7d
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    move-object/from16 v12, p2

    invoke-virtual {v1, v4, v12}, Lcom/android/server/wm/ActivityTaskManagerInternal;->finishTopCrashedActivities(Lcom/android/server/wm/WindowProcessController;Ljava/lang/String;)I

    move-result v1

    .line 955
    .local v1, "affectedTaskId":I
    if-eqz v8, :cond_8b

    .line 956
    iput v1, v8, Lcom/android/server/am/AppErrorDialog$Data;->taskId:I

    .line 958
    :cond_8b
    if-eqz v8, :cond_c1

    if-eqz v18, :cond_c1

    .line 959
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Long;->longValue()J

    move-result-wide v20

    sget v3, Lcom/android/server/am/ActivityManagerConstants;->MIN_CRASH_INTERVAL:I

    move/from16 v22, v1

    move-object/from16 v23, v2

    .end local v1    # "affectedTaskId":I
    .end local v2    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .local v22, "affectedTaskId":I
    .local v23, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    int-to-long v1, v3

    add-long v20, v20, v1

    cmp-long v1, v9, v20

    if-gez v1, :cond_b2

    .line 960
    const/4 v1, 0x1

    iput-boolean v1, v8, Lcom/android/server/am/AppErrorDialog$Data;->repeating:Z

    move/from16 v24, v5

    move-wide/from16 v25, v9

    move/from16 v20, v11

    move/from16 v21, v15

    move-object/from16 v11, v23

    move-object/from16 v23, v4

    move v9, v6

    goto/16 :goto_1cf

    .line 959
    :cond_b2
    move/from16 v24, v5

    move-wide/from16 v25, v9

    move/from16 v20, v11

    move/from16 v21, v15

    move-object/from16 v11, v23

    move-object/from16 v23, v4

    move v9, v6

    goto/16 :goto_1cf

    .line 958
    .end local v22    # "affectedTaskId":I
    .end local v23    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local v1    # "affectedTaskId":I
    .restart local v2    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :cond_c1
    move/from16 v22, v1

    move-object/from16 v23, v2

    .end local v1    # "affectedTaskId":I
    .end local v2    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local v22    # "affectedTaskId":I
    .restart local v23    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    move/from16 v24, v5

    move-wide/from16 v25, v9

    move/from16 v20, v11

    move/from16 v21, v15

    move-object/from16 v11, v23

    move-object/from16 v23, v4

    move v9, v6

    goto/16 :goto_1cf

    .line 899
    .end local v22    # "affectedTaskId":I
    .end local v23    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local v2    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :cond_d4
    move-object/from16 v12, p2

    move-object/from16 v23, v2

    .line 903
    .end local v2    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local v23    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :goto_d8
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Process "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " has crashed too many times, killing! Reason: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 904
    if-eqz v11, :cond_ef

    const-string v2, "crashed quickly"

    goto :goto_f2

    :cond_ef
    const-string/jumbo v2, "over process crash limit"

    :goto_f2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 903
    const-string v2, "ActivityManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 905
    nop

    .line 906
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v14, v2}, [Ljava/lang/Object;

    move-result-object v1

    .line 905
    const/16 v2, 0x7550

    invoke-static {v2, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 908
    iget-boolean v1, v0, Lcom/android/server/am/AppErrors;->mFatalLog:Z

    if-eqz v1, :cond_126

    if-eqz v14, :cond_126

    const-string v1, "com.google.android.gms.persistent"

    invoke-virtual {v14, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_126

    .line 909
    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/server/am/AppErrors;->mFatalLog:Z

    .line 910
    const-string v1, "fatallog"

    invoke-static {v1}, Landroid/os/SystemService;->start(Ljava/lang/String;)V

    .line 913
    :cond_126
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v1, v4}, Lcom/android/server/wm/ActivityTaskManagerInternal;->onHandleAppCrash(Lcom/android/server/wm/WindowProcessController;)V

    .line 914
    if-nez v16, :cond_1ba

    .line 919
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2, v14}, [Ljava/lang/Object;

    move-result-object v1

    const/16 v2, 0x753f

    invoke-static {v2, v1}, Landroid/util/EventLog;->writeEvent(I[Ljava/lang/Object;)I

    .line 921
    if-nez v5, :cond_172

    .line 924
    iget v2, v7, Lcom/android/server/am/ProcessRecord;->uid:I

    new-instance v3, Lcom/android/server/am/AppErrors$BadProcessInfo;

    move-object v1, v3

    move v12, v2

    move/from16 v20, v11

    move/from16 v21, v15

    move-object/from16 v11, v23

    move-object v15, v3

    .end local v15    # "uid":I
    .end local v23    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .local v11, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .local v20, "quickCrash":Z
    .local v21, "uid":I
    move-wide v2, v9

    move-object/from16 v23, v4

    .end local v4    # "proc":Lcom/android/server/wm/WindowProcessController;
    .local v23, "proc":Lcom/android/server/wm/WindowProcessController;
    move-object/from16 v4, p3

    move/from16 v24, v5

    .end local v5    # "isolated":Z
    .local v24, "isolated":Z
    move-object/from16 v5, p4

    move-wide/from16 v25, v9

    move v9, v6

    .end local v6    # "userId":I
    .local v9, "userId":I
    .local v25, "now":J
    move-object/from16 v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/android/server/am/AppErrors$BadProcessInfo;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v14, v12, v15}, Lcom/android/server/am/AppErrors;->markBadProcess(Ljava/lang/String;ILcom/android/server/am/AppErrors$BadProcessInfo;)V

    .line 926
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    iget v2, v7, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v1, v14, v2}, Lcom/android/internal/app/ProcessMap;->remove(Ljava/lang/String;I)Ljava/lang/Object;

    .line 927
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    iget v2, v7, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v1, v14, v2}, Lcom/android/internal/app/ProcessMap;->remove(Ljava/lang/String;I)Ljava/lang/Object;

    goto :goto_17f

    .line 921
    .end local v20    # "quickCrash":Z
    .end local v21    # "uid":I
    .end local v24    # "isolated":Z
    .end local v25    # "now":J
    .restart local v4    # "proc":Lcom/android/server/wm/WindowProcessController;
    .restart local v5    # "isolated":Z
    .restart local v6    # "userId":I
    .local v9, "now":J
    .local v11, "quickCrash":Z
    .restart local v15    # "uid":I
    .local v23, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :cond_172
    move/from16 v24, v5

    move-wide/from16 v25, v9

    move/from16 v20, v11

    move/from16 v21, v15

    move-object/from16 v11, v23

    move-object/from16 v23, v4

    move v9, v6

    .line 929
    .end local v4    # "proc":Lcom/android/server/wm/WindowProcessController;
    .end local v5    # "isolated":Z
    .end local v6    # "userId":I
    .end local v15    # "uid":I
    .local v9, "userId":I
    .local v11, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local v20    # "quickCrash":Z
    .restart local v21    # "uid":I
    .local v23, "proc":Lcom/android/server/wm/WindowProcessController;
    .restart local v24    # "isolated":Z
    .restart local v25    # "now":J
    :goto_17f
    const/4 v1, 0x1

    invoke-virtual {v11, v1}, Lcom/android/server/am/ProcessErrorStateRecord;->setBad(Z)V

    .line 930
    invoke-virtual {v7, v1}, Lcom/android/server/am/ProcessRecord;->setRemoved(Z)V

    .line 931
    const-class v1, Lcom/android/server/usage/AppStandbyInternal;

    .line 932
    invoke-static {v1}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    move-object v10, v1

    check-cast v10, Lcom/android/server/usage/AppStandbyInternal;

    .line 933
    .local v10, "appStandbyInternal":Lcom/android/server/usage/AppStandbyInternal;
    if-eqz v10, :cond_1a0

    .line 934
    nop

    .line 938
    iget-object v1, v7, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    if-eqz v1, :cond_19b

    iget-object v1, v7, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    goto :goto_19c

    :cond_19b
    move-object v1, v14

    .line 934
    :goto_19c
    const/4 v2, 0x4

    invoke-interface {v10, v1, v9, v2}, Lcom/android/server/usage/AppStandbyInternal;->restrictApp(Ljava/lang/String;II)V

    .line 944
    :cond_1a0
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    const/4 v5, 0x4

    const-string v6, "crash"

    const/4 v3, 0x0

    move-object/from16 v2, p1

    move/from16 v4, v19

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/am/ProcessList;->removeProcessLocked(Lcom/android/server/am/ProcessRecord;ZZILjava/lang/String;)Z

    .line 946
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wm/ActivityTaskManagerInternal;->resumeTopActivities(Z)V

    .line 947
    if-nez v13, :cond_1c8

    .line 948
    return v2

    .line 914
    .end local v10    # "appStandbyInternal":Lcom/android/server/usage/AppStandbyInternal;
    .end local v20    # "quickCrash":Z
    .end local v21    # "uid":I
    .end local v24    # "isolated":Z
    .end local v25    # "now":J
    .restart local v4    # "proc":Lcom/android/server/wm/WindowProcessController;
    .restart local v5    # "isolated":Z
    .restart local v6    # "userId":I
    .local v9, "now":J
    .local v11, "quickCrash":Z
    .restart local v15    # "uid":I
    .local v23, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :cond_1ba
    move/from16 v24, v5

    move-wide/from16 v25, v9

    move/from16 v20, v11

    move/from16 v21, v15

    move-object/from16 v11, v23

    const/4 v2, 0x0

    move-object/from16 v23, v4

    move v9, v6

    .line 951
    .end local v4    # "proc":Lcom/android/server/wm/WindowProcessController;
    .end local v5    # "isolated":Z
    .end local v6    # "userId":I
    .end local v15    # "uid":I
    .local v9, "userId":I
    .local v11, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local v20    # "quickCrash":Z
    .restart local v21    # "uid":I
    .local v23, "proc":Lcom/android/server/wm/WindowProcessController;
    .restart local v24    # "isolated":Z
    .restart local v25    # "now":J
    :cond_1c8
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v1, v2}, Lcom/android/server/wm/ActivityTaskManagerInternal;->resumeTopActivities(Z)V

    .line 964
    :goto_1cf
    if-eqz v8, :cond_1d6

    if-eqz v19, :cond_1d6

    .line 965
    const/4 v1, 0x1

    iput-boolean v1, v8, Lcom/android/server/am/AppErrorDialog$Data;->isRestartableForService:Z

    .line 972
    :cond_1d6
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/wm/WindowProcessController;->isHomeProcess()Z

    move-result v1

    if-eqz v1, :cond_1ed

    invoke-virtual/range {v23 .. v23}, Lcom/android/server/wm/WindowProcessController;->hasActivities()Z

    move-result v1

    if-eqz v1, :cond_1ed

    iget-object v1, v7, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-nez v1, :cond_1ed

    .line 973
    invoke-virtual/range {v23 .. v23}, Lcom/android/server/wm/WindowProcessController;->clearPackagePreferredForHomeActivities()V

    .line 976
    :cond_1ed
    if-nez v24, :cond_209

    .line 979
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    move/from16 v3, v21

    .end local v21    # "uid":I
    .local v3, "uid":I
    invoke-virtual {v1, v14, v3, v2}, Lcom/android/internal/app/ProcessMap;->put(Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    .line 980
    iget-object v1, v0, Lcom/android/server/am/AppErrors;->mProcessCrashTimesPersistent:Lcom/android/internal/app/ProcessMap;

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v14, v3, v2}, Lcom/android/internal/app/ProcessMap;->put(Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    .line 981
    move-wide/from16 v1, v25

    .end local v25    # "now":J
    .local v1, "now":J
    invoke-direct {v0, v14, v3, v1, v2}, Lcom/android/server/am/AppErrors;->updateProcessCrashCountLBp(Ljava/lang/String;IJ)V

    goto :goto_20d

    .line 976
    .end local v1    # "now":J
    .end local v3    # "uid":I
    .restart local v21    # "uid":I
    .restart local v25    # "now":J
    :cond_209
    move/from16 v3, v21

    move-wide/from16 v1, v25

    .line 984
    .end local v21    # "uid":I
    .end local v25    # "now":J
    .restart local v1    # "now":J
    .restart local v3    # "uid":I
    :goto_20d
    invoke-virtual {v11}, Lcom/android/server/am/ProcessErrorStateRecord;->getCrashHandler()Ljava/lang/Runnable;

    move-result-object v4

    if-eqz v4, :cond_21e

    .line 985
    iget-object v4, v0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v4, v4, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    invoke-virtual {v11}, Lcom/android/server/am/ProcessErrorStateRecord;->getCrashHandler()Ljava/lang/Runnable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 987
    :cond_21e
    const/4 v4, 0x1

    return v4
.end method

.method private isProcOverCrashLimitLBp(Lcom/android/server/am/ProcessRecord;J)Z
    .registers 9
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "now"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mBadProcessLock"
        }
    .end annotation

    .line 1003
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget v2, p1, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v0, v1, v2}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 1004
    .local v0, "crashCount":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    iget-boolean v1, p1, Lcom/android/server/am/ProcessRecord;->isolated:Z

    if-nez v1, :cond_30

    if-eqz v0, :cond_30

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    .line 1005
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    sget-wide v3, Lcom/android/server/am/ActivityManagerConstants;->PROCESS_CRASH_COUNT_RESET_INTERVAL:J

    add-long/2addr v1, v3

    cmp-long v1, p2, v1

    nop

    if-gez v1, :cond_30

    iget-object v1, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    .line 1006
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sget v2, Lcom/android/server/am/ActivityManagerConstants;->PROCESS_CRASH_COUNT_LIMIT:I

    if-lt v1, v2, :cond_30

    const/4 v1, 0x1

    goto :goto_31

    :cond_30
    const/4 v1, 0x0

    .line 1004
    :goto_31
    return v1
.end method

.method private killAppImmediateLSP(Lcom/android/server/am/ProcessRecord;IILjava/lang/String;Ljava/lang/String;)V
    .registers 16
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "reasonCode"    # I
    .param p3, "subReason"    # I
    .param p4, "reason"    # Ljava/lang/String;
    .param p5, "killReason"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 472
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    .line 473
    .local v0, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/am/ProcessErrorStateRecord;->setCrashing(Z)V

    .line 474
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/android/server/am/ProcessErrorStateRecord;->setCrashingReport(Landroid/app/ActivityManager$ProcessErrorStateInfo;)V

    .line 475
    invoke-virtual {v0, v1}, Lcom/android/server/am/ProcessErrorStateRecord;->setNotResponding(Z)V

    .line 476
    invoke-virtual {v0, v2}, Lcom/android/server/am/ProcessErrorStateRecord;->setNotRespondingReport(Landroid/app/ActivityManager$ProcessErrorStateInfo;)V

    .line 477
    iget-object v1, v0, Lcom/android/server/am/ProcessErrorStateRecord;->mApp:Lcom/android/server/am/ProcessRecord;

    invoke-virtual {v1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v1

    .line 478
    .local v1, "pid":I
    if-lez v1, :cond_32

    sget v2, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    if-eq v1, v2, :cond_32

    .line 479
    iget-object v2, p0, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v2

    .line 480
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p4

    :try_start_26
    invoke-direct/range {v3 .. v9}, Lcom/android/server/am/AppErrors;->handleAppCrashLSPB(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/am/AppErrorDialog$Data;)Z

    .line 482
    monitor-exit v2
    :try_end_2a
    .catchall {:try_start_26 .. :try_end_2a} :catchall_2f

    .line 483
    const/4 v2, 0x1

    invoke-virtual {p1, p5, p2, p3, v2}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IIZ)V

    goto :goto_32

    .line 482
    :catchall_2f
    move-exception v3

    :try_start_30
    monitor-exit v2
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_2f

    throw v3

    .line 485
    :cond_32
    :goto_32
    return-void
.end method

.method private synthetic lambda$handleAppCrashInActivityController$1(Landroid/app/ApplicationErrorReport$CrashInfo;Ljava/lang/String;ILcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 21
    .param p1, "crashInfo"    # Landroid/app/ApplicationErrorReport$CrashInfo;
    .param p2, "name"    # Ljava/lang/String;
    .param p3, "pid"    # I
    .param p4, "r"    # Lcom/android/server/am/ProcessRecord;
    .param p5, "shortMsg"    # Ljava/lang/String;
    .param p6, "longMsg"    # Ljava/lang/String;
    .param p7, "stackTrace"    # Ljava/lang/String;
    .param p8, "uid"    # I

    .line 744
    move-object v0, p2

    move v7, p3

    move-object/from16 v8, p4

    sget-boolean v1, Landroid/os/Build;->IS_DEBUGGABLE:Z

    const-string v2, "ActivityManager"

    if-eqz v1, :cond_3a

    move-object v9, p1

    iget-object v1, v9, Landroid/app/ApplicationErrorReport$CrashInfo;->exceptionClassName:Ljava/lang/String;

    .line 745
    const-string v3, "Native crash"

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    .line 746
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Skip killing native crashed app "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") during testing"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v11, p0

    move/from16 v10, p8

    goto :goto_8c

    .line 744
    :cond_3a
    move-object v9, p1

    .line 749
    :cond_3b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Force-killing crashed app "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " at watcher\'s request"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 750
    if-eqz v8, :cond_75

    .line 751
    const/4 v6, 0x0

    move-object v1, p0

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/am/AppErrors;->makeAppCrashingLocked(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/am/AppErrorDialog$Data;)Z

    move-result v1

    if-nez v1, :cond_71

    .line 752
    const/4 v1, 0x4

    const/4 v2, 0x1

    const-string v3, "crash"

    invoke-virtual {v8, v3, v1, v2}, Lcom/android/server/am/ProcessRecord;->killLocked(Ljava/lang/String;IZ)V

    move-object v11, p0

    move/from16 v10, p8

    goto :goto_8c

    .line 751
    :cond_71
    move-object v11, p0

    move/from16 v10, p8

    goto :goto_8c

    .line 756
    :cond_75
    invoke-static {p3}, Landroid/os/Process;->killProcess(I)V

    .line 757
    move/from16 v10, p8

    invoke-static {v10, p3}, Lcom/android/server/am/ProcessList;->killProcessGroup(II)V

    .line 758
    move-object v11, p0

    iget-object v1, v11, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    const/4 v5, 0x0

    const-string v6, "crash"

    const/4 v4, 0x4

    move v2, p3

    move/from16 v3, p8

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/am/ProcessList;->noteAppKill(IIIILjava/lang/String;)V

    .line 764
    :goto_8c
    return-void
.end method

.method private synthetic lambda$scheduleAppCrashLocked$0(Lcom/android/server/am/ProcessRecord;)V
    .registers 10
    .param p1, "p"    # Lcom/android/server/am/ProcessRecord;

    .line 548
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 549
    :try_start_6
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v1
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_24

    .line 550
    :try_start_c
    const-string/jumbo v6, "forced"

    const-string/jumbo v7, "killed for invalid state"

    const/16 v4, 0xd

    const/16 v5, 0xe

    move-object v2, p0

    move-object v3, p1

    invoke-direct/range {v2 .. v7}, Lcom/android/server/am/AppErrors;->killAppImmediateLSP(Lcom/android/server/am/ProcessRecord;IILjava/lang/String;Ljava/lang/String;)V

    .line 553
    monitor-exit v1
    :try_end_1c
    .catchall {:try_start_c .. :try_end_1c} :catchall_26

    :try_start_1c
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 554
    monitor-exit v0
    :try_end_20
    .catchall {:try_start_1c .. :try_end_20} :catchall_24

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 555
    return-void

    .line 554
    :catchall_24
    move-exception v1

    goto :goto_2c

    .line 553
    :catchall_26
    move-exception v2

    :try_start_27
    monitor-exit v1
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    :try_start_28
    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .end local p0    # "this":Lcom/android/server/am/AppErrors;
    .end local p1    # "p":Lcom/android/server/am/ProcessRecord;
    throw v2

    .line 554
    .restart local p0    # "this":Lcom/android/server/am/AppErrors;
    .restart local p1    # "p":Lcom/android/server/am/ProcessRecord;
    :goto_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_28 .. :try_end_2d} :catchall_24

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private makeAppCrashingLocked(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/am/AppErrorDialog$Data;)Z
    .registers 16
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "shortMsg"    # Ljava/lang/String;
    .param p3, "longMsg"    # Ljava/lang/String;
    .param p4, "stackTrace"    # Ljava/lang/String;
    .param p5, "data"    # Lcom/android/server/am/AppErrorDialog$Data;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 770
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v0

    .line 771
    :try_start_6
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    .line 772
    .local v1, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/android/server/am/ProcessErrorStateRecord;->setCrashing(Z)V

    .line 773
    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v3, p0

    move-object v4, p1

    move-object v7, p2

    move-object v8, p3

    move-object v9, p4

    invoke-virtual/range {v3 .. v9}, Lcom/android/server/am/AppErrors;->generateProcessError(Lcom/android/server/am/ProcessRecord;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/ActivityManager$ProcessErrorStateInfo;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/server/am/ProcessErrorStateRecord;->setCrashingReport(Landroid/app/ActivityManager$ProcessErrorStateInfo;)V

    .line 776
    invoke-virtual {v1}, Lcom/android/server/am/ProcessErrorStateRecord;->startAppProblemLSP()V

    .line 777
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getWindowProcessController()Lcom/android/server/wm/WindowProcessController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/WindowProcessController;->stopFreezingActivities()V

    .line 778
    iget-object v2, p0, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_27
    .catchall {:try_start_6 .. :try_end_27} :catchall_3a

    .line 779
    :try_start_27
    const-string/jumbo v5, "force-crash"

    move-object v3, p0

    move-object v4, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    move-object v9, p5

    invoke-direct/range {v3 .. v9}, Lcom/android/server/am/AppErrors;->handleAppCrashLSPB(Lcom/android/server/am/ProcessRecord;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/am/AppErrorDialog$Data;)Z

    move-result v3

    monitor-exit v2
    :try_end_35
    .catchall {:try_start_27 .. :try_end_35} :catchall_3c

    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_3a

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    return v3

    .line 782
    .end local v1    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :catchall_3a
    move-exception v1

    goto :goto_3f

    .line 781
    .restart local v1    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :catchall_3c
    move-exception v3

    :try_start_3d
    monitor-exit v2
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    .end local p0    # "this":Lcom/android/server/am/AppErrors;
    .end local p1    # "app":Lcom/android/server/am/ProcessRecord;
    .end local p2    # "shortMsg":Ljava/lang/String;
    .end local p3    # "longMsg":Ljava/lang/String;
    .end local p4    # "stackTrace":Ljava/lang/String;
    .end local p5    # "data":Lcom/android/server/am/AppErrorDialog$Data;
    :try_start_3e
    throw v3

    .line 782
    .end local v1    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local p0    # "this":Lcom/android/server/am/AppErrors;
    .restart local p1    # "app":Lcom/android/server/am/ProcessRecord;
    .restart local p2    # "shortMsg":Ljava/lang/String;
    .restart local p3    # "longMsg":Ljava/lang/String;
    .restart local p4    # "stackTrace":Ljava/lang/String;
    .restart local p5    # "data":Lcom/android/server/am/AppErrorDialog$Data;
    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3e .. :try_end_40} :catchall_3a

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v1
.end method

.method private resetProcessCrashMapLBp(Landroid/util/SparseArray;ZII)V
    .registers 9
    .param p2, "resetEntireUser"    # Z
    .param p3, "appId"    # I
    .param p4, "userId"    # I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mBadProcessLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "*>;ZII)V"
        }
    .end annotation

    .line 418
    .local p1, "ba":Landroid/util/SparseArray;, "Landroid/util/SparseArray<*>;"
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_6
    if-ltz v0, :cond_31

    .line 419
    const/4 v1, 0x0

    .line 420
    .local v1, "remove":Z
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 421
    .local v2, "entUid":I
    if-nez p2, :cond_22

    .line 422
    const/4 v3, -0x1

    if-ne p4, v3, :cond_1a

    .line 423
    invoke-static {v2}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v3

    if-ne v3, p3, :cond_29

    .line 424
    const/4 v1, 0x1

    goto :goto_29

    .line 427
    :cond_1a
    invoke-static {p4, p3}, Landroid/os/UserHandle;->getUid(II)I

    move-result v3

    if-ne v2, v3, :cond_29

    .line 428
    const/4 v1, 0x1

    goto :goto_29

    .line 431
    :cond_22
    invoke-static {v2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    if-ne v3, p4, :cond_29

    .line 432
    const/4 v1, 0x1

    .line 434
    :cond_29
    :goto_29
    if-eqz v1, :cond_2e

    .line 435
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->removeAt(I)V

    .line 418
    .end local v1    # "remove":Z
    .end local v2    # "entUid":I
    :cond_2e
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_31
    nop

    .line 438
    .end local v0    # "i":I
    return-void
.end method

.method private stopReportingCrashesLBp(Lcom/android/server/am/ProcessRecord;)V
    .registers 4
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mBadProcessLock"
        }
    .end annotation

    .line 1086
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mAppsNotReportingCrashes:Landroid/util/ArraySet;

    if-nez v0, :cond_b

    .line 1087
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/AppErrors;->mAppsNotReportingCrashes:Landroid/util/ArraySet;

    .line 1089
    :cond_b
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mAppsNotReportingCrashes:Landroid/util/ArraySet;

    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 1090
    return-void
.end method

.method private updateProcessCrashCountLBp(Ljava/lang/String;IJ)V
    .registers 11
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "now"    # J
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mBadProcessLock"
        }
    .end annotation

    .line 992
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 993
    .local v0, "count":Landroid/util/Pair;, "Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;"
    const/4 v1, 0x1

    if-eqz v0, :cond_1a

    iget-object v2, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sget-wide v4, Lcom/android/server/am/ActivityManagerConstants;->PROCESS_CRASH_COUNT_RESET_INTERVAL:J

    add-long/2addr v2, v4

    cmp-long v2, v2, p3

    if-gez v2, :cond_1b

    :cond_1a
    goto :goto_33

    .line 996
    :cond_1b
    new-instance v2, Landroid/util/Pair;

    iget-object v3, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    iget-object v4, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v0, v2

    goto :goto_41

    .line 994
    :goto_33
    new-instance v2, Landroid/util/Pair;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v0, v2

    .line 998
    :goto_41
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1, p1, p2, v0}, Lcom/android/internal/app/ProcessMap;->put(Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    .line 999
    return-void
.end method


# virtual methods
.method clearBadProcess(Ljava/lang/String;I)V
    .registers 6
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 368
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v0

    .line 369
    :try_start_3
    new-instance v1, Lcom/android/internal/app/ProcessMap;

    invoke-direct {v1}, Lcom/android/internal/app/ProcessMap;-><init>()V

    .line 370
    .local v1, "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    iget-object v2, p0, Lcom/android/server/am/AppErrors;->mBadProcesses:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1, v2}, Lcom/android/internal/app/ProcessMap;->putAll(Lcom/android/internal/app/ProcessMap;)V

    .line 371
    invoke-virtual {v1, p1, p2}, Lcom/android/internal/app/ProcessMap;->remove(Ljava/lang/String;I)Ljava/lang/Object;

    .line 372
    iput-object v1, p0, Lcom/android/server/am/AppErrors;->mBadProcesses:Lcom/android/internal/app/ProcessMap;

    .line 373
    .end local v1    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    monitor-exit v0

    .line 374
    return-void

    .line 373
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method crashApplication(Lcom/android/server/am/ProcessRecord;Landroid/app/ApplicationErrorReport$CrashInfo;)V
    .registers 8
    .param p1, "r"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "crashInfo"    # Landroid/app/ApplicationErrorReport$CrashInfo;

    .line 577
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    .line 578
    .local v0, "callingPid":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 580
    .local v1, "callingUid":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 582
    .local v2, "origId":J
    :try_start_c
    invoke-direct {p0, p1, p2, v0, v1}, Lcom/android/server/am/AppErrors;->crashApplicationInner(Lcom/android/server/am/ProcessRecord;Landroid/app/ApplicationErrorReport$CrashInfo;II)V
    :try_end_f
    .catchall {:try_start_c .. :try_end_f} :catchall_14

    .line 584
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 585
    nop

    .line 586
    return-void

    .line 584
    :catchall_14
    move-exception v4

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 585
    throw v4
.end method

.method createAppErrorIntentLOSP(Lcom/android/server/am/ProcessRecord;JLandroid/app/ApplicationErrorReport$CrashInfo;)Landroid/content/Intent;
    .registers 8
    .param p1, "r"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "timeMillis"    # J
    .param p4, "crashInfo"    # Landroid/app/ApplicationErrorReport$CrashInfo;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        anyOf = {
            "mService",
            "mProcLock"
        }
    .end annotation

    .line 817
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/am/AppErrors;->createAppErrorReportLOSP(Lcom/android/server/am/ProcessRecord;JLandroid/app/ApplicationErrorReport$CrashInfo;)Landroid/app/ApplicationErrorReport;

    move-result-object v0

    .line 818
    .local v0, "report":Landroid/app/ApplicationErrorReport;
    if-nez v0, :cond_8

    .line 819
    const/4 v1, 0x0

    return-object v1

    .line 821
    :cond_8
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.APP_ERROR"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 822
    .local v1, "result":Landroid/content/Intent;
    iget-object v2, p1, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    invoke-virtual {v2}, Lcom/android/server/am/ProcessErrorStateRecord;->getErrorReportReceiver()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 823
    const-string v2, "android.intent.extra.BUG_REPORT"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 824
    const/high16 v2, 0x10000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 825
    return-object v1
.end method

.method dumpDebugLPr(Landroid/util/proto/ProtoOutputStream;JLjava/lang/String;)V
    .registers 33
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
    .param p2, "fieldId"    # J
    .param p4, "dumpPackage"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProcLock"
        }
    .end annotation

    .line 170
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    iget-object v4, v1, Lcom/android/server/am/AppErrors;->mBadProcesses:Lcom/android/internal/app/ProcessMap;

    .line 171
    .local v4, "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v0}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-virtual {v4}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 172
    return-void

    .line 175
    :cond_1f
    invoke-virtual/range {p1 .. p3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v5

    .line 176
    .local v5, "token":J
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 177
    .local v7, "now":J
    const-wide v9, 0x10300000001L

    invoke-virtual {v2, v9, v10, v7, v8}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 179
    invoke-virtual {v4}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_12b

    .line 180
    invoke-virtual {v4}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    .line 181
    .local v0, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v15

    .line 182
    .local v15, "processCount":I
    const/16 v16, 0x0

    move/from16 v11, v16

    .local v11, "ip":I
    :goto_45
    if-ge v11, v15, :cond_120

    .line 183
    const-wide v9, 0x20b00000003L

    invoke-virtual {v2, v9, v10}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v9

    .line 184
    .local v9, "btoken":J
    invoke-virtual {v0, v11}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 185
    .local v12, "pname":Ljava/lang/String;
    invoke-virtual {v0, v11}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v13, v16

    check-cast v13, Landroid/util/SparseArray;

    .line 186
    .local v13, "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    invoke-virtual {v13}, Landroid/util/SparseArray;->size()I

    move-result v14

    .line 188
    .local v14, "uidCount":I
    move-wide/from16 v19, v7

    const-wide v7, 0x10900000001L

    .end local v7    # "now":J
    .local v19, "now":J
    invoke-virtual {v2, v7, v8, v12}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 189
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_6d
    if-ge v7, v14, :cond_109

    .line 190
    invoke-virtual {v13, v7}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v8

    .line 191
    .local v8, "puid":I
    move-object/from16 v16, v0

    .end local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .local v16, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getProcessNamesLOSP()Lcom/android/internal/app/ProcessMap;

    move-result-object v0

    invoke-virtual {v0, v12, v8}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/ProcessRecord;

    .line 192
    .local v0, "r":Lcom/android/server/am/ProcessRecord;
    if-eqz v3, :cond_a9

    if-eqz v0, :cond_9c

    .line 193
    move-object/from16 v21, v4

    .end local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .local v21, "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getPkgList()Lcom/android/server/am/PackageList;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/android/server/am/PackageList;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ab

    .line 194
    move-wide/from16 v26, v5

    move-object/from16 v22, v12

    move-object/from16 v23, v13

    move/from16 v25, v14

    move/from16 v24, v15

    goto :goto_f7

    .line 192
    .end local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    :cond_9c
    move-object/from16 v21, v4

    .end local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    move-wide/from16 v26, v5

    move-object/from16 v22, v12

    move-object/from16 v23, v13

    move/from16 v25, v14

    move/from16 v24, v15

    goto :goto_f7

    .end local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    :cond_a9
    move-object/from16 v21, v4

    .line 196
    .end local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    :cond_ab
    invoke-virtual {v13, v7}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/am/AppErrors$BadProcessInfo;

    .line 197
    .local v4, "info":Lcom/android/server/am/AppErrors$BadProcessInfo;
    move-object/from16 v22, v12

    move-object/from16 v23, v13

    move/from16 v25, v14

    move/from16 v24, v15

    const-wide v12, 0x20b00000002L

    .end local v12    # "pname":Ljava/lang/String;
    .end local v13    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v14    # "uidCount":I
    .end local v15    # "processCount":I
    .local v22, "pname":Ljava/lang/String;
    .local v23, "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .local v24, "processCount":I
    .local v25, "uidCount":I
    invoke-virtual {v2, v12, v13}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v14

    .line 198
    .local v14, "etoken":J
    const-wide v12, 0x10500000001L

    invoke-virtual {v2, v12, v13, v8}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 199
    iget-wide v12, v4, Lcom/android/server/am/AppErrors$BadProcessInfo;->time:J

    move-wide/from16 v26, v5

    const-wide v5, 0x10300000002L

    .end local v5    # "token":J
    .local v26, "token":J
    invoke-virtual {v2, v5, v6, v12, v13}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 200
    const-wide v12, 0x10900000003L

    iget-object v5, v4, Lcom/android/server/am/AppErrors$BadProcessInfo;->shortMsg:Ljava/lang/String;

    invoke-virtual {v2, v12, v13, v5}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 201
    const-wide v5, 0x10900000004L

    iget-object v12, v4, Lcom/android/server/am/AppErrors$BadProcessInfo;->longMsg:Ljava/lang/String;

    invoke-virtual {v2, v5, v6, v12}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 202
    const-wide v5, 0x10900000005L

    iget-object v12, v4, Lcom/android/server/am/AppErrors$BadProcessInfo;->stack:Ljava/lang/String;

    invoke-virtual {v2, v5, v6, v12}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 203
    invoke-virtual {v2, v14, v15}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 189
    .end local v0    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v4    # "info":Lcom/android/server/am/AppErrors$BadProcessInfo;
    .end local v8    # "puid":I
    .end local v14    # "etoken":J
    :goto_f7
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, v16

    move-object/from16 v4, v21

    move-object/from16 v12, v22

    move-object/from16 v13, v23

    move/from16 v15, v24

    move/from16 v14, v25

    move-wide/from16 v5, v26

    goto/16 :goto_6d

    .end local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .end local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v22    # "pname":Ljava/lang/String;
    .end local v23    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v24    # "processCount":I
    .end local v25    # "uidCount":I
    .end local v26    # "token":J
    .local v0, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .local v4, "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v5    # "token":J
    .restart local v12    # "pname":Ljava/lang/String;
    .restart local v13    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .local v14, "uidCount":I
    .restart local v15    # "processCount":I
    :cond_109
    move-object/from16 v16, v0

    move-object/from16 v21, v4

    move-wide/from16 v26, v5

    move-object/from16 v22, v12

    move-object/from16 v23, v13

    move/from16 v25, v14

    move/from16 v24, v15

    .line 205
    .end local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .end local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v5    # "token":J
    .end local v7    # "i":I
    .end local v12    # "pname":Ljava/lang/String;
    .end local v13    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v14    # "uidCount":I
    .end local v15    # "processCount":I
    .restart local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .restart local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v22    # "pname":Ljava/lang/String;
    .restart local v23    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v24    # "processCount":I
    .restart local v25    # "uidCount":I
    .restart local v26    # "token":J
    invoke-virtual {v2, v9, v10}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 182
    .end local v9    # "btoken":J
    .end local v22    # "pname":Ljava/lang/String;
    .end local v23    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v25    # "uidCount":I
    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v7, v19

    goto/16 :goto_45

    .end local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .end local v19    # "now":J
    .end local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v24    # "processCount":I
    .end local v26    # "token":J
    .restart local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .restart local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v5    # "token":J
    .local v7, "now":J
    .restart local v15    # "processCount":I
    :cond_120
    move-object/from16 v16, v0

    move-object/from16 v21, v4

    move-wide/from16 v26, v5

    move-wide/from16 v19, v7

    move/from16 v24, v15

    .end local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .end local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v5    # "token":J
    .end local v7    # "now":J
    .end local v15    # "processCount":I
    .restart local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .restart local v19    # "now":J
    .restart local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v24    # "processCount":I
    .restart local v26    # "token":J
    goto :goto_131

    .line 179
    .end local v11    # "ip":I
    .end local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .end local v19    # "now":J
    .end local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v24    # "processCount":I
    .end local v26    # "token":J
    .restart local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v5    # "token":J
    .restart local v7    # "now":J
    :cond_12b
    move-object/from16 v21, v4

    move-wide/from16 v26, v5

    move-wide/from16 v19, v7

    .line 209
    .end local v4    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v5    # "token":J
    .end local v7    # "now":J
    .restart local v19    # "now":J
    .restart local v21    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v26    # "token":J
    :goto_131
    iget-object v4, v1, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v4

    .line 210
    :try_start_134
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v0}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0
    :try_end_13e
    .catchall {:try_start_134 .. :try_end_13e} :catchall_208

    if-nez v0, :cond_201

    .line 211
    :try_start_140
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v0}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    .line 212
    .local v0, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v5

    .line 213
    .local v5, "procCount":I
    const/4 v6, 0x0

    .local v6, "ip":I
    :goto_14b
    if-ge v6, v5, :cond_200

    .line 214
    const-wide v7, 0x20b00000002L

    invoke-virtual {v2, v7, v8}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v9

    move-wide v7, v9

    .line 215
    .local v7, "ctoken":J
    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    .line 216
    .local v9, "pname":Ljava/lang/String;
    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/util/SparseArray;

    .line 217
    .local v10, "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    invoke-virtual {v10}, Landroid/util/SparseArray;->size()I

    move-result v11

    .line 219
    .local v11, "uidCount":I
    const-wide v12, 0x10900000001L

    invoke-virtual {v2, v12, v13, v9}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 220
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_170
    if-ge v14, v11, :cond_1ec

    .line 221
    invoke-virtual {v10, v14}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v15

    .line 222
    .local v15, "puid":I
    iget-object v12, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v12}, Lcom/android/server/am/ActivityManagerService;->getProcessNamesLOSP()Lcom/android/internal/app/ProcessMap;

    move-result-object v12

    invoke-virtual {v12, v9, v15}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/android/server/am/ProcessRecord;

    .line 223
    .local v12, "r":Lcom/android/server/am/ProcessRecord;
    nop

    nop

    if-eqz v3, :cond_1ad

    if-eqz v12, :cond_1a2

    .line 224
    invoke-virtual {v12}, Lcom/android/server/am/ProcessRecord;->getPkgList()Lcom/android/server/am/PackageList;

    move-result-object v13

    invoke-virtual {v13, v3}, Lcom/android/server/am/PackageList;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_1ad

    .line 225
    move-object v13, v0

    move-object/from16 v16, v9

    move-object/from16 v24, v10

    const-wide v9, 0x10300000002L

    goto :goto_1dd

    .line 236
    .end local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v5    # "procCount":I
    .end local v6    # "ip":I
    .end local v7    # "ctoken":J
    .end local v9    # "pname":Ljava/lang/String;
    .end local v10    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .end local v11    # "uidCount":I
    .end local v12    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v14    # "i":I
    .end local v15    # "puid":I
    :catchall_19d
    move-exception v0

    move-wide/from16 v5, v26

    goto/16 :goto_20b

    .line 223
    .restart local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .restart local v5    # "procCount":I
    .restart local v6    # "ip":I
    .restart local v7    # "ctoken":J
    .restart local v9    # "pname":Ljava/lang/String;
    .restart local v10    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .restart local v11    # "uidCount":I
    .restart local v12    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v14    # "i":I
    .restart local v15    # "puid":I
    :cond_1a2
    move-object v13, v0

    move-object/from16 v16, v9

    move-object/from16 v24, v10

    const-wide v9, 0x10300000002L

    goto :goto_1dd

    .line 227
    :cond_1ad
    move-object v13, v0

    const-wide v0, 0x20b00000002L

    .end local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .local v13, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    invoke-virtual {v2, v0, v1}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v17

    move-wide/from16 v22, v17

    .line 228
    .local v22, "etoken":J
    const-wide v0, 0x10500000001L

    invoke-virtual {v2, v0, v1, v15}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 229
    nop

    .line 230
    invoke-virtual {v10, v14}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Long;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    .line 229
    move-object/from16 v16, v9

    move-object/from16 v24, v10

    const-wide v9, 0x10300000002L

    .end local v9    # "pname":Ljava/lang/String;
    .end local v10    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .local v16, "pname":Ljava/lang/String;
    .local v24, "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    invoke-virtual {v2, v9, v10, v0, v1}, Landroid/util/proto/ProtoOutputStream;->write(JJ)V

    .line 231
    move-wide/from16 v0, v22

    .end local v22    # "etoken":J
    .local v0, "etoken":J
    invoke-virtual {v2, v0, v1}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 220
    .end local v0    # "etoken":J
    .end local v12    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "puid":I
    :goto_1dd
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p0

    move-object v0, v13

    move-object/from16 v9, v16

    move-object/from16 v10, v24

    const-wide v12, 0x10900000001L

    goto :goto_170

    .end local v13    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v16    # "pname":Ljava/lang/String;
    .end local v24    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .local v0, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .restart local v9    # "pname":Ljava/lang/String;
    .restart local v10    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    :cond_1ec
    move-object v13, v0

    move-object/from16 v16, v9

    move-object/from16 v24, v10

    const-wide v9, 0x10300000002L

    .line 233
    .end local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v9    # "pname":Ljava/lang/String;
    .end local v10    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .end local v14    # "i":I
    .restart local v13    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .restart local v16    # "pname":Ljava/lang/String;
    .restart local v24    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    invoke-virtual {v2, v7, v8}, Landroid/util/proto/ProtoOutputStream;->end(J)V
    :try_end_1f9
    .catchall {:try_start_140 .. :try_end_1f9} :catchall_19d

    .line 213
    .end local v7    # "ctoken":J
    .end local v11    # "uidCount":I
    .end local v16    # "pname":Ljava/lang/String;
    .end local v24    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v1, p0

    move-object v0, v13

    goto/16 :goto_14b

    .end local v13    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .restart local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    :cond_200
    move-object v13, v0

    .line 236
    .end local v0    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v5    # "procCount":I
    .end local v6    # "ip":I
    :cond_201
    :try_start_201
    monitor-exit v4
    :try_end_202
    .catchall {:try_start_201 .. :try_end_202} :catchall_208

    .line 238
    move-wide/from16 v5, v26

    .end local v26    # "token":J
    .local v5, "token":J
    invoke-virtual {v2, v5, v6}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 239
    return-void

    .line 236
    .end local v5    # "token":J
    .restart local v26    # "token":J
    :catchall_208
    move-exception v0

    move-wide/from16 v5, v26

    .end local v26    # "token":J
    .restart local v5    # "token":J
    :goto_20b
    :try_start_20b
    monitor-exit v4
    :try_end_20c
    .catchall {:try_start_20b .. :try_end_20c} :catchall_20d

    throw v0

    :catchall_20d
    move-exception v0

    goto :goto_20b
.end method

.method dumpLPr(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;ZLjava/lang/String;)Z
    .registers 25
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "needSep"    # Z
    .param p4, "dumpPackage"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mProcLock"
        }
    .end annotation

    .line 243
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    .line 244
    .local v4, "now":J
    iget-object v6, v1, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v6

    .line 245
    :try_start_d
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v0}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0
    :try_end_17
    .catchall {:try_start_d .. :try_end_17} :catchall_297

    if-nez v0, :cond_cd

    .line 246
    const/4 v0, 0x0

    .line 247
    .local v0, "printed":Z
    :try_start_1a
    iget-object v7, v1, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v7}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v7

    .line 248
    .local v7, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    invoke-virtual {v7}, Landroid/util/ArrayMap;->size()I

    move-result v8
    :try_end_24
    .catchall {:try_start_1a .. :try_end_24} :catchall_c6

    .line 249
    .local v8, "processCount":I
    const/4 v9, 0x0

    move v10, v9

    move/from16 v9, p3

    .end local p3    # "needSep":Z
    .local v9, "needSep":Z
    .local v10, "ip":I
    :goto_28
    if-ge v10, v8, :cond_c1

    .line 250
    :try_start_2a
    invoke-virtual {v7, v10}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 251
    .local v11, "pname":Ljava/lang/String;
    invoke-virtual {v7, v10}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/util/SparseArray;

    .line 252
    .local v12, "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    invoke-virtual {v12}, Landroid/util/SparseArray;->size()I

    move-result v13

    .line 253
    .local v13, "uidCount":I
    const/4 v14, 0x0

    .local v14, "i":I
    :goto_3b
    if-ge v14, v13, :cond_b9

    .line 254
    invoke-virtual {v12, v14}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v15

    .line 255
    .local v15, "puid":I
    move-object/from16 v16, v7

    .end local v7    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .local v16, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    iget-object v7, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v7}, Lcom/android/server/am/ActivityManagerService;->getProcessNamesLOSP()Lcom/android/internal/app/ProcessMap;

    move-result-object v7

    invoke-virtual {v7, v11, v15}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/am/ProcessRecord;

    .line 256
    .local v7, "r":Lcom/android/server/am/ProcessRecord;
    if-eqz v3, :cond_68

    if-eqz v7, :cond_65

    .line 257
    move/from16 v17, v8

    .end local v8    # "processCount":I
    .local v17, "processCount":I
    invoke-virtual {v7}, Lcom/android/server/am/ProcessRecord;->getPkgList()Lcom/android/server/am/PackageList;

    move-result-object v8

    invoke-virtual {v8, v3}, Lcom/android/server/am/PackageList;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6a

    .line 258
    goto :goto_ac

    .line 305
    .end local v0    # "printed":Z
    .end local v7    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "ip":I
    .end local v11    # "pname":Ljava/lang/String;
    .end local v12    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .end local v13    # "uidCount":I
    .end local v14    # "i":I
    .end local v15    # "puid":I
    .end local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v17    # "processCount":I
    :catchall_60
    move-exception v0

    move-wide/from16 v17, v4

    goto/16 :goto_29c

    .line 256
    .restart local v0    # "printed":Z
    .restart local v7    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v8    # "processCount":I
    .restart local v10    # "ip":I
    .restart local v11    # "pname":Ljava/lang/String;
    .restart local v12    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .restart local v13    # "uidCount":I
    .restart local v14    # "i":I
    .restart local v15    # "puid":I
    .restart local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    :cond_65
    move/from16 v17, v8

    .end local v8    # "processCount":I
    .restart local v17    # "processCount":I
    goto :goto_ac

    .end local v17    # "processCount":I
    .restart local v8    # "processCount":I
    :cond_68
    move/from16 v17, v8

    .line 260
    .end local v8    # "processCount":I
    .restart local v17    # "processCount":I
    :cond_6a
    if-nez v0, :cond_7f

    .line 261
    if-eqz v9, :cond_71

    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V
    :try_end_71
    .catchall {:try_start_2a .. :try_end_71} :catchall_60

    .line 262
    :cond_71
    const/4 v8, 0x1

    .line 263
    .end local v9    # "needSep":Z
    .local v8, "needSep":Z
    :try_start_72
    const-string v9, "  Time since processes crashed:"

    invoke-virtual {v2, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_77
    .catchall {:try_start_72 .. :try_end_77} :catchall_79

    .line 264
    const/4 v0, 0x1

    goto :goto_80

    .line 305
    .end local v0    # "printed":Z
    .end local v7    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v10    # "ip":I
    .end local v11    # "pname":Ljava/lang/String;
    .end local v12    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .end local v13    # "uidCount":I
    .end local v14    # "i":I
    .end local v15    # "puid":I
    .end local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v17    # "processCount":I
    :catchall_79
    move-exception v0

    move-wide/from16 v17, v4

    move v9, v8

    goto/16 :goto_29c

    .line 260
    .end local v8    # "needSep":Z
    .restart local v0    # "printed":Z
    .restart local v7    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v9    # "needSep":Z
    .restart local v10    # "ip":I
    .restart local v11    # "pname":Ljava/lang/String;
    .restart local v12    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .restart local v13    # "uidCount":I
    .restart local v14    # "i":I
    .restart local v15    # "puid":I
    .restart local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .restart local v17    # "processCount":I
    :cond_7f
    move v8, v9

    .line 266
    .end local v9    # "needSep":Z
    .restart local v8    # "needSep":Z
    :goto_80
    :try_start_80
    const-string v9, "    Process "

    invoke-virtual {v2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 267
    const-string v9, " uid "

    invoke-virtual {v2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2, v15}, Ljava/io/PrintWriter;->print(I)V

    .line 268
    const-string v9, ": last crashed "

    invoke-virtual {v2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 269
    invoke-virtual {v12, v14}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v18
    :try_end_9f
    .catchall {:try_start_80 .. :try_end_9f} :catchall_b3

    move-object/from16 p3, v7

    move v9, v8

    .end local v7    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v8    # "needSep":Z
    .restart local v9    # "needSep":Z
    .local p3, "r":Lcom/android/server/am/ProcessRecord;
    sub-long v7, v4, v18

    :try_start_a4
    invoke-static {v7, v8, v2}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 270
    const-string v7, " ago"

    invoke-virtual {v2, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_ac
    .catchall {:try_start_a4 .. :try_end_ac} :catchall_60

    .line 253
    .end local v15    # "puid":I
    .end local p3    # "r":Lcom/android/server/am/ProcessRecord;
    :goto_ac
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v7, v16

    move/from16 v8, v17

    goto :goto_3b

    .line 305
    .end local v0    # "printed":Z
    .end local v9    # "needSep":Z
    .end local v10    # "ip":I
    .end local v11    # "pname":Ljava/lang/String;
    .end local v12    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .end local v13    # "uidCount":I
    .end local v14    # "i":I
    .end local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v17    # "processCount":I
    .restart local v8    # "needSep":Z
    :catchall_b3
    move-exception v0

    move v9, v8

    move-wide/from16 v17, v4

    .end local v8    # "needSep":Z
    .restart local v9    # "needSep":Z
    goto/16 :goto_29c

    .line 253
    .restart local v0    # "printed":Z
    .local v7, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .local v8, "processCount":I
    .restart local v10    # "ip":I
    .restart local v11    # "pname":Ljava/lang/String;
    .restart local v12    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .restart local v13    # "uidCount":I
    .restart local v14    # "i":I
    :cond_b9
    move-object/from16 v16, v7

    move/from16 v17, v8

    .line 249
    .end local v7    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v8    # "processCount":I
    .end local v11    # "pname":Ljava/lang/String;
    .end local v12    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    .end local v13    # "uidCount":I
    .end local v14    # "i":I
    .restart local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .restart local v17    # "processCount":I
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_28

    .end local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v17    # "processCount":I
    .restart local v7    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .restart local v8    # "processCount":I
    :cond_c1
    move-object/from16 v16, v7

    move/from16 v17, v8

    .end local v7    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v8    # "processCount":I
    .restart local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .restart local v17    # "processCount":I
    goto :goto_cf

    .line 305
    .end local v0    # "printed":Z
    .end local v9    # "needSep":Z
    .end local v10    # "ip":I
    .end local v16    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v17    # "processCount":I
    .local p3, "needSep":Z
    :catchall_c6
    move-exception v0

    move/from16 v9, p3

    move-wide/from16 v17, v4

    goto/16 :goto_29c

    .line 245
    :cond_cd
    move/from16 v9, p3

    .line 275
    .end local p3    # "needSep":Z
    .restart local v9    # "needSep":Z
    :goto_cf
    :try_start_cf
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v0}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0
    :try_end_d9
    .catchall {:try_start_cf .. :try_end_d9} :catchall_293

    if-nez v0, :cond_182

    .line 276
    const/4 v0, 0x0

    .line 277
    .restart local v0    # "printed":Z
    :try_start_dc
    iget-object v7, v1, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    .line 278
    invoke-virtual {v7}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v7

    .line 279
    .local v7, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    invoke-virtual {v7}, Landroid/util/ArrayMap;->size()I

    move-result v8

    .line 280
    .restart local v8    # "processCount":I
    const/4 v10, 0x0

    .restart local v10    # "ip":I
    :goto_e7
    if-ge v10, v8, :cond_17e

    .line 281
    invoke-virtual {v7, v10}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 282
    .restart local v11    # "pname":Ljava/lang/String;
    invoke-virtual {v7, v10}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/util/SparseArray;

    .line 283
    .local v12, "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;"
    invoke-virtual {v12}, Landroid/util/SparseArray;->size()I

    move-result v13

    .line 284
    .restart local v13    # "uidCount":I
    const/4 v14, 0x0

    .restart local v14    # "i":I
    :goto_fa
    if-ge v14, v13, :cond_176

    .line 285
    invoke-virtual {v12, v14}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v15

    .line 286
    .restart local v15    # "puid":I
    move-object/from16 p3, v7

    .end local v7    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    .local p3, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    iget-object v7, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v7}, Lcom/android/server/am/ActivityManagerService;->getProcessNamesLOSP()Lcom/android/internal/app/ProcessMap;

    move-result-object v7

    invoke-virtual {v7, v11, v15}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/am/ProcessRecord;

    .line 287
    .local v7, "r":Lcom/android/server/am/ProcessRecord;
    if-eqz v3, :cond_122

    if-eqz v7, :cond_11f

    .line 288
    move/from16 v16, v8

    .end local v8    # "processCount":I
    .local v16, "processCount":I
    invoke-virtual {v7}, Lcom/android/server/am/ProcessRecord;->getPkgList()Lcom/android/server/am/PackageList;

    move-result-object v8

    invoke-virtual {v8, v3}, Lcom/android/server/am/PackageList;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_124

    .line 289
    goto :goto_16f

    .line 287
    .end local v16    # "processCount":I
    .restart local v8    # "processCount":I
    :cond_11f
    move/from16 v16, v8

    .end local v8    # "processCount":I
    .restart local v16    # "processCount":I
    goto :goto_16f

    .end local v16    # "processCount":I
    .restart local v8    # "processCount":I
    :cond_122
    move/from16 v16, v8

    .line 291
    .end local v8    # "processCount":I
    .restart local v16    # "processCount":I
    :cond_124
    if-nez v0, :cond_133

    .line 292
    if-eqz v9, :cond_12b

    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V
    :try_end_12b
    .catchall {:try_start_dc .. :try_end_12b} :catchall_60

    .line 293
    :cond_12b
    const/4 v8, 0x1

    .line 294
    .end local v9    # "needSep":Z
    .local v8, "needSep":Z
    :try_start_12c
    const-string v9, "  First time processes crashed and counts:"

    invoke-virtual {v2, v9}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V
    :try_end_131
    .catchall {:try_start_12c .. :try_end_131} :catchall_79

    .line 295
    const/4 v0, 0x1

    goto :goto_134

    .line 291
    .end local v8    # "needSep":Z
    .restart local v9    # "needSep":Z
    :cond_133
    move v8, v9

    .line 297
    .end local v9    # "needSep":Z
    .restart local v8    # "needSep":Z
    :goto_134
    :try_start_134
    const-string v9, "    Process "

    invoke-virtual {v2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 298
    const-string v9, " uid "

    invoke-virtual {v2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2, v15}, Ljava/io/PrintWriter;->print(I)V

    .line 299
    const-string v9, ": first crashed "

    invoke-virtual {v2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 300
    invoke-virtual {v12, v14}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/util/Pair;

    iget-object v9, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v9, Ljava/lang/Long;

    invoke-virtual {v9}, Ljava/lang/Long;->longValue()J

    move-result-wide v17
    :try_end_157
    .catchall {:try_start_134 .. :try_end_157} :catchall_b3

    move-object/from16 v19, v7

    move v9, v8

    .end local v7    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v8    # "needSep":Z
    .restart local v9    # "needSep":Z
    .local v19, "r":Lcom/android/server/am/ProcessRecord;
    sub-long v7, v4, v17

    :try_start_15c
    invoke-static {v7, v8, v2}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 301
    const-string v7, " ago; crashes since then: "

    invoke-virtual {v2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v12, v14}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/util/Pair;

    iget-object v7, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-virtual {v2, v7}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V
    :try_end_16f
    .catchall {:try_start_15c .. :try_end_16f} :catchall_60

    .line 284
    .end local v15    # "puid":I
    .end local v19    # "r":Lcom/android/server/am/ProcessRecord;
    :goto_16f
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v7, p3

    move/from16 v8, v16

    goto :goto_fa

    .end local v16    # "processCount":I
    .end local p3    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    .local v7, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    .local v8, "processCount":I
    :cond_176
    move-object/from16 p3, v7

    move/from16 v16, v8

    .line 280
    .end local v7    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    .end local v8    # "processCount":I
    .end local v11    # "pname":Ljava/lang/String;
    .end local v12    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;"
    .end local v13    # "uidCount":I
    .end local v14    # "i":I
    .restart local v16    # "processCount":I
    .restart local p3    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_e7

    .end local v16    # "processCount":I
    .end local p3    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    .restart local v7    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    .restart local v8    # "processCount":I
    :cond_17e
    move-object/from16 p3, v7

    move/from16 v16, v8

    .line 305
    .end local v0    # "printed":Z
    .end local v7    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    .end local v8    # "processCount":I
    .end local v10    # "ip":I
    :cond_182
    :try_start_182
    monitor-exit v6
    :try_end_183
    .catchall {:try_start_182 .. :try_end_183} :catchall_293

    .line 307
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mBadProcesses:Lcom/android/internal/app/ProcessMap;

    .line 308
    .local v0, "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    invoke-virtual {v0}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v6

    invoke-virtual {v6}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_28e

    .line 309
    const/4 v6, 0x0

    .line 310
    .local v6, "printed":Z
    invoke-virtual {v0}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v7

    .line 311
    .local v7, "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    invoke-virtual {v7}, Landroid/util/ArrayMap;->size()I

    move-result v8

    .line 312
    .restart local v8    # "processCount":I
    const/4 v10, 0x0

    .restart local v10    # "ip":I
    :goto_199
    if-ge v10, v8, :cond_289

    .line 313
    invoke-virtual {v7, v10}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 314
    .restart local v11    # "pname":Ljava/lang/String;
    invoke-virtual {v7, v10}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroid/util/SparseArray;

    .line 315
    .local v12, "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    invoke-virtual {v12}, Landroid/util/SparseArray;->size()I

    move-result v13

    .line 316
    .restart local v13    # "uidCount":I
    const/4 v14, 0x0

    .restart local v14    # "i":I
    :goto_1ac
    if-ge v14, v13, :cond_27d

    .line 317
    invoke-virtual {v12, v14}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v15

    .line 318
    .restart local v15    # "puid":I
    move-object/from16 v16, v0

    .end local v0    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .local v16, "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0}, Lcom/android/server/am/ActivityManagerService;->getProcessNamesLOSP()Lcom/android/internal/app/ProcessMap;

    move-result-object v0

    invoke-virtual {v0, v11, v15}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/ProcessRecord;

    .line 319
    .local v0, "r":Lcom/android/server/am/ProcessRecord;
    nop

    nop

    if-eqz v3, :cond_1d5

    if-eqz v0, :cond_1d1

    .line 320
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getPkgList()Lcom/android/server/am/PackageList;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/android/server/am/PackageList;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d5

    .line 321
    nop

    .line 316
    .end local v0    # "r":Lcom/android/server/am/ProcessRecord;
    .end local v15    # "puid":I
    :cond_1d1
    move-wide/from16 v17, v4

    goto/16 :goto_271

    .line 323
    .restart local v0    # "r":Lcom/android/server/am/ProcessRecord;
    .restart local v15    # "puid":I
    :cond_1d5
    if-nez v6, :cond_1e3

    .line 324
    if-eqz v9, :cond_1dc

    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 325
    :cond_1dc
    const/4 v9, 0x1

    .line 326
    const-string v1, "  Bad processes:"

    invoke-virtual {v2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 327
    const/4 v6, 0x1

    .line 329
    :cond_1e3
    invoke-virtual {v12, v14}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/AppErrors$BadProcessInfo;

    .line 330
    .local v1, "info":Lcom/android/server/am/AppErrors$BadProcessInfo;
    move-object/from16 p3, v0

    .end local v0    # "r":Lcom/android/server/am/ProcessRecord;
    .local p3, "r":Lcom/android/server/am/ProcessRecord;
    const-string v0, "    Bad process "

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2, v11}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 331
    const-string v0, " uid "

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2, v15}, Ljava/io/PrintWriter;->print(I)V

    .line 332
    const-string v0, ": crashed at time "

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    move-wide/from16 v17, v4

    .end local v4    # "now":J
    .local v17, "now":J
    iget-wide v3, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->time:J

    invoke-virtual {v2, v3, v4}, Ljava/io/PrintWriter;->println(J)V

    .line 333
    iget-object v0, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->shortMsg:Ljava/lang/String;

    if-eqz v0, :cond_215

    .line 334
    const-string v0, "      Short msg: "

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->shortMsg:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 336
    :cond_215
    iget-object v0, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->longMsg:Ljava/lang/String;

    if-eqz v0, :cond_223

    .line 337
    const-string v0, "      Long msg: "

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->longMsg:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 339
    :cond_223
    iget-object v0, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->stack:Ljava/lang/String;

    if-eqz v0, :cond_271

    .line 340
    const-string v0, "      Stack:"

    invoke-virtual {v2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 341
    const/4 v0, 0x0

    .line 342
    .local v0, "lastPos":I
    const/4 v3, 0x0

    .local v3, "pos":I
    :goto_22e
    iget-object v4, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->stack:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v3, v4, :cond_254

    .line 343
    iget-object v4, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->stack:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0xa

    if-ne v4, v5, :cond_251

    .line 344
    const-string v4, "        "

    invoke-virtual {v2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 345
    iget-object v4, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->stack:Ljava/lang/String;

    sub-int v5, v3, v0

    invoke-virtual {v2, v4, v0, v5}, Ljava/io/PrintWriter;->write(Ljava/lang/String;II)V

    .line 346
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 347
    add-int/lit8 v0, v3, 0x1

    .line 342
    :cond_251
    add-int/lit8 v3, v3, 0x1

    goto :goto_22e

    :cond_254
    nop

    .line 350
    .end local v3    # "pos":I
    iget-object v3, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->stack:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v0, v3, :cond_271

    .line 351
    const-string v3, "        "

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 352
    iget-object v3, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->stack:Ljava/lang/String;

    iget-object v4, v1, Lcom/android/server/am/AppErrors$BadProcessInfo;->stack:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    sub-int/2addr v4, v0

    invoke-virtual {v2, v3, v0, v4}, Ljava/io/PrintWriter;->write(Ljava/lang/String;II)V

    .line 353
    invoke-virtual/range {p2 .. p2}, Ljava/io/PrintWriter;->println()V

    .line 316
    .end local v0    # "lastPos":I
    .end local v1    # "info":Lcom/android/server/am/AppErrors$BadProcessInfo;
    .end local v15    # "puid":I
    .end local p3    # "r":Lcom/android/server/am/ProcessRecord;
    :cond_271
    :goto_271
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, p4

    move-object/from16 v0, v16

    move-wide/from16 v4, v17

    goto/16 :goto_1ac

    .end local v16    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v17    # "now":J
    .local v0, "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v4    # "now":J
    :cond_27d
    move-object/from16 v16, v0

    move-wide/from16 v17, v4

    .line 312
    .end local v0    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v4    # "now":J
    .end local v11    # "pname":Ljava/lang/String;
    .end local v12    # "uids":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v13    # "uidCount":I
    .end local v14    # "i":I
    .restart local v16    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v17    # "now":J
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, p0

    move-object/from16 v3, p4

    goto/16 :goto_199

    .end local v16    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v17    # "now":J
    .restart local v0    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v4    # "now":J
    :cond_289
    move-object/from16 v16, v0

    move-wide/from16 v17, v4

    .end local v0    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v4    # "now":J
    .restart local v16    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v17    # "now":J
    goto :goto_292

    .line 308
    .end local v6    # "printed":Z
    .end local v7    # "pmap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Lcom/android/server/am/AppErrors$BadProcessInfo;>;>;"
    .end local v8    # "processCount":I
    .end local v10    # "ip":I
    .end local v16    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v17    # "now":J
    .restart local v0    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v4    # "now":J
    :cond_28e
    move-object/from16 v16, v0

    move-wide/from16 v17, v4

    .line 359
    .end local v0    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v4    # "now":J
    .restart local v16    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .restart local v17    # "now":J
    :goto_292
    return v9

    .line 305
    .end local v16    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    .end local v17    # "now":J
    .restart local v4    # "now":J
    :catchall_293
    move-exception v0

    move-wide/from16 v17, v4

    .end local v4    # "now":J
    .restart local v17    # "now":J
    goto :goto_29c

    .end local v9    # "needSep":Z
    .end local v17    # "now":J
    .restart local v4    # "now":J
    .local p3, "needSep":Z
    :catchall_297
    move-exception v0

    move-wide/from16 v17, v4

    move/from16 v9, p3

    .end local v4    # "now":J
    .end local p3    # "needSep":Z
    .restart local v9    # "needSep":Z
    .restart local v17    # "now":J
    :goto_29c
    :try_start_29c
    monitor-exit v6
    :try_end_29d
    .catchall {:try_start_29c .. :try_end_29d} :catchall_29e

    throw v0

    :catchall_29e
    move-exception v0

    goto :goto_29c
.end method

.method generateProcessError(Lcom/android/server/am/ProcessRecord;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/ActivityManager$ProcessErrorStateInfo;
    .registers 9
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "condition"    # I
    .param p3, "activity"    # Ljava/lang/String;
    .param p4, "shortMsg"    # Ljava/lang/String;
    .param p5, "longMsg"    # Ljava/lang/String;
    .param p6, "stackTrace"    # Ljava/lang/String;

    .line 800
    new-instance v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;

    invoke-direct {v0}, Landroid/app/ActivityManager$ProcessErrorStateInfo;-><init>()V

    .line 802
    .local v0, "report":Landroid/app/ActivityManager$ProcessErrorStateInfo;
    iput p2, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;->condition:I

    .line 803
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iput-object v1, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;->processName:Ljava/lang/String;

    .line 804
    invoke-virtual {p1}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v1

    iput v1, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;->pid:I

    .line 805
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->uid:I

    iput v1, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;->uid:I

    .line 806
    iput-object p3, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;->tag:Ljava/lang/String;

    .line 807
    iput-object p4, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;->shortMsg:Ljava/lang/String;

    .line 808
    iput-object p5, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;->longMsg:Ljava/lang/String;

    .line 809
    iput-object p6, v0, Landroid/app/ActivityManager$ProcessErrorStateInfo;->stackTrace:Ljava/lang/String;

    .line 811
    return-object v0
.end method

.method handleDismissAnrDialogs(Lcom/android/server/am/ProcessRecord;)V
    .registers 7
    .param p1, "proc"    # Lcom/android/server/am/ProcessRecord;

    .line 1156
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v0

    .line 1157
    :try_start_6
    iget-object v1, p1, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    .line 1160
    .local v1, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    iget-object v2, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mUiHandler:Landroid/os/Handler;

    .line 1161
    invoke-virtual {v1}, Lcom/android/server/am/ProcessErrorStateRecord;->getAnrData()Lcom/android/server/am/AppNotRespondingDialog$Data;

    move-result-object v3

    .line 1160
    const/4 v4, 0x2

    invoke-virtual {v2, v4, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1164
    invoke-virtual {v1}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/am/ErrorDialogController;->hasAnrDialogs()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_30

    .line 1165
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/am/ProcessErrorStateRecord;->setNotResponding(Z)V

    .line 1166
    invoke-virtual {v1, v3}, Lcom/android/server/am/ProcessErrorStateRecord;->setNotRespondingReport(Landroid/app/ActivityManager$ProcessErrorStateInfo;)V

    .line 1167
    invoke-virtual {v1}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/am/ErrorDialogController;->clearAnrDialogs()V

    goto :goto_30

    .line 1170
    .end local v1    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :catchall_2e
    move-exception v1

    goto :goto_3a

    .line 1169
    .restart local v1    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :cond_30
    :goto_30
    iget-object v2, p1, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    invoke-virtual {v2, v3}, Lcom/android/server/am/ProcessErrorStateRecord;->setAnrData(Lcom/android/server/am/AppNotRespondingDialog$Data;)V

    .line 1170
    .end local v1    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_6 .. :try_end_36} :catchall_2e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 1171
    return-void

    .line 1170
    :goto_3a
    :try_start_3a
    monitor-exit v0
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_2e

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v1
.end method

.method handleShowAnrUi(Landroid/os/Message;)V
    .registers 18
    .param p1, "msg"    # Landroid/os/Message;

    .line 1093
    move-object/from16 v1, p0

    const/4 v2, 0x0

    .line 1094
    .local v2, "packageList":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/VersionedPackage;>;"
    const/4 v3, 0x0

    .line 1095
    .local v3, "doKill":Z
    move-object/from16 v4, p1

    iget-object v0, v4, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v5, v0

    check-cast v5, Lcom/android/server/am/AppNotRespondingDialog$Data;

    .line 1096
    .local v5, "data":Lcom/android/server/am/AppNotRespondingDialog$Data;
    iget-object v6, v5, Lcom/android/server/am/AppNotRespondingDialog$Data;->proc:Lcom/android/server/am/ProcessRecord;

    .line 1097
    .local v6, "proc":Lcom/android/server/am/ProcessRecord;
    if-nez v6, :cond_18

    .line 1098
    const-string v0, "ActivityManager"

    const-string/jumbo v7, "handleShowAnrUi: proc is null"

    invoke-static {v0, v7}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1099
    return-void

    .line 1101
    :cond_18
    iget-object v7, v1, Lcom/android/server/am/AppErrors;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v7

    .line 1102
    :try_start_1e
    iget-object v0, v6, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    .line 1103
    .local v0, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    invoke-virtual {v0, v5}, Lcom/android/server/am/ProcessErrorStateRecord;->setAnrData(Lcom/android/server/am/AppNotRespondingDialog$Data;)V

    .line 1104
    invoke-virtual {v6}, Lcom/android/server/am/ProcessRecord;->isPersistent()Z

    move-result v8

    if-nez v8, :cond_32

    .line 1105
    invoke-virtual {v6}, Lcom/android/server/am/ProcessRecord;->getPackageListWithVersionCode()Ljava/util/List;

    move-result-object v8

    move-object v2, v8

    goto :goto_32

    .line 1144
    .end local v0    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :catchall_2f
    move-exception v0

    goto/16 :goto_106

    .line 1107
    .restart local v0    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    :cond_32
    :goto_32
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v8

    invoke-virtual {v8}, Lcom/android/server/am/ErrorDialogController;->hasAnrDialogs()Z

    move-result v8

    const/16 v9, 0x13d

    if-eqz v8, :cond_5f

    .line 1108
    const-string v8, "ActivityManager"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "App already has anr dialog: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v8, v10}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1109
    iget-object v8, v1, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    const/4 v10, -0x2

    invoke-static {v8, v9, v10}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/content/Context;II)V

    .line 1111
    monitor-exit v7
    :try_end_5b
    .catchall {:try_start_1e .. :try_end_5b} :catchall_2f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    return-void

    .line 1114
    :cond_5f
    :try_start_5f
    iget-object v8, v1, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v8

    const-string v10, "anr_show_background"

    iget-object v11, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v11, v11, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    .line 1116
    invoke-virtual {v11}, Lcom/android/server/am/UserController;->getCurrentUserId()I

    move-result v11

    .line 1114
    const/4 v12, 0x0

    invoke-static {v8, v10, v12, v11}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v8

    if-eqz v8, :cond_78

    const/4 v8, 0x1

    goto :goto_79

    :cond_78
    move v8, v12

    .line 1117
    .local v8, "showBackground":Z
    :goto_79
    iget-object v10, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v10, v10, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v10}, Lcom/android/server/wm/ActivityTaskManagerInternal;->canShowErrorDialogs()Z

    move-result v10

    if-nez v10, :cond_85

    if-eqz v8, :cond_86

    :cond_85
    goto :goto_8e

    .line 1139
    :cond_86
    iget-object v10, v1, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    const/4 v11, -0x1

    invoke-static {v10, v9, v11}, Lcom/android/internal/logging/MetricsLogger;->action(Landroid/content/Context;II)V

    .line 1142
    const/4 v3, 0x1

    goto :goto_f2

    .line 1118
    :goto_8e
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/server/am/ErrorDialogController;->getAnrController()Landroid/app/AnrController;

    move-result-object v9

    .line 1119
    .local v9, "anrController":Landroid/app/AnrController;
    if-nez v9, :cond_a0

    .line 1120
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v10

    invoke-virtual {v10, v5}, Lcom/android/server/am/ErrorDialogController;->showAnrDialogs(Lcom/android/server/am/AppNotRespondingDialog$Data;)V

    goto :goto_f1

    .line 1122
    :cond_a0
    iget-object v10, v6, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v10, v10, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 1123
    .local v10, "packageName":Ljava/lang/String;
    iget-object v11, v6, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget v11, v11, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1124
    .local v11, "uid":I
    invoke-interface {v9, v10, v11}, Landroid/app/AnrController;->onAnrDelayCompleted(Ljava/lang/String;I)Z

    move-result v13

    .line 1126
    .local v13, "showDialog":Z
    if-eqz v13, :cond_cc

    .line 1127
    const-string v12, "ActivityManager"

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "ANR delay completed. Showing ANR dialog for package: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1129
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v12

    invoke-virtual {v12, v5}, Lcom/android/server/am/ErrorDialogController;->showAnrDialogs(Lcom/android/server/am/AppNotRespondingDialog$Data;)V

    goto :goto_f1

    .line 1131
    :cond_cc
    const-string v14, "ActivityManager"

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "ANR delay completed. Cancelling ANR dialog for package: "

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-static {v14, v12}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1133
    const/4 v12, 0x0

    invoke-virtual {v0, v12}, Lcom/android/server/am/ProcessErrorStateRecord;->setNotResponding(Z)V

    .line 1134
    const/4 v12, 0x0

    invoke-virtual {v0, v12}, Lcom/android/server/am/ProcessErrorStateRecord;->setNotRespondingReport(Landroid/app/ActivityManager$ProcessErrorStateInfo;)V

    .line 1135
    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v12

    invoke-virtual {v12}, Lcom/android/server/am/ErrorDialogController;->clearAnrDialogs()V

    .line 1138
    .end local v9    # "anrController":Landroid/app/AnrController;
    .end local v10    # "packageName":Ljava/lang/String;
    .end local v11    # "uid":I
    .end local v13    # "showDialog":Z
    :goto_f1
    nop

    .line 1144
    .end local v0    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .end local v8    # "showBackground":Z
    :goto_f2
    monitor-exit v7
    :try_end_f3
    .catchall {:try_start_5f .. :try_end_f3} :catchall_2f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 1145
    if-eqz v3, :cond_fd

    .line 1146
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-virtual {v0, v6}, Lcom/android/server/am/ActivityManagerService;->killAppAtUsersRequest(Lcom/android/server/am/ProcessRecord;)V

    .line 1149
    :cond_fd
    if-eqz v2, :cond_105

    .line 1150
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mPackageWatchdog:Lcom/android/server/PackageWatchdog;

    const/4 v7, 0x4

    invoke-virtual {v0, v2, v7}, Lcom/android/server/PackageWatchdog;->onPackageFailure(Ljava/util/List;I)V

    .line 1153
    :cond_105
    return-void

    .line 1144
    :goto_106
    :try_start_106
    monitor-exit v7
    :try_end_107
    .catchall {:try_start_106 .. :try_end_107} :catchall_2f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v0
.end method

.method handleShowAppErrorUi(Landroid/os/Message;)V
    .registers 25
    .param p1, "msg"    # Landroid/os/Message;

    .line 1010
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    iget-object v0, v2, Landroid/os/Message;->obj:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Lcom/android/server/am/AppErrorDialog$Data;

    .line 1011
    .local v3, "data":Lcom/android/server/am/AppErrorDialog$Data;
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string v4, "anr_show_background"

    iget-object v5, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v5, v5, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    .line 1013
    invoke-virtual {v5}, Lcom/android/server/am/UserController;->getCurrentUserId()I

    move-result v5

    .line 1011
    const/4 v6, 0x0

    invoke-static {v0, v4, v6, v5}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-eqz v0, :cond_22

    const/4 v0, 0x1

    goto :goto_23

    :cond_22
    move v0, v6

    :goto_23
    move v5, v0

    .line 1016
    .local v5, "showBackground":Z
    iget-object v7, v1, Lcom/android/server/am/AppErrors;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v7

    .line 1017
    :try_start_2a
    iget-object v0, v3, Lcom/android/server/am/AppErrorDialog$Data;->proc:Lcom/android/server/am/ProcessRecord;

    move-object v8, v0

    .line 1018
    .local v8, "proc":Lcom/android/server/am/ProcessRecord;
    iget-object v0, v3, Lcom/android/server/am/AppErrorDialog$Data;->result:Lcom/android/server/am/AppErrorResult;

    move-object v9, v0

    .line 1019
    .local v9, "res":Lcom/android/server/am/AppErrorResult;
    if-nez v8, :cond_42

    .line 1020
    const-string v0, "ActivityManager"

    const-string/jumbo v4, "handleShowAppErrorUi: proc is null"

    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1021
    monitor-exit v7
    :try_end_3b
    .catchall {:try_start_2a .. :try_end_3b} :catchall_3f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    return-void

    .line 1081
    .end local v8    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v9    # "res":Lcom/android/server/am/AppErrorResult;
    :catchall_3f
    move-exception v0

    goto/16 :goto_1c2

    .line 1023
    .restart local v8    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v9    # "res":Lcom/android/server/am/AppErrorResult;
    :cond_42
    :try_start_42
    iget-object v0, v8, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    move-object v10, v0

    .line 1024
    .local v10, "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    iget v0, v8, Lcom/android/server/am/ProcessRecord;->userId:I

    move v11, v0

    .line 1025
    .local v11, "userId":I
    invoke-virtual {v10}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/am/ErrorDialogController;->hasCrashDialogs()Z

    move-result v0

    if-eqz v0, :cond_74

    .line 1026
    const-string v0, "ActivityManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "App already has crash dialog: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1027
    if-eqz v9, :cond_6f

    .line 1028
    sget v0, Lcom/android/server/am/AppErrorDialog;->ALREADY_SHOWING:I

    invoke-virtual {v9, v0}, Lcom/android/server/am/AppErrorResult;->set(I)V

    .line 1030
    :cond_6f
    monitor-exit v7
    :try_end_70
    .catchall {:try_start_42 .. :try_end_70} :catchall_3f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    return-void

    .line 1032
    :cond_74
    :try_start_74
    iget v0, v8, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v0

    const/16 v12, 0x2710

    if-lt v0, v12, :cond_88

    .line 1034
    invoke-virtual {v8}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v0

    sget v12, Lcom/android/server/am/ActivityManagerService;->MY_PID:I

    if-eq v0, v12, :cond_88

    const/4 v0, 0x1

    goto :goto_89

    :cond_88
    move v0, v6

    :goto_89
    nop

    .line 1035
    .local v0, "isBackground":Z
    iget-object v12, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v12, v12, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    invoke-virtual {v12}, Lcom/android/server/am/UserController;->getCurrentProfileIds()[I

    move-result-object v12

    array-length v13, v12

    move v14, v0

    move v0, v6

    .end local v0    # "isBackground":Z
    .local v14, "isBackground":Z
    :goto_95
    if-ge v0, v13, :cond_a5

    aget v15, v12, v0

    .line 1036
    .local v15, "profileId":I
    if-eq v11, v15, :cond_9e

    const/16 v16, 0x1

    goto :goto_a0

    :cond_9e
    move/from16 v16, v6

    :goto_a0
    and-int v14, v14, v16

    .line 1035
    .end local v15    # "profileId":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_95

    .line 1038
    :cond_a5
    if-eqz v14, :cond_d0

    if-nez v5, :cond_d0

    .line 1039
    const-string v0, "ActivityManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Skipping crash dialog of "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ": background"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1040
    if-eqz v9, :cond_cb

    .line 1041
    sget v0, Lcom/android/server/am/AppErrorDialog;->BACKGROUND_USER:I

    invoke-virtual {v9, v0}, Lcom/android/server/am/AppErrorResult;->set(I)V

    .line 1043
    :cond_cb
    monitor-exit v7
    :try_end_cc
    .catchall {:try_start_74 .. :try_end_cc} :catchall_3f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    return-void

    .line 1045
    :cond_d0
    const/4 v12, 0x0

    .line 1046
    .local v12, "crashShowErrorTime":Ljava/lang/Long;
    :try_start_d1
    iget-object v13, v1, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v13
    :try_end_d4
    .catchall {:try_start_d1 .. :try_end_d4} :catchall_3f

    .line 1047
    :try_start_d4
    iget-boolean v0, v8, Lcom/android/server/am/ProcessRecord;->isolated:Z
    :try_end_d6
    .catchall {:try_start_d4 .. :try_end_d6} :catchall_148

    if-nez v0, :cond_eb

    .line 1048
    :try_start_d8
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mProcessCrashShowDialogTimes:Lcom/android/internal/app/ProcessMap;

    iget-object v15, v8, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget v4, v8, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-virtual {v0, v15, v4}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;
    :try_end_e4
    .catchall {:try_start_d8 .. :try_end_e4} :catchall_e6

    move-object v12, v0

    goto :goto_eb

    .line 1080
    :catchall_e6
    move-exception v0

    move/from16 v22, v14

    goto/16 :goto_1c0

    .line 1051
    :cond_eb
    :goto_eb
    :try_start_eb
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    .line 1052
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v4, "show_first_crash_dialog"

    .line 1051
    invoke-static {v0, v4, v6}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_fc

    const/4 v0, 0x1

    goto :goto_fd

    :cond_fc
    move v0, v6

    .line 1054
    .local v0, "showFirstCrash":Z
    :goto_fd
    iget-object v4, v1, Lcom/android/server/am/AppErrors;->mContext:Landroid/content/Context;

    .line 1055
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    const-string/jumbo v15, "show_first_crash_dialog_dev_option"

    iget-object v6, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v6, v6, Lcom/android/server/am/ActivityManagerService;->mUserController:Lcom/android/server/am/UserController;

    .line 1058
    invoke-virtual {v6}, Lcom/android/server/am/UserController;->getCurrentUserId()I

    move-result v6

    .line 1054
    const/4 v2, 0x0

    invoke-static {v4, v15, v2, v6}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v4

    if-eqz v4, :cond_117

    const/4 v4, 0x1

    goto :goto_118

    :cond_117
    move v4, v2

    .line 1059
    .local v4, "showFirstCrashDevOption":Z
    :goto_118
    iget-object v6, v8, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v6, v6, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 1060
    .local v6, "packageName":Ljava/lang/String;
    iget-object v15, v1, Lcom/android/server/am/AppErrors;->mAppsNotReportingCrashes:Landroid/util/ArraySet;
    :try_end_11e
    .catchall {:try_start_eb .. :try_end_11e} :catchall_148

    if-eqz v15, :cond_12e

    :try_start_120
    iget-object v15, v1, Lcom/android/server/am/AppErrors;->mAppsNotReportingCrashes:Landroid/util/ArraySet;

    iget-object v2, v8, Lcom/android/server/am/ProcessRecord;->info:Landroid/content/pm/ApplicationInfo;

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 1061
    invoke-virtual {v15, v2}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v2
    :try_end_12a
    .catchall {:try_start_120 .. :try_end_12a} :catchall_e6

    if-eqz v2, :cond_12e

    const/4 v2, 0x1

    goto :goto_12f

    :cond_12e
    const/4 v2, 0x0

    :goto_12f
    nop

    .line 1062
    .local v2, "crashSilenced":Z
    :try_start_130
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v18

    .line 1063
    .local v18, "now":J
    if-eqz v12, :cond_14d

    .line 1064
    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    move-result-wide v20

    sget v15, Lcom/android/server/am/ActivityManagerConstants;->MIN_CRASH_INTERVAL:I
    :try_end_13c
    .catchall {:try_start_130 .. :try_end_13c} :catchall_148

    move/from16 v22, v14

    .end local v14    # "isBackground":Z
    .local v22, "isBackground":Z
    int-to-long v14, v15

    add-long v20, v20, v14

    cmp-long v14, v18, v20

    if-gez v14, :cond_14f

    const/16 v16, 0x1

    goto :goto_151

    .line 1080
    .end local v0    # "showFirstCrash":Z
    .end local v2    # "crashSilenced":Z
    .end local v4    # "showFirstCrashDevOption":Z
    .end local v6    # "packageName":Ljava/lang/String;
    .end local v18    # "now":J
    .end local v22    # "isBackground":Z
    .restart local v14    # "isBackground":Z
    :catchall_148
    move-exception v0

    move/from16 v22, v14

    .end local v14    # "isBackground":Z
    .restart local v22    # "isBackground":Z
    goto/16 :goto_1c0

    .line 1063
    .end local v22    # "isBackground":Z
    .restart local v0    # "showFirstCrash":Z
    .restart local v2    # "crashSilenced":Z
    .restart local v4    # "showFirstCrashDevOption":Z
    .restart local v6    # "packageName":Ljava/lang/String;
    .restart local v14    # "isBackground":Z
    .restart local v18    # "now":J
    :cond_14d
    move/from16 v22, v14

    .line 1064
    .end local v14    # "isBackground":Z
    .restart local v22    # "isBackground":Z
    :cond_14f
    const/16 v16, 0x0

    :goto_151
    move/from16 v14, v16

    .line 1065
    .local v14, "shouldThottle":Z
    :try_start_153
    iget-object v15, v1, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v15, v15, Lcom/android/server/am/ActivityManagerService;->mAtmInternal:Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-virtual {v15}, Lcom/android/server/wm/ActivityTaskManagerInternal;->canShowErrorDialogs()Z

    move-result v15

    if-nez v15, :cond_15f

    if-eqz v5, :cond_160

    :cond_15f
    goto :goto_165

    :cond_160
    move/from16 v16, v0

    move/from16 v17, v2

    goto :goto_1b3

    :goto_165
    if-nez v2, :cond_1af

    if-nez v14, :cond_1af

    if-nez v0, :cond_171

    if-nez v4, :cond_171

    iget-boolean v15, v3, Lcom/android/server/am/AppErrorDialog$Data;->repeating:Z

    if-eqz v15, :cond_160

    :cond_171
    goto :goto_174

    .line 1080
    .end local v0    # "showFirstCrash":Z
    .end local v2    # "crashSilenced":Z
    .end local v4    # "showFirstCrashDevOption":Z
    .end local v6    # "packageName":Ljava/lang/String;
    .end local v14    # "shouldThottle":Z
    .end local v18    # "now":J
    :catchall_172
    move-exception v0

    goto :goto_1c0

    .line 1068
    .restart local v0    # "showFirstCrash":Z
    .restart local v2    # "crashSilenced":Z
    .restart local v4    # "showFirstCrashDevOption":Z
    .restart local v6    # "packageName":Ljava/lang/String;
    .restart local v14    # "shouldThottle":Z
    .restart local v18    # "now":J
    :goto_174
    const-string v15, "ActivityManager"

    move/from16 v16, v0

    .end local v0    # "showFirstCrash":Z
    .local v16, "showFirstCrash":Z
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v17, v2

    .end local v2    # "crashSilenced":Z
    .local v17, "crashSilenced":Z
    const-string v2, "Showing crash dialog for package "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " u"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1069
    invoke-virtual {v10}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/android/server/am/ErrorDialogController;->showCrashDialogs(Lcom/android/server/am/AppErrorDialog$Data;)V

    .line 1070
    iget-boolean v0, v8, Lcom/android/server/am/ProcessRecord;->isolated:Z

    if-nez v0, :cond_1ba

    .line 1071
    iget-object v0, v1, Lcom/android/server/am/AppErrors;->mProcessCrashShowDialogTimes:Lcom/android/internal/app/ProcessMap;

    iget-object v2, v8, Lcom/android/server/am/ProcessRecord;->processName:Ljava/lang/String;

    iget v15, v8, Lcom/android/server/am/ProcessRecord;->uid:I

    invoke-static/range {v18 .. v19}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v2, v15, v1}, Lcom/android/internal/app/ProcessMap;->put(Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_1ba

    .line 1065
    .end local v16    # "showFirstCrash":Z
    .end local v17    # "crashSilenced":Z
    .restart local v0    # "showFirstCrash":Z
    .restart local v2    # "crashSilenced":Z
    :cond_1af
    move/from16 v16, v0

    move/from16 v17, v2

    .line 1076
    .end local v0    # "showFirstCrash":Z
    .end local v2    # "crashSilenced":Z
    .restart local v16    # "showFirstCrash":Z
    .restart local v17    # "crashSilenced":Z
    :goto_1b3
    if-eqz v9, :cond_1ba

    .line 1077
    sget v0, Lcom/android/server/am/AppErrorDialog;->CANT_SHOW:I

    invoke-virtual {v9, v0}, Lcom/android/server/am/AppErrorResult;->set(I)V

    .line 1080
    .end local v4    # "showFirstCrashDevOption":Z
    .end local v6    # "packageName":Ljava/lang/String;
    .end local v14    # "shouldThottle":Z
    .end local v16    # "showFirstCrash":Z
    .end local v17    # "crashSilenced":Z
    .end local v18    # "now":J
    :cond_1ba
    :goto_1ba
    monitor-exit v13
    :try_end_1bb
    .catchall {:try_start_153 .. :try_end_1bb} :catchall_172

    .line 1081
    .end local v8    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v9    # "res":Lcom/android/server/am/AppErrorResult;
    .end local v10    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .end local v12    # "crashShowErrorTime":Ljava/lang/Long;
    .end local v22    # "isBackground":Z
    :try_start_1bb
    monitor-exit v7
    :try_end_1bc
    .catchall {:try_start_1bb .. :try_end_1bc} :catchall_3f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 1082
    return-void

    .line 1080
    .restart local v8    # "proc":Lcom/android/server/am/ProcessRecord;
    .restart local v9    # "res":Lcom/android/server/am/AppErrorResult;
    .restart local v10    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .restart local v12    # "crashShowErrorTime":Ljava/lang/Long;
    .restart local v22    # "isBackground":Z
    :goto_1c0
    :try_start_1c0
    monitor-exit v13
    :try_end_1c1
    .catchall {:try_start_1c0 .. :try_end_1c1} :catchall_172

    .end local v3    # "data":Lcom/android/server/am/AppErrorDialog$Data;
    .end local v5    # "showBackground":Z
    .end local p0    # "this":Lcom/android/server/am/AppErrors;
    .end local p1    # "msg":Landroid/os/Message;
    :try_start_1c1
    throw v0

    .line 1081
    .end local v8    # "proc":Lcom/android/server/am/ProcessRecord;
    .end local v9    # "res":Lcom/android/server/am/AppErrorResult;
    .end local v10    # "errState":Lcom/android/server/am/ProcessErrorStateRecord;
    .end local v11    # "userId":I
    .end local v12    # "crashShowErrorTime":Ljava/lang/Long;
    .end local v22    # "isBackground":Z
    .restart local v3    # "data":Lcom/android/server/am/AppErrorDialog$Data;
    .restart local v5    # "showBackground":Z
    .restart local p0    # "this":Lcom/android/server/am/AppErrors;
    .restart local p1    # "msg":Landroid/os/Message;
    :goto_1c2
    monitor-exit v7
    :try_end_1c3
    .catchall {:try_start_1c1 .. :try_end_1c3} :catchall_3f

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v0
.end method

.method isBadProcess(Ljava/lang/String;I)Z
    .registers 4
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 364
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mBadProcesses:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v0, p1, p2}, Lcom/android/internal/app/ProcessMap;->get(Ljava/lang/String;I)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method killAppAtUserRequestLocked(Lcom/android/server/am/ProcessRecord;)V
    .registers 12
    .param p1, "app"    # Lcom/android/server/am/ProcessRecord;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService"
        }
    .end annotation

    .line 454
    iget-object v0, p1, Lcom/android/server/am/ProcessRecord;->mErrorState:Lcom/android/server/am/ProcessErrorStateRecord;

    invoke-virtual {v0}, Lcom/android/server/am/ProcessErrorStateRecord;->getDialogController()Lcom/android/server/am/ErrorDialogController;

    move-result-object v0

    .line 456
    .local v0, "controller":Lcom/android/server/am/ErrorDialogController;
    const/4 v1, 0x6

    .line 457
    .local v1, "reasonCode":I
    const/4 v2, 0x0

    .line 458
    .local v2, "subReason":I
    iget-object v3, p0, Lcom/android/server/am/AppErrors;->mProcLock:Lcom/android/server/am/ActivityManagerGlobalLock;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForProcLockedSection()V

    monitor-enter v3

    .line 459
    :try_start_e
    invoke-virtual {v0}, Lcom/android/server/am/ErrorDialogController;->hasDebugWaitingDialog()Z

    move-result v4

    if-eqz v4, :cond_17

    .line 460
    const/16 v1, 0xd

    .line 461
    const/4 v2, 0x1

    .line 463
    :cond_17
    invoke-virtual {v0}, Lcom/android/server/am/ErrorDialogController;->clearAllErrorDialogs()V

    .line 464
    const-string/jumbo v8, "user-terminated"

    const-string/jumbo v9, "user request after error"

    move-object v4, p0

    move-object v5, p1

    move v6, v1

    move v7, v2

    invoke-direct/range {v4 .. v9}, Lcom/android/server/am/AppErrors;->killAppImmediateLSP(Lcom/android/server/am/ProcessRecord;IILjava/lang/String;Ljava/lang/String;)V

    .line 466
    monitor-exit v3
    :try_end_28
    .catchall {:try_start_e .. :try_end_28} :catchall_2c

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    .line 467
    return-void

    .line 466
    :catchall_2c
    move-exception v4

    :try_start_2d
    monitor-exit v3
    :try_end_2e
    .catchall {:try_start_2d .. :try_end_2e} :catchall_2c

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterProcLockedSection()V

    throw v4
.end method

.method loadAppsNotReportingCrashesFromConfig(Ljava/lang/String;)V
    .registers 5
    .param p1, "appsNotReportingCrashesConfig"    # Ljava/lang/String;

    .line 441
    if-eqz p1, :cond_1f

    .line 442
    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 443
    .local v0, "split":[Ljava/lang/String;
    array-length v1, v0

    if-lez v1, :cond_1f

    .line 444
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v1

    .line 445
    :try_start_e
    new-instance v2, Landroid/util/ArraySet;

    invoke-direct {v2}, Landroid/util/ArraySet;-><init>()V

    iput-object v2, p0, Lcom/android/server/am/AppErrors;->mAppsNotReportingCrashes:Landroid/util/ArraySet;

    .line 446
    iget-object v2, p0, Lcom/android/server/am/AppErrors;->mAppsNotReportingCrashes:Landroid/util/ArraySet;

    invoke-static {v2, v0}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    .line 447
    monitor-exit v1

    goto :goto_1f

    :catchall_1c
    move-exception v2

    monitor-exit v1
    :try_end_1e
    .catchall {:try_start_e .. :try_end_1e} :catchall_1c

    throw v2

    .line 450
    .end local v0    # "split":[Ljava/lang/String;
    :cond_1f
    :goto_1f
    return-void
.end method

.method markBadProcess(Ljava/lang/String;ILcom/android/server/am/AppErrors$BadProcessInfo;)V
    .registers 7
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "uid"    # I
    .param p3, "info"    # Lcom/android/server/am/AppErrors$BadProcessInfo;

    .line 377
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v0

    .line 378
    :try_start_3
    new-instance v1, Lcom/android/internal/app/ProcessMap;

    invoke-direct {v1}, Lcom/android/internal/app/ProcessMap;-><init>()V

    .line 379
    .local v1, "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    iget-object v2, p0, Lcom/android/server/am/AppErrors;->mBadProcesses:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1, v2}, Lcom/android/internal/app/ProcessMap;->putAll(Lcom/android/internal/app/ProcessMap;)V

    .line 380
    invoke-virtual {v1, p1, p2, p3}, Lcom/android/internal/app/ProcessMap;->put(Ljava/lang/String;ILjava/lang/Object;)Ljava/lang/Object;

    .line 381
    iput-object v1, p0, Lcom/android/server/am/AppErrors;->mBadProcesses:Lcom/android/internal/app/ProcessMap;

    .line 382
    .end local v1    # "badProcesses":Lcom/android/internal/app/ProcessMap;, "Lcom/android/internal/app/ProcessMap<Lcom/android/server/am/AppErrors$BadProcessInfo;>;"
    monitor-exit v0

    .line 383
    return-void

    .line 382
    :catchall_14
    move-exception v1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_14

    throw v1
.end method

.method resetProcessCrashTime(Ljava/lang/String;I)V
    .registers 5
    .param p1, "processName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 386
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v0

    .line 387
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1, p1, p2}, Lcom/android/internal/app/ProcessMap;->remove(Ljava/lang/String;I)Ljava/lang/Object;

    .line 388
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1, p1, p2}, Lcom/android/internal/app/ProcessMap;->remove(Ljava/lang/String;I)Ljava/lang/Object;

    .line 389
    monitor-exit v0

    .line 390
    return-void

    .line 389
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_f

    throw v1
.end method

.method resetProcessCrashTime(ZII)V
    .registers 10
    .param p1, "resetEntireUser"    # Z
    .param p2, "appId"    # I
    .param p3, "userId"    # I

    .line 393
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v0

    .line 394
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v1

    .line 395
    .local v1, "pTimeMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "ip":I
    :goto_f
    if-ltz v2, :cond_29

    .line 396
    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/util/SparseArray;

    .line 397
    .local v3, "ba":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    invoke-direct {p0, v3, p1, p2, p3}, Lcom/android/server/am/AppErrors;->resetProcessCrashMapLBp(Landroid/util/SparseArray;ZII)V

    .line 398
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-nez v4, :cond_26

    .line 399
    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    goto :goto_26

    .line 412
    .end local v1    # "pTimeMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v2    # "ip":I
    .end local v3    # "ba":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Long;>;"
    :catchall_24
    move-exception v1

    goto :goto_50

    .line 395
    .restart local v1    # "pTimeMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .restart local v2    # "ip":I
    :cond_26
    :goto_26
    add-int/lit8 v2, v2, -0x1

    goto :goto_f

    :cond_29
    nop

    .line 403
    .end local v2    # "ip":I
    iget-object v2, p0, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    .line 404
    invoke-virtual {v2}, Lcom/android/internal/app/ProcessMap;->getMap()Landroid/util/ArrayMap;

    move-result-object v2

    .line 405
    .local v2, "pCountMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "ip":I
    :goto_36
    if-ltz v3, :cond_4d

    .line 406
    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/util/SparseArray;

    .line 407
    .local v4, "ba":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;"
    invoke-direct {p0, v4, p1, p2, p3}, Lcom/android/server/am/AppErrors;->resetProcessCrashMapLBp(Landroid/util/SparseArray;ZII)V

    .line 408
    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-nez v5, :cond_4a

    .line 409
    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 405
    .end local v4    # "ba":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;"
    :cond_4a
    add-int/lit8 v3, v3, -0x1

    goto :goto_36

    :cond_4d
    nop

    .line 412
    .end local v1    # "pTimeMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Ljava/lang/Long;>;>;"
    .end local v2    # "pCountMap":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Ljava/lang/String;Landroid/util/SparseArray<Landroid/util/Pair<Ljava/lang/Long;Ljava/lang/Integer;>;>;>;"
    .end local v3    # "ip":I
    monitor-exit v0

    .line 413
    return-void

    .line 412
    :goto_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_3 .. :try_end_51} :catchall_24

    throw v1
.end method

.method public resetState()V
    .registers 3

    .line 157
    const-string v0, "ActivityManager"

    const-string v1, "Resetting AppErrors"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 158
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mBadProcessLock:Ljava/lang/Object;

    monitor-enter v0

    .line 159
    :try_start_a
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mAppsNotReportingCrashes:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->clear()V

    .line 160
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mProcessCrashTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1}, Lcom/android/internal/app/ProcessMap;->clear()V

    .line 161
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mProcessCrashTimesPersistent:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1}, Lcom/android/internal/app/ProcessMap;->clear()V

    .line 162
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mProcessCrashShowDialogTimes:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1}, Lcom/android/internal/app/ProcessMap;->clear()V

    .line 163
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mProcessCrashCounts:Lcom/android/internal/app/ProcessMap;

    invoke-virtual {v1}, Lcom/android/internal/app/ProcessMap;->clear()V

    .line 164
    new-instance v1, Lcom/android/internal/app/ProcessMap;

    invoke-direct {v1}, Lcom/android/internal/app/ProcessMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/am/AppErrors;->mBadProcesses:Lcom/android/internal/app/ProcessMap;

    .line 165
    monitor-exit v0

    .line 166
    return-void

    .line 165
    :catchall_2c
    move-exception v1

    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_a .. :try_end_2e} :catchall_2c

    throw v1
.end method

.method scheduleAppCrashLocked(IILjava/lang/String;ILjava/lang/String;ZILandroid/os/Bundle;)V
    .registers 15
    .param p1, "uid"    # I
    .param p2, "initialPid"    # I
    .param p3, "packageName"    # Ljava/lang/String;
    .param p4, "userId"    # I
    .param p5, "message"    # Ljava/lang/String;
    .param p6, "force"    # Z
    .param p7, "exceptionTypeId"    # I
    .param p8, "extras"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 498
    const/4 v0, 0x0

    .line 504
    .local v0, "proc":Lcom/android/server/am/ProcessRecord;
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    monitor-enter v1

    .line 505
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_7
    :try_start_7
    iget-object v3, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    invoke-virtual {v3}, Lcom/android/server/am/ActivityManagerService$PidMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_3f

    .line 506
    iget-object v3, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mPidsSelfLocked:Lcom/android/server/am/ActivityManagerService$PidMap;

    invoke-virtual {v3, v2}, Lcom/android/server/am/ActivityManagerService$PidMap;->valueAt(I)Lcom/android/server/am/ProcessRecord;

    move-result-object v3

    .line 507
    .local v3, "p":Lcom/android/server/am/ProcessRecord;
    if-ltz p1, :cond_23

    iget v4, v3, Lcom/android/server/am/ProcessRecord;->uid:I

    if-eq v4, p1, :cond_23

    .line 508
    goto :goto_3c

    .line 519
    .end local v2    # "i":I
    .end local v3    # "p":Lcom/android/server/am/ProcessRecord;
    :catchall_20
    move-exception v2

    goto/16 :goto_c6

    .line 510
    .restart local v2    # "i":I
    .restart local v3    # "p":Lcom/android/server/am/ProcessRecord;
    :cond_23
    invoke-virtual {v3}, Lcom/android/server/am/ProcessRecord;->getPid()I

    move-result v4

    if-ne v4, p2, :cond_2b

    .line 511
    move-object v0, v3

    .line 512
    goto :goto_3f

    .line 514
    :cond_2b
    invoke-virtual {v3}, Lcom/android/server/am/ProcessRecord;->getPkgList()Lcom/android/server/am/PackageList;

    move-result-object v4

    invoke-virtual {v4, p3}, Lcom/android/server/am/PackageList;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3c

    if-ltz p4, :cond_3b

    iget v4, v3, Lcom/android/server/am/ProcessRecord;->userId:I

    if-ne v4, p4, :cond_3c

    .line 516
    :cond_3b
    move-object v0, v3

    .line 505
    .end local v3    # "p":Lcom/android/server/am/ProcessRecord;
    :cond_3c
    :goto_3c
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 519
    .end local v2    # "i":I
    :cond_3f
    :goto_3f
    monitor-exit v1
    :try_end_40
    .catchall {:try_start_7 .. :try_end_40} :catchall_20

    .line 521
    if-nez v0, :cond_71

    .line 522
    const-string v1, "ActivityManager"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "crashApplication: nothing for uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " initialPid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " packageName="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " userId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    return-void

    .line 529
    :cond_71
    const/4 v1, 0x5

    if-ne p7, v1, :cond_a6

    .line 530
    invoke-virtual {v0}, Lcom/android/server/am/ProcessRecord;->getPackageList()[Ljava/lang/String;

    move-result-object v1

    .line 531
    .local v1, "packages":[Ljava/lang/String;
    const/4 v2, 0x0

    .restart local v2    # "i":I
    :goto_79
    array-length v3, v1

    if-ge v2, v3, :cond_a6

    .line 532
    iget-object v3, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v3, v3, Lcom/android/server/am/ActivityManagerService;->mPackageManagerInt:Landroid/content/pm/PackageManagerInternal;

    aget-object v4, v1, v2

    iget v5, v0, Lcom/android/server/am/ProcessRecord;->userId:I

    invoke-virtual {v3, v4, v5}, Landroid/content/pm/PackageManagerInternal;->isPackageStateProtected(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_a3

    .line 533
    const-string v3, "ActivityManager"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "crashApplication: Can not crash protected package "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v5, v1, v2

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 534
    return-void

    .line 531
    :cond_a3
    add-int/lit8 v2, v2, 0x1

    goto :goto_79

    .line 539
    .end local v1    # "packages":[Ljava/lang/String;
    .end local v2    # "i":I
    :cond_a6
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mOomAdjuster:Lcom/android/server/am/OomAdjuster;

    iget-object v1, v1, Lcom/android/server/am/OomAdjuster;->mCachedAppOptimizer:Lcom/android/server/am/CachedAppOptimizer;

    const/16 v2, 0xc

    invoke-virtual {v1, p2, v2}, Lcom/android/server/am/CachedAppOptimizer;->unfreezeProcess(II)V

    .line 541
    invoke-virtual {v0, p5, p7, p8}, Lcom/android/server/am/ProcessRecord;->scheduleCrashLocked(Ljava/lang/String;ILandroid/os/Bundle;)V

    .line 542
    if-eqz p6, :cond_c5

    .line 545
    move-object v1, v0

    .line 546
    .local v1, "p":Lcom/android/server/am/ProcessRecord;
    iget-object v2, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v2, v2, Lcom/android/server/am/ActivityManagerService;->mHandler:Lcom/android/server/am/ActivityManagerService$MainHandler;

    new-instance v3, Lcom/android/server/am/AppErrors$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v1}, Lcom/android/server/am/AppErrors$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/am/AppErrors;Lcom/android/server/am/ProcessRecord;)V

    const-wide/16 v4, 0x1388

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 558
    .end local v1    # "p":Lcom/android/server/am/ProcessRecord;
    :cond_c5
    return-void

    .line 519
    :goto_c6
    :try_start_c6
    monitor-exit v1
    :try_end_c7
    .catchall {:try_start_c6 .. :try_end_c7} :catchall_20

    throw v2
.end method

.method sendRecoverableCrashToAppExitInfo(Lcom/android/server/am/ProcessRecord;Landroid/app/ApplicationErrorReport$CrashInfo;)V
    .registers 5
    .param p1, "r"    # Lcom/android/server/am/ProcessRecord;
    .param p2, "crashInfo"    # Landroid/app/ApplicationErrorReport$CrashInfo;

    .line 562
    if-eqz p1, :cond_27

    if-eqz p2, :cond_27

    const-string v0, "Native crash"

    iget-object v1, p2, Landroid/app/ApplicationErrorReport$CrashInfo;->exceptionClassName:Ljava/lang/String;

    .line 563
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_27

    .line 564
    :cond_f
    iget-object v0, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 565
    :try_start_15
    iget-object v1, p0, Lcom/android/server/am/AppErrors;->mService:Lcom/android/server/am/ActivityManagerService;

    iget-object v1, v1, Lcom/android/server/am/ActivityManagerService;->mProcessList:Lcom/android/server/am/ProcessList;

    invoke-virtual {v1, p1}, Lcom/android/server/am/ProcessList;->noteAppRecoverableCrash(Lcom/android/server/am/ProcessRecord;)V

    .line 566
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_15 .. :try_end_1d} :catchall_21

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    .line 567
    return-void

    .line 566
    :catchall_21
    move-exception v1

    :try_start_22
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_22 .. :try_end_23} :catchall_21

    invoke-static {}, Lcom/android/server/am/ActivityManagerService;->resetPriorityAfterLockedSection()V

    throw v1

    .line 563
    :cond_27
    :goto_27
    return-void
.end method
