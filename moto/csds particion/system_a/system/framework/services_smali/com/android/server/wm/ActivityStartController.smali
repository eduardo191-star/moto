.class public Lcom/android/server/wm/ActivityStartController;
.super Ljava/lang/Object;
.source "ActivityStartController.java"


# static fields
.field private static final DO_PENDING_ACTIVITY_LAUNCHES_MSG:I = 0x1

.field private static final TAG:Ljava/lang/String; = "ActivityTaskManager"


# instance fields
.field mCheckedForSetup:Z

.field private final mFactory:Lcom/android/server/wm/ActivityStarter$Factory;

.field private mInExecution:Z

.field private mLastHomeActivityStartRecord:Lcom/android/server/wm/ActivityRecord;

.field private mLastHomeActivityStartResult:I

.field private mLastStarter:Lcom/android/server/wm/ActivityStarter;

.field private final mPendingRemoteAnimationRegistry:Lcom/android/server/wm/PendingRemoteAnimationRegistry;

.field private final mService:Lcom/android/server/wm/ActivityTaskManagerService;

.field private final mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

.field private tmpOutRecord:[Lcom/android/server/wm/ActivityRecord;


# direct methods
.method public static synthetic $r8$lambda$PRaEnwcckEo4XKtmHnHmsUkmZLo(I)[Landroid/content/Intent;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/ActivityStartController;->lambda$startActivities$0(I)[Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Lcom/android/server/wm/ActivityTaskManagerService;)V
    .registers 7
    .param p1, "service"    # Lcom/android/server/wm/ActivityTaskManagerService;

    .line 108
    iget-object v0, p1, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    new-instance v1, Lcom/android/server/wm/ActivityStarter$DefaultFactory;

    iget-object v2, p1, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    new-instance v3, Lcom/android/server/wm/ActivityStartInterceptor;

    iget-object v4, p1, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-direct {v3, p1, v4}, Lcom/android/server/wm/ActivityStartInterceptor;-><init>(Lcom/android/server/wm/ActivityTaskManagerService;Lcom/android/server/wm/ActivityTaskSupervisor;)V

    invoke-direct {v1, p1, v2, v3}, Lcom/android/server/wm/ActivityStarter$DefaultFactory;-><init>(Lcom/android/server/wm/ActivityTaskManagerService;Lcom/android/server/wm/ActivityTaskSupervisor;Lcom/android/server/wm/ActivityStartInterceptor;)V

    invoke-direct {p0, p1, v0, v1}, Lcom/android/server/wm/ActivityStartController;-><init>(Lcom/android/server/wm/ActivityTaskManagerService;Lcom/android/server/wm/ActivityTaskSupervisor;Lcom/android/server/wm/ActivityStarter$Factory;)V

    .line 111
    return-void
.end method

.method constructor <init>(Lcom/android/server/wm/ActivityTaskManagerService;Lcom/android/server/wm/ActivityTaskSupervisor;Lcom/android/server/wm/ActivityStarter$Factory;)V
    .registers 7
    .param p1, "service"    # Lcom/android/server/wm/ActivityTaskManagerService;
    .param p2, "supervisor"    # Lcom/android/server/wm/ActivityTaskSupervisor;
    .param p3, "factory"    # Lcom/android/server/wm/ActivityStarter$Factory;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    const/4 v0, 0x1

    new-array v0, v0, [Lcom/android/server/wm/ActivityRecord;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStartController;->tmpOutRecord:[Lcom/android/server/wm/ActivityRecord;

    .line 95
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStartController;->mCheckedForSetup:Z

    .line 98
    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStartController;->mInExecution:Z

    .line 116
    iput-object p1, p0, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 117
    iput-object p2, p0, Lcom/android/server/wm/ActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 118
    iput-object p3, p0, Lcom/android/server/wm/ActivityStartController;->mFactory:Lcom/android/server/wm/ActivityStarter$Factory;

    .line 119
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mFactory:Lcom/android/server/wm/ActivityStarter$Factory;

    invoke-interface {v0, p0}, Lcom/android/server/wm/ActivityStarter$Factory;->setController(Lcom/android/server/wm/ActivityStartController;)V

    .line 120
    new-instance v0, Lcom/android/server/wm/PendingRemoteAnimationRegistry;

    iget-object v1, p1, Lcom/android/server/wm/ActivityTaskManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    iget-object v2, p1, Lcom/android/server/wm/ActivityTaskManagerService;->mH:Lcom/android/server/wm/ActivityTaskManagerService$H;

    invoke-direct {v0, v1, v2}, Lcom/android/server/wm/PendingRemoteAnimationRegistry;-><init>(Lcom/android/server/wm/WindowManagerGlobalLock;Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mPendingRemoteAnimationRegistry:Lcom/android/server/wm/PendingRemoteAnimationRegistry;

    .line 122
    return-void
.end method

.method private static synthetic lambda$startActivities$0(I)[Landroid/content/Intent;
    .registers 2
    .param p0, "x$0"    # I

    .line 418
    new-array v0, p0, [Landroid/content/Intent;

    return-object v0
.end method

.method private startExistingRecents(Landroid/content/Intent;Landroid/app/ActivityOptions;)Z
    .registers 20
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "options"    # Landroid/app/ActivityOptions;

    .line 601
    move-object/from16 v1, p0

    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 600
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getRecentTasks()Lcom/android/server/wm/RecentTasks;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/RecentTasks;->getRecentsComponent()Landroid/content/ComponentName;

    move-result-object v0

    .line 601
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const/4 v0, 0x3

    goto :goto_19

    :cond_18
    const/4 v0, 0x2

    :goto_19
    move v2, v0

    .line 602
    .local v2, "activityType":I
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v0}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 603
    const/4 v3, 0x0

    invoke-virtual {v0, v3, v2}, Lcom/android/server/wm/TaskDisplayArea;->getRootTask(II)Lcom/android/server/wm/Task;

    move-result-object v4

    .line 604
    .local v4, "rootTask":Lcom/android/server/wm/Task;
    if-nez v4, :cond_2a

    return v3

    .line 605
    :cond_2a
    invoke-virtual {v4}, Lcom/android/server/wm/TaskFragment;->topRunningActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v11

    .line 607
    .local v11, "r":Lcom/android/server/wm/ActivityRecord;
    if-eqz v11, :cond_ef

    invoke-virtual {v11}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-virtual {v4}, Lcom/android/server/wm/Task;->isTopRootTaskInDisplayArea()Z

    move-result v0

    if-nez v0, :cond_3d

    :cond_3c
    goto :goto_41

    :cond_3d
    move-object/from16 v13, p1

    goto/16 :goto_f1

    .line 608
    :goto_41
    invoke-virtual {v11}, Lcom/android/server/wm/ActivityRecord;->attachedToProcess()Z

    move-result v0

    if-eqz v0, :cond_ec

    iget-object v0, v11, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    .line 609
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_69

    iget-object v0, v11, Lcom/android/server/wm/ActivityRecord;->shortComponentName:Ljava/lang/String;

    .line 610
    invoke-virtual/range {p1 .. p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v5

    invoke-static {v5}, Landroid/content/ComponentName;->flattenToShortString(Landroid/content/ComponentName;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_65

    goto :goto_69

    :cond_65
    move-object/from16 v13, p1

    goto/16 :goto_f1

    :cond_69
    :goto_69
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 611
    invoke-virtual {v11}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v5

    invoke-virtual {v0, v5}, Lcom/android/server/wm/ActivityTaskManagerService;->isCallerRecents(I)Z

    move-result v0

    if-eqz v0, :cond_e9

    iget-object v0, v11, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 613
    invoke-virtual {v0}, Lcom/android/server/wm/DisplayContent;->isKeyguardLocked()Z

    move-result v0

    if-eqz v0, :cond_81

    move-object/from16 v13, p1

    goto/16 :goto_f1

    .line 616
    :cond_81
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    const/4 v12, 0x1

    invoke-virtual {v0, v12, v11}, Lcom/android/server/wm/RootWindowContainer;->startPowerModeLaunchIfNeeded(ZLcom/android/server/wm/ActivityRecord;)V

    .line 617
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 618
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskSupervisor;->getActivityMetricsLogger()Lcom/android/server/wm/ActivityMetricsLogger;

    move-result-object v0

    move-object/from16 v13, p1

    invoke-virtual {v0, v13}, Lcom/android/server/wm/ActivityMetricsLogger;->notifyActivityLaunching(Landroid/content/Intent;)Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;

    move-result-object v14

    .line 619
    .local v14, "launchingState":Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;
    invoke-virtual {v11}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v15

    .line 620
    .local v15, "task":Lcom/android/server/wm/Task;
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->deferWindowLayout()V

    .line 622
    :try_start_9e
    iget-object v0, v11, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    .line 623
    .local v0, "controller":Lcom/android/server/wm/TransitionController;
    invoke-virtual {v0}, Lcom/android/server/wm/TransitionController;->getCollectingTransition()Lcom/android/server/wm/Transition;

    move-result-object v5

    move-object v10, v5

    .line 624
    .local v10, "transition":Lcom/android/server/wm/Transition;
    if-eqz v10, :cond_ba

    .line 625
    iget-object v5, v11, Lcom/android/server/wm/ActivityRecord;->app:Lcom/android/server/wm/WindowProcessController;

    invoke-virtual {v5}, Lcom/android/server/wm/WindowProcessController;->getThread()Landroid/app/IApplicationThread;

    move-result-object v5

    invoke-virtual {v10, v5}, Lcom/android/server/wm/Transition;->setRemoteAnimationApp(Landroid/app/IApplicationThread;)V

    .line 626
    invoke-static {v4}, Lcom/android/server/wm/TaskDisplayArea;->getRootTaskAbove(Lcom/android/server/wm/Task;)Lcom/android/server/wm/Task;

    move-result-object v5

    invoke-virtual {v0, v11, v5}, Lcom/android/server/wm/TransitionController;->setTransientLaunch(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;)V

    goto :goto_ba

    .line 634
    .end local v0    # "controller":Lcom/android/server/wm/TransitionController;
    .end local v10    # "transition":Lcom/android/server/wm/Transition;
    :catchall_b8
    move-exception v0

    goto :goto_e1

    .line 628
    .restart local v0    # "controller":Lcom/android/server/wm/TransitionController;
    .restart local v10    # "transition":Lcom/android/server/wm/Transition;
    :cond_ba
    :goto_ba
    const-string v5, "startExistingRecents"

    invoke-virtual {v15, v5}, Lcom/android/server/wm/Task;->moveToFront(Ljava/lang/String;)V

    .line 629
    iput-boolean v12, v15, Lcom/android/server/wm/Task;->mInResumeTopActivity:Z

    .line 630
    const/4 v5, 0x0

    move-object/from16 v9, p2

    invoke-virtual {v15, v5, v9, v12}, Lcom/android/server/wm/TaskFragment;->resumeTopActivity(Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Z)Z

    .line 631
    iget-object v5, v1, Lcom/android/server/wm/ActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v5}, Lcom/android/server/wm/ActivityTaskSupervisor;->getActivityMetricsLogger()Lcom/android/server/wm/ActivityMetricsLogger;

    move-result-object v5

    const/4 v7, 0x2

    const/4 v8, 0x0

    move-object v6, v14

    move-object v9, v11

    move-object/from16 v16, v10

    .end local v10    # "transition":Lcom/android/server/wm/Transition;
    .local v16, "transition":Lcom/android/server/wm/Transition;
    move-object/from16 v10, p2

    invoke-virtual/range {v5 .. v10}, Lcom/android/server/wm/ActivityMetricsLogger;->notifyActivityLaunched(Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;IZLcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;)V
    :try_end_d8
    .catchall {:try_start_9e .. :try_end_d8} :catchall_b8

    .line 634
    .end local v0    # "controller":Lcom/android/server/wm/TransitionController;
    .end local v16    # "transition":Lcom/android/server/wm/Transition;
    iput-boolean v3, v15, Lcom/android/server/wm/Task;->mInResumeTopActivity:Z

    .line 635
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 636
    nop

    .line 637
    return v12

    .line 634
    :goto_e1
    iput-boolean v3, v15, Lcom/android/server/wm/Task;->mInResumeTopActivity:Z

    .line 635
    iget-object v3, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 636
    throw v0

    .line 611
    .end local v14    # "launchingState":Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;
    .end local v15    # "task":Lcom/android/server/wm/Task;
    :cond_e9
    move-object/from16 v13, p1

    goto :goto_f1

    .line 608
    :cond_ec
    move-object/from16 v13, p1

    goto :goto_f1

    .line 607
    :cond_ef
    move-object/from16 v13, p1

    .line 614
    :goto_f1
    return v3
.end method


# virtual methods
.method checkTargetUser(IZIILjava/lang/String;)I
    .registers 7
    .param p1, "targetUserId"    # I
    .param p2, "validateIncomingUser"    # Z
    .param p3, "realCallingPid"    # I
    .param p4, "realCallingUid"    # I
    .param p5, "reason"    # Ljava/lang/String;

    .line 262
    if-eqz p2, :cond_9

    .line 263
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0, p3, p4, p1, p5}, Lcom/android/server/wm/ActivityTaskManagerService;->handleIncomingUser(IIILjava/lang/String;)I

    move-result v0

    return v0

    .line 266
    :cond_9
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mAmInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0, p1}, Landroid/app/ActivityManagerInternal;->ensureNotSpecialUser(I)V

    .line 267
    return p1
.end method

.method dump(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "dumpPackage"    # Ljava/lang/String;

    .line 660
    const/4 v0, 0x0

    .line 662
    .local v0, "dumped":Z
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p3, :cond_7

    move v3, v2

    goto :goto_8

    :cond_7
    move v3, v1

    .line 664
    .local v3, "dumpPackagePresent":Z
    :goto_8
    iget-object v4, p0, Lcom/android/server/wm/ActivityStartController;->mLastHomeActivityStartRecord:Lcom/android/server/wm/ActivityRecord;

    const-string v5, "  "

    nop

    if-eqz v4, :cond_3c

    nop

    if-eqz v3, :cond_1c

    iget-object v4, p0, Lcom/android/server/wm/ActivityStartController;->mLastHomeActivityStartRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v4, v4, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 665
    invoke-virtual {p3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 666
    :cond_1c
    const/4 v0, 0x1

    .line 667
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wm/ActivityStartController;->dumpLastHomeActivityStartResult(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 668
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 669
    const-string v4, "mLastHomeActivityStartRecord:"

    invoke-virtual {p1, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 670
    iget-object v4, p0, Lcom/android/server/wm/ActivityStartController;->mLastHomeActivityStartRecord:Lcom/android/server/wm/ActivityRecord;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, p1, v6, v2}, Lcom/android/server/wm/ActivityRecord;->dump(Ljava/io/PrintWriter;Ljava/lang/String;Z)V

    .line 673
    :cond_3c
    iget-object v4, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    if-eqz v4, :cond_87

    .line 674
    nop

    nop

    if-eqz v3, :cond_5e

    iget-object v4, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    .line 675
    invoke-virtual {v4, p3}, Lcom/android/server/wm/ActivityStarter;->relatedToPackage(Ljava/lang/String;)Z

    move-result v4

    nop

    if-nez v4, :cond_5e

    iget-object v4, p0, Lcom/android/server/wm/ActivityStartController;->mLastHomeActivityStartRecord:Lcom/android/server/wm/ActivityRecord;

    nop

    if-eqz v4, :cond_5d

    iget-object v4, p0, Lcom/android/server/wm/ActivityStartController;->mLastHomeActivityStartRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v4, v4, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 677
    invoke-virtual {p3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5d

    goto :goto_5e

    :cond_5d
    goto :goto_5f

    :cond_5e
    :goto_5e
    move v1, v2

    :goto_5f
    nop

    .line 679
    .local v1, "dump":Z
    if-eqz v1, :cond_87

    .line 680
    if-nez v0, :cond_68

    .line 681
    const/4 v0, 0x1

    .line 682
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wm/ActivityStartController;->dumpLastHomeActivityStartResult(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 684
    :cond_68
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 685
    const-string v2, "mLastStarter:"

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 686
    iget-object v2, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Lcom/android/server/wm/ActivityStarter;->dump(Ljava/io/PrintWriter;Ljava/lang/String;)V

    .line 688
    if-eqz v3, :cond_87

    .line 689
    return-void

    .line 694
    .end local v1    # "dump":Z
    :cond_87
    if-nez v0, :cond_91

    .line 695
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 696
    const-string v1, "(nothing)"

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 698
    :cond_91
    return-void
.end method

.method dumpLastHomeActivityStartResult(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 4
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 654
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 655
    const-string v0, "mLastHomeActivityStartResult="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 656
    iget v0, p0, Lcom/android/server/wm/ActivityStartController;->mLastHomeActivityStartResult:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 657
    return-void
.end method

.method getLastStartActivity()Lcom/android/server/wm/ActivityRecord;
    .registers 2

    .line 650
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    return-object v0
.end method

.method getPendingRemoteAnimationRegistry()Lcom/android/server/wm/PendingRemoteAnimationRegistry;
    .registers 2

    .line 646
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mPendingRemoteAnimationRegistry:Lcom/android/server/wm/PendingRemoteAnimationRegistry;

    return-object v0
.end method

.method isInExecution()Z
    .registers 2

    .line 138
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStartController;->mInExecution:Z

    return v0
.end method

.method obtainStarter(Landroid/content/Intent;Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;
    .registers 4
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "reason"    # Ljava/lang/String;

    .line 130
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mFactory:Lcom/android/server/wm/ActivityStarter$Factory;

    invoke-interface {v0}, Lcom/android/server/wm/ActivityStarter$Factory;->obtain()Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/android/server/wm/ActivityStarter;->setIntent(Landroid/content/Intent;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/android/server/wm/ActivityStarter;->setReason(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    return-object v0
.end method

.method onExecutionComplete(Lcom/android/server/wm/ActivityStarter;)V
    .registers 3
    .param p1, "starter"    # Lcom/android/server/wm/ActivityStarter;

    .line 141
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStartController;->mInExecution:Z

    .line 142
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    if-nez v0, :cond_f

    .line 143
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mFactory:Lcom/android/server/wm/ActivityStarter$Factory;

    invoke-interface {v0}, Lcom/android/server/wm/ActivityStarter$Factory;->obtain()Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    .line 146
    :cond_f
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/ActivityStarter;->set(Lcom/android/server/wm/ActivityStarter;)V

    .line 147
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mFactory:Lcom/android/server/wm/ActivityStarter$Factory;

    invoke-interface {v0, p1}, Lcom/android/server/wm/ActivityStarter$Factory;->recycle(Lcom/android/server/wm/ActivityStarter;)V

    .line 148
    return-void
.end method

.method onExecutionStarted()V
    .registers 2

    .line 134
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStartController;->mInExecution:Z

    .line 135
    return-void
.end method

.method postStartActivityProcessingForLastStarter(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;)V
    .registers 5
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "result"    # I
    .param p3, "targetRootTask"    # Lcom/android/server/wm/Task;

    .line 156
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    if-nez v0, :cond_5

    .line 157
    return-void

    .line 160
    :cond_5
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mLastStarter:Lcom/android/server/wm/ActivityStarter;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wm/ActivityStarter;->postStartActivityProcessing(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;)V

    .line 161
    return-void
.end method

.method registerRemoteAnimationForNextActivityStart(Ljava/lang/String;Landroid/view/RemoteAnimationAdapter;Landroid/os/IBinder;)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "adapter"    # Landroid/view/RemoteAnimationAdapter;
    .param p3, "launchCookie"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 642
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mPendingRemoteAnimationRegistry:Lcom/android/server/wm/PendingRemoteAnimationRegistry;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wm/PendingRemoteAnimationRegistry;->addPendingAnimation(Ljava/lang/String;Landroid/view/RemoteAnimationAdapter;Landroid/os/IBinder;)V

    .line 643
    return-void
.end method

.method startActivities(Landroid/app/IApplicationThread;IIILjava/lang/String;Ljava/lang/String;[Landroid/content/Intent;[Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/wm/SafeActivityOptions;ILjava/lang/String;Lcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;)I
    .registers 44
    .param p1, "caller"    # Landroid/app/IApplicationThread;
    .param p2, "callingUid"    # I
    .param p3, "incomingRealCallingPid"    # I
    .param p4, "incomingRealCallingUid"    # I
    .param p5, "callingPackage"    # Ljava/lang/String;
    .param p6, "callingFeatureId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "intents"    # [Landroid/content/Intent;
    .param p8, "resolvedTypes"    # [Ljava/lang/String;
    .param p9, "resultTo"    # Landroid/os/IBinder;
    .param p10, "options"    # Lcom/android/server/wm/SafeActivityOptions;
    .param p11, "userId"    # I
    .param p12, "reason"    # Ljava/lang/String;
    .param p13, "originatingPendingIntent"    # Lcom/android/server/am/PendingIntentRecord;
    .param p14, "forcedBalByPiSender"    # Landroid/app/BackgroundStartPrivileges;

    .line 379
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p5

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    if-eqz v4, :cond_361

    .line 382
    if-eqz v5, :cond_359

    .line 385
    array-length v0, v4

    array-length v6, v5

    if-ne v0, v6, :cond_351

    .line 389
    if-eqz p3, :cond_17

    .line 390
    move/from16 v0, p3

    goto :goto_1b

    .line 391
    :cond_17
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    :goto_1b
    move v6, v0

    .line 392
    .local v6, "realCallingPid":I
    const/4 v0, -0x1

    move/from16 v7, p4

    if-eq v7, v0, :cond_23

    .line 393
    move v8, v7

    goto :goto_27

    .line 394
    :cond_23
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v8

    :goto_27
    nop

    .line 397
    .local v8, "realCallingUid":I
    if-ltz p2, :cond_2f

    .line 398
    const/4 v9, -0x1

    move v15, v9

    move/from16 v9, p2

    .local v9, "callingPid":I
    goto :goto_39

    .line 399
    .end local v9    # "callingPid":I
    :cond_2f
    if-nez v2, :cond_36

    .line 400
    move v9, v6

    .line 401
    .restart local v9    # "callingPid":I
    move v10, v8

    move v15, v9

    move v9, v10

    .end local p2    # "callingUid":I
    .local v10, "callingUid":I
    goto :goto_39

    .line 403
    .end local v9    # "callingPid":I
    .end local v10    # "callingUid":I
    .restart local p2    # "callingUid":I
    :cond_36
    move v9, v0

    .end local p2    # "callingUid":I
    .local v9, "callingUid":I
    move v10, v0

    move v15, v10

    .line 405
    .local v15, "callingPid":I
    :goto_39
    const/16 v10, -0x2710

    invoke-static {v9, v8, v10}, Lcom/android/server/wm/ActivityStarter;->computeResolveFilterUid(III)I

    move-result v14

    .line 407
    .local v14, "filterCallingUid":I
    new-instance v10, Landroid/util/SparseArray;

    invoke-direct {v10}, Landroid/util/SparseArray;-><init>()V

    move-object v13, v10

    .line 408
    .local v13, "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v18

    .line 410
    .local v18, "origId":J
    const/4 v10, 0x0

    .line 411
    .local v10, "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    if-eqz p10, :cond_53

    .line 415
    invoke-virtual/range {p10 .. p10}, Lcom/android/server/wm/SafeActivityOptions;->selectiveCloneLaunchOptions()Lcom/android/server/wm/SafeActivityOptions;

    move-result-object v10

    move-object/from16 v20, v10

    goto :goto_55

    .line 411
    :cond_53
    move-object/from16 v20, v10

    .line 418
    .end local v10    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .local v20, "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    :goto_55
    :try_start_55
    new-instance v10, Lcom/android/server/wm/ActivityStartController$$ExternalSyntheticLambda0;

    invoke-direct {v10}, Lcom/android/server/wm/ActivityStartController$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v4, v10}, Lcom/android/internal/util/ArrayUtils;->filterNotNull([Ljava/lang/Object;Ljava/util/function/IntFunction;)[Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Landroid/content/Intent;
    :try_end_60
    .catchall {:try_start_55 .. :try_end_60} :catchall_344

    move-object v4, v10

    .line 419
    .end local p7    # "intents":[Landroid/content/Intent;
    .local v4, "intents":[Landroid/content/Intent;
    :try_start_61
    array-length v10, v4

    new-array v10, v10, [Lcom/android/server/wm/ActivityStarter;

    move-object v12, v10

    .line 422
    .local v12, "starters":[Lcom/android/server/wm/ActivityStarter;
    const/4 v10, 0x0

    move v11, v10

    .local v11, "i":I
    :goto_67
    array-length v10, v4
    :try_end_68
    .catchall {:try_start_61 .. :try_end_68} :catchall_33a

    const/16 v21, 0x0

    if-ge v11, v10, :cond_1fb

    .line 423
    :try_start_6c
    aget-object v10, v4, v11

    .line 424
    .local v10, "intent":Landroid/content/Intent;
    const/16 v23, 0x0

    .line 427
    .local v23, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    invoke-virtual {v10}, Landroid/content/Intent;->hasFileDescriptors()Z

    move-result v16

    if-nez v16, :cond_1eb

    .line 432
    invoke-virtual {v10}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v16

    if-eqz v16, :cond_7f

    const/16 v16, 0x1

    goto :goto_81

    :cond_7f
    move/from16 v16, v21

    :goto_81
    move/from16 p2, v16

    .line 434
    .local p2, "componentSpecified":Z
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0, v10}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    move-object v10, v0

    .line 437
    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Landroid/content/Intent;->removeExtendedFlags(I)V

    .line 440
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    aget-object v16, v5, v11
    :try_end_91
    .catchall {:try_start_6c .. :try_end_91} :catchall_1de

    const/16 v17, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, v10

    .end local v10    # "intent":Landroid/content/Intent;
    .local v25, "intent":Landroid/content/Intent;
    move-object v10, v0

    move/from16 v26, v11

    .end local v11    # "i":I
    .local v26, "i":I
    move-object/from16 v11, v25

    move-object/from16 v27, v12

    .end local v12    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .local v27, "starters":[Lcom/android/server/wm/ActivityStarter;
    move-object/from16 v12, v16

    move-object v7, v13

    .end local v13    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .local v7, "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    move/from16 v13, v17

    move/from16 v28, v14

    .end local v14    # "filterCallingUid":I
    .local v28, "filterCallingUid":I
    move-object/from16 v14, v24

    move/from16 v24, v15

    .end local v15    # "callingPid":I
    .local v24, "callingPid":I
    move/from16 v15, p11

    move/from16 v16, v28

    move/from16 v17, v24

    :try_start_af
    invoke-virtual/range {v10 .. v17}, Lcom/android/server/wm/ActivityTaskSupervisor;->resolveActivity(Landroid/content/Intent;Ljava/lang/String;ILandroid/app/ProfilerInfo;III)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    .line 443
    .local v0, "aInfo":Landroid/content/pm/ActivityInfo;
    iget-object v10, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v10, v10, Lcom/android/server/wm/ActivityTaskManagerService;->mAmInternal:Landroid/app/ActivityManagerInternal;

    move/from16 v11, p11

    invoke-virtual {v10, v0, v11}, Landroid/app/ActivityManagerInternal;->getActivityInfoForUser(Landroid/content/pm/ActivityInfo;I)Landroid/content/pm/ActivityInfo;

    move-result-object v10
    :try_end_bd
    .catchall {:try_start_af .. :try_end_bd} :catchall_1cf

    .line 445
    .end local v0    # "aInfo":Landroid/content/pm/ActivityInfo;
    .local v10, "aInfo":Landroid/content/pm/ActivityInfo;
    if-eqz v10, :cond_128

    .line 448
    :try_start_bf
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mUgmInternal:Lcom/android/server/uri/UriGrantsManagerInternal;

    iget-object v12, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v12, v12, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v13, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v13, v13, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 451
    invoke-static {v13}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v13
    :try_end_d1
    .catch Ljava/lang/SecurityException; {:try_start_bf .. :try_end_d1} :catch_114
    .catchall {:try_start_bf .. :try_end_d1} :catchall_107

    .line 449
    move-object/from16 v15, v25

    move/from16 v14, v28

    .end local v25    # "intent":Landroid/content/Intent;
    .end local v28    # "filterCallingUid":I
    .restart local v14    # "filterCallingUid":I
    .local v15, "intent":Landroid/content/Intent;
    :try_start_d5
    invoke-interface {v0, v15, v14, v12, v13}, Lcom/android/server/uri/UriGrantsManagerInternal;->checkGrantUriPermissionFromIntent(Landroid/content/Intent;ILjava/lang/String;I)Lcom/android/server/uri/NeededUriGrants;

    move-result-object v0
    :try_end_d9
    .catch Ljava/lang/SecurityException; {:try_start_d5 .. :try_end_d9} :catch_105
    .catchall {:try_start_d5 .. :try_end_d9} :catchall_f2

    move-object/from16 v23, v0

    .line 455
    nop

    .line 457
    :try_start_dc
    iget-object v0, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->privateFlags:I

    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_fd

    .line 462
    iget-object v0, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object v12, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v12, v12, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v7, v0, v12}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    move-object/from16 v0, v23

    goto :goto_12e

    .line 542
    .end local v10    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v15    # "intent":Landroid/content/Intent;
    .end local v23    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .end local v26    # "i":I
    .end local v27    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .end local p2    # "componentSpecified":Z
    :catchall_f2
    move-exception v0

    move-object/from16 v15, p9

    move-object/from16 v16, v4

    move/from16 v22, v6

    move/from16 v11, v24

    goto/16 :goto_34d

    .line 459
    .restart local v10    # "aInfo":Landroid/content/pm/ActivityInfo;
    .restart local v15    # "intent":Landroid/content/Intent;
    .restart local v23    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .restart local v26    # "i":I
    .restart local v27    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .restart local p2    # "componentSpecified":Z
    :cond_fd
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v12, "FLAG_CANT_SAVE_STATE not supported here"

    invoke-direct {v0, v12}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v4    # "intents":[Landroid/content/Intent;
    .end local v6    # "realCallingPid":I
    .end local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v8    # "realCallingUid":I
    .end local v9    # "callingUid":I
    .end local v14    # "filterCallingUid":I
    .end local v18    # "origId":J
    .end local v20    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .end local v24    # "callingPid":I
    .end local p0    # "this":Lcom/android/server/wm/ActivityStartController;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p3    # "incomingRealCallingPid":I
    .end local p4    # "incomingRealCallingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingFeatureId":Ljava/lang/String;
    .end local p8    # "resolvedTypes":[Ljava/lang/String;
    .end local p9    # "resultTo":Landroid/os/IBinder;
    .end local p10    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local p11    # "userId":I
    .end local p12    # "reason":Ljava/lang/String;
    .end local p13    # "originatingPendingIntent":Lcom/android/server/am/PendingIntentRecord;
    .end local p14    # "forcedBalByPiSender":Landroid/app/BackgroundStartPrivileges;
    throw v0

    .line 452
    .restart local v4    # "intents":[Landroid/content/Intent;
    .restart local v6    # "realCallingPid":I
    .restart local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v8    # "realCallingUid":I
    .restart local v9    # "callingUid":I
    .restart local v14    # "filterCallingUid":I
    .restart local v18    # "origId":J
    .restart local v20    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v24    # "callingPid":I
    .restart local p0    # "this":Lcom/android/server/wm/ActivityStartController;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p3    # "incomingRealCallingPid":I
    .restart local p4    # "incomingRealCallingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingFeatureId":Ljava/lang/String;
    .restart local p8    # "resolvedTypes":[Ljava/lang/String;
    .restart local p9    # "resultTo":Landroid/os/IBinder;
    .restart local p10    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local p11    # "userId":I
    .restart local p12    # "reason":Ljava/lang/String;
    .restart local p13    # "originatingPendingIntent":Lcom/android/server/am/PendingIntentRecord;
    .restart local p14    # "forcedBalByPiSender":Landroid/app/BackgroundStartPrivileges;
    :catch_105
    move-exception v0

    goto :goto_119

    .line 542
    .end local v10    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v14    # "filterCallingUid":I
    .end local v15    # "intent":Landroid/content/Intent;
    .end local v23    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .end local v26    # "i":I
    .end local v27    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .end local p2    # "componentSpecified":Z
    .restart local v28    # "filterCallingUid":I
    :catchall_107
    move-exception v0

    move/from16 v14, v28

    move-object/from16 v15, p9

    move-object/from16 v16, v4

    move/from16 v22, v6

    move/from16 v11, v24

    .end local v28    # "filterCallingUid":I
    .restart local v14    # "filterCallingUid":I
    goto/16 :goto_34d

    .line 452
    .end local v14    # "filterCallingUid":I
    .restart local v10    # "aInfo":Landroid/content/pm/ActivityInfo;
    .restart local v23    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .restart local v25    # "intent":Landroid/content/Intent;
    .restart local v26    # "i":I
    .restart local v27    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .restart local v28    # "filterCallingUid":I
    .restart local p2    # "componentSpecified":Z
    :catch_114
    move-exception v0

    move-object/from16 v15, v25

    move/from16 v14, v28

    .end local v25    # "intent":Landroid/content/Intent;
    .end local v28    # "filterCallingUid":I
    .restart local v14    # "filterCallingUid":I
    .restart local v15    # "intent":Landroid/content/Intent;
    :goto_119
    nop

    .line 453
    .local v0, "e":Ljava/lang/SecurityException;
    const-string v12, "ActivityTaskManager"

    const-string v13, "Not allowed to start activity since no uri permission."

    invoke-static {v12, v13}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_121
    .catchall {:try_start_dc .. :try_end_121} :catchall_f2

    .line 454
    nop

    .line 542
    invoke-static/range {v18 .. v19}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 454
    const/16 v12, -0x60

    return v12

    .line 445
    .end local v0    # "e":Ljava/lang/SecurityException;
    .end local v14    # "filterCallingUid":I
    .end local v15    # "intent":Landroid/content/Intent;
    .restart local v25    # "intent":Landroid/content/Intent;
    .restart local v28    # "filterCallingUid":I
    :cond_128
    move-object/from16 v15, v25

    move/from16 v14, v28

    .end local v25    # "intent":Landroid/content/Intent;
    .end local v28    # "filterCallingUid":I
    .restart local v14    # "filterCallingUid":I
    .restart local v15    # "intent":Landroid/content/Intent;
    move-object/from16 v0, v23

    .line 466
    .end local v23    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .local v0, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    :goto_12e
    :try_start_12e
    array-length v12, v4
    :try_end_12f
    .catchall {:try_start_12e .. :try_end_12f} :catchall_1c2

    const/4 v13, 0x1

    sub-int/2addr v12, v13

    move/from16 v13, v26

    .end local v26    # "i":I
    .local v13, "i":I
    if-ne v13, v12, :cond_137

    const/16 v21, 0x1

    :cond_137
    move/from16 v12, v21

    .line 467
    .local v12, "top":Z
    if-eqz v12, :cond_13e

    .line 468
    move-object/from16 v16, p10

    goto :goto_140

    .line 469
    :cond_13e
    move-object/from16 v16, v20

    :goto_140
    move-object/from16 p7, v16

    .line 470
    .local p7, "checkedOptions":Lcom/android/server/wm/SafeActivityOptions;
    move-object/from16 v16, v4

    move-object/from16 v4, p12

    .end local v4    # "intents":[Landroid/content/Intent;
    .local v16, "intents":[Landroid/content/Intent;
    :try_start_146
    invoke-virtual {v1, v15, v4}, Lcom/android/server/wm/ActivityStartController;->obtainStarter(Landroid/content/Intent;Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v11

    .line 471
    invoke-virtual {v11, v0}, Lcom/android/server/wm/ActivityStarter;->setIntentGrants(Lcom/android/server/uri/NeededUriGrants;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v11

    .line 472
    invoke-virtual {v11, v2}, Lcom/android/server/wm/ActivityStarter;->setCaller(Landroid/app/IApplicationThread;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v11

    move-object/from16 v17, v0

    .end local v0    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .local v17, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    aget-object v0, v5, v13

    .line 473
    invoke-virtual {v11, v0}, Lcom/android/server/wm/ActivityStarter;->setResolvedType(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 474
    invoke-virtual {v0, v10}, Lcom/android/server/wm/ActivityStarter;->setActivityInfo(Landroid/content/pm/ActivityInfo;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 475
    const/4 v11, -0x1

    invoke-virtual {v0, v11}, Lcom/android/server/wm/ActivityStarter;->setRequestCode(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0
    :try_end_163
    .catchall {:try_start_146 .. :try_end_163} :catchall_1b9

    .line 476
    move/from16 v11, v24

    .end local v24    # "callingPid":I
    .local v11, "callingPid":I
    :try_start_165
    invoke-virtual {v0, v11}, Lcom/android/server/wm/ActivityStarter;->setCallingPid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 477
    invoke-virtual {v0, v9}, Lcom/android/server/wm/ActivityStarter;->setCallingUid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 478
    invoke-virtual {v0, v3}, Lcom/android/server/wm/ActivityStarter;->setCallingPackage(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 479
    move-object/from16 v2, p6

    invoke-virtual {v0, v2}, Lcom/android/server/wm/ActivityStarter;->setCallingFeatureId(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 480
    invoke-virtual {v0, v6}, Lcom/android/server/wm/ActivityStarter;->setRealCallingPid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 481
    invoke-virtual {v0, v8}, Lcom/android/server/wm/ActivityStarter;->setRealCallingUid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 482
    move-object/from16 v2, p7

    .end local p7    # "checkedOptions":Lcom/android/server/wm/SafeActivityOptions;
    .local v2, "checkedOptions":Lcom/android/server/wm/SafeActivityOptions;
    invoke-virtual {v0, v2}, Lcom/android/server/wm/ActivityStarter;->setActivityOptions(Lcom/android/server/wm/SafeActivityOptions;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 483
    move-object/from16 v21, v2

    move/from16 v2, p2

    .end local p2    # "componentSpecified":Z
    .local v2, "componentSpecified":Z
    .local v21, "checkedOptions":Lcom/android/server/wm/SafeActivityOptions;
    invoke-virtual {v0, v2}, Lcom/android/server/wm/ActivityStarter;->setComponentSpecified(Z)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 487
    invoke-virtual {v0, v12}, Lcom/android/server/wm/ActivityStarter;->setAllowPendingRemoteAnimationRegistryLookup(Z)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 488
    move/from16 v23, v2

    move-object/from16 v2, p13

    .end local v2    # "componentSpecified":Z
    .local v23, "componentSpecified":Z
    invoke-virtual {v0, v2}, Lcom/android/server/wm/ActivityStarter;->setOriginatingPendingIntent(Lcom/android/server/am/PendingIntentRecord;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    .line 489
    move-object/from16 v2, p14

    invoke-virtual {v0, v2}, Lcom/android/server/wm/ActivityStarter;->setBackgroundStartPrivileges(Landroid/app/BackgroundStartPrivileges;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    move-object/from16 v2, v27

    .end local v27    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .local v2, "starters":[Lcom/android/server/wm/ActivityStarter;
    aput-object v0, v2, v13

    .line 422
    .end local v10    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v12    # "top":Z
    .end local v15    # "intent":Landroid/content/Intent;
    .end local v17    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .end local v21    # "checkedOptions":Lcom/android/server/wm/SafeActivityOptions;
    .end local v23    # "componentSpecified":Z
    add-int/lit8 v0, v13, 0x1

    move-object v12, v2

    move-object v13, v7

    move v15, v11

    move-object/from16 v4, v16

    move-object/from16 v2, p1

    move/from16 v7, p4

    move v11, v0

    const/4 v0, -0x1

    .end local v13    # "i":I
    .local v0, "i":I
    goto/16 :goto_67

    .line 542
    .end local v0    # "i":I
    .end local v2    # "starters":[Lcom/android/server/wm/ActivityStarter;
    :catchall_1b2
    move-exception v0

    move-object/from16 v15, p9

    move/from16 v22, v6

    goto/16 :goto_34d

    .end local v11    # "callingPid":I
    .restart local v24    # "callingPid":I
    :catchall_1b9
    move-exception v0

    move/from16 v11, v24

    move-object/from16 v15, p9

    move/from16 v22, v6

    .end local v24    # "callingPid":I
    .restart local v11    # "callingPid":I
    goto/16 :goto_34d

    .end local v11    # "callingPid":I
    .end local v16    # "intents":[Landroid/content/Intent;
    .restart local v4    # "intents":[Landroid/content/Intent;
    .restart local v24    # "callingPid":I
    :catchall_1c2
    move-exception v0

    move-object/from16 v16, v4

    move/from16 v11, v24

    move-object/from16 v4, p12

    move-object/from16 v15, p9

    move/from16 v22, v6

    .end local v4    # "intents":[Landroid/content/Intent;
    .end local v24    # "callingPid":I
    .restart local v11    # "callingPid":I
    .restart local v16    # "intents":[Landroid/content/Intent;
    goto/16 :goto_34d

    .end local v11    # "callingPid":I
    .end local v14    # "filterCallingUid":I
    .end local v16    # "intents":[Landroid/content/Intent;
    .restart local v4    # "intents":[Landroid/content/Intent;
    .restart local v24    # "callingPid":I
    .restart local v28    # "filterCallingUid":I
    :catchall_1cf
    move-exception v0

    move-object/from16 v16, v4

    move/from16 v11, v24

    move/from16 v14, v28

    move-object/from16 v4, p12

    move-object/from16 v15, p9

    move/from16 v22, v6

    .end local v4    # "intents":[Landroid/content/Intent;
    .end local v24    # "callingPid":I
    .end local v28    # "filterCallingUid":I
    .restart local v11    # "callingPid":I
    .restart local v14    # "filterCallingUid":I
    .restart local v16    # "intents":[Landroid/content/Intent;
    goto/16 :goto_34d

    .end local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v11    # "callingPid":I
    .end local v16    # "intents":[Landroid/content/Intent;
    .restart local v4    # "intents":[Landroid/content/Intent;
    .local v13, "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .local v15, "callingPid":I
    :catchall_1de
    move-exception v0

    move-object/from16 v16, v4

    move-object v7, v13

    move v11, v15

    move-object/from16 v4, p12

    move-object/from16 v15, p9

    move/from16 v22, v6

    .end local v4    # "intents":[Landroid/content/Intent;
    .end local v13    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v15    # "callingPid":I
    .restart local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v11    # "callingPid":I
    .restart local v16    # "intents":[Landroid/content/Intent;
    goto/16 :goto_34d

    .line 428
    .end local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v16    # "intents":[Landroid/content/Intent;
    .restart local v4    # "intents":[Landroid/content/Intent;
    .local v10, "intent":Landroid/content/Intent;
    .local v11, "i":I
    .local v12, "starters":[Lcom/android/server/wm/ActivityStarter;
    .restart local v13    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v15    # "callingPid":I
    .local v23, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    :cond_1eb
    move-object/from16 v16, v4

    move-object v2, v12

    move-object v7, v13

    move-object/from16 v4, p12

    move v13, v11

    move v11, v15

    .end local v4    # "intents":[Landroid/content/Intent;
    .end local v12    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .end local v15    # "callingPid":I
    .restart local v2    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .restart local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .local v11, "callingPid":I
    .local v13, "i":I
    .restart local v16    # "intents":[Landroid/content/Intent;
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v12, "File descriptors passed in Intent"

    invoke-direct {v0, v12}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v6    # "realCallingPid":I
    .end local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v8    # "realCallingUid":I
    .end local v9    # "callingUid":I
    .end local v11    # "callingPid":I
    .end local v14    # "filterCallingUid":I
    .end local v16    # "intents":[Landroid/content/Intent;
    .end local v18    # "origId":J
    .end local v20    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .end local p0    # "this":Lcom/android/server/wm/ActivityStartController;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p3    # "incomingRealCallingPid":I
    .end local p4    # "incomingRealCallingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingFeatureId":Ljava/lang/String;
    .end local p8    # "resolvedTypes":[Ljava/lang/String;
    .end local p9    # "resultTo":Landroid/os/IBinder;
    .end local p10    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local p11    # "userId":I
    .end local p12    # "reason":Ljava/lang/String;
    .end local p13    # "originatingPendingIntent":Lcom/android/server/am/PendingIntentRecord;
    .end local p14    # "forcedBalByPiSender":Landroid/app/BackgroundStartPrivileges;
    throw v0
    :try_end_1fb
    .catchall {:try_start_165 .. :try_end_1fb} :catchall_1b2

    .line 422
    .end local v2    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .end local v10    # "intent":Landroid/content/Intent;
    .end local v23    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .restart local v4    # "intents":[Landroid/content/Intent;
    .restart local v6    # "realCallingPid":I
    .restart local v8    # "realCallingUid":I
    .restart local v9    # "callingUid":I
    .local v11, "i":I
    .restart local v12    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .local v13, "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v14    # "filterCallingUid":I
    .restart local v15    # "callingPid":I
    .restart local v18    # "origId":J
    .restart local v20    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .restart local p0    # "this":Lcom/android/server/wm/ActivityStartController;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p3    # "incomingRealCallingPid":I
    .restart local p4    # "incomingRealCallingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingFeatureId":Ljava/lang/String;
    .restart local p8    # "resolvedTypes":[Ljava/lang/String;
    .restart local p9    # "resultTo":Landroid/os/IBinder;
    .restart local p10    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local p11    # "userId":I
    .restart local p12    # "reason":Ljava/lang/String;
    .restart local p13    # "originatingPendingIntent":Lcom/android/server/am/PendingIntentRecord;
    .restart local p14    # "forcedBalByPiSender":Landroid/app/BackgroundStartPrivileges;
    :cond_1fb
    move-object/from16 v16, v4

    move-object v2, v12

    move-object v7, v13

    move-object/from16 v4, p12

    move v13, v11

    move v11, v15

    .line 492
    .end local v4    # "intents":[Landroid/content/Intent;
    .end local v12    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .end local v13    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v15    # "callingPid":I
    .restart local v2    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .restart local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .local v11, "callingPid":I
    .restart local v16    # "intents":[Landroid/content/Intent;
    :try_start_203
    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v0
    :try_end_207
    .catchall {:try_start_203 .. :try_end_207} :catchall_334

    const/4 v10, 0x1

    if-le v0, v10, :cond_243

    .line 493
    :try_start_20a
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v10, "startActivities: different apps ["

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 494
    .local v0, "sb":Ljava/lang/StringBuilder;
    invoke-virtual {v7}, Landroid/util/SparseArray;->size()I

    move-result v10

    .line 495
    .local v10, "size":I
    const/4 v12, 0x0

    .local v12, "i":I
    :goto_216
    if-ge v12, v10, :cond_231

    .line 496
    invoke-virtual {v7, v12}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v13, v10, -0x1

    nop

    if-ne v12, v13, :cond_229

    const-string v13, "]"

    goto :goto_22b

    :cond_229
    const-string v13, ", "

    :goto_22b
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 495
    add-int/lit8 v12, v12, 0x1

    goto :goto_216

    :cond_231
    nop

    .line 498
    .end local v12    # "i":I
    const-string v12, " from "

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 499
    const-string v12, "ActivityTaskManager"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_243
    .catchall {:try_start_20a .. :try_end_243} :catchall_1b2

    .line 502
    .end local v0    # "sb":Ljava/lang/StringBuilder;
    .end local v10    # "size":I
    :cond_243
    move-object/from16 v10, p9

    .line 503
    .local v10, "sourceResultTo":Landroid/os/IBinder;
    const/4 v0, 0x1

    :try_start_246
    new-array v12, v0, [Lcom/android/server/wm/ActivityRecord;

    .line 505
    .local v12, "outActivity":[Lcom/android/server/wm/ActivityRecord;
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v13, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v13
    :try_end_250
    .catchall {:try_start_246 .. :try_end_250} :catchall_334

    .line 506
    :try_start_250
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->deferWindowLayout()V

    .line 510
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mStartingSurfaceController:Lcom/android/server/wm/StartingSurfaceController;

    invoke-virtual {v0}, Lcom/android/server/wm/StartingSurfaceController;->beginDeferAddStartingWindow()V
    :try_end_25e
    .catchall {:try_start_250 .. :try_end_25e} :catchall_32a

    .line 512
    const/4 v0, 0x0

    move-object/from16 v15, p9

    .end local p9    # "resultTo":Landroid/os/IBinder;
    .local v0, "i":I
    .local v15, "resultTo":Landroid/os/IBinder;
    :goto_261
    const/16 v17, 0x0

    :try_start_263
    array-length v3, v2

    if-ge v0, v3, :cond_2ee

    .line 513
    aget-object v3, v2, v0

    invoke-virtual {v3, v15}, Lcom/android/server/wm/ActivityStarter;->setResultTo(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v3

    .line 514
    invoke-virtual {v3, v12}, Lcom/android/server/wm/ActivityStarter;->setOutActivity([Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityStarter;->execute()I

    move-result v3

    .line 515
    .local v3, "startResult":I
    if-gez v3, :cond_2ba

    .line 517
    add-int/lit8 v21, v0, 0x1

    move/from16 v4, v21

    .local v4, "j":I
    :goto_27a
    array-length v5, v2

    if-ge v4, v5, :cond_295

    .line 518
    iget-object v5, v1, Lcom/android/server/wm/ActivityStartController;->mFactory:Lcom/android/server/wm/ActivityStarter$Factory;
    :try_end_27f
    .catchall {:try_start_263 .. :try_end_27f} :catchall_290

    move/from16 v22, v6

    .end local v6    # "realCallingPid":I
    .local v22, "realCallingPid":I
    :try_start_281
    aget-object v6, v2, v4

    invoke-interface {v5, v6}, Lcom/android/server/wm/ActivityStarter$Factory;->recycle(Lcom/android/server/wm/ActivityStarter;)V
    :try_end_286
    .catchall {:try_start_281 .. :try_end_286} :catchall_28d

    .line 517
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v5, p8

    move/from16 v6, v22

    goto :goto_27a

    .line 536
    .end local v0    # "i":I
    .end local v3    # "startResult":I
    .end local v4    # "j":I
    :catchall_28d
    move-exception v0

    goto/16 :goto_312

    .end local v22    # "realCallingPid":I
    .restart local v6    # "realCallingPid":I
    :catchall_290
    move-exception v0

    move/from16 v22, v6

    .end local v6    # "realCallingPid":I
    .restart local v22    # "realCallingPid":I
    goto/16 :goto_312

    .line 517
    .end local v22    # "realCallingPid":I
    .restart local v0    # "i":I
    .restart local v3    # "startResult":I
    .restart local v4    # "j":I
    .restart local v6    # "realCallingPid":I
    :cond_295
    move/from16 v22, v6

    .line 520
    .end local v4    # "j":I
    .end local v6    # "realCallingPid":I
    .restart local v22    # "realCallingPid":I
    nop

    .line 536
    :try_start_298
    iget-object v4, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v4, v4, Lcom/android/server/wm/WindowManagerService;->mStartingSurfaceController:Lcom/android/server/wm/StartingSurfaceController;

    .line 537
    if-eqz p10, :cond_2a4

    invoke-virtual/range {p10 .. p10}, Lcom/android/server/wm/SafeActivityOptions;->getOriginalOptions()Landroid/app/ActivityOptions;

    move-result-object v17

    :cond_2a4
    move-object/from16 v5, v17

    goto :goto_2aa

    .line 540
    .end local v0    # "i":I
    .end local v3    # "startResult":I
    :catchall_2a7
    move-exception v0

    goto/16 :goto_32f

    .line 536
    .restart local v0    # "i":I
    .restart local v3    # "startResult":I
    :goto_2aa
    invoke-virtual {v4, v5}, Lcom/android/server/wm/StartingSurfaceController;->endDeferAddStartingWindow(Landroid/app/ActivityOptions;)V

    .line 538
    iget-object v4, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v4}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    monitor-exit v13
    :try_end_2b3
    .catchall {:try_start_298 .. :try_end_2b3} :catchall_2a7

    .line 542
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-static/range {v18 .. v19}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 520
    return v3

    .line 522
    .end local v22    # "realCallingPid":I
    .restart local v6    # "realCallingPid":I
    :cond_2ba
    move/from16 v22, v6

    .end local v6    # "realCallingPid":I
    .restart local v22    # "realCallingPid":I
    :try_start_2bc
    aget-object v4, v12, v21

    .line 523
    .local v4, "started":Lcom/android/server/wm/ActivityRecord;
    if-eqz v4, :cond_2ca

    invoke-virtual {v4}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v5

    if-ne v5, v14, :cond_2ca

    .line 526
    iget-object v5, v4, Lcom/android/server/wm/WindowToken;->token:Landroid/os/IBinder;
    :try_end_2c8
    .catchall {:try_start_2bc .. :try_end_2c8} :catchall_28d

    move-object v15, v5

    .end local v15    # "resultTo":Landroid/os/IBinder;
    .local v5, "resultTo":Landroid/os/IBinder;
    goto :goto_2e2

    .line 528
    .end local v5    # "resultTo":Landroid/os/IBinder;
    .restart local v15    # "resultTo":Landroid/os/IBinder;
    :cond_2ca
    move-object v5, v10

    .line 530
    .end local v15    # "resultTo":Landroid/os/IBinder;
    .restart local v5    # "resultTo":Landroid/os/IBinder;
    :try_start_2cb
    array-length v6, v2

    const/4 v15, 0x1

    sub-int/2addr v6, v15

    if-ge v0, v6, :cond_2e1

    .line 531
    add-int/lit8 v6, v0, 0x1

    aget-object v6, v2, v6

    invoke-virtual {v6}, Lcom/android/server/wm/ActivityStarter;->getIntent()Landroid/content/Intent;

    move-result-object v6

    const/high16 v15, 0x10000000

    invoke-virtual {v6, v15}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;
    :try_end_2dd
    .catchall {:try_start_2cb .. :try_end_2dd} :catchall_2de

    goto :goto_2e1

    .line 536
    .end local v0    # "i":I
    .end local v3    # "startResult":I
    .end local v4    # "started":Lcom/android/server/wm/ActivityRecord;
    :catchall_2de
    move-exception v0

    move-object v15, v5

    goto :goto_312

    .line 512
    .restart local v0    # "i":I
    :cond_2e1
    :goto_2e1
    move-object v15, v5

    .end local v5    # "resultTo":Landroid/os/IBinder;
    .restart local v15    # "resultTo":Landroid/os/IBinder;
    :goto_2e2
    add-int/lit8 v0, v0, 0x1

    move-object/from16 v3, p5

    move-object/from16 v5, p8

    move-object/from16 v4, p12

    move/from16 v6, v22

    goto/16 :goto_261

    .end local v22    # "realCallingPid":I
    .restart local v6    # "realCallingPid":I
    :cond_2ee
    move/from16 v22, v6

    .line 536
    .end local v0    # "i":I
    .end local v6    # "realCallingPid":I
    .restart local v22    # "realCallingPid":I
    :try_start_2f0
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mStartingSurfaceController:Lcom/android/server/wm/StartingSurfaceController;

    .line 537
    if-eqz p10, :cond_2fc

    invoke-virtual/range {p10 .. p10}, Lcom/android/server/wm/SafeActivityOptions;->getOriginalOptions()Landroid/app/ActivityOptions;

    move-result-object v17

    :cond_2fc
    move-object/from16 v3, v17

    .line 536
    invoke-virtual {v0, v3}, Lcom/android/server/wm/StartingSurfaceController;->endDeferAddStartingWindow(Landroid/app/ActivityOptions;)V

    .line 538
    iget-object v0, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 539
    nop

    .line 540
    monitor-exit v13
    :try_end_308
    .catchall {:try_start_2f0 .. :try_end_308} :catchall_2a7

    :try_start_308
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_30b
    .catchall {:try_start_308 .. :try_end_30b} :catchall_310

    .line 542
    .end local v2    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .end local v10    # "sourceResultTo":Landroid/os/IBinder;
    .end local v12    # "outActivity":[Lcom/android/server/wm/ActivityRecord;
    invoke-static/range {v18 .. v19}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 543
    nop

    .line 545
    return v21

    .line 542
    :catchall_310
    move-exception v0

    goto :goto_34d

    .line 536
    .restart local v2    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .restart local v10    # "sourceResultTo":Landroid/os/IBinder;
    .restart local v12    # "outActivity":[Lcom/android/server/wm/ActivityRecord;
    :goto_312
    :try_start_312
    iget-object v3, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mStartingSurfaceController:Lcom/android/server/wm/StartingSurfaceController;

    .line 537
    if-eqz p10, :cond_31e

    invoke-virtual/range {p10 .. p10}, Lcom/android/server/wm/SafeActivityOptions;->getOriginalOptions()Landroid/app/ActivityOptions;

    move-result-object v17

    :cond_31e
    move-object/from16 v4, v17

    .line 536
    invoke-virtual {v3, v4}, Lcom/android/server/wm/StartingSurfaceController;->endDeferAddStartingWindow(Landroid/app/ActivityOptions;)V

    .line 538
    iget-object v3, v1, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 539
    nop

    .end local v2    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .end local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v8    # "realCallingUid":I
    .end local v9    # "callingUid":I
    .end local v10    # "sourceResultTo":Landroid/os/IBinder;
    .end local v11    # "callingPid":I
    .end local v12    # "outActivity":[Lcom/android/server/wm/ActivityRecord;
    .end local v14    # "filterCallingUid":I
    .end local v15    # "resultTo":Landroid/os/IBinder;
    .end local v16    # "intents":[Landroid/content/Intent;
    .end local v18    # "origId":J
    .end local v20    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .end local v22    # "realCallingPid":I
    .end local p0    # "this":Lcom/android/server/wm/ActivityStartController;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p3    # "incomingRealCallingPid":I
    .end local p4    # "incomingRealCallingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingFeatureId":Ljava/lang/String;
    .end local p8    # "resolvedTypes":[Ljava/lang/String;
    .end local p10    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local p11    # "userId":I
    .end local p12    # "reason":Ljava/lang/String;
    .end local p13    # "originatingPendingIntent":Lcom/android/server/am/PendingIntentRecord;
    .end local p14    # "forcedBalByPiSender":Landroid/app/BackgroundStartPrivileges;
    throw v0

    .line 540
    .restart local v2    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .restart local v6    # "realCallingPid":I
    .restart local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v8    # "realCallingUid":I
    .restart local v9    # "callingUid":I
    .restart local v10    # "sourceResultTo":Landroid/os/IBinder;
    .restart local v11    # "callingPid":I
    .restart local v12    # "outActivity":[Lcom/android/server/wm/ActivityRecord;
    .restart local v14    # "filterCallingUid":I
    .restart local v16    # "intents":[Landroid/content/Intent;
    .restart local v18    # "origId":J
    .restart local v20    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .restart local p0    # "this":Lcom/android/server/wm/ActivityStartController;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p3    # "incomingRealCallingPid":I
    .restart local p4    # "incomingRealCallingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingFeatureId":Ljava/lang/String;
    .restart local p8    # "resolvedTypes":[Ljava/lang/String;
    .restart local p9    # "resultTo":Landroid/os/IBinder;
    .restart local p10    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local p11    # "userId":I
    .restart local p12    # "reason":Ljava/lang/String;
    .restart local p13    # "originatingPendingIntent":Lcom/android/server/am/PendingIntentRecord;
    .restart local p14    # "forcedBalByPiSender":Landroid/app/BackgroundStartPrivileges;
    :catchall_32a
    move-exception v0

    move/from16 v22, v6

    move-object/from16 v15, p9

    .end local v6    # "realCallingPid":I
    .end local p9    # "resultTo":Landroid/os/IBinder;
    .restart local v15    # "resultTo":Landroid/os/IBinder;
    .restart local v22    # "realCallingPid":I
    :goto_32f
    monitor-exit v13
    :try_end_330
    .catchall {:try_start_312 .. :try_end_330} :catchall_2a7

    :try_start_330
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v8    # "realCallingUid":I
    .end local v9    # "callingUid":I
    .end local v11    # "callingPid":I
    .end local v14    # "filterCallingUid":I
    .end local v15    # "resultTo":Landroid/os/IBinder;
    .end local v16    # "intents":[Landroid/content/Intent;
    .end local v18    # "origId":J
    .end local v20    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .end local v22    # "realCallingPid":I
    .end local p0    # "this":Lcom/android/server/wm/ActivityStartController;
    .end local p1    # "caller":Landroid/app/IApplicationThread;
    .end local p3    # "incomingRealCallingPid":I
    .end local p4    # "incomingRealCallingUid":I
    .end local p5    # "callingPackage":Ljava/lang/String;
    .end local p6    # "callingFeatureId":Ljava/lang/String;
    .end local p8    # "resolvedTypes":[Ljava/lang/String;
    .end local p10    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local p11    # "userId":I
    .end local p12    # "reason":Ljava/lang/String;
    .end local p13    # "originatingPendingIntent":Lcom/android/server/am/PendingIntentRecord;
    .end local p14    # "forcedBalByPiSender":Landroid/app/BackgroundStartPrivileges;
    throw v0
    :try_end_334
    .catchall {:try_start_330 .. :try_end_334} :catchall_310

    .line 542
    .end local v2    # "starters":[Lcom/android/server/wm/ActivityStarter;
    .end local v10    # "sourceResultTo":Landroid/os/IBinder;
    .end local v12    # "outActivity":[Lcom/android/server/wm/ActivityRecord;
    .restart local v6    # "realCallingPid":I
    .restart local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v8    # "realCallingUid":I
    .restart local v9    # "callingUid":I
    .restart local v11    # "callingPid":I
    .restart local v14    # "filterCallingUid":I
    .restart local v16    # "intents":[Landroid/content/Intent;
    .restart local v18    # "origId":J
    .restart local v20    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .restart local p0    # "this":Lcom/android/server/wm/ActivityStartController;
    .restart local p1    # "caller":Landroid/app/IApplicationThread;
    .restart local p3    # "incomingRealCallingPid":I
    .restart local p4    # "incomingRealCallingUid":I
    .restart local p5    # "callingPackage":Ljava/lang/String;
    .restart local p6    # "callingFeatureId":Ljava/lang/String;
    .restart local p8    # "resolvedTypes":[Ljava/lang/String;
    .restart local p9    # "resultTo":Landroid/os/IBinder;
    .restart local p10    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local p11    # "userId":I
    .restart local p12    # "reason":Ljava/lang/String;
    .restart local p13    # "originatingPendingIntent":Lcom/android/server/am/PendingIntentRecord;
    .restart local p14    # "forcedBalByPiSender":Landroid/app/BackgroundStartPrivileges;
    :catchall_334
    move-exception v0

    move/from16 v22, v6

    move-object/from16 v15, p9

    .end local v6    # "realCallingPid":I
    .restart local v22    # "realCallingPid":I
    goto :goto_34d

    .end local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v11    # "callingPid":I
    .end local v16    # "intents":[Landroid/content/Intent;
    .end local v22    # "realCallingPid":I
    .local v4, "intents":[Landroid/content/Intent;
    .restart local v6    # "realCallingPid":I
    .restart local v13    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .local v15, "callingPid":I
    :catchall_33a
    move-exception v0

    move-object/from16 v16, v4

    move/from16 v22, v6

    move-object v7, v13

    move v11, v15

    move-object/from16 v15, p9

    .end local v4    # "intents":[Landroid/content/Intent;
    .end local v6    # "realCallingPid":I
    .end local v13    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v15    # "callingPid":I
    .restart local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v11    # "callingPid":I
    .restart local v16    # "intents":[Landroid/content/Intent;
    .restart local v22    # "realCallingPid":I
    goto :goto_34d

    .end local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v11    # "callingPid":I
    .end local v16    # "intents":[Landroid/content/Intent;
    .end local v22    # "realCallingPid":I
    .restart local v6    # "realCallingPid":I
    .restart local v13    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v15    # "callingPid":I
    .local p7, "intents":[Landroid/content/Intent;
    :catchall_344
    move-exception v0

    move/from16 v22, v6

    move-object v7, v13

    move v11, v15

    move-object/from16 v16, p7

    move-object/from16 v15, p9

    .end local v6    # "realCallingPid":I
    .end local v13    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local p7    # "intents":[Landroid/content/Intent;
    .end local p9    # "resultTo":Landroid/os/IBinder;
    .restart local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .restart local v11    # "callingPid":I
    .local v15, "resultTo":Landroid/os/IBinder;
    .restart local v16    # "intents":[Landroid/content/Intent;
    .restart local v22    # "realCallingPid":I
    :goto_34d
    invoke-static/range {v18 .. v19}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 543
    throw v0

    .line 386
    .end local v7    # "startingUidPkgs":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    .end local v8    # "realCallingUid":I
    .end local v9    # "callingUid":I
    .end local v11    # "callingPid":I
    .end local v14    # "filterCallingUid":I
    .end local v15    # "resultTo":Landroid/os/IBinder;
    .end local v16    # "intents":[Landroid/content/Intent;
    .end local v18    # "origId":J
    .end local v20    # "bottomOptions":Lcom/android/server/wm/SafeActivityOptions;
    .end local v22    # "realCallingPid":I
    .local p2, "callingUid":I
    .restart local p7    # "intents":[Landroid/content/Intent;
    .restart local p9    # "resultTo":Landroid/os/IBinder;
    :cond_351
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "intents are length different than resolvedTypes"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 383
    :cond_359
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "resolvedTypes is null"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 380
    :cond_361
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v2, "intents is null"

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method final startActivitiesInPackage(IIILjava/lang/String;Ljava/lang/String;[Landroid/content/Intent;[Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/wm/SafeActivityOptions;IZLcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;)I
    .registers 36
    .param p1, "uid"    # I
    .param p2, "realCallingPid"    # I
    .param p3, "realCallingUid"    # I
    .param p4, "callingPackage"    # Ljava/lang/String;
    .param p5, "callingFeatureId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "intents"    # [Landroid/content/Intent;
    .param p7, "resolvedTypes"    # [Ljava/lang/String;
    .param p8, "resultTo"    # Landroid/os/IBinder;
    .param p9, "options"    # Lcom/android/server/wm/SafeActivityOptions;
    .param p10, "userId"    # I
    .param p11, "validateIncomingUser"    # Z
    .param p12, "originatingPendingIntent"    # Lcom/android/server/am/PendingIntentRecord;
    .param p13, "forcedBalByPiSender"    # Landroid/app/BackgroundStartPrivileges;

    .line 363
    const-string v0, "startActivityInPackage"

    .line 365
    .local v0, "reason":Ljava/lang/String;
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v4

    .line 366
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v5

    .line 365
    const-string v6, "startActivityInPackage"

    move-object/from16 v1, p0

    move/from16 v2, p10

    move/from16 v3, p11

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wm/ActivityStartController;->checkTargetUser(IZIILjava/lang/String;)I

    move-result v1

    .line 369
    .end local p10    # "userId":I
    .local v1, "userId":I
    const/4 v8, 0x0

    const-string v19, "startActivityInPackage"

    move-object/from16 v7, p0

    move/from16 v9, p1

    move/from16 v10, p2

    move/from16 v11, p3

    move-object/from16 v12, p4

    move-object/from16 v13, p5

    move-object/from16 v14, p6

    move-object/from16 v15, p7

    move-object/from16 v16, p8

    move-object/from16 v17, p9

    move/from16 v18, v1

    move-object/from16 v20, p12

    move-object/from16 v21, p13

    invoke-virtual/range {v7 .. v21}, Lcom/android/server/wm/ActivityStartController;->startActivities(Landroid/app/IApplicationThread;IIILjava/lang/String;Ljava/lang/String;[Landroid/content/Intent;[Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/wm/SafeActivityOptions;ILjava/lang/String;Lcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;)I

    move-result v2

    return v2
.end method

.method final startActivitiesInPackage(ILjava/lang/String;Ljava/lang/String;[Landroid/content/Intent;[Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/wm/SafeActivityOptions;IZLcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;)I
    .registers 26
    .param p1, "uid"    # I
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "callingFeatureId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "intents"    # [Landroid/content/Intent;
    .param p5, "resolvedTypes"    # [Ljava/lang/String;
    .param p6, "resultTo"    # Landroid/os/IBinder;
    .param p7, "options"    # Lcom/android/server/wm/SafeActivityOptions;
    .param p8, "userId"    # I
    .param p9, "validateIncomingUser"    # Z
    .param p10, "originatingPendingIntent"    # Lcom/android/server/am/PendingIntentRecord;
    .param p11, "forcedBalByPiSender"    # Landroid/app/BackgroundStartPrivileges;

    .line 336
    const/4 v2, 0x0

    const/4 v3, -0x1

    move-object v0, p0

    move v1, p1

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    move-object/from16 v6, p4

    move-object/from16 v7, p5

    move-object/from16 v8, p6

    move-object/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    move-object/from16 v12, p10

    move-object/from16 v13, p11

    invoke-virtual/range {v0 .. v13}, Lcom/android/server/wm/ActivityStartController;->startActivitiesInPackage(IIILjava/lang/String;Ljava/lang/String;[Landroid/content/Intent;[Ljava/lang/String;Landroid/os/IBinder;Lcom/android/server/wm/SafeActivityOptions;IZLcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;)I

    move-result v0

    return v0
.end method

.method final startActivityInPackage(IIILjava/lang/String;Ljava/lang/String;Landroid/content/Intent;Ljava/lang/String;Landroid/os/IBinder;Ljava/lang/String;IILcom/android/server/wm/SafeActivityOptions;ILcom/android/server/wm/Task;Ljava/lang/String;ZLcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;)I
    .registers 35
    .param p1, "uid"    # I
    .param p2, "realCallingPid"    # I
    .param p3, "realCallingUid"    # I
    .param p4, "callingPackage"    # Ljava/lang/String;
    .param p5, "callingFeatureId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "intent"    # Landroid/content/Intent;
    .param p7, "resolvedType"    # Ljava/lang/String;
    .param p8, "resultTo"    # Landroid/os/IBinder;
    .param p9, "resultWho"    # Ljava/lang/String;
    .param p10, "requestCode"    # I
    .param p11, "startFlags"    # I
    .param p12, "options"    # Lcom/android/server/wm/SafeActivityOptions;
    .param p13, "userId"    # I
    .param p14, "inTask"    # Lcom/android/server/wm/Task;
    .param p15, "reason"    # Ljava/lang/String;
    .param p16, "validateIncomingUser"    # Z
    .param p17, "originatingPendingIntent"    # Lcom/android/server/am/PendingIntentRecord;
    .param p18, "forcedBalByPiSender"    # Landroid/app/BackgroundStartPrivileges;

    .line 293
    move-object/from16 v0, p0

    move/from16 v1, p13

    move/from16 v2, p16

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p15

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/ActivityStartController;->checkTargetUser(IZIILjava/lang/String;)I

    move-result v0

    .line 297
    .end local p13    # "userId":I
    .local v0, "userId":I
    move-object/from16 v1, p0

    move-object/from16 v2, p6

    move-object/from16 v3, p15

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wm/ActivityStartController;->obtainStarter(Landroid/content/Intent;Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 298
    move/from16 v5, p1

    invoke-virtual {v4, v5}, Lcom/android/server/wm/ActivityStarter;->setCallingUid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 299
    move/from16 v6, p2

    invoke-virtual {v4, v6}, Lcom/android/server/wm/ActivityStarter;->setRealCallingPid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 300
    move/from16 v7, p3

    invoke-virtual {v4, v7}, Lcom/android/server/wm/ActivityStarter;->setRealCallingUid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 301
    move-object/from16 v8, p4

    invoke-virtual {v4, v8}, Lcom/android/server/wm/ActivityStarter;->setCallingPackage(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 302
    move-object/from16 v9, p5

    invoke-virtual {v4, v9}, Lcom/android/server/wm/ActivityStarter;->setCallingFeatureId(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 303
    move-object/from16 v10, p7

    invoke-virtual {v4, v10}, Lcom/android/server/wm/ActivityStarter;->setResolvedType(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 304
    move-object/from16 v11, p8

    invoke-virtual {v4, v11}, Lcom/android/server/wm/ActivityStarter;->setResultTo(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 305
    move-object/from16 v12, p9

    invoke-virtual {v4, v12}, Lcom/android/server/wm/ActivityStarter;->setResultWho(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 306
    move/from16 v13, p10

    invoke-virtual {v4, v13}, Lcom/android/server/wm/ActivityStarter;->setRequestCode(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 307
    move/from16 v14, p11

    invoke-virtual {v4, v14}, Lcom/android/server/wm/ActivityStarter;->setStartFlags(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 308
    move-object/from16 v15, p12

    invoke-virtual {v4, v15}, Lcom/android/server/wm/ActivityStarter;->setActivityOptions(Lcom/android/server/wm/SafeActivityOptions;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 309
    invoke-virtual {v4, v0}, Lcom/android/server/wm/ActivityStarter;->setUserId(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 310
    move/from16 p13, v0

    move-object/from16 v0, p14

    .end local v0    # "userId":I
    .restart local p13    # "userId":I
    invoke-virtual {v4, v0}, Lcom/android/server/wm/ActivityStarter;->setInTask(Lcom/android/server/wm/Task;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 311
    move-object/from16 v0, p17

    invoke-virtual {v4, v0}, Lcom/android/server/wm/ActivityStarter;->setOriginatingPendingIntent(Lcom/android/server/am/PendingIntentRecord;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 312
    move-object/from16 v0, p18

    invoke-virtual {v4, v0}, Lcom/android/server/wm/ActivityStarter;->setBackgroundStartPrivileges(Landroid/app/BackgroundStartPrivileges;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v4

    .line 313
    invoke-virtual {v4}, Lcom/android/server/wm/ActivityStarter;->execute()I

    move-result v4

    .line 297
    return v4
.end method

.method startActivityInTaskFragment(Lcom/android/server/wm/TaskFragment;Landroid/content/Intent;Lcom/android/server/wm/SafeActivityOptions;Landroid/os/IBinder;IILandroid/os/IBinder;)I
    .registers 12
    .param p1, "taskFragment"    # Lcom/android/server/wm/TaskFragment;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "activityIntent"    # Landroid/content/Intent;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "activityOptions"    # Lcom/android/server/wm/SafeActivityOptions;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "resultTo"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "callingUid"    # I
    .param p6, "callingPid"    # I
    .param p7, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 563
    if-eqz p4, :cond_7

    invoke-static {p4}, Lcom/android/server/wm/ActivityRecord;->forTokenLocked(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 564
    .local v0, "caller":Lcom/android/server/wm/ActivityRecord;
    :goto_8
    iget-object v1, p0, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    .line 565
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/content/Intent;->resolveTypeIfNeeded(Landroid/content/ContentResolver;)Ljava/lang/String;

    move-result-object v1

    .line 566
    .local v1, "resolvedType":Ljava/lang/String;
    const-string v2, "startActivityInTaskFragment"

    invoke-virtual {p0, p2, v2}, Lcom/android/server/wm/ActivityStartController;->obtainStarter(Landroid/content/Intent;Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 567
    invoke-virtual {v2, p3}, Lcom/android/server/wm/ActivityStarter;->setActivityOptions(Lcom/android/server/wm/SafeActivityOptions;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 568
    invoke-virtual {v2, p1}, Lcom/android/server/wm/ActivityStarter;->setInTaskFragment(Lcom/android/server/wm/TaskFragment;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 569
    invoke-virtual {v2, p4}, Lcom/android/server/wm/ActivityStarter;->setResultTo(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 570
    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Lcom/android/server/wm/ActivityStarter;->setRequestCode(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 571
    invoke-virtual {v2, v1}, Lcom/android/server/wm/ActivityStarter;->setResolvedType(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 572
    invoke-virtual {v2, p5}, Lcom/android/server/wm/ActivityStarter;->setCallingUid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 573
    invoke-virtual {v2, p6}, Lcom/android/server/wm/ActivityStarter;->setCallingPid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 574
    invoke-virtual {v2, p5}, Lcom/android/server/wm/ActivityStarter;->setRealCallingUid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 575
    invoke-virtual {v2, p6}, Lcom/android/server/wm/ActivityStarter;->setRealCallingPid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 576
    if-eqz v0, :cond_44

    iget v3, v0, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    goto :goto_4a

    :cond_44
    iget-object v3, p0, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->getCurrentUserId()I

    move-result v3

    :goto_4a
    invoke-virtual {v2, v3}, Lcom/android/server/wm/ActivityStarter;->setUserId(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 577
    invoke-virtual {v2, p7}, Lcom/android/server/wm/ActivityStarter;->setErrorCallbackToken(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v2

    .line 578
    invoke-virtual {v2}, Lcom/android/server/wm/ActivityStarter;->execute()I

    move-result v2

    .line 566
    return v2
.end method

.method startExistingRecentsIfPossible(Landroid/content/Intent;Landroid/app/ActivityOptions;)Z
    .registers 6
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "options"    # Landroid/app/ActivityOptions;

    .line 588
    const-wide/16 v0, 0x20

    :try_start_2
    const-string v2, "startExistingRecents"

    invoke-static {v0, v1, v2}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 589
    invoke-direct {p0, p1, p2}, Lcom/android/server/wm/ActivityStartController;->startExistingRecents(Landroid/content/Intent;Landroid/app/ActivityOptions;)Z

    move-result v2
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_19

    if-eqz v2, :cond_13

    .line 590
    nop

    .line 594
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 590
    const/4 v0, 0x1

    return v0

    .line 594
    :cond_13
    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 595
    nop

    .line 596
    const/4 v0, 0x0

    return v0

    .line 594
    :catchall_19
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 595
    throw v2
.end method

.method startHomeActivity(Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Ljava/lang/String;Lcom/android/server/wm/TaskDisplayArea;)V
    .registers 11
    .param p1, "intent"    # Landroid/content/Intent;
    .param p2, "aInfo"    # Landroid/content/pm/ActivityInfo;
    .param p3, "reason"    # Ljava/lang/String;
    .param p4, "taskDisplayArea"    # Lcom/android/server/wm/TaskDisplayArea;

    .line 165
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 166
    .local v0, "options":Landroid/app/ActivityOptions;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setLaunchWindowingMode(I)V

    .line 167
    iget-object v2, p2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/server/wm/ActivityRecord;->isResolverActivity(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_14

    .line 171
    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/app/ActivityOptions;->setLaunchActivityType(I)V

    .line 173
    :cond_14
    invoke-virtual {p4}, Lcom/android/server/wm/TaskDisplayArea;->getDisplayId()I

    move-result v2

    .line 174
    .local v2, "displayId":I
    invoke-virtual {v0, v2}, Landroid/app/ActivityOptions;->setLaunchDisplayId(I)Landroid/app/ActivityOptions;

    .line 175
    iget-object v3, p4, Lcom/android/server/wm/WindowContainer;->mRemoteToken:Lcom/android/server/wm/WindowContainer$RemoteToken;

    .line 176
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer$RemoteToken;->toWindowContainerToken()Landroid/window/WindowContainerToken;

    move-result-object v3

    .line 175
    invoke-virtual {v0, v3}, Landroid/app/ActivityOptions;->setLaunchTaskDisplayArea(Landroid/window/WindowContainerToken;)Landroid/app/ActivityOptions;

    .line 180
    iget-object v3, p0, Lcom/android/server/wm/ActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskSupervisor;->beginDeferResume()V

    .line 184
    :try_start_29
    invoke-virtual {p4, v1}, Lcom/android/server/wm/TaskDisplayArea;->getOrCreateRootHomeTask(Z)Lcom/android/server/wm/Task;

    move-result-object v1
    :try_end_2d
    .catchall {:try_start_29 .. :try_end_2d} :catchall_75

    .line 186
    .local v1, "rootHomeTask":Lcom/android/server/wm/Task;
    iget-object v3, p0, Lcom/android/server/wm/ActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskSupervisor;->endDeferResume()V

    .line 187
    nop

    .line 189
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "startHomeActivity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0, p1, v3}, Lcom/android/server/wm/ActivityStartController;->obtainStarter(Landroid/content/Intent;Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wm/ActivityStartController;->tmpOutRecord:[Lcom/android/server/wm/ActivityRecord;

    .line 190
    invoke-virtual {v3, v4}, Lcom/android/server/wm/ActivityStarter;->setOutActivity([Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v3

    .line 191
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Lcom/android/server/wm/ActivityStarter;->setCallingUid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v3

    .line 192
    invoke-virtual {v3, p2}, Lcom/android/server/wm/ActivityStarter;->setActivityInfo(Landroid/content/pm/ActivityInfo;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v3

    .line 193
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v3, v5}, Lcom/android/server/wm/ActivityStarter;->setActivityOptions(Landroid/os/Bundle;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v3

    .line 194
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityStarter;->execute()I

    move-result v3

    iput v3, p0, Lcom/android/server/wm/ActivityStartController;->mLastHomeActivityStartResult:I

    .line 195
    iget-object v3, p0, Lcom/android/server/wm/ActivityStartController;->tmpOutRecord:[Lcom/android/server/wm/ActivityRecord;

    aget-object v3, v3, v4

    iput-object v3, p0, Lcom/android/server/wm/ActivityStartController;->mLastHomeActivityStartRecord:Lcom/android/server/wm/ActivityRecord;

    .line 196
    iget-boolean v3, v1, Lcom/android/server/wm/Task;->mInResumeTopActivity:Z

    if-eqz v3, :cond_74

    .line 200
    iget-object v3, p0, Lcom/android/server/wm/ActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskSupervisor;->scheduleResumeTopActivities()V

    .line 202
    :cond_74
    return-void

    .line 186
    .end local v1    # "rootHomeTask":Lcom/android/server/wm/Task;
    :catchall_75
    move-exception v1

    iget-object v3, p0, Lcom/android/server/wm/ActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskSupervisor;->endDeferResume()V

    .line 187
    throw v1
.end method

.method startSetupActivity()V
    .registers 11

    .line 209
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStartController;->mCheckedForSetup:Z

    if-eqz v0, :cond_5

    .line 210
    return-void

    .line 216
    :cond_5
    iget-object v0, p0, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 217
    .local v0, "resolver":Landroid/content/ContentResolver;
    iget-object v1, p0, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mFactoryTest:I

    const/4 v2, 0x1

    nop

    if-eq v1, v2, :cond_a4

    .line 218
    const-string v1, "device_provisioned"

    const/4 v3, 0x0

    invoke-static {v0, v1, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_a4

    .line 219
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStartController;->mCheckedForSetup:Z

    .line 222
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.UPGRADE_SETUP"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 223
    .local v1, "intent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/android/server/wm/ActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v2, v2, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    .line 224
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const v4, 0x100480

    invoke-virtual {v2, v1, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v2

    .line 227
    .local v2, "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a4

    .line 228
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 229
    .local v4, "ri":Landroid/content/pm/ResolveInfo;
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    const-string v6, "android.SETUP_VERSION"

    if-eqz v5, :cond_53

    .line 230
    iget-object v5, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_54

    .line 231
    :cond_53
    const/4 v5, 0x0

    :goto_54
    nop

    .line 232
    .local v5, "vers":Ljava/lang/String;
    if-nez v5, :cond_69

    iget-object v7, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v7, v7, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz v7, :cond_69

    .line 233
    iget-object v7, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v7, v7, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    invoke-virtual {v7, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 236
    :cond_69
    nop

    .line 237
    invoke-virtual {v0}, Landroid/content/ContentResolver;->getUserId()I

    move-result v6

    .line 236
    const-string v7, "last_setup_shown"

    invoke-static {v0, v7, v6}, Landroid/provider/Settings$Secure;->getStringForUser(Landroid/content/ContentResolver;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 238
    .local v6, "lastVers":Ljava/lang/String;
    if-eqz v5, :cond_a4

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_a4

    .line 239
    const/high16 v7, 0x10000000

    invoke-virtual {v1, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 240
    new-instance v7, Landroid/content/ComponentName;

    iget-object v8, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v8, v8, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v9, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v9, v9, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    invoke-direct {v7, v8, v9}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 242
    const-string v7, "startSetupActivity"

    invoke-virtual {p0, v1, v7}, Lcom/android/server/wm/ActivityStartController;->obtainStarter(Landroid/content/Intent;Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v7

    .line 243
    invoke-virtual {v7, v3}, Lcom/android/server/wm/ActivityStarter;->setCallingUid(I)Lcom/android/server/wm/ActivityStarter;

    move-result-object v3

    iget-object v7, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 244
    invoke-virtual {v3, v7}, Lcom/android/server/wm/ActivityStarter;->setActivityInfo(Landroid/content/pm/ActivityInfo;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v3

    .line 245
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityStarter;->execute()I

    .line 249
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v2    # "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v4    # "ri":Landroid/content/pm/ResolveInfo;
    .end local v5    # "vers":Ljava/lang/String;
    .end local v6    # "lastVers":Ljava/lang/String;
    :cond_a4
    return-void
.end method
