.class Lcom/android/server/wm/ActivityStarter;
.super Ljava/lang/Object;
.source "ActivityStarter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/ActivityStarter$Request;,
        Lcom/android/server/wm/ActivityStarter$DefaultFactory;,
        Lcom/android/server/wm/ActivityStarter$Factory;,
        Lcom/android/server/wm/ActivityStarter$MoveToFrontCode;
    }
.end annotation


# static fields
.field static final ASM_RESTRICTIONS:J = 0xdbe868aL

.field static final ENABLE_PENDING_INTENT_BAL_OPTION:J = 0xb76e480L

.field private static final INVALID_LAUNCH_MODE:I = -0x1

.field private static final MAX_TASK_WEIGHT_FOR_ADDING_ACTIVITY:J = 0x12cL

.field private static final MOVE_TO_FRONT_ALLOWED:I = 0x0

.field private static final MOVE_TO_FRONT_AVOID_LEGACY:I = 0x2

.field private static final MOVE_TO_FRONT_AVOID_PI_ONLY_CREATOR_ALLOWS:I = 0x1

.field private static final TAG:Ljava/lang/String; = "ActivityTaskManager"

.field private static final TAG_CONFIGURATION:Ljava/lang/String;

.field private static final TAG_FOCUS:Ljava/lang/String;

.field private static final TAG_RESULTS:Ljava/lang/String;

.field private static final TAG_USER_LEAVING:Ljava/lang/String;


# instance fields
.field mAddingToTask:Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private mAddingToTaskFragment:Lcom/android/server/wm/TaskFragment;

.field private mBalCode:I

.field private mCallingUid:I

.field private mCanMoveToFrontCode:I

.field private final mController:Lcom/android/server/wm/ActivityStartController;

.field private mDisplayLockAndOccluded:Z

.field private mDoResume:Z

.field private mFrozeTaskList:Z

.field private mInTask:Lcom/android/server/wm/Task;

.field private mInTaskFragment:Lcom/android/server/wm/TaskFragment;

.field private mIntent:Landroid/content/Intent;

.field private mIntentDelivered:Z

.field private final mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

.field private mIsTaskCleared:Z

.field private mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

.field private mLastStartActivityResult:I

.field private mLastStartActivityTimeMs:J

.field private mLastStartReason:Ljava/lang/String;

.field private mLaunchFlags:I

.field private mLaunchMode:I

.field private mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

.field private mLaunchTaskBehind:Z

.field private mMovedToFront:Z

.field mMovedToTopActivity:Lcom/android/server/wm/ActivityRecord;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private mNoAnimation:Z

.field private mNotTop:Lcom/android/server/wm/ActivityRecord;

.field private mOptions:Landroid/app/ActivityOptions;

.field private mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

.field private mPreferredWindowingMode:I

.field private mPriorAboveTask:Lcom/android/server/wm/Task;

.field private mRealCallingUid:I

.field mRequest:Lcom/android/server/wm/ActivityStarter$Request;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

.field private final mService:Lcom/android/server/wm/ActivityTaskManagerService;

.field private mSourceRecord:Lcom/android/server/wm/ActivityRecord;

.field private mSourceRootTask:Lcom/android/server/wm/Task;

.field mStartActivity:Lcom/android/server/wm/ActivityRecord;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private mStartFlags:I

.field private final mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

.field private mTargetRootTask:Lcom/android/server/wm/Task;

.field private mTargetTask:Lcom/android/server/wm/Task;

.field private mTransientLaunch:Z

.field private mVoiceInteractor:Lcom/android/internal/app/IVoiceInteractor;

.field private mVoiceSession:Landroid/service/voice/IVoiceInteractionSession;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 161
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ActivityTaskManager"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_RESULTS:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wm/ActivityStarter;->TAG_RESULTS:Ljava/lang/String;

    .line 162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_FOCUS:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wm/ActivityStarter;->TAG_FOCUS:Ljava/lang/String;

    .line 163
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_CONFIGURATION:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wm/ActivityStarter;->TAG_CONFIGURATION:Ljava/lang/String;

    .line 164
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->POSTFIX_USER_LEAVING:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/wm/ActivityStarter;->TAG_USER_LEAVING:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Lcom/android/server/wm/ActivityStartController;Lcom/android/server/wm/ActivityTaskManagerService;Lcom/android/server/wm/ActivityTaskSupervisor;Lcom/android/server/wm/ActivityStartInterceptor;)V
    .registers 6
    .param p1, "controller"    # Lcom/android/server/wm/ActivityStartController;
    .param p2, "service"    # Lcom/android/server/wm/ActivityTaskManagerService;
    .param p3, "supervisor"    # Lcom/android/server/wm/ActivityTaskSupervisor;
    .param p4, "interceptor"    # Lcom/android/server/wm/ActivityStartInterceptor;

    .line 648
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 211
    new-instance v0, Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    invoke-direct {v0}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    .line 259
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    .line 290
    new-instance v0, Lcom/android/server/wm/ActivityStarter$Request;

    invoke-direct {v0}, Lcom/android/server/wm/ActivityStarter$Request;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    .line 649
    iput-object p1, p0, Lcom/android/server/wm/ActivityStarter;->mController:Lcom/android/server/wm/ActivityStartController;

    .line 650
    iput-object p2, p0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 651
    iget-object v0, p2, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 652
    iput-object p3, p0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 653
    iput-object p4, p0, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    .line 654
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/wm/ActivityStarter;->reset(Z)V

    .line 655
    return-void
.end method

.method private addOrReparentStartingActivity(Lcom/android/server/wm/Task;Ljava/lang/String;)V
    .registers 7
    .param p1, "task"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "reason"    # Ljava/lang/String;

    .line 3013
    move-object v0, p1

    .line 3014
    .local v0, "newParent":Lcom/android/server/wm/TaskFragment;
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    if-eqz v1, :cond_22

    .line 3015
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-static {v1, v2, p1}, Lcom/android/server/wm/ActivityStarter;->canEmbedActivity(Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;)I

    move-result v1

    .line 3016
    .local v1, "embeddingCheckResult":I
    if-nez v1, :cond_1c

    .line 3017
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 3018
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 3019
    invoke-virtual {v3}, Lcom/android/server/wm/TaskFragment;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v3

    iput-object v3, v2, Lcom/android/server/wm/ActivityRecord;->mRequestedLaunchingTaskFragmentToken:Landroid/os/IBinder;

    goto :goto_21

    .line 3022
    :cond_1c
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    invoke-direct {p0, v2, v1}, Lcom/android/server/wm/ActivityStarter;->sendCanNotEmbedActivityError(Lcom/android/server/wm/TaskFragment;I)V

    .line 3024
    .end local v1    # "embeddingCheckResult":I
    :goto_21
    goto :goto_3b

    .line 3025
    :cond_22
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 3026
    .local v1, "candidateTf":Lcom/android/server/wm/TaskFragment;
    if-nez v1, :cond_2a

    .line 3027
    invoke-direct {p0, p1}, Lcom/android/server/wm/ActivityStarter;->findCandidateTaskFragment(Lcom/android/server/wm/Task;)Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    .line 3029
    :cond_2a
    if-eqz v1, :cond_3b

    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->isEmbedded()Z

    move-result v2

    if-eqz v2, :cond_3b

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    .line 3030
    invoke-static {v1, v2, p1}, Lcom/android/server/wm/ActivityStarter;->canEmbedActivity(Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;)I

    move-result v2

    if-nez v2, :cond_3b

    .line 3033
    move-object v0, v1

    .line 3036
    .end local v1    # "candidateTf":Lcom/android/server/wm/TaskFragment;
    :cond_3b
    :goto_3b
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    nop

    if-eqz v1, :cond_57

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    .line 3037
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    if-ne v1, v0, :cond_4d

    goto :goto_57

    .line 3040
    :cond_4d
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getChildCount()I

    move-result v2

    invoke-virtual {v1, v0, v2, p2}, Lcom/android/server/wm/ActivityRecord;->reparent(Lcom/android/server/wm/TaskFragment;ILjava/lang/String;)V

    goto :goto_5f

    .line 3038
    :cond_57
    :goto_57
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    const v2, 0x7fffffff

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wm/TaskFragment;->addChild(Lcom/android/server/wm/WindowContainer;I)V

    .line 3042
    :goto_5f
    return-void
.end method

.method private adjustLaunchFlagsToDocumentMode(Lcom/android/server/wm/ActivityRecord;ZZI)I
    .registers 9
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "launchSingleInstance"    # Z
    .param p3, "launchSingleTask"    # Z
    .param p4, "launchFlags"    # I

    .line 3128
    const/high16 v0, 0x80000

    and-int v1, p4, v0

    const v2, -0x8080001

    if-eqz v1, :cond_16

    if-nez p2, :cond_d

    if-eqz p3, :cond_16

    .line 3131
    :cond_d
    const-string v0, "ActivityTaskManager"

    const-string v1, "Ignoring FLAG_ACTIVITY_NEW_DOCUMENT, launchMode is \"singleInstance\" or \"singleTask\""

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3133
    and-int/2addr p4, v2

    goto :goto_2f

    .line 3136
    :cond_16
    iget-object v1, p1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget v1, v1, Landroid/content/pm/ActivityInfo;->documentLaunchMode:I

    packed-switch v1, :pswitch_data_30

    goto :goto_2f

    .line 3146
    :pswitch_1e
    iget v1, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    const/4 v3, 0x4

    if-ne v1, v3, :cond_28

    .line 3152
    and-int/2addr v0, p4

    if-eqz v0, :cond_2f

    .line 3153
    and-int/2addr p4, v2

    goto :goto_2f

    .line 3159
    :cond_28
    and-int/2addr p4, v2

    goto :goto_2f

    .line 3143
    :pswitch_2a
    or-int/2addr p4, v0

    .line 3144
    goto :goto_2f

    .line 3140
    :pswitch_2c
    or-int/2addr p4, v0

    .line 3141
    goto :goto_2f

    .line 3138
    :pswitch_2e
    nop

    .line 3165
    :cond_2f
    :goto_2f
    return p4

    :pswitch_data_30
    .packed-switch 0x0
        :pswitch_2e
        :pswitch_2c
        :pswitch_2a
        :pswitch_1e
    .end packed-switch
.end method

.method private avoidMoveToFront()Z
    .registers 2

    .line 1597
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private avoidMoveToFrontPIOnlyCreatorAllows()Z
    .registers 3

    .line 1601
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    return v1
.end method

.method static canEmbedActivity(Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;)I
    .registers 5
    .param p0, "taskFragment"    # Lcom/android/server/wm/TaskFragment;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p1, "starting"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "targetTask"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation build Lcom/android/server/wm/TaskFragment$EmbeddingCheckResult;
    .end annotation

    .line 2151
    invoke-virtual {p0}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 2153
    .local v0, "hostTask":Lcom/android/server/wm/Task;
    if-eqz v0, :cond_8

    if-eq p2, v0, :cond_9

    :cond_8
    goto :goto_e

    .line 2156
    :cond_9
    invoke-virtual {p0, p1}, Lcom/android/server/wm/TaskFragment;->isAllowedToEmbedActivity(Lcom/android/server/wm/ActivityRecord;)I

    move-result v1

    return v1

    .line 2154
    :goto_e
    const/4 v1, 0x3

    return v1
.end method

.method private complyActivityFlags(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/uri/NeededUriGrants;)V
    .registers 14
    .param p1, "targetTask"    # Lcom/android/server/wm/Task;
    .param p2, "reusedActivity"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "intentGrants"    # Lcom/android/server/uri/NeededUriGrants;

    .line 2311
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 2312
    .local v0, "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p2, :cond_11

    iget v3, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v4, 0x200000

    and-int/2addr v3, v4

    if-eqz v3, :cond_11

    move v3, v2

    goto :goto_12

    :cond_11
    move v3, v1

    .line 2314
    .local v3, "resetTask":Z
    :goto_12
    if-eqz v3, :cond_1c

    .line 2315
    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iget-object v5, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v4, v0, v5}, Lcom/android/server/wm/Task;->resetTaskIfNeeded(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 2318
    :cond_1c
    iget v4, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const v5, 0x10008000

    and-int/2addr v4, v5

    if-ne v4, v5, :cond_32

    .line 2326
    invoke-virtual {p1, v2}, Lcom/android/server/wm/Task;->performClearTaskForReuse(Z)V

    .line 2327
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {p1, v1}, Lcom/android/server/wm/Task;->setIntent(Lcom/android/server/wm/ActivityRecord;)V

    .line 2328
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 2329
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mIsTaskCleared:Z

    goto/16 :goto_16a

    .line 2330
    :cond_32
    iget v4, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v5, 0x4000000

    and-int/2addr v4, v5

    nop

    if-nez v4, :cond_100

    iget v4, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2331
    invoke-static {v4}, Lcom/android/server/wm/ActivityStarter;->isDocumentLaunchesIntoExisting(I)Z

    move-result v4

    nop

    if-nez v4, :cond_100

    .line 2332
    const/4 v4, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x4

    invoke-direct {p0, v4, v6, v7}, Lcom/android/server/wm/ActivityStarter;->isLaunchModeOneOf(III)Z

    move-result v6

    if-eqz v6, :cond_4e

    goto/16 :goto_100

    .line 2372
    :cond_4e
    iget v6, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/2addr v5, v6

    if-nez v5, :cond_9b

    iget-boolean v5, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    if-nez v5, :cond_9b

    iget v5, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v6, 0x20000

    and-int/2addr v5, v6

    if-eqz v5, :cond_9b

    .line 2377
    iget-object v5, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v5, v5, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    iget-object v6, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v6, v6, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    .line 2378
    invoke-virtual {p1, v5, v6}, Lcom/android/server/wm/Task;->findActivityInHistory(Landroid/content/ComponentName;I)Lcom/android/server/wm/ActivityRecord;

    move-result-object v5

    .line 2380
    .local v5, "act":Lcom/android/server/wm/ActivityRecord;
    if-eqz v5, :cond_97

    .line 2381
    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 2382
    .local v2, "task":Lcom/android/server/wm/Task;
    invoke-virtual {v2, v5}, Lcom/android/server/wm/Task;->moveActivityToFront(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v6

    .line 2383
    .local v6, "actuallyMoved":Z
    if-eqz v6, :cond_87

    .line 2385
    iput-object v5, p0, Lcom/android/server/wm/ActivityStarter;->mMovedToTopActivity:Lcom/android/server/wm/ActivityRecord;

    .line 2386
    iget-boolean v7, p0, Lcom/android/server/wm/ActivityStarter;->mNoAnimation:Z

    if-eqz v7, :cond_82

    .line 2387
    iget-object v4, v5, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v4, v1}, Lcom/android/server/wm/DisplayContent;->prepareAppTransition(I)V

    goto :goto_87

    .line 2389
    :cond_82
    iget-object v1, v5, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v1, v4}, Lcom/android/server/wm/DisplayContent;->prepareAppTransition(I)V

    .line 2392
    :cond_87
    :goto_87
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v5, v1}, Lcom/android/server/wm/ActivityRecord;->updateOptionsLocked(Landroid/app/ActivityOptions;)V

    .line 2393
    invoke-direct {p0, v5, p3}, Lcom/android/server/wm/ActivityStarter;->deliverNewIntent(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/uri/NeededUriGrants;)V

    .line 2394
    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->clearLastPausedActivity()V

    .line 2395
    .end local v2    # "task":Lcom/android/server/wm/Task;
    .end local v6    # "actuallyMoved":Z
    goto :goto_99

    .line 2396
    :cond_97
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 2398
    .end local v5    # "act":Lcom/android/server/wm/ActivityRecord;
    :goto_99
    goto/16 :goto_16a

    :cond_9b
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    iget-object v4, p1, Lcom/android/server/wm/Task;->realActivity:Landroid/content/ComponentName;

    invoke-virtual {v1, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f0

    .line 2399
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    if-ne p1, v1, :cond_ad

    goto/16 :goto_16a

    .line 2402
    :cond_ad
    iget v1, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v4, 0x20000000

    and-int/2addr v1, v4

    if-nez v1, :cond_b8

    iget v1, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-ne v2, v1, :cond_de

    :cond_b8
    iget-object v1, v0, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v4, v4, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    .line 2404
    invoke-virtual {v1, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_de

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    if-nez v1, :cond_de

    .line 2410
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isRootOfTask()Z

    move-result v1

    if-eqz v1, :cond_d9

    .line 2411
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v2}, Lcom/android/server/wm/Task;->setIntent(Lcom/android/server/wm/ActivityRecord;)V

    .line 2413
    :cond_d9
    invoke-direct {p0, v0, p3}, Lcom/android/server/wm/ActivityStarter;->deliverNewIntent(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/uri/NeededUriGrants;)V

    goto/16 :goto_16a

    .line 2414
    :cond_de
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {p1, v1}, Lcom/android/server/wm/Task;->isSameIntentFilter(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v1

    if-nez v1, :cond_ea

    .line 2417
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    goto/16 :goto_16a

    .line 2418
    :cond_ea
    if-nez p2, :cond_16a

    .line 2419
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    goto/16 :goto_16a

    .line 2421
    :cond_f0
    if-nez v3, :cond_f6

    .line 2426
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    goto/16 :goto_16a

    .line 2427
    :cond_f6
    iget-boolean v1, p1, Lcom/android/server/wm/Task;->rootWasReset:Z

    if-nez v1, :cond_16a

    .line 2433
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {p1, v1}, Lcom/android/server/wm/Task;->setIntent(Lcom/android/server/wm/ActivityRecord;)V

    goto :goto_16a

    .line 2337
    :cond_100
    :goto_100
    new-array v4, v2, [I

    .line 2338
    .local v4, "finishCount":[I
    iget-object v5, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v6, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    invoke-virtual {p1, v5, v6, v4}, Lcom/android/server/wm/Task;->performClearTop(Lcom/android/server/wm/ActivityRecord;I[I)Lcom/android/server/wm/ActivityRecord;

    move-result-object v5

    .line 2341
    .local v5, "clearTop":Lcom/android/server/wm/ActivityRecord;
    if-eqz v5, :cond_129

    iget-boolean v6, v5, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    if-nez v6, :cond_129

    .line 2342
    aget v1, v4, v1

    if-lez v1, :cond_116

    .line 2344
    iput-object v5, p0, Lcom/android/server/wm/ActivityStarter;->mMovedToTopActivity:Lcom/android/server/wm/ActivityRecord;

    .line 2346
    :cond_116
    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->isRootOfTask()Z

    move-result v1

    if-eqz v1, :cond_125

    .line 2349
    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v2}, Lcom/android/server/wm/Task;->setIntent(Lcom/android/server/wm/ActivityRecord;)V

    .line 2351
    :cond_125
    invoke-direct {p0, v5, p3}, Lcom/android/server/wm/ActivityStarter;->deliverNewIntent(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/uri/NeededUriGrants;)V

    goto :goto_169

    .line 2356
    :cond_129
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 2359
    if-eqz v5, :cond_143

    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v6

    if-eqz v6, :cond_143

    .line 2360
    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v6

    invoke-virtual {v6}, Lcom/android/server/wm/TaskFragment;->isEmbedded()Z

    move-result v6

    if-eqz v6, :cond_143

    .line 2361
    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v6

    iput-object v6, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 2363
    :cond_143
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v6

    if-nez v6, :cond_169

    .line 2366
    iget-object v6, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v7, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-direct {p0, v6, v7, v8, v9}, Lcom/android/server/wm/ActivityStarter;->getOrCreateRootTask(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;Landroid/app/ActivityOptions;)Lcom/android/server/wm/Task;

    move-result-object v6

    iput-object v6, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2368
    iget-object v6, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iget-boolean v7, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    xor-int/2addr v7, v2

    iget-object v8, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v8, v8, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget v8, v8, Landroid/content/pm/ActivityInfo;->flags:I

    and-int/lit16 v8, v8, 0x400

    if-eqz v8, :cond_166

    move v1, v2

    :cond_166
    invoke-virtual {v6, p1, v7, v1}, Lcom/android/server/wm/Task;->addChild(Lcom/android/server/wm/WindowContainer;ZZ)V

    .line 2372
    .end local v4    # "finishCount":[I
    .end local v5    # "clearTop":Lcom/android/server/wm/ActivityRecord;
    :cond_169
    :goto_169
    nop

    .line 2435
    :cond_16a
    :goto_16a
    return-void
.end method

.method private computeLaunchParams(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;)V
    .registers 14
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "targetTask"    # Lcom/android/server/wm/Task;

    .line 2041
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskSupervisor;->getLaunchParamsController()Lcom/android/server/wm/LaunchParamsController;

    move-result-object v1

    iget-object v0, p1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v3, v0, Landroid/content/pm/ActivityInfo;->windowLayout:Landroid/content/pm/ActivityInfo$WindowLayout;

    iget-object v6, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    iget-object v7, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    const/4 v8, 0x3

    iget-object v9, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    move-object v2, p3

    move-object v4, p1

    move-object v5, p2

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/wm/LaunchParamsController;->calculate(Lcom/android/server/wm/Task;Landroid/content/pm/ActivityInfo$WindowLayout;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/ActivityStarter$Request;ILcom/android/server/wm/LaunchParamsController$LaunchParams;)V

    .line 2043
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    invoke-virtual {v0}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->hasPreferredTaskDisplayArea()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 2044
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    iget-object v0, v0, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    goto :goto_2a

    .line 2045
    :cond_24
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v0}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    :goto_2a
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 2046
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    iget v0, v0, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mWindowingMode:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredWindowingMode:I

    .line 2047
    return-void
.end method

.method private computeLaunchingTaskFlags()V
    .registers 11

    .line 2682
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x3

    const/high16 v4, 0x10000000

    if-nez v0, :cond_e2

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    if-eqz v0, :cond_e2

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v0

    if-eqz v0, :cond_e2

    .line 2683
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    invoke-virtual {v0}, Lcom/android/server/wm/Task;->getBaseIntent()Landroid/content/Intent;

    move-result-object v0

    .line 2684
    .local v0, "baseIntent":Landroid/content/Intent;
    iget-object v5, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    invoke-virtual {v5}, Lcom/android/server/wm/Task;->getRootActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v5

    .line 2685
    .local v5, "root":Lcom/android/server/wm/ActivityRecord;
    if-eqz v0, :cond_c4

    .line 2693
    invoke-direct {p0, v3, v1}, Lcom/android/server/wm/ActivityStarter;->isLaunchModeOneOf(II)Z

    move-result v6

    if-eqz v6, :cond_91

    .line 2694
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    iget-object v7, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v7, v7, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v7}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_69

    .line 2699
    if-nez v5, :cond_3e

    goto :goto_91

    .line 2700
    :cond_3e
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-static {v1}, Landroid/app/ActivityOptions;->abort(Landroid/app/ActivityOptions;)V

    .line 2701
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Caller with mInTask "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " has root "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " but target is singleInstance/Task"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2695
    :cond_69
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-static {v1}, Landroid/app/ActivityOptions;->abort(Landroid/app/ActivityOptions;)V

    .line 2696
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trying to launch singleInstance/Task "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " into different task "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2708
    :cond_91
    :goto_91
    if-nez v5, :cond_b8

    .line 2709
    const v6, 0x18082000

    .line 2711
    .local v6, "flagsOfInterest":I
    iget v7, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const v8, -0x18082001

    and-int/2addr v7, v8

    .line 2712
    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v8

    const v9, 0x18082000

    and-int/2addr v8, v9

    or-int/2addr v7, v8

    iput v7, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2713
    iget-object v7, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    iget v8, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    invoke-virtual {v7, v8}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 2714
    iget-object v7, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    iget-object v8, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v7, v8}, Lcom/android/server/wm/Task;->setIntent(Lcom/android/server/wm/ActivityRecord;)V

    .line 2715
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 2720
    .end local v6    # "flagsOfInterest":I
    goto :goto_c3

    :cond_b8
    iget v6, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/2addr v6, v4

    if-eqz v6, :cond_c1

    .line 2721
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    goto :goto_c3

    .line 2724
    :cond_c1
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 2726
    .end local v0    # "baseIntent":Landroid/content/Intent;
    .end local v5    # "root":Lcom/android/server/wm/ActivityRecord;
    :goto_c3
    goto :goto_101

    .line 2686
    .restart local v0    # "baseIntent":Landroid/content/Intent;
    .restart local v5    # "root":Lcom/android/server/wm/ActivityRecord;
    :cond_c4
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-static {v1}, Landroid/app/ActivityOptions;->abort(Landroid/app/ActivityOptions;)V

    .line 2687
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Launching into task without base intent: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2727
    .end local v0    # "baseIntent":Landroid/content/Intent;
    .end local v5    # "root":Lcom/android/server/wm/ActivityRecord;
    :cond_e2
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    .line 2733
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isResolverOrDelegateActivity()Z

    move-result v0

    if-nez v0, :cond_f3

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-boolean v0, v0, Lcom/android/server/wm/ActivityRecord;->noDisplay:Z

    if-eqz v0, :cond_101

    :cond_f3
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_101

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    .line 2734
    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->inFreeformWindowingMode()Z

    move-result v0

    if-eqz v0, :cond_101

    .line 2735
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 2739
    :cond_101
    :goto_101
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    if-nez v0, :cond_147

    .line 2740
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-nez v0, :cond_130

    .line 2743
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/2addr v0, v4

    if-nez v0, :cond_147

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    if-nez v0, :cond_147

    .line 2744
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "startActivity called from non-Activity context; forcing Intent.FLAG_ACTIVITY_NEW_TASK for: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ActivityTaskManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2746
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    or-int/2addr v0, v4

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    goto :goto_147

    .line 2748
    :cond_130
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    iget v0, v0, Lcom/android/server/wm/ActivityRecord;->launchMode:I

    if-ne v0, v3, :cond_13c

    .line 2752
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    or-int/2addr v0, v4

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    goto :goto_147

    .line 2753
    :cond_13c
    invoke-direct {p0, v3, v1}, Lcom/android/server/wm/ActivityStarter;->isLaunchModeOneOf(II)Z

    move-result v0

    if-eqz v0, :cond_147

    .line 2756
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    or-int/2addr v0, v4

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2760
    :cond_147
    :goto_147
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/lit16 v0, v0, 0x1000

    if-eqz v0, :cond_15c

    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/2addr v0, v4

    if-eqz v0, :cond_156

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-nez v0, :cond_15c

    .line 2763
    :cond_156
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/lit16 v0, v0, -0x1001

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2765
    :cond_15c
    return-void
.end method

.method static computeResolveFilterUid(III)I
    .registers 4
    .param p0, "customCallingUid"    # I
    .param p1, "actualCallingUid"    # I
    .param p2, "filterCallingUid"    # I

    .line 1534
    const/16 v0, -0x2710

    if-eq p2, v0, :cond_6

    .line 1535
    move v0, p2

    goto :goto_b

    .line 1536
    :cond_6
    if-ltz p0, :cond_a

    move v0, p0

    goto :goto_b

    :cond_a
    move v0, p1

    .line 1534
    :goto_b
    return v0
.end method

.method private computeSuggestedLaunchDisplayArea(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;)Lcom/android/server/wm/TaskDisplayArea;
    .registers 14
    .param p1, "task"    # Lcom/android/server/wm/Task;
    .param p2, "source"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "options"    # Landroid/app/ActivityOptions;

    .line 2051
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskSupervisor;->getLaunchParamsController()Lcom/android/server/wm/LaunchParamsController;

    move-result-object v1

    iget-object v7, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    const/4 v8, 0x0

    iget-object v9, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    move-object v5, p2

    move-object v6, p3

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/wm/LaunchParamsController;->calculate(Lcom/android/server/wm/Task;Landroid/content/pm/ActivityInfo$WindowLayout;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/ActivityStarter$Request;ILcom/android/server/wm/LaunchParamsController$LaunchParams;)V

    .line 2053
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    invoke-virtual {v0}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->hasPreferredTaskDisplayArea()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 2054
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    iget-object v0, v0, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    goto :goto_26

    .line 2055
    :cond_20
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v0}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 2053
    :goto_26
    return-object v0
.end method

.method private computeTargetTask()Lcom/android/server/wm/Task;
    .registers 5

    .line 2011
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    const/4 v1, 0x0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    if-nez v0, :cond_17

    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    if-nez v0, :cond_17

    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v2, 0x10000000

    and-int/2addr v0, v2

    if-eqz v0, :cond_17

    .line 2014
    return-object v1

    .line 2015
    :cond_17
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_22

    .line 2016
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    return-object v0

    .line 2017
    :cond_22
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    if-eqz v0, :cond_3c

    .line 2019
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->isAttached()Z

    move-result v0

    if-nez v0, :cond_39

    .line 2022
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v1, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-direct {p0, v0, v1, v2, v3}, Lcom/android/server/wm/ActivityStarter;->getOrCreateRootTask(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;Landroid/app/ActivityOptions;)Lcom/android/server/wm/Task;

    .line 2024
    :cond_39
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    return-object v0

    .line 2026
    :cond_3c
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v2, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-direct {p0, v0, v2, v1, v3}, Lcom/android/server/wm/ActivityStarter;->getOrCreateRootTask(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;Landroid/app/ActivityOptions;)Lcom/android/server/wm/Task;

    move-result-object v0

    .line 2028
    .local v0, "rootTask":Lcom/android/server/wm/Task;
    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 2029
    .local v2, "top":Lcom/android/server/wm/ActivityRecord;
    if-eqz v2, :cond_51

    .line 2030
    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    return-object v1

    .line 2033
    :cond_51
    const-string v3, "computeTargetTask"

    invoke-virtual {v0, v3}, Lcom/android/server/wm/Task;->removeIfPossible(Ljava/lang/String;)V

    .line 2036
    .end local v0    # "rootTask":Lcom/android/server/wm/Task;
    .end local v2    # "top":Lcom/android/server/wm/ActivityRecord;
    return-object v1
.end method

.method private createLaunchIntent(Landroid/content/pm/AuxiliaryResolveInfo;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;I)Landroid/content/Intent;
    .registers 32
    .param p1, "auxiliaryResponse"    # Landroid/content/pm/AuxiliaryResolveInfo;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "originalIntent"    # Landroid/content/Intent;
    .param p3, "callingPackage"    # Ljava/lang/String;
    .param p4, "callingFeatureId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "verificationBundle"    # Landroid/os/Bundle;
    .param p6, "resolvedType"    # Ljava/lang/String;
    .param p7, "userId"    # I
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1453
    move-object/from16 v9, p1

    if-eqz v9, :cond_2c

    iget-boolean v0, v9, Landroid/content/pm/AuxiliaryResolveInfo;->needsPhaseTwo:Z

    if-eqz v0, :cond_2c

    .line 1455
    move-object/from16 v10, p0

    iget-object v0, v10, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManagerInternalLocked()Landroid/content/pm/PackageManagerInternal;

    move-result-object v11

    .line 1456
    .local v11, "packageManager":Landroid/content/pm/PackageManagerInternal;
    move-object/from16 v15, p3

    move/from16 v14, p7

    invoke-virtual {v11, v15, v14}, Landroid/content/pm/PackageManagerInternal;->isInstantApp(Ljava/lang/String;I)Z

    move-result v12

    .line 1457
    .local v12, "isRequesterInstantApp":Z
    move-object v0, v11

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p6

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    move v6, v12

    move-object/from16 v7, p5

    move/from16 v8, p7

    invoke-virtual/range {v0 .. v8}, Landroid/content/pm/PackageManagerInternal;->requestInstantAppResolutionPhaseTwo(Landroid/content/pm/AuxiliaryResolveInfo;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLandroid/os/Bundle;I)V

    goto :goto_32

    .line 1453
    .end local v11    # "packageManager":Landroid/content/pm/PackageManagerInternal;
    .end local v12    # "isRequesterInstantApp":Z
    :cond_2c
    move-object/from16 v10, p0

    move-object/from16 v15, p3

    move/from16 v14, p7

    .line 1461
    :goto_32
    nop

    .line 1463
    invoke-static/range {p2 .. p2}, Lcom/android/server/pm/InstantAppResolver;->sanitizeIntent(Landroid/content/Intent;)Landroid/content/Intent;

    move-result-object v13

    .line 1464
    const/4 v0, 0x0

    if-nez v9, :cond_3c

    move-object v1, v0

    goto :goto_3e

    :cond_3c
    iget-object v1, v9, Landroid/content/pm/AuxiliaryResolveInfo;->failureIntent:Landroid/content/Intent;

    .line 1470
    :goto_3e
    if-nez v9, :cond_43

    move-object/from16 v20, v0

    goto :goto_47

    :cond_43
    iget-object v2, v9, Landroid/content/pm/AuxiliaryResolveInfo;->installFailureActivity:Landroid/content/ComponentName;

    move-object/from16 v20, v2

    .line 1471
    :goto_47
    if-nez v9, :cond_4c

    move-object/from16 v21, v0

    goto :goto_50

    :cond_4c
    iget-object v2, v9, Landroid/content/pm/AuxiliaryResolveInfo;->token:Ljava/lang/String;

    move-object/from16 v21, v2

    :goto_50
    if-eqz v9, :cond_5a

    iget-boolean v2, v9, Landroid/content/pm/AuxiliaryResolveInfo;->needsPhaseTwo:Z

    if-eqz v2, :cond_5a

    const/4 v2, 0x1

    :goto_57
    move/from16 v22, v2

    goto :goto_5c

    :cond_5a
    const/4 v2, 0x0

    goto :goto_57

    .line 1473
    :goto_5c
    if-nez v9, :cond_61

    :goto_5e
    move-object/from16 v23, v0

    goto :goto_64

    :cond_61
    iget-object v0, v9, Landroid/content/pm/AuxiliaryResolveInfo;->filters:Ljava/util/List;

    goto :goto_5e

    .line 1461
    :goto_64
    move-object/from16 v12, p2

    move-object v14, v1

    move-object/from16 v15, p3

    move-object/from16 v16, p4

    move-object/from16 v17, p5

    move-object/from16 v18, p6

    move/from16 v19, p7

    invoke-static/range {v12 .. v23}, Lcom/android/server/pm/InstantAppResolver;->buildEphemeralInstallerIntent(Landroid/content/Intent;Landroid/content/Intent;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;ILandroid/content/ComponentName;Ljava/lang/String;ZLjava/util/List;)Landroid/content/Intent;

    move-result-object v0

    return-object v0
.end method

.method private deliverNewIntent(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/uri/NeededUriGrants;)V
    .registers 13
    .param p1, "activity"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "intentGrants"    # Lcom/android/server/uri/NeededUriGrants;

    .line 2999
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mIntentDelivered:Z

    if-eqz v0, :cond_5

    .line 3000
    return-void

    .line 3003
    :cond_5
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    const/16 v1, 0x7533

    invoke-virtual {p1, v1, v0}, Lcom/android/server/wm/ActivityRecord;->logStartActivity(ILcom/android/server/wm/Task;)V

    .line 3004
    iget v3, p0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v4, v0, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v6, v0, Lcom/android/server/wm/ActivityRecord;->launchedFromPackage:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-boolean v7, v0, Lcom/android/server/wm/ActivityRecord;->mShareIdentity:Z

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v8, v0, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 3007
    invoke-static {v0}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v9

    .line 3004
    move-object v2, p1

    move-object v5, p2

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/wm/ActivityRecord;->deliverNewIntentLocked(ILandroid/content/Intent;Lcom/android/server/uri/NeededUriGrants;Ljava/lang/String;ZII)V

    .line 3008
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mIntentDelivered:Z

    .line 3009
    return-void
.end method

.method private deliverToCurrentTopIfNeeded(Lcom/android/server/wm/Task;Lcom/android/server/uri/NeededUriGrants;)I
    .registers 15
    .param p1, "topRootTask"    # Lcom/android/server/wm/Task;
    .param p2, "intentGrants"    # Lcom/android/server/uri/NeededUriGrants;

    .line 2261
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mNotTop:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {p1, v0}, Lcom/android/server/wm/Task;->topRunningNonDelayedActivityLocked(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 2262
    .local v0, "top":Lcom/android/server/wm/ActivityRecord;
    const/4 v1, 0x0

    const/4 v2, 0x1

    nop

    if-eqz v0, :cond_40

    iget-object v3, v0, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v4, v4, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    .line 2263
    invoke-virtual {v3, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    iget v3, v0, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v4, v4, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    if-ne v3, v4, :cond_40

    .line 2265
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->attachedToProcess()Z

    move-result v3

    if-eqz v3, :cond_40

    iget v3, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v4, 0x20000000

    and-int/2addr v3, v4

    if-nez v3, :cond_30

    iget v3, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-ne v2, v3, :cond_40

    .line 2271
    :cond_30
    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v3

    if-eqz v3, :cond_3e

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    if-ne v3, v4, :cond_40

    :cond_3e
    move v3, v2

    goto :goto_41

    :cond_40
    move v3, v1

    :goto_41
    nop

    .line 2272
    .local v3, "dontStart":Z
    if-nez v3, :cond_45

    .line 2273
    return v1

    .line 2277
    :cond_45
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->clearLastPausedActivity()V

    .line 2278
    iget-boolean v1, p0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    if-eqz v1, :cond_55

    .line 2279
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v1}, Lcom/android/server/wm/RootWindowContainer;->resumeFocusedTasksTopActivities()Z

    .line 2281
    :cond_55
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-static {v1}, Landroid/app/ActivityOptions;->abort(Landroid/app/ActivityOptions;)V

    .line 2282
    iget v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartFlags:I

    and-int/2addr v1, v2

    if-eqz v1, :cond_60

    .line 2285
    return v2

    .line 2288
    :cond_60
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    if-eqz v1, :cond_7f

    .line 2289
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v4, v1, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v6, v1, Lcom/android/server/wm/ActivityRecord;->resultWho:Ljava/lang/String;

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v7, v1, Lcom/android/server/wm/ActivityRecord;->requestCode:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v5, -0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v11}, Lcom/android/server/wm/ActivityRecord;->sendResult(ILjava/lang/String;IILandroid/content/Intent;Landroid/os/IBinder;Lcom/android/server/uri/NeededUriGrants;)V

    .line 2292
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    .line 2295
    :cond_7f
    invoke-direct {p0, v0, p2}, Lcom/android/server/wm/ActivityStarter;->deliverNewIntent(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/uri/NeededUriGrants;)V

    .line 2299
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    iget v4, v4, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mWindowingMode:I

    iget-object v5, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v1, v2, v4, v5, p1}, Lcom/android/server/wm/ActivityTaskSupervisor;->handleNonResizableTaskIfNeeded(Lcom/android/server/wm/Task;ILcom/android/server/wm/TaskDisplayArea;Lcom/android/server/wm/Task;)V

    .line 2302
    const/4 v1, 0x3

    return v1
.end method

.method private executeRequest(Lcom/android/server/wm/ActivityStarter$Request;)I
    .registers 72
    .param p1, "request"    # Lcom/android/server/wm/ActivityStarter$Request;

    .line 938
    move-object/from16 v15, p0

    move-object/from16 v14, p1

    iget-object v0, v14, Lcom/android/server/wm/ActivityStarter$Request;->reason:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_80c

    .line 941
    iget-object v0, v14, Lcom/android/server/wm/ActivityStarter$Request;->reason:Ljava/lang/String;

    iput-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mLastStartReason:Ljava/lang/String;

    .line 942
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, v15, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityTimeMs:J

    .line 944
    iget-object v13, v15, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 945
    .local v13, "previousStart":Lcom/android/server/wm/ActivityRecord;
    iget-object v12, v14, Lcom/android/server/wm/ActivityStarter$Request;->caller:Landroid/app/IApplicationThread;

    .line 946
    .local v12, "caller":Landroid/app/IApplicationThread;
    iget-object v7, v14, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    .line 947
    .local v7, "intent":Landroid/content/Intent;
    iget-object v8, v14, Lcom/android/server/wm/ActivityStarter$Request;->intentGrants:Lcom/android/server/uri/NeededUriGrants;

    .line 948
    .local v8, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    iget-object v9, v14, Lcom/android/server/wm/ActivityStarter$Request;->resolvedType:Ljava/lang/String;

    .line 949
    .local v9, "resolvedType":Ljava/lang/String;
    iget-object v10, v14, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 950
    .local v10, "aInfo":Landroid/content/pm/ActivityInfo;
    iget-object v11, v14, Lcom/android/server/wm/ActivityStarter$Request;->resolveInfo:Landroid/content/pm/ResolveInfo;

    .line 951
    .local v11, "rInfo":Landroid/content/pm/ResolveInfo;
    iget-object v5, v14, Lcom/android/server/wm/ActivityStarter$Request;->voiceSession:Landroid/service/voice/IVoiceInteractionSession;

    .line 952
    .local v5, "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    iget-object v4, v14, Lcom/android/server/wm/ActivityStarter$Request;->resultTo:Landroid/os/IBinder;

    .line 953
    .local v4, "resultTo":Landroid/os/IBinder;
    iget-object v0, v14, Lcom/android/server/wm/ActivityStarter$Request;->resultWho:Ljava/lang/String;

    .line 954
    .local v0, "resultWho":Ljava/lang/String;
    iget v1, v14, Lcom/android/server/wm/ActivityStarter$Request;->requestCode:I

    .line 955
    .local v1, "requestCode":I
    iget v2, v14, Lcom/android/server/wm/ActivityStarter$Request;->callingPid:I

    .line 956
    .local v2, "callingPid":I
    iget v3, v14, Lcom/android/server/wm/ActivityStarter$Request;->callingUid:I

    .line 957
    .local v3, "callingUid":I
    iget-object v6, v14, Lcom/android/server/wm/ActivityStarter$Request;->callingPackage:Ljava/lang/String;

    .line 958
    .local v6, "callingPackage":Ljava/lang/String;
    move-object/from16 v16, v0

    .end local v0    # "resultWho":Ljava/lang/String;
    .local v16, "resultWho":Ljava/lang/String;
    iget-object v0, v14, Lcom/android/server/wm/ActivityStarter$Request;->callingFeatureId:Ljava/lang/String;

    .line 959
    .local v0, "callingFeatureId":Ljava/lang/String;
    move-object/from16 v33, v13

    .end local v13    # "previousStart":Lcom/android/server/wm/ActivityRecord;
    .local v33, "previousStart":Lcom/android/server/wm/ActivityRecord;
    iget v13, v14, Lcom/android/server/wm/ActivityStarter$Request;->realCallingPid:I

    .line 960
    .local v13, "realCallingPid":I
    move-object/from16 v34, v8

    .end local v8    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .local v34, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    iget v8, v14, Lcom/android/server/wm/ActivityStarter$Request;->realCallingUid:I

    .line 961
    .local v8, "realCallingUid":I
    move-object/from16 v35, v11

    .end local v11    # "rInfo":Landroid/content/pm/ResolveInfo;
    .local v35, "rInfo":Landroid/content/pm/ResolveInfo;
    iget v11, v14, Lcom/android/server/wm/ActivityStarter$Request;->startFlags:I

    .line 962
    .local v11, "startFlags":I
    move/from16 v36, v11

    .end local v11    # "startFlags":I
    .local v36, "startFlags":I
    iget-object v11, v14, Lcom/android/server/wm/ActivityStarter$Request;->activityOptions:Lcom/android/server/wm/SafeActivityOptions;

    .line 963
    .local v11, "options":Lcom/android/server/wm/SafeActivityOptions;
    move/from16 v37, v13

    .end local v13    # "realCallingPid":I
    .local v37, "realCallingPid":I
    iget-object v13, v14, Lcom/android/server/wm/ActivityStarter$Request;->inTask:Lcom/android/server/wm/Task;

    .line 964
    .local v13, "inTask":Lcom/android/server/wm/Task;
    move/from16 v17, v3

    .end local v3    # "callingUid":I
    .local v17, "callingUid":I
    iget-object v3, v14, Lcom/android/server/wm/ActivityStarter$Request;->inTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 966
    .local v3, "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    const/16 v18, 0x0

    .line 969
    .local v18, "err":I
    move-object/from16 v38, v3

    .end local v3    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .local v38, "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    if-eqz v11, :cond_59

    invoke-virtual {v11}, Lcom/android/server/wm/SafeActivityOptions;->popAppVerificationBundle()Landroid/os/Bundle;

    move-result-object v19

    goto :goto_5b

    :cond_59
    const/16 v19, 0x0

    :goto_5b
    move-object/from16 v20, v6

    .end local v6    # "callingPackage":Ljava/lang/String;
    .local v20, "callingPackage":Ljava/lang/String;
    move-object/from16 v6, v19

    .line 971
    .local v6, "verificationBundle":Landroid/os/Bundle;
    const/16 v19, 0x0

    .line 972
    .local v19, "callerApp":Lcom/android/server/wm/WindowProcessController;
    const-string v3, "ActivityTaskManager"

    if-eqz v12, :cond_b5

    .line 973
    move-object/from16 v21, v0

    .end local v0    # "callingFeatureId":Ljava/lang/String;
    .local v21, "callingFeatureId":Ljava/lang/String;
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0, v12}, Lcom/android/server/wm/ActivityTaskManagerService;->getProcessController(Landroid/app/IApplicationThread;)Lcom/android/server/wm/WindowProcessController;

    move-result-object v0

    .line 974
    .end local v19    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v0, "callerApp":Lcom/android/server/wm/WindowProcessController;
    if-eqz v0, :cond_80

    .line 975
    invoke-virtual {v0}, Lcom/android/server/wm/WindowProcessController;->getPid()I

    move-result v2

    .line 976
    move/from16 v19, v2

    .end local v2    # "callingPid":I
    .local v19, "callingPid":I
    iget-object v2, v0, Lcom/android/server/wm/WindowProcessController;->mInfo:Landroid/content/pm/ApplicationInfo;

    iget v2, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    move-object/from16 v40, v6

    move/from16 v41, v19

    move v6, v2

    move-object v2, v0

    .end local v17    # "callingUid":I
    .local v2, "callingUid":I
    goto :goto_bf

    .line 978
    .end local v19    # "callingPid":I
    .local v2, "callingPid":I
    .restart local v17    # "callingUid":I
    :cond_80
    move-object/from16 v19, v0

    .end local v0    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v19, "callerApp":Lcom/android/server/wm/WindowProcessController;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v40, v6

    .end local v6    # "verificationBundle":Landroid/os/Bundle;
    .local v40, "verificationBundle":Landroid/os/Bundle;
    const-string v6, "Unable to find app for caller "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " (pid="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ") when starting: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 979
    invoke-virtual {v7}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 978
    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 980
    const/16 v18, -0x5e

    move/from16 v41, v2

    move/from16 v6, v17

    move-object/from16 v2, v19

    goto :goto_bf

    .line 972
    .end local v21    # "callingFeatureId":Ljava/lang/String;
    .end local v40    # "verificationBundle":Landroid/os/Bundle;
    .local v0, "callingFeatureId":Ljava/lang/String;
    .restart local v6    # "verificationBundle":Landroid/os/Bundle;
    :cond_b5
    move-object/from16 v21, v0

    move-object/from16 v40, v6

    .end local v0    # "callingFeatureId":Ljava/lang/String;
    .end local v6    # "verificationBundle":Landroid/os/Bundle;
    .restart local v21    # "callingFeatureId":Ljava/lang/String;
    .restart local v40    # "verificationBundle":Landroid/os/Bundle;
    move/from16 v41, v2

    move/from16 v6, v17

    move-object/from16 v2, v19

    .line 984
    .end local v17    # "callingUid":I
    .end local v19    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v2, "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v6, "callingUid":I
    .local v41, "callingPid":I
    :goto_bf
    move-object/from16 v42, v12

    .end local v12    # "caller":Landroid/app/IApplicationThread;
    .local v42, "caller":Landroid/app/IApplicationThread;
    if-eqz v10, :cond_d0

    iget-object v0, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    if-eqz v0, :cond_d0

    .line 985
    iget-object v0, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-static {v0}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    goto :goto_d1

    :cond_d0
    const/4 v0, 0x0

    :goto_d1
    move/from16 v56, v0

    .line 986
    .local v56, "userId":I
    if-eqz v10, :cond_d8

    iget v0, v10, Landroid/content/pm/ActivityInfo;->launchMode:I

    goto :goto_d9

    :cond_d8
    const/4 v0, 0x0

    :goto_d9
    move/from16 v57, v0

    .line 987
    .local v57, "launchMode":I
    const-string v12, ")"

    move-object/from16 v17, v2

    .end local v2    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v17, "callerApp":Lcom/android/server/wm/WindowProcessController;
    const-string v2, " {"

    move-object/from16 v43, v13

    .end local v13    # "inTask":Lcom/android/server/wm/Task;
    .local v43, "inTask":Lcom/android/server/wm/Task;
    const-string v13, "START u"

    move-object/from16 v44, v5

    .end local v5    # "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    .local v44, "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    if-nez v18, :cond_12c

    .line 988
    iget-object v0, v14, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v5, v56

    .end local v56    # "userId":I
    .local v5, "userId":I
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 989
    move-object/from16 v46, v2

    move-object/from16 v47, v3

    move-object/from16 v56, v13

    const/4 v2, 0x0

    const/4 v13, 0x1

    invoke-virtual {v7, v13, v13, v13, v2}, Landroid/content/Intent;->toShortString(ZZZZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 990
    const-string v2, "} with "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {v57 .. v57}, Landroid/content/pm/ActivityInfo;->launchModeToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 991
    const-string v2, " from uid "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 992
    if-eq v6, v8, :cond_134

    const/4 v0, -0x1

    if-eq v8, v0, :cond_134

    .line 994
    iget-object v0, v14, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    const-string v2, " (realCallingUid="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_134

    .line 987
    .end local v5    # "userId":I
    .restart local v56    # "userId":I
    :cond_12c
    move-object/from16 v46, v2

    move-object/from16 v47, v3

    move/from16 v5, v56

    move-object/from16 v56, v13

    .line 998
    .end local v56    # "userId":I
    .restart local v5    # "userId":I
    :cond_134
    :goto_134
    const/4 v0, 0x0

    .line 999
    .local v0, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    const/4 v2, 0x0

    .line 1000
    .local v2, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    if-eqz v4, :cond_172

    .line 1001
    invoke-static {v4}, Lcom/android/server/wm/ActivityRecord;->isInAnyTask(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 1002
    sget-boolean v3, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_RESULTS:Z

    if-eqz v3, :cond_161

    .line 1003
    sget-object v3, Lcom/android/server/wm/ActivityStarter;->TAG_RESULTS:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v19, v2

    .end local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .local v19, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    const-string v2, "Will send result to "

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_163

    .line 1002
    .end local v19    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    :cond_161
    move-object/from16 v19, v2

    .line 1005
    .end local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v19    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    :goto_163
    if-eqz v0, :cond_16e

    .line 1006
    if-ltz v1, :cond_16e

    iget-boolean v2, v0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    if-nez v2, :cond_16e

    .line 1007
    move-object v2, v0

    move-object v13, v0

    .end local v19    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    goto :goto_175

    .line 1012
    .end local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v19    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    :cond_16e
    move-object v13, v0

    move-object/from16 v2, v19

    goto :goto_175

    .line 1000
    .end local v19    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    :cond_172
    move-object/from16 v19, v2

    .end local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v19    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    move-object v13, v0

    .line 1012
    .end local v0    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v19    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .local v13, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    :goto_175
    invoke-virtual {v7}, Landroid/content/Intent;->getFlags()I

    move-result v58

    .line 1013
    .local v58, "launchFlags":I
    const/high16 v0, 0x2000000

    and-int v0, v58, v0

    if-eqz v0, :cond_1ee

    if-eqz v13, :cond_1ee

    .line 1016
    if-ltz v1, :cond_189

    .line 1017
    invoke-static {v11}, Lcom/android/server/wm/SafeActivityOptions;->abort(Lcom/android/server/wm/SafeActivityOptions;)V

    .line 1018
    const/16 v0, -0x5d

    return v0

    .line 1020
    :cond_189
    iget-object v0, v13, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    .line 1021
    .end local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .local v0, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    if-eqz v0, :cond_196

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isInRootTaskLocked()Z

    move-result v2

    if-nez v2, :cond_196

    .line 1022
    const/4 v0, 0x0

    move-object v2, v0

    goto :goto_197

    .line 1024
    :cond_196
    move-object v2, v0

    .end local v0    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    :goto_197
    iget-object v0, v13, Lcom/android/server/wm/ActivityRecord;->resultWho:Ljava/lang/String;

    .line 1025
    .end local v16    # "resultWho":Ljava/lang/String;
    .local v0, "resultWho":Ljava/lang/String;
    iget v1, v13, Lcom/android/server/wm/ActivityRecord;->requestCode:I

    .line 1026
    const/4 v3, 0x0

    iput-object v3, v13, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    .line 1027
    if-eqz v2, :cond_1a3

    .line 1028
    invoke-virtual {v2, v13, v0, v1}, Lcom/android/server/wm/ActivityRecord;->removeResultsLocked(Lcom/android/server/wm/ActivityRecord;Ljava/lang/String;I)V

    .line 1030
    :cond_1a3
    iget v3, v13, Lcom/android/server/wm/ActivityRecord;->launchedFromUid:I

    if-ne v3, v6, :cond_1dd

    .line 1039
    iget-object v3, v13, Lcom/android/server/wm/ActivityRecord;->launchedFromPackage:Ljava/lang/String;

    .line 1040
    .local v3, "launchedFromPackage":Ljava/lang/String;
    if-eqz v3, :cond_1d4

    .line 1041
    move-object/from16 v16, v0

    .end local v0    # "resultWho":Ljava/lang/String;
    .restart local v16    # "resultWho":Ljava/lang/String;
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 1042
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManagerInternalLocked()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    .line 1043
    .local v0, "pmInternal":Landroid/content/pm/PackageManagerInternal;
    nop

    .line 1045
    move/from16 v19, v1

    .end local v1    # "requestCode":I
    .local v19, "requestCode":I
    invoke-static {v6}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 1043
    move-object/from16 v59, v11

    move-object/from16 v48, v12

    .end local v11    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v59, "options":Lcom/android/server/wm/SafeActivityOptions;
    const-wide/16 v11, 0x0

    invoke-virtual {v0, v3, v11, v12, v1}, Landroid/content/pm/PackageManagerInternal;->getPackageUid(Ljava/lang/String;JI)I

    move-result v1

    .line 1048
    .local v1, "packageUid":I
    invoke-static {v1, v6}, Landroid/os/UserHandle;->isSameApp(II)Z

    move-result v11

    if-eqz v11, :cond_1e5

    .line 1049
    move-object v11, v3

    .line 1050
    .end local v20    # "callingPackage":Ljava/lang/String;
    .local v11, "callingPackage":Ljava/lang/String;
    iget-object v12, v13, Lcom/android/server/wm/ActivityRecord;->launchedFromFeatureId:Ljava/lang/String;

    move-object v1, v11

    move-object v11, v12

    move-object/from16 v12, v16

    move/from16 v3, v19

    .end local v21    # "callingFeatureId":Ljava/lang/String;
    .local v12, "callingFeatureId":Ljava/lang/String;
    goto :goto_1f9

    .line 1040
    .end local v12    # "callingFeatureId":Ljava/lang/String;
    .end local v16    # "resultWho":Ljava/lang/String;
    .end local v19    # "requestCode":I
    .end local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v0, "resultWho":Ljava/lang/String;
    .local v1, "requestCode":I
    .local v11, "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v20    # "callingPackage":Ljava/lang/String;
    .restart local v21    # "callingFeatureId":Ljava/lang/String;
    :cond_1d4
    move-object/from16 v16, v0

    move/from16 v19, v1

    move-object/from16 v59, v11

    move-object/from16 v48, v12

    .end local v0    # "resultWho":Ljava/lang/String;
    .end local v1    # "requestCode":I
    .end local v11    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v16    # "resultWho":Ljava/lang/String;
    .restart local v19    # "requestCode":I
    .restart local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    goto :goto_1e5

    .line 1030
    .end local v3    # "launchedFromPackage":Ljava/lang/String;
    .end local v16    # "resultWho":Ljava/lang/String;
    .end local v19    # "requestCode":I
    .end local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v0    # "resultWho":Ljava/lang/String;
    .restart local v1    # "requestCode":I
    .restart local v11    # "options":Lcom/android/server/wm/SafeActivityOptions;
    :cond_1dd
    move-object/from16 v16, v0

    move/from16 v19, v1

    move-object/from16 v59, v11

    move-object/from16 v48, v12

    .line 1056
    .end local v0    # "resultWho":Ljava/lang/String;
    .end local v1    # "requestCode":I
    .end local v11    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v16    # "resultWho":Ljava/lang/String;
    .restart local v19    # "requestCode":I
    .restart local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    :cond_1e5
    :goto_1e5
    move-object/from16 v12, v16

    move/from16 v3, v19

    move-object/from16 v1, v20

    move-object/from16 v11, v21

    goto :goto_1f9

    .line 1013
    .end local v19    # "requestCode":I
    .end local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v1    # "requestCode":I
    .restart local v11    # "options":Lcom/android/server/wm/SafeActivityOptions;
    :cond_1ee
    move-object/from16 v59, v11

    move-object/from16 v48, v12

    .line 1056
    .end local v11    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    move v3, v1

    move-object/from16 v12, v16

    move-object/from16 v1, v20

    move-object/from16 v11, v21

    .end local v16    # "resultWho":Ljava/lang/String;
    .end local v20    # "callingPackage":Ljava/lang/String;
    .end local v21    # "callingFeatureId":Ljava/lang/String;
    .local v1, "callingPackage":Ljava/lang/String;
    .local v3, "requestCode":I
    .local v11, "callingFeatureId":Ljava/lang/String;
    .local v12, "resultWho":Ljava/lang/String;
    :goto_1f9
    if-nez v18, :cond_203

    invoke-virtual {v7}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-nez v0, :cond_203

    .line 1059
    const/16 v18, -0x5b

    .line 1062
    :cond_203
    if-nez v18, :cond_231

    if-nez v10, :cond_231

    .line 1064
    const/16 v18, -0x5c

    .line 1066
    invoke-static {}, Lcom/android/server/pm/PackageArchiver;->isArchivingEnabled()Z

    move-result v0

    if-eqz v0, :cond_22e

    .line 1067
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 1068
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManagerInternalLocked()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    .line 1069
    invoke-virtual {v0}, Landroid/content/pm/PackageManagerInternal;->getPackageArchiver()Lcom/android/server/pm/PackageArchiver;

    move-result-object v0

    .line 1070
    .local v0, "packageArchiver":Lcom/android/server/pm/PackageArchiver;
    move-object/from16 v16, v4

    .end local v4    # "resultTo":Landroid/os/IBinder;
    .local v16, "resultTo":Landroid/os/IBinder;
    iget-object v4, v15, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v4, v4, Lcom/android/server/wm/ActivityStarter$Request;->userId:I

    invoke-virtual {v0, v7, v4}, Lcom/android/server/pm/PackageArchiver;->isIntentResolvedToArchivedApp(Landroid/content/Intent;I)Z

    move-result v4

    if-eqz v4, :cond_233

    .line 1071
    iget-object v4, v15, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v4, v4, Lcom/android/server/wm/ActivityStarter$Request;->userId:I

    .line 1072
    invoke-virtual {v0, v7, v1, v4, v8}, Lcom/android/server/pm/PackageArchiver;->requestUnarchiveOnActivityStart(Landroid/content/Intent;Ljava/lang/String;II)I

    move-result v18

    goto :goto_233

    .line 1066
    .end local v0    # "packageArchiver":Lcom/android/server/pm/PackageArchiver;
    .end local v16    # "resultTo":Landroid/os/IBinder;
    .restart local v4    # "resultTo":Landroid/os/IBinder;
    :cond_22e
    move-object/from16 v16, v4

    .end local v4    # "resultTo":Landroid/os/IBinder;
    .restart local v16    # "resultTo":Landroid/os/IBinder;
    goto :goto_233

    .line 1062
    .end local v16    # "resultTo":Landroid/os/IBinder;
    .restart local v4    # "resultTo":Landroid/os/IBinder;
    :cond_231
    move-object/from16 v16, v4

    .line 1078
    .end local v4    # "resultTo":Landroid/os/IBinder;
    .restart local v16    # "resultTo":Landroid/os/IBinder;
    :cond_233
    :goto_233
    const-string v4, "Failure checking voice capabilities"

    if-nez v18, :cond_2a0

    if-eqz v13, :cond_2a0

    .line 1079
    invoke-virtual {v13}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    iget-object v0, v0, Lcom/android/server/wm/Task;->voiceSession:Landroid/service/voice/IVoiceInteractionSession;

    if-eqz v0, :cond_29b

    .line 1084
    const/high16 v0, 0x10000000

    and-int v0, v58, v0

    if-nez v0, :cond_296

    iget-object v0, v13, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v0, v0, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    move-object/from16 v60, v13

    .end local v13    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .local v60, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    iget-object v13, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v13, v13, Landroid/content/pm/ApplicationInfo;->uid:I

    if-eq v0, v13, :cond_293

    .line 1087
    :try_start_255
    const-string v0, "android.intent.category.VOICE"

    invoke-virtual {v7, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1088
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    .line 1089
    invoke-virtual {v7}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v13

    .line 1088
    invoke-interface {v0, v13, v7, v9, v5}, Landroid/content/pm/IPackageManager;->activitySupportsIntentAsUser(Landroid/content/ComponentName;Landroid/content/Intent;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_289

    .line 1090
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Activity being started in current voice task does not support voice: "

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_27b
    .catch Landroid/os/RemoteException; {:try_start_255 .. :try_end_27b} :catch_285

    move-object/from16 v13, v47

    :try_start_27d
    invoke-static {v13, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_280
    .catch Landroid/os/RemoteException; {:try_start_27d .. :try_end_280} :catch_283

    .line 1092
    const/16 v18, -0x61

    goto :goto_28b

    .line 1094
    :catch_283
    move-exception v0

    goto :goto_28c

    :catch_285
    move-exception v0

    move-object/from16 v13, v47

    goto :goto_28c

    .line 1088
    :cond_289
    move-object/from16 v13, v47

    .line 1097
    :goto_28b
    goto :goto_2a4

    .line 1094
    :goto_28c
    nop

    .line 1095
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {v13, v4, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1096
    const/16 v18, -0x61

    goto :goto_2a4

    .line 1084
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_293
    move-object/from16 v13, v47

    goto :goto_2a4

    .end local v60    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v13    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    :cond_296
    move-object/from16 v60, v13

    move-object/from16 v13, v47

    .end local v13    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v60    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    goto :goto_2a4

    .line 1079
    .end local v60    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v13    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    :cond_29b
    move-object/from16 v60, v13

    move-object/from16 v13, v47

    .end local v13    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v60    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    goto :goto_2a4

    .line 1078
    .end local v60    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v13    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    :cond_2a0
    move-object/from16 v60, v13

    move-object/from16 v13, v47

    .line 1101
    .end local v13    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v60    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    :goto_2a4
    if-nez v18, :cond_2e2

    if-eqz v44, :cond_2e2

    .line 1105
    :try_start_2a8
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0
    :try_end_2ae
    .catch Landroid/os/RemoteException; {:try_start_2a8 .. :try_end_2ae} :catch_2d6

    .line 1106
    move/from16 v61, v8

    .end local v8    # "realCallingUid":I
    .local v61, "realCallingUid":I
    :try_start_2b0
    invoke-virtual {v7}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v8

    .line 1105
    invoke-interface {v0, v8, v7, v9, v5}, Landroid/content/pm/IPackageManager;->activitySupportsIntentAsUser(Landroid/content/ComponentName;Landroid/content/Intent;Ljava/lang/String;I)Z

    move-result v0

    if-nez v0, :cond_2d3

    .line 1107
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Activity being started in new voice task does not support: "

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2ce
    .catch Landroid/os/RemoteException; {:try_start_2b0 .. :try_end_2ce} :catch_2d1

    .line 1109
    const/16 v18, -0x61

    goto :goto_2d3

    .line 1111
    :catch_2d1
    move-exception v0

    goto :goto_2d9

    .line 1114
    :cond_2d3
    :goto_2d3
    move/from16 v8, v18

    goto :goto_2e6

    .line 1111
    .end local v61    # "realCallingUid":I
    .restart local v8    # "realCallingUid":I
    :catch_2d6
    move-exception v0

    move/from16 v61, v8

    .end local v8    # "realCallingUid":I
    .restart local v61    # "realCallingUid":I
    :goto_2d9
    nop

    .line 1112
    .restart local v0    # "e":Landroid/os/RemoteException;
    invoke-static {v13, v4, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1113
    const/16 v18, -0x61

    move/from16 v8, v18

    goto :goto_2e6

    .line 1101
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v61    # "realCallingUid":I
    .restart local v8    # "realCallingUid":I
    :cond_2e2
    move/from16 v61, v8

    .line 1117
    .end local v8    # "realCallingUid":I
    .restart local v61    # "realCallingUid":I
    move/from16 v8, v18

    .end local v18    # "err":I
    .local v8, "err":I
    :goto_2e6
    if-nez v2, :cond_2eb

    .line 1118
    const/16 v32, 0x0

    goto :goto_2f1

    :cond_2eb
    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v0

    move-object/from16 v32, v0

    .line 1120
    .local v32, "resultRootTask":Lcom/android/server/wm/Task;
    :goto_2f1
    const/16 v47, 0x66

    if-eqz v8, :cond_34e

    .line 1121
    if-eqz v2, :cond_30a

    .line 1122
    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v21, -0x1

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v20, v2

    move-object/from16 v22, v12

    move/from16 v23, v3

    invoke-virtual/range {v20 .. v27}, Lcom/android/server/wm/ActivityRecord;->sendResult(ILjava/lang/String;IILandroid/content/Intent;Landroid/os/IBinder;Lcom/android/server/uri/NeededUriGrants;)V

    .line 1125
    :cond_30a
    invoke-static/range {v59 .. v59}, Lcom/android/server/wm/SafeActivityOptions;->abort(Lcom/android/server/wm/SafeActivityOptions;)V

    .line 1127
    invoke-virtual {v7}, Landroid/content/Intent;->isWebIntent()Z

    move-result v0

    const/16 v4, -0x5b

    if-eqz v0, :cond_31d

    .line 1128
    invoke-virtual {v7}, Landroid/content/Intent;->getFlags()I

    move-result v0

    and-int/lit16 v0, v0, 0x400

    if-nez v0, :cond_335

    :cond_31d
    if-ne v8, v4, :cond_335

    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    .line 1131
    invoke-static {v6}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v13

    .line 1130
    invoke-static {v0, v13}, Lcom/motorola/internal/security/MotoSecurityUtils;->isVaultProfileUserId(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_335

    .line 1132
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, v7}, Lcom/motorola/internal/security/MotoSecurityUtils;->handleFailedActivityStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 1133
    return v47

    .line 1137
    :cond_335
    if-ne v8, v4, :cond_34d

    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    .line 1138
    invoke-static {v6}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v4

    .line 1137
    invoke-static {v0, v4}, Lcom/motorola/internal/security/MotoSecurityUtils;->isVaultProfileUserId(Landroid/content/Context;I)Z

    move-result v0

    if-eqz v0, :cond_34d

    .line 1139
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-static {v0, v7}, Lcom/motorola/internal/security/MotoSecurityUtils;->handleFailedActivityStart(Landroid/content/Context;Landroid/content/Intent;)V

    .line 1140
    return v47

    .line 1143
    :cond_34d
    return v8

    .line 1148
    :cond_34e
    :try_start_34e
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-boolean v4, v14, Lcom/android/server/wm/ActivityStarter$Request;->ignoreTargetSecurity:Z

    if-eqz v43, :cond_357

    const/16 v29, 0x1

    goto :goto_359

    :cond_357
    const/16 v29, 0x0

    :goto_359
    move-object/from16 v19, v0

    move-object/from16 v20, v7

    move-object/from16 v21, v10

    move-object/from16 v22, v12

    move/from16 v23, v3

    move/from16 v24, v41

    move/from16 v25, v6

    move-object/from16 v26, v1

    move-object/from16 v27, v11

    move/from16 v28, v4

    move-object/from16 v30, v17

    move-object/from16 v31, v2

    invoke-virtual/range {v19 .. v32}, Lcom/android/server/wm/ActivityTaskSupervisor;->checkStartAnyActivityPermission(Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Ljava/lang/String;IIILjava/lang/String;Ljava/lang/String;ZZLcom/android/server/wm/WindowProcessController;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;)Z

    move-result v0
    :try_end_375
    .catch Ljava/lang/SecurityException; {:try_start_34e .. :try_end_375} :catch_794

    const/16 v18, 0x1

    xor-int/lit8 v0, v0, 0x1

    move/from16 v19, v0

    .line 1173
    .local v19, "abort":Z
    nop

    .line 1174
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mIntentFirewall:Lcom/android/server/firewall/IntentFirewall;

    iget-object v4, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    move-object/from16 v20, v13

    move-object v13, v1

    .end local v1    # "callingPackage":Ljava/lang/String;
    .local v13, "callingPackage":Ljava/lang/String;
    move-object v1, v7

    move-object/from16 v29, v2

    move/from16 v28, v8

    move-object/from16 v8, v17

    move-object/from16 v62, v46

    .end local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v17    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v8, "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v28, "err":I
    .local v29, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    move v2, v6

    move-object/from16 v30, v12

    move-object/from16 v63, v20

    move-object/from16 v31, v38

    const/4 v12, 0x0

    move/from16 v38, v3

    .end local v3    # "requestCode":I
    .end local v12    # "resultWho":Ljava/lang/String;
    .local v30, "resultWho":Ljava/lang/String;
    .local v31, "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .local v38, "requestCode":I
    move/from16 v3, v41

    move-object/from16 v39, v16

    move-object/from16 v16, v4

    .end local v16    # "resultTo":Landroid/os/IBinder;
    .local v39, "resultTo":Landroid/os/IBinder;
    move-object v4, v9

    move/from16 v65, v5

    move/from16 v12, v18

    move-object/from16 v64, v44

    .end local v5    # "userId":I
    .end local v44    # "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    .local v64, "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    .local v65, "userId":I
    move-object/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/firewall/IntentFirewall;->checkStartActivity(Landroid/content/Intent;IILjava/lang/String;Landroid/content/pm/ApplicationInfo;)Z

    move-result v0

    xor-int/2addr v0, v12

    or-int v0, v19, v0

    .line 1176
    .end local v19    # "abort":Z
    .local v0, "abort":Z
    iget-object v1, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskManagerService;->getPermissionPolicyInternal()Lcom/android/server/policy/PermissionPolicyInternal;

    move-result-object v1

    invoke-virtual {v1, v7, v6, v13}, Lcom/android/server/policy/PermissionPolicyInternal;->checkStartActivity(Landroid/content/Intent;ILjava/lang/String;)Z

    move-result v1

    xor-int/2addr v1, v12

    or-int/2addr v1, v0

    .line 1180
    .end local v0    # "abort":Z
    .local v1, "abort":Z
    if-eqz v59, :cond_3c5

    .line 1181
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    move-object/from16 v5, v59

    .end local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v5, "options":Lcom/android/server/wm/SafeActivityOptions;
    invoke-virtual {v5, v7, v10, v8, v0}, Lcom/android/server/wm/SafeActivityOptions;->getOptions(Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Lcom/android/server/wm/WindowProcessController;Lcom/android/server/wm/ActivityTaskSupervisor;)Landroid/app/ActivityOptions;

    move-result-object v3

    goto :goto_3c8

    .end local v5    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    :cond_3c5
    move-object/from16 v5, v59

    .end local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v5    # "options":Lcom/android/server/wm/SafeActivityOptions;
    const/4 v3, 0x0

    :goto_3c8
    move-object v2, v3

    .line 1184
    .local v2, "checkedOptions":Landroid/app/ActivityOptions;
    if-nez v1, :cond_414

    .line 1186
    const-wide/16 v3, 0x20

    :try_start_3cd
    const-string v0, "shouldAbortBackgroundActivityStart"

    invoke-static {v3, v4, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1188
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 1189
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskSupervisor;->getBackgroundActivityLaunchController()Lcom/android/server/wm/BackgroundActivityStartController;

    move-result-object v16

    .line 1190
    .local v16, "balController":Lcom/android/server/wm/BackgroundActivityStartController;
    iget-object v0, v14, Lcom/android/server/wm/ActivityStarter$Request;->originatingPendingIntent:Lcom/android/server/am/PendingIntentRecord;

    iget-object v12, v14, Lcom/android/server/wm/ActivityStarter$Request;->forcedBalByPiSender:Landroid/app/BackgroundStartPrivileges;

    .line 1191
    move/from16 v17, v6

    move/from16 v18, v41

    move-object/from16 v19, v13

    move/from16 v20, v61

    move/from16 v21, v37

    move-object/from16 v22, v8

    move-object/from16 v23, v0

    move-object/from16 v24, v12

    move-object/from16 v25, v29

    move-object/from16 v26, v7

    move-object/from16 v27, v2

    invoke-virtual/range {v16 .. v27}, Lcom/android/server/wm/BackgroundActivityStartController;->checkBackgroundActivityStart(IILjava/lang/String;IILcom/android/server/wm/WindowProcessController;Lcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;Lcom/android/server/wm/ActivityRecord;Landroid/content/Intent;Landroid/app/ActivityOptions;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v0

    .line 1203
    .local v0, "balVerdict":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    iget-object v12, v14, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-object/from16 v3, v48

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_405
    .catchall {:try_start_3cd .. :try_end_405} :catchall_40d

    .line 1205
    const-wide/16 v3, 0x20

    .end local v16    # "balController":Lcom/android/server/wm/BackgroundActivityStartController;
    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1206
    move-object/from16 v66, v0

    goto :goto_418

    .line 1205
    .end local v0    # "balVerdict":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    :catchall_40d
    move-exception v0

    const-wide/16 v3, 0x20

    invoke-static {v3, v4}, Landroid/os/Trace;->traceEnd(J)V

    .line 1206
    throw v0

    .line 1209
    :cond_414
    sget-object v0, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->ALLOW_BY_DEFAULT:Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-object/from16 v66, v0

    .line 1212
    .local v66, "balVerdict":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    :goto_418
    iget-boolean v0, v14, Lcom/android/server/wm/ActivityStarter$Request;->allowPendingRemoteAnimationRegistryLookup:Z

    if-eqz v0, :cond_42a

    .line 1213
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getActivityStartController()Lcom/android/server/wm/ActivityStartController;

    move-result-object v0

    .line 1214
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityStartController;->getPendingRemoteAnimationRegistry()Lcom/android/server/wm/PendingRemoteAnimationRegistry;

    move-result-object v0

    .line 1215
    invoke-virtual {v0, v13, v2}, Lcom/android/server/wm/PendingRemoteAnimationRegistry;->overrideOptionsIfNeeded(Ljava/lang/String;Landroid/app/ActivityOptions;)Landroid/app/ActivityOptions;

    move-result-object v2

    .line 1217
    :cond_42a
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mController:Landroid/app/IActivityController;

    if-eqz v0, :cond_44b

    .line 1221
    :try_start_430
    invoke-virtual {v7}, Landroid/content/Intent;->cloneFilter()Landroid/content/Intent;

    move-result-object v0

    .line 1222
    .local v0, "watchIntent":Landroid/content/Intent;
    iget-object v3, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mController:Landroid/app/IActivityController;

    iget-object v4, v10, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v4, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v3, v0, v4}, Landroid/app/IActivityController;->activityStarting(Landroid/content/Intent;Ljava/lang/String;)Z

    move-result v3
    :try_end_440
    .catch Landroid/os/RemoteException; {:try_start_430 .. :try_end_440} :catch_445

    const/4 v4, 0x1

    xor-int/2addr v3, v4

    or-int/2addr v1, v3

    .line 1226
    .end local v0    # "watchIntent":Landroid/content/Intent;
    move v0, v1

    goto :goto_44c

    .line 1224
    :catch_445
    move-exception v0

    .line 1225
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v3, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    const/4 v4, 0x0

    iput-object v4, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mController:Landroid/app/IActivityController;

    .line 1229
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_44b
    move v0, v1

    .end local v1    # "abort":Z
    .local v0, "abort":Z
    :goto_44c
    nop

    .line 1230
    move-object/from16 v1, v43

    move-object/from16 v12, v60

    .end local v43    # "inTask":Lcom/android/server/wm/Task;
    .end local v60    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .local v1, "inTask":Lcom/android/server/wm/Task;
    .local v12, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    invoke-direct {v15, v1, v12, v2}, Lcom/android/server/wm/ActivityStarter;->computeSuggestedLaunchDisplayArea(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;)Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v60

    .line 1231
    .local v60, "suggestedLaunchDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    iget-object v3, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    move-object/from16 v17, v3

    move/from16 v18, v65

    move/from16 v19, v37

    move/from16 v20, v61

    move/from16 v21, v36

    move-object/from16 v22, v13

    move-object/from16 v23, v11

    invoke-virtual/range {v17 .. v23}, Lcom/android/server/wm/ActivityStartInterceptor;->setStates(IIIILjava/lang/String;Ljava/lang/String;)V

    .line 1233
    if-eqz v12, :cond_479

    invoke-virtual {v12}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeStandard()Z

    move-result v3

    if-eqz v3, :cond_479

    .line 1234
    iget-object v3, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    invoke-virtual {v12}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/android/server/wm/ActivityStartInterceptor;->setSourceTask(Lcom/android/server/wm/Task;)V

    .line 1236
    :cond_479
    iget-object v3, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    iget-boolean v4, v14, Lcom/android/server/wm/ActivityStarter$Request;->componentSpecified:Z

    move-object/from16 v16, v3

    move-object/from16 v17, v7

    move-object/from16 v18, v35

    move-object/from16 v19, v10

    move-object/from16 v20, v9

    move-object/from16 v21, v1

    move-object/from16 v22, v31

    move/from16 v23, v41

    move/from16 v24, v6

    move-object/from16 v25, v2

    move-object/from16 v26, v60

    move/from16 v27, v4

    invoke-virtual/range {v16 .. v27}, Lcom/android/server/wm/ActivityStartInterceptor;->intercept(Landroid/content/Intent;Landroid/content/pm/ResolveInfo;Landroid/content/pm/ActivityInfo;Ljava/lang/String;Lcom/android/server/wm/Task;Lcom/android/server/wm/TaskFragment;IILandroid/app/ActivityOptions;Lcom/android/server/wm/TaskDisplayArea;Z)Z

    move-result v3

    if-eqz v3, :cond_4c8

    .line 1241
    iget-object v3, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    iget-object v7, v3, Lcom/android/server/wm/ActivityStartInterceptor;->mIntent:Landroid/content/Intent;

    .line 1242
    iget-object v3, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    iget-object v3, v3, Lcom/android/server/wm/ActivityStartInterceptor;->mRInfo:Landroid/content/pm/ResolveInfo;

    .line 1243
    .end local v35    # "rInfo":Landroid/content/pm/ResolveInfo;
    .local v3, "rInfo":Landroid/content/pm/ResolveInfo;
    iget-object v4, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    iget-object v10, v4, Lcom/android/server/wm/ActivityStartInterceptor;->mAInfo:Landroid/content/pm/ActivityInfo;

    .line 1244
    iget-object v4, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    iget-object v9, v4, Lcom/android/server/wm/ActivityStartInterceptor;->mResolvedType:Ljava/lang/String;

    .line 1245
    iget-object v4, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    iget-object v1, v4, Lcom/android/server/wm/ActivityStartInterceptor;->mInTask:Lcom/android/server/wm/Task;

    .line 1246
    iget-object v4, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    iget v4, v4, Lcom/android/server/wm/ActivityStartInterceptor;->mCallingPid:I

    .line 1247
    .end local v41    # "callingPid":I
    .local v4, "callingPid":I
    move-object/from16 v16, v1

    .end local v1    # "inTask":Lcom/android/server/wm/Task;
    .local v16, "inTask":Lcom/android/server/wm/Task;
    iget-object v1, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    iget v6, v1, Lcom/android/server/wm/ActivityStartInterceptor;->mCallingUid:I

    .line 1248
    iget-object v1, v15, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    iget-object v2, v1, Lcom/android/server/wm/ActivityStartInterceptor;->mActivityOptions:Landroid/app/ActivityOptions;

    .line 1252
    const/4 v1, 0x0

    move/from16 v41, v4

    move-object/from16 v34, v16

    move-object/from16 v68, v10

    move-object v10, v2

    move-object/from16 v2, v68

    .end local v34    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .local v1, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    goto :goto_4d5

    .line 1236
    .end local v3    # "rInfo":Landroid/content/pm/ResolveInfo;
    .end local v4    # "callingPid":I
    .end local v16    # "inTask":Lcom/android/server/wm/Task;
    .local v1, "inTask":Lcom/android/server/wm/Task;
    .restart local v34    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .restart local v35    # "rInfo":Landroid/content/pm/ResolveInfo;
    .restart local v41    # "callingPid":I
    :cond_4c8
    move-object/from16 v3, v35

    move-object/from16 v68, v34

    move-object/from16 v34, v1

    move-object/from16 v1, v68

    move-object/from16 v69, v10

    move-object v10, v2

    move-object/from16 v2, v69

    .line 1255
    .end local v35    # "rInfo":Landroid/content/pm/ResolveInfo;
    .local v1, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .local v2, "aInfo":Landroid/content/pm/ActivityInfo;
    .restart local v3    # "rInfo":Landroid/content/pm/ResolveInfo;
    .local v10, "checkedOptions":Landroid/app/ActivityOptions;
    .local v34, "inTask":Lcom/android/server/wm/Task;
    :goto_4d5
    if-eqz v0, :cond_4f2

    .line 1256
    move-object/from16 v4, v29

    .end local v29    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .local v4, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    if-eqz v4, :cond_4ee

    .line 1257
    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v21, -0x1

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v20, v4

    move-object/from16 v22, v30

    move/from16 v23, v38

    invoke-virtual/range {v20 .. v27}, Lcom/android/server/wm/ActivityRecord;->sendResult(ILjava/lang/String;IILandroid/content/Intent;Landroid/os/IBinder;Lcom/android/server/uri/NeededUriGrants;)V

    .line 1262
    :cond_4ee
    invoke-static {v10}, Landroid/app/ActivityOptions;->abort(Landroid/app/ActivityOptions;)V

    .line 1263
    return v47

    .line 1269
    .end local v4    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v29    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    :cond_4f2
    move-object/from16 v4, v29

    .end local v29    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v4    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    if-eqz v2, :cond_614

    .line 1270
    move/from16 v24, v0

    .end local v0    # "abort":Z
    .local v24, "abort":Z
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManagerInternalLocked()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    move-object/from16 v16, v1

    .end local v1    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .local v16, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    iget-object v1, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    move-object/from16 v25, v12

    move/from16 v12, v65

    .end local v65    # "userId":I
    .local v12, "userId":I
    .local v25, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    invoke-virtual {v0, v1, v12}, Landroid/content/pm/PackageManagerInternal;->isPermissionsReviewRequired(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_603

    .line 1272
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    move-object/from16 v26, v3

    const/4 v1, 0x1

    .end local v3    # "rInfo":Landroid/content/pm/ResolveInfo;
    .local v26, "rInfo":Landroid/content/pm/ResolveInfo;
    new-array v3, v1, [Landroid/content/Intent;

    const/4 v1, 0x0

    aput-object v7, v3, v1

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v53

    const/high16 v54, 0x50000000

    const/16 v55, 0x0

    const/16 v44, 0x2

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x0

    move-object/from16 v43, v0

    move-object/from16 v45, v13

    move-object/from16 v46, v11

    move/from16 v47, v6

    move/from16 v48, v12

    move-object/from16 v52, v3

    invoke-virtual/range {v43 .. v55}, Lcom/android/server/wm/ActivityTaskManagerService;->getIntentSenderLocked(ILjava/lang/String;Ljava/lang/String;IILandroid/os/IBinder;Ljava/lang/String;I[Landroid/content/Intent;[Ljava/lang/String;ILandroid/os/Bundle;)Landroid/content/IIntentSender;

    move-result-object v0

    .line 1278
    .local v0, "target":Landroid/content/IIntentSender;
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.REVIEW_PERMISSIONS"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1280
    .local v1, "newIntent":Landroid/content/Intent;
    invoke-virtual {v7}, Landroid/content/Intent;->getFlags()I

    move-result v3

    .line 1281
    .local v3, "flags":I
    const/high16 v17, 0x800000

    or-int v3, v3, v17

    .line 1292
    const/high16 v17, 0x10080000

    and-int v17, v3, v17

    if-eqz v17, :cond_54f

    .line 1293
    const/high16 v17, 0x8000000

    or-int v3, v3, v17

    .line 1295
    :cond_54f
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1297
    move/from16 v27, v3

    .end local v3    # "flags":I
    .local v27, "flags":I
    const-string v3, "android.intent.extra.PACKAGE_NAME"

    move-object/from16 v29, v5

    .end local v5    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v29, "options":Lcom/android/server/wm/SafeActivityOptions;
    iget-object v5, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1298
    new-instance v3, Landroid/content/IntentSender;

    invoke-direct {v3, v0}, Landroid/content/IntentSender;-><init>(Landroid/content/IIntentSender;)V

    const-string v5, "android.intent.extra.INTENT"

    invoke-virtual {v1, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1299
    if-eqz v4, :cond_56f

    .line 1300
    const-string v3, "android.intent.extra.RESULT_NEEDED"

    const/4 v5, 0x1

    invoke-virtual {v1, v3, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 1302
    :cond_56f
    move-object v7, v1

    .line 1306
    const/4 v3, 0x0

    .line 1308
    .end local v16    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .local v3, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    const/4 v9, 0x0

    .line 1309
    move/from16 v6, v61

    .line 1310
    move/from16 v41, v37

    .line 1312
    iget-object v5, v15, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    move-object/from16 v35, v0

    .end local v0    # "target":Landroid/content/IIntentSender;
    .local v35, "target":Landroid/content/IIntentSender;
    iget v0, v14, Lcom/android/server/wm/ActivityStarter$Request;->filterCallingUid:I

    .line 1313
    move-object/from16 v43, v8

    move/from16 v8, v61

    .end local v61    # "realCallingUid":I
    .local v8, "realCallingUid":I
    .local v43, "callerApp":Lcom/android/server/wm/WindowProcessController;
    invoke-static {v6, v8, v0}, Lcom/android/server/wm/ActivityStarter;->computeResolveFilterUid(III)I

    move-result v22

    .line 1312
    const/16 v21, 0x0

    move-object/from16 v17, v5

    move-object/from16 v18, v7

    move-object/from16 v19, v9

    move/from16 v20, v12

    move/from16 v23, v37

    invoke-virtual/range {v17 .. v23}, Lcom/android/server/wm/ActivityTaskSupervisor;->resolveIntent(Landroid/content/Intent;Ljava/lang/String;IIII)Landroid/content/pm/ResolveInfo;

    move-result-object v0

    .line 1316
    .end local v26    # "rInfo":Landroid/content/pm/ResolveInfo;
    .local v0, "rInfo":Landroid/content/pm/ResolveInfo;
    iget-object v5, v15, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    move-object/from16 v17, v1

    move-object/from16 v16, v9

    move/from16 v9, v36

    const/4 v1, 0x0

    .end local v1    # "newIntent":Landroid/content/Intent;
    .end local v36    # "startFlags":I
    .local v9, "startFlags":I
    .local v16, "resolvedType":Ljava/lang/String;
    .local v17, "newIntent":Landroid/content/Intent;
    invoke-virtual {v5, v7, v0, v9, v1}, Lcom/android/server/wm/ActivityTaskSupervisor;->resolveActivity(Landroid/content/Intent;Landroid/content/pm/ResolveInfo;ILandroid/app/ProfilerInfo;)Landroid/content/pm/ActivityInfo;

    move-result-object v2

    .line 1319
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_PERMISSIONS_REVIEW:Z

    if-eqz v1, :cond_5ee

    .line 1320
    iget-object v1, v15, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 1321
    invoke-virtual {v1}, Lcom/android/server/wm/RootWindowContainer;->getTopDisplayFocusedRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    .line 1322
    .local v1, "focusedRootTask":Lcom/android/server/wm/Task;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v18, v2

    move-object/from16 v2, v56

    .end local v2    # "aInfo":Landroid/content/pm/ActivityInfo;
    .local v18, "aInfo":Landroid/content/pm/ActivityInfo;
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-object/from16 v2, v62

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v20, v0

    move-object/from16 v19, v10

    const/4 v2, 0x0

    const/4 v10, 0x1

    .end local v0    # "rInfo":Landroid/content/pm/ResolveInfo;
    .end local v10    # "checkedOptions":Landroid/app/ActivityOptions;
    .local v19, "checkedOptions":Landroid/app/ActivityOptions;
    .local v20, "rInfo":Landroid/content/pm/ResolveInfo;
    invoke-virtual {v7, v10, v10, v10, v2}, Landroid/content/Intent;->toShortString(ZZZZ)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "} from uid "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " on display "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1324
    if-nez v1, :cond_5dd

    move v0, v2

    goto :goto_5e1

    .line 1325
    :cond_5dd
    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->getDisplayId()I

    move-result v0

    :goto_5e1
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1322
    move-object/from16 v5, v63

    invoke-static {v5, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5f6

    .line 1319
    .end local v1    # "focusedRootTask":Lcom/android/server/wm/Task;
    .end local v18    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v19    # "checkedOptions":Landroid/app/ActivityOptions;
    .end local v20    # "rInfo":Landroid/content/pm/ResolveInfo;
    .restart local v0    # "rInfo":Landroid/content/pm/ResolveInfo;
    .restart local v2    # "aInfo":Landroid/content/pm/ActivityInfo;
    .restart local v10    # "checkedOptions":Landroid/app/ActivityOptions;
    :cond_5ee
    move-object/from16 v20, v0

    move-object/from16 v18, v2

    move-object/from16 v19, v10

    const/4 v2, 0x0

    const/4 v10, 0x1

    .line 1334
    .end local v0    # "rInfo":Landroid/content/pm/ResolveInfo;
    .end local v2    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v10    # "checkedOptions":Landroid/app/ActivityOptions;
    .end local v17    # "newIntent":Landroid/content/Intent;
    .end local v27    # "flags":I
    .end local v35    # "target":Landroid/content/IIntentSender;
    .restart local v18    # "aInfo":Landroid/content/pm/ActivityInfo;
    .restart local v19    # "checkedOptions":Landroid/app/ActivityOptions;
    .restart local v20    # "rInfo":Landroid/content/pm/ResolveInfo;
    :goto_5f6
    move/from16 v17, v2

    move-object/from16 v21, v7

    move-object/from16 v22, v16

    move-object/from16 v0, v20

    move-object/from16 v16, v3

    move/from16 v20, v6

    goto :goto_636

    .line 1270
    .end local v18    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v19    # "checkedOptions":Landroid/app/ActivityOptions;
    .end local v20    # "rInfo":Landroid/content/pm/ResolveInfo;
    .end local v29    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local v43    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .restart local v2    # "aInfo":Landroid/content/pm/ActivityInfo;
    .local v3, "rInfo":Landroid/content/pm/ResolveInfo;
    .restart local v5    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v8, "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v9, "resolvedType":Ljava/lang/String;
    .restart local v10    # "checkedOptions":Landroid/app/ActivityOptions;
    .local v16, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .restart local v36    # "startFlags":I
    .restart local v61    # "realCallingUid":I
    :cond_603
    move-object/from16 v26, v3

    move-object/from16 v29, v5

    move-object/from16 v43, v8

    move-object v0, v9

    move-object/from16 v19, v10

    move/from16 v9, v36

    move/from16 v8, v61

    const/4 v10, 0x1

    const/16 v17, 0x0

    .end local v3    # "rInfo":Landroid/content/pm/ResolveInfo;
    .end local v5    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local v10    # "checkedOptions":Landroid/app/ActivityOptions;
    .end local v36    # "startFlags":I
    .end local v61    # "realCallingUid":I
    .local v0, "resolvedType":Ljava/lang/String;
    .local v8, "realCallingUid":I
    .local v9, "startFlags":I
    .restart local v19    # "checkedOptions":Landroid/app/ActivityOptions;
    .restart local v26    # "rInfo":Landroid/content/pm/ResolveInfo;
    .restart local v29    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v43    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    goto :goto_62c

    .line 1269
    .end local v16    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .end local v19    # "checkedOptions":Landroid/app/ActivityOptions;
    .end local v24    # "abort":Z
    .end local v25    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v26    # "rInfo":Landroid/content/pm/ResolveInfo;
    .end local v29    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local v43    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v0, "abort":Z
    .local v1, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .restart local v3    # "rInfo":Landroid/content/pm/ResolveInfo;
    .restart local v5    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v8, "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v9, "resolvedType":Ljava/lang/String;
    .restart local v10    # "checkedOptions":Landroid/app/ActivityOptions;
    .local v12, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v36    # "startFlags":I
    .restart local v61    # "realCallingUid":I
    .restart local v65    # "userId":I
    :cond_614
    move/from16 v24, v0

    move-object/from16 v16, v1

    move-object/from16 v26, v3

    move-object/from16 v29, v5

    move-object/from16 v43, v8

    move-object v0, v9

    move-object/from16 v19, v10

    move-object/from16 v25, v12

    move/from16 v9, v36

    move/from16 v8, v61

    move/from16 v12, v65

    const/4 v10, 0x1

    const/16 v17, 0x0

    .line 1334
    .end local v1    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .end local v3    # "rInfo":Landroid/content/pm/ResolveInfo;
    .end local v5    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local v10    # "checkedOptions":Landroid/app/ActivityOptions;
    .end local v36    # "startFlags":I
    .end local v61    # "realCallingUid":I
    .end local v65    # "userId":I
    .local v0, "resolvedType":Ljava/lang/String;
    .local v8, "realCallingUid":I
    .local v9, "startFlags":I
    .local v12, "userId":I
    .restart local v16    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .restart local v19    # "checkedOptions":Landroid/app/ActivityOptions;
    .restart local v24    # "abort":Z
    .restart local v25    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v26    # "rInfo":Landroid/content/pm/ResolveInfo;
    .restart local v29    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v43    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    :goto_62c
    move-object/from16 v22, v0

    move-object/from16 v18, v2

    move/from16 v20, v6

    move-object/from16 v21, v7

    move-object/from16 v0, v26

    .end local v2    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v6    # "callingUid":I
    .end local v7    # "intent":Landroid/content/Intent;
    .end local v26    # "rInfo":Landroid/content/pm/ResolveInfo;
    .local v0, "rInfo":Landroid/content/pm/ResolveInfo;
    .restart local v18    # "aInfo":Landroid/content/pm/ActivityInfo;
    .local v20, "callingUid":I
    .local v21, "intent":Landroid/content/Intent;
    .local v22, "resolvedType":Ljava/lang/String;
    :goto_636
    if-eqz v0, :cond_674

    iget-object v1, v0, Landroid/content/pm/ResolveInfo;->auxiliaryInfo:Landroid/content/pm/AuxiliaryResolveInfo;

    if-eqz v1, :cond_674

    .line 1335
    iget-object v2, v0, Landroid/content/pm/ResolveInfo;->auxiliaryInfo:Landroid/content/pm/AuxiliaryResolveInfo;

    iget-object v3, v14, Lcom/android/server/wm/ActivityStarter$Request;->ephemeralIntent:Landroid/content/Intent;

    move-object/from16 v1, p0

    move-object v6, v4

    .end local v4    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .local v6, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    move-object v4, v13

    move-object/from16 v23, v29

    .end local v29    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v23, "options":Lcom/android/server/wm/SafeActivityOptions;
    move-object v5, v11

    move-object/from16 v7, v22

    move/from16 v36, v28

    move-object/from16 v29, v43

    move/from16 v28, v8

    .end local v8    # "realCallingUid":I
    .end local v43    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v28, "realCallingUid":I
    .local v29, "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v36, "err":I
    move v8, v12

    move/from16 v65, v12

    move-object v12, v6

    move-object/from16 v6, v40

    .end local v40    # "verificationBundle":Landroid/os/Bundle;
    .local v6, "verificationBundle":Landroid/os/Bundle;
    .local v12, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v65    # "userId":I
    invoke-direct/range {v1 .. v8}, Lcom/android/server/wm/ActivityStarter;->createLaunchIntent(Landroid/content/pm/AuxiliaryResolveInfo;Landroid/content/Intent;Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    .line 1337
    .end local v21    # "intent":Landroid/content/Intent;
    .local v1, "intent":Landroid/content/Intent;
    const/16 v22, 0x0

    .line 1338
    move/from16 v20, v28

    .line 1339
    move/from16 v41, v37

    .line 1343
    const/16 v16, 0x0

    .line 1345
    iget-object v2, v15, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    const/4 v3, 0x0

    invoke-virtual {v2, v1, v0, v9, v3}, Lcom/android/server/wm/ActivityTaskSupervisor;->resolveActivity(Landroid/content/Intent;Landroid/content/pm/ResolveInfo;ILandroid/app/ProfilerInfo;)Landroid/content/pm/ActivityInfo;

    move-result-object v18

    move-object v4, v1

    move-object/from16 v1, v16

    move-object/from16 v2, v18

    move/from16 v3, v20

    move-object/from16 v5, v22

    move/from16 v8, v41

    goto :goto_68d

    .line 1334
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v6    # "verificationBundle":Landroid/os/Bundle;
    .end local v23    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local v36    # "err":I
    .end local v65    # "userId":I
    .restart local v4    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v8    # "realCallingUid":I
    .local v12, "userId":I
    .restart local v21    # "intent":Landroid/content/Intent;
    .local v28, "err":I
    .local v29, "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v40    # "verificationBundle":Landroid/os/Bundle;
    .restart local v43    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    :cond_674
    move/from16 v65, v12

    move/from16 v36, v28

    move-object/from16 v23, v29

    move-object/from16 v6, v40

    move-object/from16 v29, v43

    move-object v12, v4

    move/from16 v28, v8

    .line 1349
    .end local v4    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v8    # "realCallingUid":I
    .end local v40    # "verificationBundle":Landroid/os/Bundle;
    .end local v43    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .restart local v6    # "verificationBundle":Landroid/os/Bundle;
    .local v12, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v23    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v28, "realCallingUid":I
    .local v29, "callerApp":Lcom/android/server/wm/WindowProcessController;
    .restart local v36    # "err":I
    .restart local v65    # "userId":I
    move-object/from16 v1, v16

    move-object/from16 v2, v18

    move/from16 v3, v20

    move-object/from16 v4, v21

    move-object/from16 v5, v22

    move/from16 v8, v41

    .end local v16    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .end local v18    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v20    # "callingUid":I
    .end local v21    # "intent":Landroid/content/Intent;
    .end local v22    # "resolvedType":Ljava/lang/String;
    .end local v41    # "callingPid":I
    .local v1, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .restart local v2    # "aInfo":Landroid/content/pm/ActivityInfo;
    .local v3, "callingUid":I
    .local v4, "intent":Landroid/content/Intent;
    .local v5, "resolvedType":Ljava/lang/String;
    .local v8, "callingPid":I
    :goto_68d
    if-nez v29, :cond_6a2

    if-lez v37, :cond_6a2

    .line 1350
    iget-object v7, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v7, v7, Lcom/android/server/wm/ActivityTaskManagerService;->mProcessMap:Lcom/android/server/wm/WindowProcessControllerMap;

    move-object/from16 v40, v6

    move/from16 v6, v37

    .end local v37    # "realCallingPid":I
    .local v6, "realCallingPid":I
    .restart local v40    # "verificationBundle":Landroid/os/Bundle;
    invoke-virtual {v7, v6}, Lcom/android/server/wm/WindowProcessControllerMap;->getProcess(I)Lcom/android/server/wm/WindowProcessController;

    move-result-object v7

    .line 1351
    .local v7, "wpc":Lcom/android/server/wm/WindowProcessController;
    if-eqz v7, :cond_6a6

    .line 1352
    move-object/from16 v16, v7

    .end local v29    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v16, "callerApp":Lcom/android/server/wm/WindowProcessController;
    goto :goto_6a8

    .line 1349
    .end local v7    # "wpc":Lcom/android/server/wm/WindowProcessController;
    .end local v16    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .end local v40    # "verificationBundle":Landroid/os/Bundle;
    .local v6, "verificationBundle":Landroid/os/Bundle;
    .restart local v29    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .restart local v37    # "realCallingPid":I
    :cond_6a2
    move-object/from16 v40, v6

    move/from16 v6, v37

    .line 1355
    .end local v37    # "realCallingPid":I
    .local v6, "realCallingPid":I
    .restart local v40    # "verificationBundle":Landroid/os/Bundle;
    :cond_6a6
    move-object/from16 v7, v29

    .end local v29    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v7, "callerApp":Lcom/android/server/wm/WindowProcessController;
    :goto_6a8
    new-instance v10, Lcom/android/server/wm/ActivityRecord$Builder;

    move-object/from16 v20, v0

    .end local v0    # "rInfo":Landroid/content/pm/ResolveInfo;
    .local v20, "rInfo":Landroid/content/pm/ResolveInfo;
    iget-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-direct {v10, v0}, Lcom/android/server/wm/ActivityRecord$Builder;-><init>(Lcom/android/server/wm/ActivityTaskManagerService;)V

    .line 1356
    invoke-virtual {v10, v7}, Lcom/android/server/wm/ActivityRecord$Builder;->setCaller(Lcom/android/server/wm/WindowProcessController;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1357
    invoke-virtual {v0, v8}, Lcom/android/server/wm/ActivityRecord$Builder;->setLaunchedFromPid(I)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1358
    invoke-virtual {v0, v3}, Lcom/android/server/wm/ActivityRecord$Builder;->setLaunchedFromUid(I)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1359
    invoke-virtual {v0, v13}, Lcom/android/server/wm/ActivityRecord$Builder;->setLaunchedFromPackage(Ljava/lang/String;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1360
    invoke-virtual {v0, v11}, Lcom/android/server/wm/ActivityRecord$Builder;->setLaunchedFromFeature(Ljava/lang/String;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1361
    invoke-virtual {v0, v4}, Lcom/android/server/wm/ActivityRecord$Builder;->setIntent(Landroid/content/Intent;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1362
    invoke-virtual {v0, v5}, Lcom/android/server/wm/ActivityRecord$Builder;->setResolvedType(Ljava/lang/String;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1363
    invoke-virtual {v0, v2}, Lcom/android/server/wm/ActivityRecord$Builder;->setActivityInfo(Landroid/content/pm/ActivityInfo;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    iget-object v10, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 1364
    invoke-virtual {v10}, Lcom/android/server/wm/ActivityTaskManagerService;->getGlobalConfiguration()Landroid/content/res/Configuration;

    move-result-object v10

    invoke-virtual {v0, v10}, Lcom/android/server/wm/ActivityRecord$Builder;->setConfiguration(Landroid/content/res/Configuration;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1365
    invoke-virtual {v0, v12}, Lcom/android/server/wm/ActivityRecord$Builder;->setResultTo(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1366
    move-object/from16 v10, v30

    .end local v30    # "resultWho":Ljava/lang/String;
    .local v10, "resultWho":Ljava/lang/String;
    invoke-virtual {v0, v10}, Lcom/android/server/wm/ActivityRecord$Builder;->setResultWho(Ljava/lang/String;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1367
    move/from16 v21, v3

    move/from16 v3, v38

    .end local v38    # "requestCode":I
    .local v3, "requestCode":I
    .local v21, "callingUid":I
    invoke-virtual {v0, v3}, Lcom/android/server/wm/ActivityRecord$Builder;->setRequestCode(I)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    move-object/from16 v22, v4

    .end local v4    # "intent":Landroid/content/Intent;
    .local v22, "intent":Landroid/content/Intent;
    iget-boolean v4, v14, Lcom/android/server/wm/ActivityStarter$Request;->componentSpecified:Z

    .line 1368
    invoke-virtual {v0, v4}, Lcom/android/server/wm/ActivityRecord$Builder;->setComponentSpecified(Z)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    if-eqz v64, :cond_6f9

    const/4 v4, 0x1

    goto :goto_6fb

    :cond_6f9
    move/from16 v4, v17

    .line 1369
    :goto_6fb
    invoke-virtual {v0, v4}, Lcom/android/server/wm/ActivityRecord$Builder;->setRootVoiceInteraction(Z)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1370
    move-object/from16 v4, v19

    .end local v19    # "checkedOptions":Landroid/app/ActivityOptions;
    .local v4, "checkedOptions":Landroid/app/ActivityOptions;
    invoke-virtual {v0, v4}, Lcom/android/server/wm/ActivityRecord$Builder;->setActivityOptions(Landroid/app/ActivityOptions;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1371
    move-object/from16 v4, v25

    .end local v25    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .local v4, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v19    # "checkedOptions":Landroid/app/ActivityOptions;
    invoke-virtual {v0, v4}, Lcom/android/server/wm/ActivityRecord$Builder;->setSourceRecord(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/ActivityRecord$Builder;

    move-result-object v0

    .line 1372
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord$Builder;->build()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 1374
    .local v0, "r":Lcom/android/server/wm/ActivityRecord;
    iput-object v0, v15, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1376
    move-object/from16 v25, v5

    .end local v5    # "resolvedType":Ljava/lang/String;
    .local v25, "resolvedType":Ljava/lang/String;
    iget-object v5, v0, Lcom/android/server/wm/ActivityRecord;->appTimeTracker:Lcom/android/server/am/AppTimeTracker;

    if-nez v5, :cond_71d

    if-eqz v4, :cond_71d

    .line 1379
    iget-object v5, v4, Lcom/android/server/wm/ActivityRecord;->appTimeTracker:Lcom/android/server/am/AppTimeTracker;

    iput-object v5, v0, Lcom/android/server/wm/ActivityRecord;->appTimeTracker:Lcom/android/server/am/AppTimeTracker;

    .line 1388
    :cond_71d
    iget-object v5, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v5, v5, Lcom/android/server/wm/ActivityTaskManagerService;->mHomeProcess:Lcom/android/server/wm/WindowProcessController;

    .line 1389
    .local v5, "homeProcess":Lcom/android/server/wm/WindowProcessController;
    if-eqz v5, :cond_732

    move/from16 v37, v6

    .end local v6    # "realCallingPid":I
    .restart local v37    # "realCallingPid":I
    iget-object v6, v2, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    move-object/from16 v26, v2

    .end local v2    # "aInfo":Landroid/content/pm/ActivityInfo;
    .local v26, "aInfo":Landroid/content/pm/ActivityInfo;
    iget v2, v5, Lcom/android/server/wm/WindowProcessController;->mUid:I

    if-ne v6, v2, :cond_736

    const/16 v45, 0x1

    goto :goto_738

    .end local v26    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v37    # "realCallingPid":I
    .restart local v2    # "aInfo":Landroid/content/pm/ActivityInfo;
    .restart local v6    # "realCallingPid":I
    :cond_732
    move-object/from16 v26, v2

    move/from16 v37, v6

    .end local v2    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v6    # "realCallingPid":I
    .restart local v26    # "aInfo":Landroid/content/pm/ActivityInfo;
    .restart local v37    # "realCallingPid":I
    :cond_736
    move/from16 v45, v17

    :goto_738
    move/from16 v2, v45

    .line 1391
    .local v2, "isHomeProcess":Z
    invoke-virtual/range {v66 .. v66}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v6

    if-eqz v6, :cond_747

    if-nez v2, :cond_747

    .line 1392
    iget-object v6, v15, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v6}, Lcom/android/server/wm/ActivityTaskManagerService;->resumeAppSwitches()V

    .line 1395
    :cond_747
    iget-object v6, v14, Lcom/android/server/wm/ActivityStarter$Request;->voiceInteractor:Lcom/android/internal/app/IVoiceInteractor;

    move-object/from16 v29, v7

    .end local v7    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .restart local v29    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    move-object/from16 v7, p0

    move/from16 v41, v8

    .end local v8    # "callingPid":I
    .restart local v41    # "callingPid":I
    move-object v8, v0

    move/from16 v16, v9

    .end local v9    # "startFlags":I
    .local v16, "startFlags":I
    move-object v9, v4

    move-object/from16 v18, v10

    .end local v10    # "resultWho":Ljava/lang/String;
    .local v18, "resultWho":Ljava/lang/String;
    move-object/from16 v10, v64

    move-object/from16 v43, v11

    move/from16 v30, v16

    move-object/from16 v38, v23

    .end local v11    # "callingFeatureId":Ljava/lang/String;
    .end local v16    # "startFlags":I
    .end local v23    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v30, "startFlags":I
    .local v38, "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v43, "callingFeatureId":Ljava/lang/String;
    move-object v11, v6

    move-object/from16 v16, v4

    move-object/from16 v44, v12

    move/from16 v6, v17

    move-object/from16 v4, v42

    move/from16 v67, v65

    move-object/from16 v42, v18

    .end local v12    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v18    # "resultWho":Ljava/lang/String;
    .end local v65    # "userId":I
    .local v4, "caller":Landroid/app/IApplicationThread;
    .local v16, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .local v42, "resultWho":Ljava/lang/String;
    .local v44, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .local v67, "userId":I
    move/from16 v12, v30

    move-object/from16 v46, v13

    move-object/from16 v45, v16

    .end local v13    # "callingPackage":Ljava/lang/String;
    .end local v16    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .local v45, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .local v46, "callingPackage":Ljava/lang/String;
    move-object/from16 v13, v19

    move-object v6, v14

    move-object/from16 v14, v34

    move/from16 v23, v2

    move-object v2, v15

    .end local v2    # "isHomeProcess":Z
    .local v23, "isHomeProcess":Z
    move-object/from16 v15, v31

    move-object/from16 v16, v66

    move-object/from16 v17, v1

    move/from16 v18, v28

    invoke-direct/range {v7 .. v18}, Lcom/android/server/wm/ActivityStarter;->startActivityUnchecked(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/service/voice/IVoiceInteractionSession;Lcom/android/internal/app/IVoiceInteractor;ILandroid/app/ActivityOptions;Lcom/android/server/wm/Task;Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/uri/NeededUriGrants;I)I

    move-result v7

    iput v7, v2, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityResult:I

    .line 1399
    iget-object v7, v6, Lcom/android/server/wm/ActivityStarter$Request;->outActivity:[Lcom/android/server/wm/ActivityRecord;

    if-eqz v7, :cond_791

    .line 1400
    iget-object v7, v6, Lcom/android/server/wm/ActivityStarter$Request;->outActivity:[Lcom/android/server/wm/ActivityRecord;

    iget-object v8, v2, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    const/4 v9, 0x0

    aput-object v8, v7, v9

    .line 1403
    :cond_791
    iget v7, v2, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityResult:I

    return v7

    .line 1152
    .end local v0    # "r":Lcom/android/server/wm/ActivityRecord;
    .end local v4    # "caller":Landroid/app/IApplicationThread;
    .end local v19    # "checkedOptions":Landroid/app/ActivityOptions;
    .end local v20    # "rInfo":Landroid/content/pm/ResolveInfo;
    .end local v21    # "callingUid":I
    .end local v22    # "intent":Landroid/content/Intent;
    .end local v23    # "isHomeProcess":Z
    .end local v24    # "abort":Z
    .end local v25    # "resolvedType":Ljava/lang/String;
    .end local v26    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v28    # "realCallingUid":I
    .end local v29    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .end local v30    # "startFlags":I
    .end local v31    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .end local v39    # "resultTo":Landroid/os/IBinder;
    .end local v45    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v46    # "callingPackage":Ljava/lang/String;
    .end local v64    # "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    .end local v66    # "balVerdict":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .end local v67    # "userId":I
    .local v1, "callingPackage":Ljava/lang/String;
    .local v2, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .local v5, "userId":I
    .local v6, "callingUid":I
    .local v7, "intent":Landroid/content/Intent;
    .local v8, "err":I
    .local v9, "resolvedType":Ljava/lang/String;
    .local v10, "aInfo":Landroid/content/pm/ActivityInfo;
    .restart local v11    # "callingFeatureId":Ljava/lang/String;
    .local v12, "resultWho":Ljava/lang/String;
    .local v16, "resultTo":Landroid/os/IBinder;
    .local v17, "callerApp":Lcom/android/server/wm/WindowProcessController;
    .local v34, "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .local v35, "rInfo":Landroid/content/pm/ResolveInfo;
    .local v36, "startFlags":I
    .local v38, "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .local v42, "caller":Landroid/app/IApplicationThread;
    .local v43, "inTask":Lcom/android/server/wm/Task;
    .local v44, "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    .restart local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .local v60, "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v61    # "realCallingUid":I
    :catch_794
    move-exception v0

    move-object/from16 v46, v1

    move/from16 v67, v5

    move v5, v6

    move-object v6, v14

    move-object/from16 v39, v16

    move-object/from16 v29, v17

    move/from16 v30, v36

    move-object/from16 v31, v38

    move-object/from16 v4, v42

    move-object/from16 v1, v43

    move-object/from16 v64, v44

    move-object/from16 v38, v59

    move-object/from16 v45, v60

    move/from16 v28, v61

    move-object/from16 v44, v2

    move/from16 v36, v8

    move-object/from16 v43, v11

    move-object/from16 v42, v12

    move-object v2, v15

    .line 1155
    .end local v2    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v6    # "callingUid":I
    .end local v8    # "err":I
    .end local v11    # "callingFeatureId":Ljava/lang/String;
    .end local v12    # "resultWho":Ljava/lang/String;
    .end local v16    # "resultTo":Landroid/os/IBinder;
    .end local v17    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .end local v59    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local v60    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v61    # "realCallingUid":I
    .local v0, "e":Ljava/lang/SecurityException;
    .local v1, "inTask":Lcom/android/server/wm/Task;
    .restart local v4    # "caller":Landroid/app/IApplicationThread;
    .local v5, "callingUid":I
    .restart local v28    # "realCallingUid":I
    .restart local v29    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .restart local v30    # "startFlags":I
    .restart local v31    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .local v36, "err":I
    .local v38, "options":Lcom/android/server/wm/SafeActivityOptions;
    .restart local v39    # "resultTo":Landroid/os/IBinder;
    .local v42, "resultWho":Ljava/lang/String;
    .local v43, "callingFeatureId":Ljava/lang/String;
    .local v44, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v45    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v46    # "callingPackage":Ljava/lang/String;
    .restart local v64    # "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    .restart local v67    # "userId":I
    iget-object v8, v6, Lcom/android/server/wm/ActivityStarter$Request;->ephemeralIntent:Landroid/content/Intent;

    .line 1156
    .local v8, "originalIntent":Landroid/content/Intent;
    if-eqz v8, :cond_809

    invoke-virtual {v8}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v11

    if-nez v11, :cond_7cc

    .line 1157
    invoke-virtual {v8}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_7c9

    goto :goto_7cc

    :cond_7c9
    move/from16 v13, v67

    goto :goto_80b

    .line 1158
    :cond_7cc
    :goto_7cc
    invoke-virtual {v8}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v11

    if-eqz v11, :cond_7db

    .line 1159
    invoke-virtual {v8}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v11

    invoke-virtual {v11}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v11

    goto :goto_7df

    .line 1160
    :cond_7db
    invoke-virtual {v8}, Landroid/content/Intent;->getPackage()Ljava/lang/String;

    move-result-object v11

    :goto_7df
    nop

    .line 1161
    .local v11, "targetPackageName":Ljava/lang/String;
    iget-object v12, v2, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v12}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManagerInternalLocked()Landroid/content/pm/PackageManagerInternal;

    move-result-object v12

    .line 1162
    move/from16 v13, v67

    .end local v67    # "userId":I
    .local v13, "userId":I
    invoke-virtual {v12, v11, v5, v13}, Landroid/content/pm/PackageManagerInternal;->filterAppAccess(Ljava/lang/String;II)Z

    move-result v12

    if-eqz v12, :cond_80b

    .line 1163
    if-eqz v44, :cond_803

    .line 1164
    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v21, -0x1

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v20, v44

    move-object/from16 v22, v42

    move/from16 v23, v3

    invoke-virtual/range {v20 .. v27}, Lcom/android/server/wm/ActivityRecord;->sendResult(ILjava/lang/String;IILandroid/content/Intent;Landroid/os/IBinder;Lcom/android/server/uri/NeededUriGrants;)V

    .line 1168
    :cond_803
    invoke-static/range {v38 .. v38}, Lcom/android/server/wm/SafeActivityOptions;->abort(Lcom/android/server/wm/SafeActivityOptions;)V

    .line 1169
    const/16 v12, -0x5c

    return v12

    .line 1156
    .end local v11    # "targetPackageName":Ljava/lang/String;
    .end local v13    # "userId":I
    .restart local v67    # "userId":I
    :cond_809
    move/from16 v13, v67

    .line 1172
    .end local v67    # "userId":I
    .restart local v13    # "userId":I
    :cond_80b
    :goto_80b
    throw v0

    .line 939
    .end local v0    # "e":Ljava/lang/SecurityException;
    .end local v1    # "inTask":Lcom/android/server/wm/Task;
    .end local v3    # "requestCode":I
    .end local v4    # "caller":Landroid/app/IApplicationThread;
    .end local v5    # "callingUid":I
    .end local v7    # "intent":Landroid/content/Intent;
    .end local v8    # "originalIntent":Landroid/content/Intent;
    .end local v9    # "resolvedType":Ljava/lang/String;
    .end local v10    # "aInfo":Landroid/content/pm/ActivityInfo;
    .end local v13    # "userId":I
    .end local v28    # "realCallingUid":I
    .end local v29    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    .end local v30    # "startFlags":I
    .end local v31    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .end local v32    # "resultRootTask":Lcom/android/server/wm/Task;
    .end local v33    # "previousStart":Lcom/android/server/wm/ActivityRecord;
    .end local v34    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .end local v35    # "rInfo":Landroid/content/pm/ResolveInfo;
    .end local v36    # "err":I
    .end local v37    # "realCallingPid":I
    .end local v38    # "options":Lcom/android/server/wm/SafeActivityOptions;
    .end local v39    # "resultTo":Landroid/os/IBinder;
    .end local v40    # "verificationBundle":Landroid/os/Bundle;
    .end local v41    # "callingPid":I
    .end local v42    # "resultWho":Ljava/lang/String;
    .end local v43    # "callingFeatureId":Ljava/lang/String;
    .end local v44    # "resultRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v45    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v46    # "callingPackage":Ljava/lang/String;
    .end local v57    # "launchMode":I
    .end local v58    # "launchFlags":I
    .end local v64    # "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    :cond_80c
    move-object v6, v14

    move-object v2, v15

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Need to specify a reason."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private findCandidateTaskFragment(Lcom/android/server/wm/Task;)Lcom/android/server/wm/TaskFragment;
    .registers 9
    .param p1, "task"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 3051
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    goto :goto_d

    :cond_c
    move-object v0, v1

    .line 3052
    .local v0, "sourceTaskFragment":Lcom/android/server/wm/TaskFragment;
    :goto_d
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_13
    if-ltz v2, :cond_57

    .line 3053
    invoke-virtual {p1, v2}, Lcom/android/server/wm/WindowContainer;->getChildAt(I)Lcom/android/server/wm/WindowContainer;

    move-result-object v3

    .line 3054
    .local v3, "wc":Lcom/android/server/wm/WindowContainer;, "Lcom/android/server/wm/WindowContainer<*>;"
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v4

    .line 3055
    .local v4, "activity":Lcom/android/server/wm/ActivityRecord;
    if-eqz v4, :cond_25

    .line 3056
    iget-boolean v5, v4, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    if-eqz v5, :cond_24

    .line 3057
    goto :goto_54

    .line 3060
    :cond_24
    return-object v1

    .line 3062
    :cond_25
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v5

    .line 3063
    .local v5, "taskFragment":Lcom/android/server/wm/TaskFragment;
    nop

    nop

    if-eqz v5, :cond_54

    invoke-virtual {v5}, Lcom/android/server/wm/TaskFragment;->isRemovalRequested()Z

    move-result v6

    if-eqz v6, :cond_34

    .line 3065
    goto :goto_54

    .line 3067
    :cond_34
    new-instance v6, Lcom/android/server/wm/ActivityStarter$$ExternalSyntheticLambda0;

    invoke-direct {v6}, Lcom/android/server/wm/ActivityStarter$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v5, v6}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v6

    if-nez v6, :cond_40

    .line 3069
    goto :goto_54

    .line 3071
    :cond_40
    invoke-virtual {v5}, Lcom/android/server/wm/TaskFragment;->isIsolatedNav()Z

    move-result v6

    if-eqz v6, :cond_47

    .line 3073
    return-object v1

    .line 3075
    :cond_47
    if-eqz v0, :cond_4c

    if-ne v0, v5, :cond_4c

    .line 3077
    return-object v5

    .line 3079
    :cond_4c
    invoke-virtual {v5}, Lcom/android/server/wm/TaskFragment;->isPinned()Z

    move-result v6

    if-eqz v6, :cond_53

    .line 3081
    goto :goto_54

    .line 3083
    :cond_53
    return-object v5

    .line 3052
    .end local v3    # "wc":Lcom/android/server/wm/WindowContainer;, "Lcom/android/server/wm/WindowContainer<*>;"
    .end local v4    # "activity":Lcom/android/server/wm/ActivityRecord;
    .end local v5    # "taskFragment":Lcom/android/server/wm/TaskFragment;
    :cond_54
    :goto_54
    add-int/lit8 v2, v2, -0x1

    goto :goto_13

    :cond_57
    nop

    .line 3085
    .end local v2    # "i":I
    return-object v1
.end method

.method static getExternalResult(I)I
    .registers 2
    .param p0, "result"    # I

    .line 1432
    const/16 v0, 0x66

    if-eq p0, v0, :cond_6

    move v0, p0

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private getOrCreateRootTask(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;Landroid/app/ActivityOptions;)Lcom/android/server/wm/Task;
    .registers 14
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "launchFlags"    # I
    .param p3, "task"    # Lcom/android/server/wm/Task;
    .param p4, "aOptions"    # Landroid/app/ActivityOptions;

    .line 3170
    if-eqz p4, :cond_8

    .line 3171
    invoke-virtual {p4}, Landroid/app/ActivityOptions;->getAvoidMoveToFront()Z

    move-result v0

    if-nez v0, :cond_f

    :cond_8
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    if-nez v0, :cond_f

    const/4 v0, 0x1

    :goto_d
    move v6, v0

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_d

    .line 3172
    .local v6, "onTop":Z
    :goto_11
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    :goto_1b
    move-object v5, v0

    goto :goto_1f

    :cond_1d
    const/4 v0, 0x0

    goto :goto_1b

    .line 3173
    .local v5, "sourceTask":Lcom/android/server/wm/Task;
    :goto_1f
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v7, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    move-object v2, p1

    move-object v3, p4

    move-object v4, p3

    move v8, p2

    invoke-virtual/range {v1 .. v8}, Lcom/android/server/wm/RootWindowContainer;->getOrCreateRootTask(Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/Task;Lcom/android/server/wm/Task;ZLcom/android/server/wm/LaunchParamsController$LaunchParams;I)Lcom/android/server/wm/Task;

    move-result-object v0

    return-object v0
.end method

.method private handleBackgroundActivityAbort(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 15
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;

    .line 1413
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->isBackgroundActivityStartsEnabled()Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 1414
    .local v0, "abort":Z
    if-nez v0, :cond_c

    .line 1415
    const/4 v1, 0x0

    return v1

    .line 1417
    :cond_c
    iget-object v10, p1, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    .line 1418
    .local v10, "resultRecord":Lcom/android/server/wm/ActivityRecord;
    iget-object v11, p1, Lcom/android/server/wm/ActivityRecord;->resultWho:Ljava/lang/String;

    .line 1419
    .local v11, "resultWho":Ljava/lang/String;
    iget v12, p1, Lcom/android/server/wm/ActivityRecord;->requestCode:I

    .line 1420
    .local v12, "requestCode":I
    if-eqz v10, :cond_1f

    .line 1421
    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v3, -0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v2, v10

    move-object v4, v11

    move v5, v12

    invoke-virtual/range {v2 .. v9}, Lcom/android/server/wm/ActivityRecord;->sendResult(ILjava/lang/String;IILandroid/content/Intent;Landroid/os/IBinder;Lcom/android/server/uri/NeededUriGrants;)V

    .line 1426
    :cond_1f
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getOptions()Landroid/app/ActivityOptions;

    move-result-object v2

    invoke-static {v2}, Landroid/app/ActivityOptions;->abort(Landroid/app/ActivityOptions;)V

    .line 1427
    return v1
.end method

.method private handleStartResult(Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;ILcom/android/server/wm/Transition;Landroid/window/RemoteTransition;)Lcom/android/server/wm/Task;
    .registers 22
    .param p1, "started"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "options"    # Landroid/app/ActivityOptions;
    .param p3, "result"    # I
    .param p4, "newTransition"    # Lcom/android/server/wm/Transition;
    .param p5, "remoteTransition"    # Landroid/window/RemoteTransition;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1613
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    iget-object v3, v0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-boolean v3, v3, Lcom/android/server/wm/ActivityTaskSupervisor;->mUserLeaving:Z

    .line 1614
    .local v3, "userLeaving":Z
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    const/4 v5, 0x0

    iput-boolean v5, v4, Lcom/android/server/wm/ActivityTaskSupervisor;->mUserLeaving:Z

    .line 1615
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v4

    .line 1617
    .local v4, "currentRootTask":Lcom/android/server/wm/Task;
    if-eqz v4, :cond_17

    move-object v6, v4

    goto :goto_19

    :cond_17
    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 1619
    .local v6, "startedActivityRootTask":Lcom/android/server/wm/Task;
    :goto_19
    invoke-static/range {p3 .. p3}, Landroid/app/ActivityManager;->isStartResultSuccessful(I)Z

    move-result v7

    const/4 v9, 0x1

    if-eqz v7, :cond_109

    if-nez v6, :cond_26

    move-object/from16 v8, p5

    goto/16 :goto_10b

    .line 1642
    :cond_26
    invoke-static {}, Landroid/security/Flags;->contentUriPermissionApis()Z

    move-result v7

    if-eqz v7, :cond_35

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v7

    if-eqz v7, :cond_35

    .line 1643
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->computeInitialCallerInfo()V

    .line 1648
    :cond_35
    if-eqz p2, :cond_40

    invoke-virtual/range {p2 .. p2}, Landroid/app/ActivityOptions;->getTaskAlwaysOnTop()Z

    move-result v7

    if-eqz v7, :cond_40

    .line 1649
    invoke-virtual {v6, v9}, Lcom/android/server/wm/Task;->setAlwaysOnTop(Z)V

    .line 1655
    :cond_40
    invoke-virtual {v6}, Lcom/android/server/wm/TaskFragment;->topRunningActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v7

    .line 1656
    .local v7, "currentTop":Lcom/android/server/wm/ActivityRecord;
    if-eqz v7, :cond_53

    invoke-virtual {v7}, Lcom/android/server/wm/ActivityRecord;->shouldUpdateConfigForDisplayChanged()Z

    move-result v10

    if-eqz v10, :cond_53

    .line 1657
    iget-object v10, v0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v11, v7, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v10, v7, v11, v5}, Lcom/android/server/wm/RootWindowContainer;->ensureVisibilityAndConfig(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/DisplayContent;Z)V

    .line 1661
    :cond_53
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->avoidMoveToFront()Z

    move-result v10

    if-nez v10, :cond_72

    iget-boolean v10, v0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    if-eqz v10, :cond_72

    iget-object v10, v0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget v11, v1, Lcom/android/server/wm/ActivityRecord;->launchedFromUid:I

    .line 1662
    invoke-virtual {v10, v11}, Lcom/android/server/wm/RootWindowContainer;->hasVisibleWindowAboveButDoesNotOwnNotificationShade(I)Z

    move-result v10

    if-eqz v10, :cond_72

    .line 1667
    iget-object v10, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v10}, Lcom/android/server/wm/ActivityTaskManagerService;->getStatusBarManagerInternal()Lcom/android/server/statusbar/StatusBarManagerInternal;

    move-result-object v10

    .line 1668
    .local v10, "statusBar":Lcom/android/server/statusbar/StatusBarManagerInternal;
    if-eqz v10, :cond_72

    .line 1670
    invoke-interface {v10}, Lcom/android/server/statusbar/StatusBarManagerInternal;->collapsePanels()V

    .line 1675
    .end local v10    # "statusBar":Lcom/android/server/statusbar/StatusBarManagerInternal;
    :cond_72
    iget-object v10, v1, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    .line 1676
    .local v10, "transitionController":Lcom/android/server/wm/TransitionController;
    if-eqz v2, :cond_79

    const/4 v11, 0x2

    if-ne v2, v11, :cond_7a

    :cond_79
    goto :goto_7c

    :cond_7a
    move v11, v5

    goto :goto_7d

    :goto_7c
    move v11, v9

    .line 1677
    .local v11, "isStarted":Z
    :goto_7d
    if-eqz p2, :cond_87

    invoke-virtual/range {p2 .. p2}, Landroid/app/ActivityOptions;->getTransientLaunch()Z

    move-result v12

    if-eqz v12, :cond_87

    move v12, v9

    goto :goto_88

    :cond_87
    move v12, v5

    .line 1681
    .local v12, "isTransientLaunch":Z
    :goto_88
    if-eqz v12, :cond_94

    iget-object v13, v0, Lcom/android/server/wm/ActivityStarter;->mPriorAboveTask:Lcom/android/server/wm/Task;

    if-eqz v13, :cond_94

    iget-boolean v13, v0, Lcom/android/server/wm/ActivityStarter;->mDisplayLockAndOccluded:Z

    if-eqz v13, :cond_94

    move v13, v9

    goto :goto_95

    :cond_94
    move v13, v5

    .line 1683
    .local v13, "forceTransientTransition":Z
    :goto_95
    if-eqz v11, :cond_9b

    .line 1686
    invoke-virtual {v10, v1}, Lcom/android/server/wm/TransitionController;->collectExistenceChange(Lcom/android/server/wm/WindowContainer;)V

    goto :goto_b7

    .line 1687
    :cond_9b
    const/4 v14, 0x3

    if-ne v2, v14, :cond_b7

    if-eqz p4, :cond_b7

    iget-object v14, v0, Lcom/android/server/wm/ActivityStarter;->mMovedToTopActivity:Lcom/android/server/wm/ActivityRecord;

    if-nez v14, :cond_b7

    .line 1691
    invoke-virtual {v10}, Lcom/android/server/wm/TransitionController;->hasOrderChanges()Z

    move-result v14

    if-nez v14, :cond_b7

    .line 1692
    invoke-virtual {v10, v6}, Lcom/android/server/wm/TransitionController;->isTransientHide(Lcom/android/server/wm/Task;)Z

    move-result v14

    if-nez v14, :cond_b7

    .line 1694
    if-nez v13, :cond_b7

    .line 1695
    invoke-virtual/range {p4 .. p4}, Lcom/android/server/wm/Transition;->abort()V

    .line 1696
    const/4 v14, 0x0

    .end local p4    # "newTransition":Lcom/android/server/wm/Transition;
    .local v14, "newTransition":Lcom/android/server/wm/Transition;
    goto :goto_b9

    .line 1699
    .end local v14    # "newTransition":Lcom/android/server/wm/Transition;
    .restart local p4    # "newTransition":Lcom/android/server/wm/Transition;
    :cond_b7
    :goto_b7
    move-object/from16 v14, p4

    .end local p4    # "newTransition":Lcom/android/server/wm/Transition;
    .restart local v14    # "newTransition":Lcom/android/server/wm/Transition;
    :goto_b9
    if-eqz v13, :cond_da

    .line 1700
    iget-object v15, v0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v10, v15}, Lcom/android/server/wm/TransitionController;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1701
    iget-object v15, v0, Lcom/android/server/wm/ActivityStarter;->mPriorAboveTask:Lcom/android/server/wm/Task;

    invoke-virtual {v10, v15}, Lcom/android/server/wm/TransitionController;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1704
    iget-object v15, v0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v8, v0, Lcom/android/server/wm/ActivityStarter;->mPriorAboveTask:Lcom/android/server/wm/Task;

    invoke-virtual {v10, v15, v8}, Lcom/android/server/wm/TransitionController;->setTransientLaunch(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;)V

    .line 1705
    iget-object v8, v0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v8}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v8

    .line 1707
    .local v8, "dc":Lcom/android/server/wm/DisplayContent;
    iget-object v15, v8, Lcom/android/server/wm/DisplayContent;->mWallpaperController:Lcom/android/server/wm/WallpaperController;

    invoke-virtual {v15}, Lcom/android/server/wm/WallpaperController;->adjustWallpaperWindows()V

    .line 1709
    invoke-virtual {v10, v8, v9}, Lcom/android/server/wm/TransitionController;->setReady(Lcom/android/server/wm/WindowContainer;Z)V

    .line 1711
    .end local v8    # "dc":Lcom/android/server/wm/DisplayContent;
    :cond_da
    if-nez v3, :cond_df

    .line 1713
    invoke-virtual {v10, v5}, Lcom/android/server/wm/TransitionController;->setCanPipOnFinish(Z)V

    .line 1715
    :cond_df
    if-eqz v14, :cond_f4

    .line 1716
    nop

    .line 1717
    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mTargetTask:Lcom/android/server/wm/Task;

    if-nez v5, :cond_eb

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v5

    goto :goto_ed

    :cond_eb
    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mTargetTask:Lcom/android/server/wm/Task;

    .line 1716
    :goto_ed
    move-object/from16 v8, p5

    const/4 v9, 0x0

    invoke-virtual {v10, v14, v5, v8, v9}, Lcom/android/server/wm/TransitionController;->requestStartTransition(Lcom/android/server/wm/Transition;Lcom/android/server/wm/Task;Landroid/window/RemoteTransition;Landroid/window/TransitionRequestInfo$DisplayChange;)Lcom/android/server/wm/Transition;

    goto :goto_108

    .line 1719
    :cond_f4
    move-object/from16 v8, p5

    if-nez v2, :cond_103

    iget-object v9, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    sget-object v15, Lcom/android/server/wm/ActivityRecord$State;->RESUMED:Lcom/android/server/wm/ActivityRecord$State;

    invoke-virtual {v9, v15}, Lcom/android/server/wm/ActivityRecord;->isState(Lcom/android/server/wm/ActivityRecord$State;)Z

    move-result v9

    if-eqz v9, :cond_103

    goto :goto_108

    .line 1721
    :cond_103
    if-eqz v11, :cond_108

    .line 1723
    invoke-virtual {v10, v1, v5}, Lcom/android/server/wm/TransitionController;->setReady(Lcom/android/server/wm/WindowContainer;Z)V

    .line 1725
    :cond_108
    :goto_108
    return-object v6

    .line 1619
    .end local v7    # "currentTop":Lcom/android/server/wm/ActivityRecord;
    .end local v10    # "transitionController":Lcom/android/server/wm/TransitionController;
    .end local v11    # "isStarted":Z
    .end local v12    # "isTransientLaunch":Z
    .end local v13    # "forceTransientTransition":Z
    .end local v14    # "newTransition":Lcom/android/server/wm/Transition;
    .restart local p4    # "newTransition":Lcom/android/server/wm/Transition;
    :cond_109
    move-object/from16 v8, p5

    .line 1623
    :goto_10b
    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v5

    if-eqz v5, :cond_11b

    .line 1624
    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    const-string v7, "startActivity"

    invoke-virtual {v5, v7, v9}, Lcom/android/server/wm/ActivityRecord;->finishIfPossible(Ljava/lang/String;Z)I

    goto :goto_12e

    .line 1625
    :cond_11b
    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v5

    if-eqz v5, :cond_12e

    .line 1626
    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v5

    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v5, v7}, Lcom/android/server/wm/WindowContainer;->removeChild(Lcom/android/server/wm/WindowContainer;)V

    .line 1630
    :cond_12e
    :goto_12e
    if-eqz v6, :cond_14b

    invoke-virtual {v6}, Lcom/android/server/wm/TaskFragment;->isAttached()Z

    move-result v5

    if-eqz v5, :cond_14b

    .line 1631
    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->hasActivity()Z

    move-result v5

    if-nez v5, :cond_14b

    .line 1632
    invoke-virtual {v6}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v5

    if-nez v5, :cond_14b

    iget-boolean v5, v6, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    if-nez v5, :cond_14b

    .line 1634
    const-string v5, "handleStartResult"

    invoke-virtual {v6, v5}, Lcom/android/server/wm/Task;->removeIfPossible(Ljava/lang/String;)V

    .line 1636
    :cond_14b
    if-eqz p4, :cond_150

    .line 1637
    invoke-virtual/range {p4 .. p4}, Lcom/android/server/wm/Transition;->abort()V

    .line 1639
    :cond_150
    const/4 v5, 0x0

    return-object v5
.end method

.method static isDocumentLaunchesIntoExisting(I)Z
    .registers 2
    .param p0, "flags"    # I

    .line 3186
    const/high16 v0, 0x80000

    and-int/2addr v0, p0

    if-eqz v0, :cond_c

    const/high16 v0, 0x8000000

    and-int/2addr v0, p0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private isLaunchModeOneOf(II)Z
    .registers 4
    .param p1, "mode1"    # I
    .param p2, "mode2"    # I

    .line 3178
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-eq p1, v0, :cond_8

    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-ne p2, v0, :cond_9

    :cond_8
    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method private isLaunchModeOneOf(III)Z
    .registers 5
    .param p1, "mode1"    # I
    .param p2, "mode2"    # I
    .param p3, "mode3"    # I

    .line 3182
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-eq p1, v0, :cond_c

    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-eq p2, v0, :cond_c

    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-ne p3, v0, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method private logPIOnlyCreatorAllowsBAL()V
    .registers 4

    .line 1983
    invoke-direct {p0}, Lcom/android/server/wm/ActivityStarter;->avoidMoveToFrontPIOnlyCreatorAllows()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 1984
    :cond_7
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    .line 1985
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iget v1, p0, Lcom/android/server/wm/ActivityStarter;->mRealCallingUid:I

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v0

    .line 1986
    .local v0, "realCallingPackage":Ljava/lang/String;
    if-nez v0, :cond_2a

    .line 1987
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wm/ActivityStarter;->mRealCallingUid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1989
    :cond_2a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Without Android 15 BAL hardening this activity would be moved to the foreground. The activity is started by a PendingIntent. However, only the creator of the PendingIntent allows BAL while the sender does not allow BAL. realCallingPackage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; callingPackage: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v2, v2, Lcom/android/server/wm/ActivityStarter$Request;->callingPackage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "; mTargetRootTask:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "; mIntent: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "; mTargetRootTask.getTopNonFinishingActivity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 1997
    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "; mTargetRootTask.getRootActivity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 1998
    invoke-virtual {v2}, Lcom/android/server/wm/Task;->getRootActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1989
    const-string v2, "ActivityTaskManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1999
    return-void
.end method

.method private onExecutionComplete()V
    .registers 2

    .line 1440
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mController:Lcom/android/server/wm/ActivityStartController;

    invoke-virtual {v0, p0}, Lcom/android/server/wm/ActivityStartController;->onExecutionComplete(Lcom/android/server/wm/ActivityStarter;)V

    .line 1441
    return-void
.end method

.method private onExecutionStarted()V
    .registers 2

    .line 1444
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mController:Lcom/android/server/wm/ActivityStartController;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityStartController;->onExecutionStarted()V

    .line 1445
    return-void
.end method

.method private recordTransientLaunchIfNeeded(Lcom/android/server/wm/ActivityRecord;)V
    .registers 4
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;

    .line 2002
    if-eqz p1, :cond_6

    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mTransientLaunch:Z

    if-nez v0, :cond_7

    :cond_6
    goto :goto_1b

    .line 2003
    :cond_7
    iget-object v0, p1, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    .line 2004
    .local v0, "controller":Lcom/android/server/wm/TransitionController;
    invoke-virtual {v0}, Lcom/android/server/wm/TransitionController;->isCollecting()Z

    move-result v1

    if-eqz v1, :cond_1a

    invoke-virtual {v0, p1}, Lcom/android/server/wm/TransitionController;->isTransientCollect(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v1

    if-nez v1, :cond_1a

    .line 2005
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mPriorAboveTask:Lcom/android/server/wm/Task;

    invoke-virtual {v0, p1, v1}, Lcom/android/server/wm/TransitionController;->setTransientLaunch(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;)V

    .line 2007
    :cond_1a
    return-void

    .line 2002
    .end local v0    # "controller":Lcom/android/server/wm/TransitionController;
    :goto_1b
    return-void
.end method

.method private resolveReusableTask(Z)Lcom/android/server/wm/Task;
    .registers 12
    .param p1, "includeLaunchedFromBubble"    # Z

    .line 2776
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->getLaunchTaskId()I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_24

    .line 2777
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v2}, Landroid/app/ActivityOptions;->getLaunchTaskId()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/server/wm/RootWindowContainer;->anyTaskForId(I)Lcom/android/server/wm/Task;

    move-result-object v0

    .line 2778
    .local v0, "launchTask":Lcom/android/server/wm/Task;
    if-eqz v0, :cond_23

    invoke-virtual {v0}, Lcom/android/server/wm/Task;->isLeafTask()Z

    move-result v2

    if-eqz v2, :cond_23

    .line 2779
    return-object v0

    .line 2781
    :cond_23
    return-object v1

    .line 2789
    .end local v0    # "launchTask":Lcom/android/server/wm/Task;
    :cond_24
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v2, 0x10000000

    and-int/2addr v0, v2

    const/4 v2, 0x3

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x0

    if-eqz v0, :cond_36

    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v6, 0x8000000

    and-int/2addr v0, v6

    if-eqz v0, :cond_3c

    .line 2791
    :cond_36
    invoke-direct {p0, v2, v4}, Lcom/android/server/wm/ActivityStarter;->isLaunchModeOneOf(II)Z

    move-result v0

    if-eqz v0, :cond_3e

    :cond_3c
    move v0, v3

    goto :goto_3f

    :cond_3e
    move v0, v5

    .line 2795
    .local v0, "putIntoExistingTask":Z
    :goto_3f
    iget-object v6, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    if-nez v6, :cond_4b

    iget-object v6, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v6, v6, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    if-nez v6, :cond_4b

    move v6, v3

    goto :goto_4c

    :cond_4b
    move v6, v5

    :goto_4c
    and-int/2addr v0, v6

    .line 2796
    const/4 v6, 0x0

    .line 2797
    .local v6, "intentActivity":Lcom/android/server/wm/ActivityRecord;
    if-eqz v0, :cond_116

    .line 2798
    iget v7, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-ne v2, v7, :cond_78

    .line 2801
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v4, v4, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v2, v3, v4, v5}, Lcom/android/server/wm/RootWindowContainer;->findActivity(Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Z)Lcom/android/server/wm/ActivityRecord;

    move-result-object v6

    .line 2805
    if-eqz v6, :cond_116

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v2

    if-eqz v2, :cond_116

    .line 2806
    invoke-virtual {v6}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v2

    if-nez v2, :cond_116

    .line 2807
    const-string v2, "Removes redundant singleInstance"

    invoke-virtual {v6, v2}, Lcom/android/server/wm/ActivityRecord;->destroyIfPossible(Ljava/lang/String;)Z

    .line 2808
    const/4 v6, 0x0

    goto/16 :goto_116

    .line 2810
    :cond_78
    iget v2, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/lit16 v2, v2, 0x1000

    if-eqz v2, :cond_92

    .line 2813
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v7, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    iget-object v8, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v8, v8, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget v9, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-eq v4, v9, :cond_8b

    goto :goto_8c

    :cond_8b
    move v3, v5

    :goto_8c
    invoke-virtual {v2, v7, v8, v3}, Lcom/android/server/wm/RootWindowContainer;->findActivity(Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Z)Lcom/android/server/wm/ActivityRecord;

    move-result-object v6

    goto/16 :goto_116

    .line 2817
    :cond_92
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v7, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 2818
    invoke-virtual {v2, v3, v7, p1}, Lcom/android/server/wm/RootWindowContainer;->findTask(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/TaskDisplayArea;Z)Lcom/android/server/wm/ActivityRecord;

    move-result-object v6

    .line 2820
    invoke-static {}, Lcom/motorola/server/policy/MotoAppLockController;->getInstance()Lcom/motorola/server/policy/MotoAppLockController;

    move-result-object v2

    invoke-virtual {v2}, Lcom/motorola/server/policy/MotoAppLockController;->isEnable()Z

    move-result v2

    nop

    if-eqz v2, :cond_116

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 2821
    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskSupervisor;->getKeyguardController()Lcom/android/server/wm/KeyguardController;

    move-result-object v2

    invoke-virtual {v2, v5}, Lcom/android/server/wm/KeyguardController;->isKeyguardLocked(I)Z

    move-result v2

    if-eqz v2, :cond_116

    iget v2, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-ne v2, v4, :cond_116

    if-eqz v6, :cond_116

    .line 2824
    invoke-virtual {v6}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    if-eqz v2, :cond_116

    .line 2825
    invoke-virtual {v6}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v2

    iget v3, p0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    if-ne v2, v3, :cond_116

    .line 2826
    invoke-virtual {v6}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->topRunningActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 2827
    .local v2, "tmpTopRunningActivity":Lcom/android/server/wm/ActivityRecord;
    if-eqz v2, :cond_116

    iget-object v3, v2, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    if-eqz v3, :cond_116

    iget-object v3, v2, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    .line 2829
    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.motorola.applock.protect"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    nop

    if-nez v3, :cond_f2

    iget-object v3, v2, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    .line 2830
    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.motorola.applock.keyguard"

    invoke-virtual {v4, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_116

    .line 2831
    :cond_f2
    sget-boolean v3, Landroid/os/Build;->IS_DEBUGGABLE:Z

    if-eqz v3, :cond_115

    .line 2832
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " is locked, so will create new task for "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "ActivityTaskManager"

    invoke-static {v4, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2835
    :cond_115
    const/4 v6, 0x0

    .line 2841
    .end local v2    # "tmpTopRunningActivity":Lcom/android/server/wm/ActivityRecord;
    :cond_116
    :goto_116
    if-eqz v6, :cond_132

    iget v2, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    const/4 v3, 0x4

    if-ne v2, v3, :cond_132

    .line 2842
    invoke-virtual {v6}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/Task;->getRootActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    iget-object v2, v2, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v3, v3, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    invoke-virtual {v2, v3}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_132

    .line 2846
    const/4 v6, 0x0

    .line 2849
    :cond_132
    nop

    nop

    if-eqz v6, :cond_14d

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    .line 2850
    invoke-virtual {v2}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v2

    if-nez v2, :cond_144

    invoke-virtual {v6}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v2

    if-eqz v2, :cond_14d

    .line 2851
    :cond_144
    invoke-virtual {v6}, Lcom/android/server/wm/ActivityRecord;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    if-eq v2, v3, :cond_14d

    .line 2853
    const/4 v6, 0x0

    .line 2856
    :cond_14d
    if-eqz v6, :cond_153

    invoke-virtual {v6}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    :cond_153
    return-object v1
.end method

.method private resolveToHeavyWeightSwitcherIfNeeded()I
    .registers 19

    .line 840
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v1, v1, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    const/4 v2, 0x0

    if-eqz v1, :cond_1b

    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-boolean v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mHasHeavyWeightFeature:Z

    if-eqz v1, :cond_1b

    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v1, v1, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v1, v1, Landroid/content/pm/ApplicationInfo;->privateFlags:I

    and-int/lit8 v1, v1, 0x2

    if-nez v1, :cond_1d

    :cond_1b
    goto/16 :goto_18e

    .line 846
    :cond_1d
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v1, v1, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;

    iget-object v3, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v3, v3, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget-object v3, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_32

    .line 848
    return v2

    .line 851
    :cond_32
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mHeavyWeightProcess:Lcom/android/server/wm/WindowProcessController;

    .line 852
    .local v1, "heavy":Lcom/android/server/wm/WindowProcessController;
    nop

    nop

    if-eqz v1, :cond_18d

    iget-object v3, v1, Lcom/android/server/wm/WindowProcessController;->mInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v4, v4, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    nop

    if-ne v3, v4, :cond_59

    iget-object v3, v1, Lcom/android/server/wm/WindowProcessController;->mName:Ljava/lang/String;

    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v4, v4, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;

    .line 853
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_59

    goto/16 :goto_18d

    .line 857
    :cond_59
    iget-object v3, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v3, v3, Lcom/android/server/wm/ActivityStarter$Request;->callingUid:I

    .line 858
    .local v3, "appCallingUid":I
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v4, v4, Lcom/android/server/wm/ActivityStarter$Request;->caller:Landroid/app/IApplicationThread;

    if-eqz v4, :cond_b4

    .line 859
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v5, v5, Lcom/android/server/wm/ActivityStarter$Request;->caller:Landroid/app/IApplicationThread;

    invoke-virtual {v4, v5}, Lcom/android/server/wm/ActivityTaskManagerService;->getProcessController(Landroid/app/IApplicationThread;)Lcom/android/server/wm/WindowProcessController;

    move-result-object v4

    .line 860
    .local v4, "callerApp":Lcom/android/server/wm/WindowProcessController;
    if-eqz v4, :cond_74

    .line 861
    iget-object v5, v4, Lcom/android/server/wm/WindowProcessController;->mInfo:Landroid/content/pm/ApplicationInfo;

    iget v3, v5, Landroid/content/pm/ApplicationInfo;->uid:I

    goto :goto_b4

    .line 863
    :cond_74
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unable to find app for caller "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v5, v5, Lcom/android/server/wm/ActivityStarter$Request;->caller:Landroid/app/IApplicationThread;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " (pid="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v5, v5, Lcom/android/server/wm/ActivityStarter$Request;->callingPid:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ") when starting: "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v5, v5, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    .line 864
    invoke-virtual {v5}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 863
    const-string v5, "ActivityTaskManager"

    invoke-static {v5, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 865
    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v2, v2, Lcom/android/server/wm/ActivityStarter$Request;->activityOptions:Lcom/android/server/wm/SafeActivityOptions;

    invoke-static {v2}, Lcom/android/server/wm/SafeActivityOptions;->abort(Lcom/android/server/wm/SafeActivityOptions;)V

    .line 866
    const/16 v2, -0x5e

    return v2

    .line 870
    .end local v4    # "callerApp":Lcom/android/server/wm/WindowProcessController;
    :cond_b4
    :goto_b4
    iget-object v5, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v10, v4, Lcom/android/server/wm/ActivityStarter$Request;->userId:I

    const/4 v4, 0x1

    new-array v14, v4, [Landroid/content/Intent;

    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v6, v6, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    aput-object v6, v14, v2

    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v6, v6, Lcom/android/server/wm/ActivityStarter$Request;->resolvedType:Ljava/lang/String;

    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v15

    const/high16 v16, 0x50000000

    const/16 v17, 0x0

    const/4 v6, 0x2

    const-string v7, "android"

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move v9, v3

    invoke-virtual/range {v5 .. v17}, Lcom/android/server/wm/ActivityTaskManagerService;->getIntentSenderLocked(ILjava/lang/String;Ljava/lang/String;IILandroid/os/IBinder;Ljava/lang/String;I[Landroid/content/Intent;[Ljava/lang/String;ILandroid/os/Bundle;)Landroid/content/IIntentSender;

    move-result-object v5

    .line 878
    .local v5, "target":Landroid/content/IIntentSender;
    new-instance v6, Landroid/content/Intent;

    invoke-direct {v6}, Landroid/content/Intent;-><init>()V

    .line 879
    .local v6, "newIntent":Landroid/content/Intent;
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v7, v7, Lcom/android/server/wm/ActivityStarter$Request;->requestCode:I

    if-ltz v7, :cond_eb

    .line 881
    const-string v7, "has_result"

    invoke-virtual {v6, v7, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 883
    :cond_eb
    new-instance v7, Landroid/content/IntentSender;

    invoke-direct {v7, v5}, Landroid/content/IntentSender;-><init>(Landroid/content/IIntentSender;)V

    const-string v8, "intent"

    invoke-virtual {v6, v8, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 884
    invoke-virtual {v1, v6}, Lcom/android/server/wm/WindowProcessController;->updateIntentForHeavyWeightActivity(Landroid/content/Intent;)V

    .line 885
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v7, v7, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v7, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v8, "new_app"

    invoke-virtual {v6, v8, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 887
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v7, v7, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    invoke-virtual {v7}, Landroid/content/Intent;->getFlags()I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 888
    const-class v7, Lcom/android/internal/app/HeavyWeightSwitcherActivity;

    .line 889
    invoke-virtual {v7}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v7

    .line 888
    const-string v8, "android"

    invoke-virtual {v6, v8, v7}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 890
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object v6, v7, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    .line 891
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    const/4 v8, 0x0

    iput-object v8, v7, Lcom/android/server/wm/ActivityStarter$Request;->resolvedType:Ljava/lang/String;

    .line 892
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object v8, v7, Lcom/android/server/wm/ActivityStarter$Request;->caller:Landroid/app/IApplicationThread;

    .line 893
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v9

    iput v9, v7, Lcom/android/server/wm/ActivityStarter$Request;->callingUid:I

    .line 894
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v9

    iput v9, v7, Lcom/android/server/wm/ActivityStarter$Request;->callingPid:I

    .line 895
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-boolean v4, v7, Lcom/android/server/wm/ActivityStarter$Request;->componentSpecified:Z

    .line 896
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v9, v0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v10, v7, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v12, v7, Lcom/android/server/wm/ActivityStarter$Request;->userId:I

    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v7, v7, Lcom/android/server/wm/ActivityStarter$Request;->callingUid:I

    iget-object v11, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v11, v11, Lcom/android/server/wm/ActivityStarter$Request;->realCallingUid:I

    iget-object v13, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v13, v13, Lcom/android/server/wm/ActivityStarter$Request;->filterCallingUid:I

    .line 898
    invoke-static {v7, v11, v13}, Lcom/android/server/wm/ActivityStarter;->computeResolveFilterUid(III)I

    move-result v14

    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v15, v7, Lcom/android/server/wm/ActivityStarter$Request;->realCallingPid:I

    .line 896
    const/4 v11, 0x0

    const/4 v13, 0x0

    invoke-virtual/range {v9 .. v15}, Lcom/android/server/wm/ActivityTaskSupervisor;->resolveIntent(Landroid/content/Intent;Ljava/lang/String;IIII)Landroid/content/pm/ResolveInfo;

    move-result-object v7

    iput-object v7, v4, Lcom/android/server/wm/ActivityStarter$Request;->resolveInfo:Landroid/content/pm/ResolveInfo;

    .line 900
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    .line 901
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v7, v7, Lcom/android/server/wm/ActivityStarter$Request;->resolveInfo:Landroid/content/pm/ResolveInfo;

    if-eqz v7, :cond_170

    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v7, v7, Lcom/android/server/wm/ActivityStarter$Request;->resolveInfo:Landroid/content/pm/ResolveInfo;

    iget-object v8, v7, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    :cond_170
    iput-object v8, v4, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 902
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v4, v4, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz v4, :cond_18c

    .line 903
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v7, v7, Lcom/android/server/wm/ActivityTaskManagerService;->mAmInternal:Landroid/app/ActivityManagerInternal;

    iget-object v8, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v8, v8, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v9, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v9, v9, Lcom/android/server/wm/ActivityStarter$Request;->userId:I

    invoke-virtual {v7, v8, v9}, Landroid/app/ActivityManagerInternal;->getActivityInfoForUser(Landroid/content/pm/ActivityInfo;I)Landroid/content/pm/ActivityInfo;

    move-result-object v7

    iput-object v7, v4, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 907
    :cond_18c
    return v2

    .line 854
    .end local v3    # "appCallingUid":I
    .end local v5    # "target":Landroid/content/IIntentSender;
    .end local v6    # "newIntent":Landroid/content/Intent;
    :cond_18d
    :goto_18d
    return v2

    .line 843
    .end local v1    # "heavy":Lcom/android/server/wm/WindowProcessController;
    :goto_18e
    return v2
.end method

.method private resumeTargetRootTaskIfNeeded()V
    .registers 7

    .line 2964
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    if-eqz v0, :cond_2b

    .line 2965
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/server/wm/TaskFragment;->topRunningActivity(Z)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 2967
    .local v0, "next":Lcom/android/server/wm/ActivityRecord;
    if-eqz v0, :cond_10

    .line 2968
    invoke-virtual {v0, v1}, Lcom/android/server/wm/ActivityRecord;->setCurrentLaunchCanTurnScreenOn(Z)V

    .line 2970
    :cond_10
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->isFocusable()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 2971
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    iget-boolean v4, p0, Lcom/android/server/wm/ActivityStarter;->mTransientLaunch:Z

    const/4 v5, 0x0

    invoke-virtual {v1, v2, v5, v3, v4}, Lcom/android/server/wm/RootWindowContainer;->resumeFocusedTasksTopActivities(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Z)Z

    goto :goto_2a

    .line 2974
    :cond_25
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v1}, Lcom/android/server/wm/RootWindowContainer;->ensureActivitiesVisible()V

    .line 2976
    .end local v0    # "next":Lcom/android/server/wm/ActivityRecord;
    :goto_2a
    goto :goto_30

    .line 2977
    :cond_2b
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-static {v0}, Landroid/app/ActivityOptions;->abort(Landroid/app/ActivityOptions;)V

    .line 2979
    :goto_30
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v1, v1, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wm/RootWindowContainer;->updateUserRootTask(ILcom/android/server/wm/Task;)V

    .line 2980
    return-void
.end method

.method private sendCanNotEmbedActivityError(Lcom/android/server/wm/TaskFragment;I)V
    .registers 11
    .param p1, "taskFragment"    # Lcom/android/server/wm/TaskFragment;
    .param p2, "result"    # I
        .annotation build Lcom/android/server/wm/TaskFragment$EmbeddingCheckResult;
        .end annotation
    .end param

    .line 3095
    const-string v0, "Cannot embed "

    packed-switch p2, :pswitch_data_b2

    .line 3113
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Unhandled embed result:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .local v0, "errMsg":Ljava/lang/String;
    goto :goto_8f

    .line 3097
    .end local v0    # "errMsg":Ljava/lang/String;
    :pswitch_17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, " that launched on another task,mLaunchMode="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    .line 3098
    invoke-static {v0}, Landroid/content/pm/ActivityInfo;->launchModeToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ",mLaunchFlag="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 3099
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3100
    .restart local v0    # "errMsg":Ljava/lang/String;
    goto :goto_8f

    .line 3103
    .end local v0    # "errMsg":Ljava/lang/String;
    :pswitch_45
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ". TaskFragment\'s bounds:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3104
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", minimum dimensions:"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    .line 3105
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getMinDimensions()Landroid/graphics/Point;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3106
    .restart local v0    # "errMsg":Ljava/lang/String;
    goto :goto_8f

    .line 3109
    .end local v0    # "errMsg":Ljava/lang/String;
    :pswitch_71
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "The app:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "is not trusted to "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3110
    .restart local v0    # "errMsg":Ljava/lang/String;
    nop

    .line 3115
    :goto_8f
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->isOrganized()Z

    move-result v1

    if-eqz v1, :cond_ac

    .line 3116
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v2, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowOrganizerController:Lcom/android/server/wm/WindowOrganizerController;

    .line 3117
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getTaskFragmentOrganizer()Landroid/window/ITaskFragmentOrganizer;

    move-result-object v3

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v4, v1, Lcom/android/server/wm/ActivityStarter$Request;->errorCallbackToken:Landroid/os/IBinder;

    new-instance v7, Ljava/lang/SecurityException;

    invoke-direct {v7, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 3116
    const/4 v6, 0x2

    move-object v5, p1

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    goto :goto_b1

    .line 3122
    :cond_ac
    const-string v1, "ActivityTaskManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3124
    :goto_b1
    return-void

    :pswitch_data_b2
    .packed-switch 0x1
        :pswitch_71
        :pswitch_45
        :pswitch_17
    .end packed-switch
.end method

.method private sendNewTaskResultRequestIfNeeded()V
    .registers 10

    .line 2666
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_2d

    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v1, 0x10000000

    and-int/2addr v0, v1

    if-eqz v0, :cond_2d

    .line 2671
    const-string v0, "ActivityTaskManager"

    const-string v1, "Activity is launching as a new task, so cancelling activity result."

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2672
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v0, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v3, v0, Lcom/android/server/wm/ActivityRecord;->resultWho:Ljava/lang/String;

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v4, v0, Lcom/android/server/wm/ActivityRecord;->requestCode:I

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v2, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v8}, Lcom/android/server/wm/ActivityRecord;->sendResult(ILjava/lang/String;IILandroid/content/Intent;Landroid/os/IBinder;Lcom/android/server/uri/NeededUriGrants;)V

    .line 2675
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    const/4 v1, 0x0

    iput-object v1, v0, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    .line 2677
    :cond_2d
    return-void
.end method

.method private setInitialState(Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/Task;Lcom/android/server/wm/TaskFragment;ILcom/android/server/wm/ActivityRecord;Landroid/service/voice/IVoiceInteractionSession;Lcom/android/internal/app/IVoiceInteractor;II)V
    .registers 30
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "options"    # Landroid/app/ActivityOptions;
    .param p3, "inTask"    # Lcom/android/server/wm/Task;
    .param p4, "inTaskFragment"    # Lcom/android/server/wm/TaskFragment;
    .param p5, "startFlags"    # I
    .param p6, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p7, "voiceSession"    # Landroid/service/voice/IVoiceInteractionSession;
    .param p8, "voiceInteractor"    # Lcom/android/internal/app/IVoiceInteractor;
    .param p9, "balCode"    # I
    .param p10, "realCallingUid"    # I

    .line 2494
    move-object/from16 v0, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p3

    move/from16 v12, p5

    const/4 v13, 0x0

    invoke-virtual {v0, v13}, Lcom/android/server/wm/ActivityStarter;->reset(Z)V

    .line 2496
    iput-object v10, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    .line 2497
    iget-object v1, v10, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    iput-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    .line 2498
    move-object/from16 v14, p2

    iput-object v14, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    .line 2499
    iget v1, v10, Lcom/android/server/wm/ActivityRecord;->launchedFromUid:I

    iput v1, v0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    .line 2500
    move/from16 v15, p10

    iput v15, v0, Lcom/android/server/wm/ActivityStarter;->mRealCallingUid:I

    .line 2501
    move-object/from16 v9, p6

    iput-object v9, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    .line 2502
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    const/4 v8, 0x0

    if-eqz v1, :cond_2e

    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    goto :goto_2f

    :cond_2e
    move-object v1, v8

    :goto_2f
    iput-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRootTask:Lcom/android/server/wm/Task;

    .line 2503
    move-object/from16 v7, p7

    iput-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mVoiceSession:Landroid/service/voice/IVoiceInteractionSession;

    .line 2504
    move-object/from16 v6, p8

    iput-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mVoiceInteractor:Lcom/android/internal/app/IVoiceInteractor;

    .line 2505
    move/from16 v5, p9

    iput v5, v0, Lcom/android/server/wm/ActivityStarter;->mBalCode:I

    .line 2507
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    invoke-virtual {v1}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->reset()V

    .line 2511
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskSupervisor;->getLaunchParamsController()Lcom/android/server/wm/LaunchParamsController;

    move-result-object v1

    iget-object v2, v10, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v3, v2, Landroid/content/pm/ActivityInfo;->windowLayout:Landroid/content/pm/ActivityInfo$WindowLayout;

    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    const/16 v16, 0x0

    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    move-object/from16 v17, v2

    move-object/from16 v2, p3

    move-object/from16 v18, v4

    move-object/from16 v4, p1

    move-object/from16 v5, p6

    move-object/from16 v6, p2

    move-object/from16 v7, v18

    move/from16 v8, v16

    move-object/from16 v9, v17

    invoke-virtual/range {v1 .. v9}, Lcom/android/server/wm/LaunchParamsController;->calculate(Lcom/android/server/wm/Task;Landroid/content/pm/ActivityInfo$WindowLayout;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/ActivityStarter$Request;ILcom/android/server/wm/LaunchParamsController$LaunchParams;)V

    .line 2513
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    invoke-virtual {v1}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->hasPreferredTaskDisplayArea()Z

    move-result v1

    if-eqz v1, :cond_74

    .line 2514
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    iget-object v1, v1, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    goto :goto_7a

    .line 2515
    :cond_74
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v1}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v1

    :goto_7a
    iput-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 2516
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    iget v1, v1, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mWindowingMode:I

    iput v1, v0, Lcom/android/server/wm/ActivityStarter;->mPreferredWindowingMode:I

    .line 2518
    iget v1, v10, Lcom/android/server/wm/ActivityRecord;->launchMode:I

    iput v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    .line 2520
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-ne v2, v1, :cond_8e

    move v1, v3

    goto :goto_8f

    :cond_8e
    move v1, v13

    :goto_8f
    iget v4, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    const/4 v5, 0x2

    if-ne v5, v4, :cond_96

    move v4, v3

    goto :goto_97

    :cond_96
    move v4, v13

    :goto_97
    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    .line 2522
    invoke-virtual {v6}, Landroid/content/Intent;->getFlags()I

    move-result v6

    .line 2520
    invoke-direct {v0, v10, v1, v4, v6}, Lcom/android/server/wm/ActivityStarter;->adjustLaunchFlagsToDocumentMode(Lcom/android/server/wm/ActivityRecord;ZZI)I

    move-result v1

    iput v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2523
    iget-boolean v1, v10, Lcom/android/server/wm/WindowContainer;->mLaunchTaskBehind:Z

    const/high16 v4, 0x80000

    nop

    if-eqz v1, :cond_b7

    .line 2524
    invoke-direct {v0, v5, v2}, Lcom/android/server/wm/ActivityStarter;->isLaunchModeOneOf(II)Z

    move-result v1

    if-nez v1, :cond_b7

    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/2addr v1, v4

    if-eqz v1, :cond_b7

    move v1, v3

    goto :goto_b8

    :cond_b7
    move v1, v13

    :goto_b8
    iput-boolean v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    .line 2527
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    const/4 v2, 0x4

    const/high16 v6, 0x10000000

    if-ne v1, v2, :cond_c6

    .line 2530
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    or-int/2addr v1, v6

    iput v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2533
    :cond_c6
    iget-object v1, v10, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->requiredDisplayCategory:Ljava/lang/String;

    if-eqz v1, :cond_e5

    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v1, :cond_e5

    iget-object v1, v10, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->requiredDisplayCategory:Ljava/lang/String;

    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v2, v2, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->requiredDisplayCategory:Ljava/lang/String;

    .line 2534
    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e5

    .line 2539
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    or-int/2addr v1, v6

    iput v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2542
    :cond_e5
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->sendNewTaskResultRequestIfNeeded()V

    .line 2544
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/2addr v1, v4

    if-eqz v1, :cond_f6

    iget-object v1, v10, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    if-nez v1, :cond_f6

    .line 2545
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    or-int/2addr v1, v6

    iput v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2550
    :cond_f6
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    and-int/2addr v1, v6

    if-eqz v1, :cond_10c

    .line 2551
    iget-boolean v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    if-nez v1, :cond_105

    iget-object v1, v10, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget v1, v1, Landroid/content/pm/ActivityInfo;->documentLaunchMode:I

    if-ne v1, v5, :cond_10c

    .line 2553
    :cond_105
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v2, 0x8000000

    or-int/2addr v1, v2

    iput v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2559
    :cond_10c
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget v2, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v4, 0x40000

    and-int/2addr v2, v4

    if-nez v2, :cond_117

    move v2, v3

    goto :goto_118

    :cond_117
    move v2, v13

    :goto_118
    iput-boolean v2, v1, Lcom/android/server/wm/ActivityTaskSupervisor;->mUserLeaving:Z

    .line 2560
    sget-boolean v1, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_USER_LEAVING:Z

    if-eqz v1, :cond_138

    sget-object v1, Lcom/android/server/wm/ActivityStarter;->TAG_USER_LEAVING:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "startActivity() => mUserLeaving="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-boolean v4, v4, Lcom/android/server/wm/ActivityTaskSupervisor;->mUserLeaving:Z

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 2566
    :cond_138
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->showToCurrentUser()Z

    move-result v1

    .line 2567
    .local v1, "canShowActivity":Z
    const-string v2, "ActivityTaskManager"

    if-nez v1, :cond_154

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Can\'t resume non-current user r="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2568
    :cond_154
    if-eqz v1, :cond_15a

    iget-boolean v4, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    if-eqz v4, :cond_15b

    :cond_15a
    goto :goto_15e

    .line 2572
    :cond_15b
    iput-boolean v3, v0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    goto :goto_162

    .line 2569
    :goto_15e
    iput-boolean v3, v10, Lcom/android/server/wm/ActivityRecord;->delayedResume:Z

    .line 2570
    iput-boolean v13, v0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    .line 2575
    :goto_162
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    if-eqz v4, :cond_21c

    .line 2576
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v4}, Landroid/app/ActivityOptions;->getLaunchTaskId()I

    move-result v4

    const/4 v6, -0x1

    if-eq v4, v6, :cond_1a6

    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v4}, Landroid/app/ActivityOptions;->getTaskOverlay()Z

    move-result v4

    if-eqz v4, :cond_1a6

    .line 2577
    invoke-virtual {v10, v3}, Lcom/android/server/wm/ActivityRecord;->setTaskOverlay(Z)V

    .line 2578
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v4}, Landroid/app/ActivityOptions;->canTaskOverlayResume()Z

    move-result v4

    if-nez v4, :cond_1b2

    .line 2579
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    .line 2580
    invoke-virtual {v6}, Landroid/app/ActivityOptions;->getLaunchTaskId()I

    move-result v6

    .line 2579
    invoke-virtual {v4, v6}, Lcom/android/server/wm/RootWindowContainer;->anyTaskForId(I)Lcom/android/server/wm/Task;

    move-result-object v4

    .line 2581
    .local v4, "task":Lcom/android/server/wm/Task;
    if-eqz v4, :cond_195

    .line 2582
    invoke-virtual {v4}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v8

    goto :goto_196

    :cond_195
    const/4 v8, 0x0

    :goto_196
    move-object v6, v8

    .line 2583
    .local v6, "top":Lcom/android/server/wm/ActivityRecord;
    if-eqz v6, :cond_1a5

    sget-object v7, Lcom/android/server/wm/ActivityRecord$State;->RESUMED:Lcom/android/server/wm/ActivityRecord$State;

    invoke-virtual {v6, v7}, Lcom/android/server/wm/ActivityRecord;->isState(Lcom/android/server/wm/ActivityRecord$State;)Z

    move-result v7

    if-nez v7, :cond_1a5

    .line 2587
    iput-boolean v13, v0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    .line 2588
    iput v5, v0, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    .line 2590
    .end local v4    # "task":Lcom/android/server/wm/Task;
    .end local v6    # "top":Lcom/android/server/wm/ActivityRecord;
    :cond_1a5
    goto :goto_1b2

    .line 2591
    :cond_1a6
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v4}, Landroid/app/ActivityOptions;->getAvoidMoveToFront()Z

    move-result v4

    if-eqz v4, :cond_1b2

    .line 2592
    iput-boolean v13, v0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    .line 2593
    iput v5, v0, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    .line 2595
    :cond_1b2
    :goto_1b2
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v4}, Landroid/app/ActivityOptions;->getTransientLaunch()Z

    move-result v4

    iput-boolean v4, v0, Lcom/android/server/wm/ActivityStarter;->mTransientLaunch:Z

    .line 2596
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v4}, Lcom/android/server/wm/ActivityTaskSupervisor;->getKeyguardController()Lcom/android/server/wm/KeyguardController;

    move-result-object v4

    .line 2597
    .local v4, "kc":Lcom/android/server/wm/KeyguardController;
    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v6}, Lcom/android/server/wm/TaskDisplayArea;->getDisplayId()I

    move-result v6

    .line 2598
    .local v6, "displayId":I
    invoke-virtual {v4, v6}, Lcom/android/server/wm/KeyguardController;->isKeyguardOccluded(I)Z

    move-result v7

    iput-boolean v7, v0, Lcom/android/server/wm/ActivityStarter;->mDisplayLockAndOccluded:Z

    .line 2600
    iget-boolean v7, v0, Lcom/android/server/wm/ActivityStarter;->mTransientLaunch:Z

    if-eqz v7, :cond_1e4

    iget-boolean v7, v0, Lcom/android/server/wm/ActivityStarter;->mDisplayLockAndOccluded:Z

    if-eqz v7, :cond_1e4

    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 2601
    invoke-virtual {v7}, Lcom/android/server/wm/ActivityTaskManagerService;->getTransitionController()Lcom/android/server/wm/TransitionController;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/wm/TransitionController;->isShellTransitionsEnabled()Z

    move-result v7

    if-eqz v7, :cond_1e4

    .line 2602
    iput-boolean v13, v0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    .line 2603
    iput v5, v0, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    .line 2605
    :cond_1e4
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v7}, Landroid/app/ActivityOptions;->getLaunchRootTask()Landroid/window/WindowContainerToken;

    move-result-object v7

    invoke-static {v7}, Lcom/android/server/wm/Task;->fromWindowContainerToken(Landroid/window/WindowContainerToken;)Lcom/android/server/wm/Task;

    move-result-object v7

    iput-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2607
    if-nez p4, :cond_21c

    .line 2608
    iget-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    .line 2609
    invoke-virtual {v7}, Landroid/app/ActivityOptions;->getLaunchTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v7

    iget-object v8, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 2608
    invoke-static {v7, v8}, Lcom/android/server/wm/TaskFragment;->fromTaskFragmentToken(Landroid/os/IBinder;Lcom/android/server/wm/ActivityTaskManagerService;)Lcom/android/server/wm/TaskFragment;

    move-result-object v7

    .line 2610
    .end local p4    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .local v7, "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    if-eqz v7, :cond_21e

    invoke-virtual {v7}, Lcom/android/server/wm/TaskFragment;->isEmbeddedTaskFragmentInPip()Z

    move-result v8

    if-eqz v8, :cond_21e

    .line 2612
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Can not start activity in TaskFragment in PIP: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v8}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2614
    const/4 v7, 0x0

    goto :goto_21e

    .line 2619
    .end local v4    # "kc":Lcom/android/server/wm/KeyguardController;
    .end local v6    # "displayId":I
    .end local v7    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .restart local p4    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    :cond_21c
    move-object/from16 v7, p4

    .end local p4    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .restart local v7    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    :cond_21e
    :goto_21e
    iget v4, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v6, 0x1000000

    and-int/2addr v4, v6

    if-eqz v4, :cond_228

    move-object/from16 v9, p6

    goto :goto_229

    :cond_228
    const/4 v9, 0x0

    :goto_229
    iput-object v9, v0, Lcom/android/server/wm/ActivityStarter;->mNotTop:Lcom/android/server/wm/ActivityRecord;

    .line 2621
    iput-object v11, v0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    .line 2626
    if-eqz v11, :cond_24b

    iget-boolean v4, v11, Lcom/android/server/wm/Task;->inRecents:Z

    if-nez v4, :cond_24b

    .line 2627
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Starting activity in task not in recents: "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2628
    const/4 v4, 0x0

    iput-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    goto :goto_24c

    .line 2626
    :cond_24b
    const/4 v4, 0x0

    .line 2631
    :goto_24c
    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    if-eqz v6, :cond_272

    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    iget-object v8, v10, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v6, v8}, Lcom/android/server/wm/Task;->isSameRequiredDisplayCategory(Landroid/content/pm/ActivityInfo;)Z

    move-result v6

    if-nez v6, :cond_272

    .line 2632
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Starting activity in task with different display category: "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2634
    iput-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    .line 2636
    :cond_272
    iput-object v7, v0, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 2638
    iput v12, v0, Lcom/android/server/wm/ActivityStarter;->mStartFlags:I

    .line 2642
    and-int/lit8 v2, v12, 0x1

    if-eqz v2, :cond_2a0

    .line 2643
    move-object/from16 v2, p6

    .line 2644
    .local v2, "checkedCaller":Lcom/android/server/wm/ActivityRecord;
    if-nez v2, :cond_28c

    .line 2645
    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v4}, Lcom/android/server/wm/RootWindowContainer;->getTopDisplayFocusedRootTask()Lcom/android/server/wm/Task;

    move-result-object v4

    .line 2646
    .local v4, "topFocusedRootTask":Lcom/android/server/wm/Task;
    if-eqz v4, :cond_28c

    .line 2647
    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mNotTop:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v4, v6}, Lcom/android/server/wm/Task;->topRunningNonDelayedActivityLocked(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 2650
    .end local v4    # "topFocusedRootTask":Lcom/android/server/wm/Task;
    :cond_28c
    nop

    nop

    if-eqz v2, :cond_29a

    iget-object v4, v2, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    iget-object v6, v10, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    .line 2651
    invoke-virtual {v4, v6}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a0

    .line 2653
    :cond_29a
    iget v4, v0, Lcom/android/server/wm/ActivityStarter;->mStartFlags:I

    and-int/lit8 v4, v4, -0x2

    iput v4, v0, Lcom/android/server/wm/ActivityStarter;->mStartFlags:I

    .line 2657
    .end local v2    # "checkedCaller":Lcom/android/server/wm/ActivityRecord;
    :cond_2a0
    iget v2, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const/high16 v4, 0x10000

    and-int/2addr v2, v4

    if-eqz v2, :cond_2a8

    goto :goto_2a9

    :cond_2a8
    move v3, v13

    :goto_2a9
    iput-boolean v3, v0, Lcom/android/server/wm/ActivityStarter;->mNoAnimation:Z

    .line 2659
    iget v2, v0, Lcom/android/server/wm/ActivityStarter;->mBalCode:I

    if-nez v2, :cond_2bb

    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskManagerService;->isBackgroundActivityStartsEnabled()Z

    move-result v2

    if-nez v2, :cond_2bb

    .line 2660
    iput v5, v0, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    .line 2661
    iput-boolean v13, v0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    .line 2663
    :cond_2bb
    return-void
.end method

.method private setNewTask(Lcom/android/server/wm/Task;)V
    .registers 16
    .param p1, "taskToAffiliate"    # Lcom/android/server/wm/Task;

    .line 2983
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    const/4 v1, 0x1

    if-nez v0, :cond_d

    invoke-direct {p0}, Lcom/android/server/wm/ActivityStarter;->avoidMoveToFront()Z

    move-result v0

    if-nez v0, :cond_d

    move v7, v1

    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    move v7, v0

    .line 2984
    .local v7, "toTop":Z
    :goto_f
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v3, v0, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    iget-object v5, p0, Lcom/android/server/wm/ActivityStarter;->mVoiceSession:Landroid/service/voice/IVoiceInteractionSession;

    iget-object v6, p0, Lcom/android/server/wm/ActivityStarter;->mVoiceInteractor:Lcom/android/internal/app/IVoiceInteractor;

    iget-object v8, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v9, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v10, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual/range {v2 .. v10}, Lcom/android/server/wm/Task;->reuseOrCreateTask(Landroid/content/pm/ActivityInfo;Landroid/content/Intent;Landroid/service/voice/IVoiceInteractionSession;Lcom/android/internal/app/IVoiceInteractor;ZLcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;)Lcom/android/server/wm/Task;

    move-result-object v0

    .line 2987
    .local v0, "task":Lcom/android/server/wm/Task;
    iget-object v2, v0, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v2, v0}, Lcom/android/server/wm/TransitionController;->collectExistenceChange(Lcom/android/server/wm/WindowContainer;)V

    .line 2988
    const-string v2, "setTaskFromReuseOrCreateNewTask"

    invoke-direct {p0, v0, v2}, Lcom/android/server/wm/ActivityStarter;->addOrReparentStartingActivity(Lcom/android/server/wm/Task;Ljava/lang/String;)V

    .line 2990
    sget-object v2, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_TASKS_enabled:[Z

    aget-boolean v1, v2, v1

    if-eqz v1, :cond_55

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .local v1, "protoLogParam0":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .local v2, "protoLogParam1":Ljava/lang/String;
    sget-object v8, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_TASKS:Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v12, 0x0

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v13

    const-wide v9, -0x1e660f29cd5dc2c7L    # -1.458816009883848E162

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 2993
    .end local v1    # "protoLogParam0":Ljava/lang/String;
    .end local v2    # "protoLogParam1":Ljava/lang/String;
    :cond_55
    if-eqz p1, :cond_5c

    .line 2994
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, p1}, Lcom/android/server/wm/ActivityRecord;->setTaskToAffiliateWith(Lcom/android/server/wm/Task;)V

    .line 2996
    :cond_5c
    return-void
.end method

.method private setTargetRootTaskIfNeeded(Lcom/android/server/wm/ActivityRecord;)V
    .registers 16
    .param p1, "intentActivity"    # Lcom/android/server/wm/ActivityRecord;

    .line 2867
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->clearLastPausedActivity()V

    .line 2868
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 2871
    .local v0, "intentTask":Lcom/android/server/wm/Task;
    const/4 v8, 0x0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    goto :goto_14

    :cond_13
    move-object v1, v8

    :goto_14
    move-object v9, v1

    .line 2873
    .local v9, "origRootTask":Lcom/android/server/wm/Task;
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    if-nez v1, :cond_3a

    .line 2875
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v1, :cond_2e

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->mLaunchRootTask:Landroid/window/WindowContainerToken;

    if-eqz v1, :cond_2e

    .line 2878
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->mLaunchRootTask:Landroid/window/WindowContainerToken;

    invoke-static {v1}, Lcom/android/server/wm/Task;->fromWindowContainerToken(Landroid/window/WindowContainerToken;)Lcom/android/server/wm/Task;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    goto :goto_3a

    .line 2880
    :cond_2e
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v2, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-direct {p0, v1, v2, v0, v3}, Lcom/android/server/wm/ActivityStarter;->getOrCreateRootTask(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;Landroid/app/ActivityOptions;)Lcom/android/server/wm/Task;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2887
    :cond_3a
    :goto_3a
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    const/4 v10, 0x1

    const/4 v11, 0x0

    if-ne v1, v2, :cond_77

    .line 2888
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iget-object v1, v1, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayContent;->getFocusedRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    .line 2889
    .local v1, "focusRootTask":Lcom/android/server/wm/Task;
    if-nez v1, :cond_52

    .line 2890
    move-object v2, v8

    goto :goto_58

    :cond_52
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mNotTop:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v2}, Lcom/android/server/wm/Task;->topRunningNonDelayedActivityLocked(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 2891
    .local v2, "curTop":Lcom/android/server/wm/ActivityRecord;
    :goto_58
    if-eqz v2, :cond_5f

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v3

    goto :goto_60

    :cond_5f
    move-object v3, v8

    .line 2892
    .local v3, "topTask":Lcom/android/server/wm/Task;
    :goto_60
    nop

    nop

    if-ne v3, v0, :cond_73

    if-eqz v1, :cond_6c

    .line 2893
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->getTopMostTask()Lcom/android/server/wm/Task;

    move-result-object v4

    if-ne v3, v4, :cond_73

    :cond_6c
    if-eqz v1, :cond_71

    if-eq v1, v9, :cond_71

    goto :goto_73

    :cond_71
    move v4, v11

    goto :goto_74

    :cond_73
    :goto_73
    move v4, v10

    :goto_74
    move v1, v4

    .line 2895
    .end local v2    # "curTop":Lcom/android/server/wm/ActivityRecord;
    .end local v3    # "topTask":Lcom/android/server/wm/Task;
    .local v1, "differentTopTask":Z
    move v12, v1

    goto :goto_79

    .line 2897
    .end local v1    # "differentTopTask":Z
    :cond_77
    const/4 v1, 0x1

    move v12, v1

    .line 2900
    .local v12, "differentTopTask":Z
    :goto_79
    if-eqz v12, :cond_11d

    invoke-direct {p0}, Lcom/android/server/wm/ActivityStarter;->avoidMoveToFront()Z

    move-result v1

    if-nez v1, :cond_11d

    .line 2901
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    const/high16 v2, 0x400000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2903
    iget-boolean v1, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    if-eqz v1, :cond_9b

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v1, :cond_9b

    .line 2904
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/android/server/wm/ActivityRecord;->setTaskToAffiliateWith(Lcom/android/server/wm/Task;)V

    .line 2907
    :cond_9b
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {p1, v1}, Lcom/android/server/wm/WindowContainer;->isDescendantOf(Lcom/android/server/wm/WindowContainer;)Z

    move-result v1

    if-eqz v1, :cond_106

    .line 2910
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    nop

    if-eq v1, v0, :cond_ca

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2911
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    if-eq v1, v2, :cond_ca

    .line 2912
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    const v2, 0x7fffffff

    invoke-virtual {v1, v2, v0, v11}, Lcom/android/server/wm/WindowContainer;->positionChildAt(ILcom/android/server/wm/WindowContainer;Z)V

    .line 2914
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 2919
    :cond_ca
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v1

    if-eqz v1, :cond_ec

    .line 2920
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->inMultiWindowMode()Z

    move-result v1

    nop

    if-eqz v1, :cond_ec

    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2921
    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->topRunningActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    nop

    if-ne p1, v1, :cond_ec

    iget-object v1, p1, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2922
    invoke-virtual {v1, v2}, Lcom/android/server/wm/TransitionController;->isTransientHide(Lcom/android/server/wm/Task;)Z

    move-result v1

    if-nez v1, :cond_ec

    move v1, v10

    goto :goto_ed

    :cond_ec
    move v1, v11

    :goto_ed
    move v13, v1

    .line 2929
    .local v13, "wasTopOfVisibleRootTask":Z
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iget-boolean v3, p0, Lcom/android/server/wm/ActivityStarter;->mNoAnimation:Z

    iget-object v4, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v5, v2, Lcom/android/server/wm/ActivityRecord;->appTimeTracker:Lcom/android/server/am/AppTimeTracker;

    const/4 v6, 0x1

    const-string v7, "bringingFoundTaskToFront"

    move-object v2, v0

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/wm/Task;->moveTaskToFront(Lcom/android/server/wm/Task;ZLandroid/app/ActivityOptions;Lcom/android/server/am/AppTimeTracker;ZLjava/lang/String;)V

    .line 2932
    if-nez v13, :cond_102

    goto :goto_103

    :cond_102
    move v10, v11

    :goto_103
    iput-boolean v10, p0, Lcom/android/server/wm/ActivityStarter;->mMovedToFront:Z

    .line 2933
    .end local v13    # "wasTopOfVisibleRootTask":Z
    :cond_105
    goto :goto_11b

    :cond_106
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_105

    .line 2938
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    const/4 v6, 0x1

    const-string v7, "reparentToTargetRootTask"

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v1, v0

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/wm/Task;->reparent(Lcom/android/server/wm/Task;ZIZZLjava/lang/String;)Z

    .line 2940
    iput-boolean v10, p0, Lcom/android/server/wm/ActivityStarter;->mMovedToFront:Z

    .line 2942
    :goto_11b
    iput-object v8, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    .line 2944
    :cond_11d
    if-eqz v12, :cond_122

    .line 2945
    invoke-direct {p0}, Lcom/android/server/wm/ActivityStarter;->logPIOnlyCreatorAllowsBAL()V

    .line 2949
    :cond_122
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->mLaunchCookie:Landroid/os/IBinder;

    if-eqz v1, :cond_12e

    .line 2950
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->mLaunchCookie:Landroid/os/IBinder;

    iput-object v1, p1, Lcom/android/server/wm/ActivityRecord;->mLaunchCookie:Landroid/os/IBinder;

    .line 2952
    :cond_12e
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->mPendingRemoteAnimation:Landroid/view/RemoteAnimationAdapter;

    if-eqz v1, :cond_13a

    .line 2953
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->mPendingRemoteAnimation:Landroid/view/RemoteAnimationAdapter;

    iput-object v1, p1, Lcom/android/server/wm/ActivityRecord;->mPendingRemoteAnimation:Landroid/view/RemoteAnimationAdapter;

    .line 2958
    :cond_13a
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    iput-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2959
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 2960
    invoke-virtual {v2}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v2

    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2959
    invoke-virtual {v1, v0, v11, v2, v3}, Lcom/android/server/wm/ActivityTaskSupervisor;->handleNonResizableTaskIfNeeded(Lcom/android/server/wm/Task;ILcom/android/server/wm/TaskDisplayArea;Lcom/android/server/wm/Task;)V

    .line 2961
    return-void
.end method

.method private startActivityUnchecked(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/service/voice/IVoiceInteractionSession;Lcom/android/internal/app/IVoiceInteractor;ILandroid/app/ActivityOptions;Lcom/android/server/wm/Task;Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/uri/NeededUriGrants;I)I
    .registers 25
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "voiceSession"    # Landroid/service/voice/IVoiceInteractionSession;
    .param p4, "voiceInteractor"    # Lcom/android/internal/app/IVoiceInteractor;
    .param p5, "startFlags"    # I
    .param p6, "options"    # Landroid/app/ActivityOptions;
    .param p7, "inTask"    # Lcom/android/server/wm/Task;
    .param p8, "inTaskFragment"    # Lcom/android/server/wm/TaskFragment;
    .param p9, "balVerdict"    # Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .param p10, "intentGrants"    # Lcom/android/server/uri/NeededUriGrants;
    .param p11, "realCallingUid"    # I

    .line 1550
    move-object v7, p0

    move-object v8, p1

    const/16 v9, -0x60

    .line 1557
    .local v9, "result":I
    iget-object v10, v8, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    .line 1558
    .local v10, "transitionController":Lcom/android/server/wm/TransitionController;
    invoke-virtual {v10}, Lcom/android/server/wm/TransitionController;->isShellTransitionsEnabled()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 1559
    const/4 v0, 0x1

    invoke-virtual {v10, v0}, Lcom/android/server/wm/TransitionController;->createAndStartCollecting(I)Lcom/android/server/wm/Transition;

    move-result-object v0

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :goto_13
    move-object v11, v0

    .line 1560
    .local v11, "newTransition":Lcom/android/server/wm/Transition;
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->takeRemoteTransition()Landroid/window/RemoteTransition;

    move-result-object v12

    .line 1562
    .local v12, "remoteTransition":Landroid/window/RemoteTransition;
    if-eqz v11, :cond_46

    iget-object v0, v7, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-boolean v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->freezeScreen:Z

    if-eqz v0, :cond_46

    .line 1563
    iget-object v0, v7, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    invoke-virtual {v0}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->hasPreferredTaskDisplayArea()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 1564
    iget-object v0, v7, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    iget-object v0, v0, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    goto :goto_33

    .line 1565
    :cond_2d
    iget-object v0, v7, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v0}, Lcom/android/server/wm/RootWindowContainer;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    :goto_33
    nop

    .line 1566
    .local v0, "tda":Lcom/android/server/wm/TaskDisplayArea;
    iget-object v1, v7, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 1567
    invoke-virtual {v0}, Lcom/android/server/wm/TaskDisplayArea;->getDisplayId()I

    move-result v2

    .line 1566
    invoke-virtual {v1, v2}, Lcom/android/server/wm/RootWindowContainer;->getDisplayContentOrCreate(I)Lcom/android/server/wm/DisplayContent;

    move-result-object v1

    .line 1568
    .local v1, "dc":Lcom/android/server/wm/DisplayContent;
    if-eqz v1, :cond_46

    .line 1569
    invoke-virtual {v10, v1}, Lcom/android/server/wm/TransitionController;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1570
    invoke-virtual {v10, v1}, Lcom/android/server/wm/TransitionController;->collectVisibleChange(Lcom/android/server/wm/WindowContainer;)V

    .line 1574
    .end local v0    # "tda":Lcom/android/server/wm/TaskDisplayArea;
    .end local v1    # "dc":Lcom/android/server/wm/DisplayContent;
    :cond_46
    :try_start_46
    iget-object v0, v7, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->deferWindowLayout()V

    .line 1575
    invoke-virtual {v10, p1}, Lcom/android/server/wm/TransitionController;->collect(Lcom/android/server/wm/WindowContainer;)V
    :try_end_4e
    .catchall {:try_start_46 .. :try_end_4e} :catchall_8f

    .line 1577
    const-wide/16 v1, 0x20

    :try_start_50
    const-string v0, "startActivityInner"

    invoke-static {v1, v2, v0}, Landroid/os/Trace;->traceBegin(JLjava/lang/String;)V

    .line 1578
    invoke-virtual/range {p0 .. p11}, Lcom/android/server/wm/ActivityStarter;->startActivityInner(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/service/voice/IVoiceInteractionSession;Lcom/android/internal/app/IVoiceInteractor;ILandroid/app/ActivityOptions;Lcom/android/server/wm/Task;Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/uri/NeededUriGrants;I)I

    move-result v4
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_50 .. :try_end_59} :catch_6d
    .catchall {:try_start_50 .. :try_end_59} :catchall_6b

    .line 1584
    .end local v9    # "result":I
    .local v4, "result":I
    :try_start_59
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1585
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p6

    move-object v5, v11

    move-object v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wm/ActivityStarter;->handleStartResult(Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;ILcom/android/server/wm/Transition;Landroid/window/RemoteTransition;)Lcom/android/server/wm/Task;

    move-result-object v0
    :try_end_66
    .catchall {:try_start_59 .. :try_end_66} :catchall_68

    .line 1587
    .local v0, "startedActivityRootTask":Lcom/android/server/wm/Task;
    move v9, v4

    goto :goto_85

    .line 1589
    .end local v0    # "startedActivityRootTask":Lcom/android/server/wm/Task;
    :catchall_68
    move-exception v0

    move v9, v4

    goto :goto_a1

    .line 1584
    .end local v4    # "result":I
    .restart local v9    # "result":I
    :catchall_6b
    move-exception v0

    goto :goto_91

    .line 1581
    :catch_6d
    move-exception v0

    nop

    .line 1582
    .local v0, "ex":Ljava/lang/Exception;
    :try_start_6f
    const-string v3, "ActivityTaskManager"

    const-string v4, "Exception on startActivityInner"

    invoke-static {v3, v4, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_76
    .catchall {:try_start_6f .. :try_end_76} :catchall_6b

    .line 1584
    .end local v0    # "ex":Ljava/lang/Exception;
    :try_start_76
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1585
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p6

    move v4, v9

    move-object v5, v11

    move-object v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wm/ActivityStarter;->handleStartResult(Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;ILcom/android/server/wm/Transition;Landroid/window/RemoteTransition;)Lcom/android/server/wm/Task;

    move-result-object v0
    :try_end_84
    .catchall {:try_start_76 .. :try_end_84} :catchall_8f

    .line 1587
    .local v0, "startedActivityRootTask":Lcom/android/server/wm/Task;
    nop

    .line 1589
    :goto_85
    iget-object v1, v7, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 1590
    nop

    .line 1591
    invoke-virtual {p0, p1, v9, v0}, Lcom/android/server/wm/ActivityStarter;->postStartActivityProcessing(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;)V

    .line 1593
    return v9

    .line 1589
    .end local v0    # "startedActivityRootTask":Lcom/android/server/wm/Task;
    :catchall_8f
    move-exception v0

    goto :goto_a1

    .line 1584
    :goto_91
    :try_start_91
    invoke-static {v1, v2}, Landroid/os/Trace;->traceEnd(J)V

    .line 1585
    move-object v1, p0

    move-object v2, p1

    move-object/from16 v3, p6

    move v4, v9

    move-object v5, v11

    move-object v6, v12

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wm/ActivityStarter;->handleStartResult(Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;ILcom/android/server/wm/Transition;Landroid/window/RemoteTransition;)Lcom/android/server/wm/Task;

    move-result-object v1

    .line 1587
    .local v1, "startedActivityRootTask":Lcom/android/server/wm/Task;
    nop

    .end local v9    # "result":I
    .end local v10    # "transitionController":Lcom/android/server/wm/TransitionController;
    .end local v11    # "newTransition":Lcom/android/server/wm/Transition;
    .end local v12    # "remoteTransition":Landroid/window/RemoteTransition;
    .end local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    .end local p1    # "r":Lcom/android/server/wm/ActivityRecord;
    .end local p2    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .end local p3    # "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    .end local p4    # "voiceInteractor":Lcom/android/internal/app/IVoiceInteractor;
    .end local p5    # "startFlags":I
    .end local p6    # "options":Landroid/app/ActivityOptions;
    .end local p7    # "inTask":Lcom/android/server/wm/Task;
    .end local p8    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .end local p9    # "balVerdict":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .end local p10    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .end local p11    # "realCallingUid":I
    throw v0
    :try_end_a1
    .catchall {:try_start_91 .. :try_end_a1} :catchall_8f

    .line 1589
    .end local v1    # "startedActivityRootTask":Lcom/android/server/wm/Task;
    .restart local v9    # "result":I
    .restart local v10    # "transitionController":Lcom/android/server/wm/TransitionController;
    .restart local v11    # "newTransition":Lcom/android/server/wm/Transition;
    .restart local v12    # "remoteTransition":Landroid/window/RemoteTransition;
    .restart local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    .restart local p1    # "r":Lcom/android/server/wm/ActivityRecord;
    .restart local p2    # "sourceRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local p3    # "voiceSession":Landroid/service/voice/IVoiceInteractionSession;
    .restart local p4    # "voiceInteractor":Lcom/android/internal/app/IVoiceInteractor;
    .restart local p5    # "startFlags":I
    .restart local p6    # "options":Landroid/app/ActivityOptions;
    .restart local p7    # "inTask":Lcom/android/server/wm/Task;
    .restart local p8    # "inTaskFragment":Lcom/android/server/wm/TaskFragment;
    .restart local p9    # "balVerdict":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .restart local p10    # "intentGrants":Lcom/android/server/uri/NeededUriGrants;
    .restart local p11    # "realCallingUid":I
    :goto_a1
    iget-object v1, v7, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 1590
    throw v0
.end method

.method private waitResultIfNeeded(Landroid/app/WaitResult;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;)I
    .registers 7
    .param p1, "waitResult"    # Landroid/app/WaitResult;
    .param p2, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "launchingState"    # Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;

    .line 915
    iget v0, p1, Landroid/app/WaitResult;->result:I

    .line 916
    .local v0, "res":I
    const/4 v1, 0x3

    nop

    if-eq v0, v1, :cond_23

    const/4 v1, 0x2

    if-ne v0, v1, :cond_16

    iget-boolean v2, p2, Lcom/android/server/wm/ActivityRecord;->nowVisible:Z

    if-eqz v2, :cond_16

    sget-object v2, Lcom/android/server/wm/ActivityRecord$State;->RESUMED:Lcom/android/server/wm/ActivityRecord$State;

    .line 917
    invoke-virtual {p2, v2}, Lcom/android/server/wm/ActivityRecord;->isState(Lcom/android/server/wm/ActivityRecord$State;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_23

    .line 924
    :cond_16
    iget-object v2, p0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v2, p1, p2, p3}, Lcom/android/server/wm/ActivityTaskSupervisor;->waitActivityVisibleOrLaunched(Landroid/app/WaitResult;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;)V

    .line 925
    if-nez v0, :cond_22

    iget v2, p1, Landroid/app/WaitResult;->result:I

    if-ne v2, v1, :cond_22

    .line 927
    return v1

    .line 929
    :cond_22
    return v0

    .line 919
    :cond_23
    :goto_23
    const/4 v1, 0x0

    iput-boolean v1, p1, Landroid/app/WaitResult;->timeout:Z

    .line 920
    iget-object v1, p2, Lcom/android/server/wm/ActivityRecord;->mActivityComponent:Landroid/content/ComponentName;

    iput-object v1, p1, Landroid/app/WaitResult;->who:Landroid/content/ComponentName;

    .line 921
    const-wide/16 v1, 0x0

    iput-wide v1, p1, Landroid/app/WaitResult;->totalTime:J

    .line 922
    return v0
.end method


# virtual methods
.method dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 3401
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3402
    const-string v0, "mCurrentUser="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3403
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget v0, v0, Lcom/android/server/wm/RootWindowContainer;->mCurrentUser:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 3404
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3405
    const-string v0, "mLastStartReason="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3406
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartReason:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3407
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3408
    const-string v0, "mLastStartActivityTimeMs="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3409
    invoke-static {}, Ljava/text/DateFormat;->getDateTimeInstance()Ljava/text/DateFormat;

    move-result-object v0

    new-instance v1, Ljava/util/Date;

    iget-wide v2, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityTimeMs:J

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3410
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3411
    const-string v0, "mLastStartActivityResult="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3412
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityResult:I

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 3413
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    const/4 v1, 0x1

    const-string v2, "  "

    if-eqz v0, :cond_66

    .line 3414
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3415
    const-string v0, "mLastStartActivityRecord:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3416
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, p1, v3, v1}, Lcom/android/server/wm/ActivityRecord;->dump(Ljava/io/PrintWriter;Ljava/lang/String;Z)V

    .line 3418
    :cond_66
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_86

    .line 3419
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3420
    const-string v0, "mStartActivity:"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3421
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v2, v1}, Lcom/android/server/wm/ActivityRecord;->dump(Ljava/io/PrintWriter;Ljava/lang/String;Z)V

    .line 3423
    :cond_86
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    if-eqz v0, :cond_97

    .line 3424
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3425
    const-string v0, "mIntent="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3426
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3428
    :cond_97
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    if-eqz v0, :cond_a8

    .line 3429
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3430
    const-string v0, "mOptions="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3431
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3433
    :cond_a8
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3434
    const-string v0, "mLaunchMode="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3435
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    invoke-static {v0}, Landroid/content/pm/ActivityInfo;->launchModeToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3436
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3437
    const-string v0, "mLaunchFlags=0x"

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3438
    iget v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3439
    const-string v0, " mDoResume="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3440
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 3441
    const-string v0, " mAddingToTask="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3442
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 3443
    const-string v0, " mInTaskFragment="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3444
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3445
    return-void
.end method

.method execute()I
    .registers 24

    .line 721
    move-object/from16 v1, p0

    :try_start_2
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->onExecutionStarted()V

    .line 723
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    const/4 v2, 0x1

    if-eqz v0, :cond_29

    .line 725
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->hasFileDescriptors()Z

    move-result v0

    if-nez v0, :cond_21

    .line 730
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    invoke-virtual {v0, v2}, Landroid/content/Intent;->removeExtendedFlags(I)V

    goto :goto_29

    .line 831
    :catchall_1e
    move-exception v0

    goto/16 :goto_22b

    .line 726
    :cond_21
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "File descriptors passed in Intent"

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    throw v0

    .line 734
    .restart local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    :cond_29
    :goto_29
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v3
    :try_end_31
    .catchall {:try_start_2 .. :try_end_31} :catchall_1e

    .line 735
    :try_start_31
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->resultTo:Landroid/os/IBinder;

    invoke-static {v0}, Lcom/android/server/wm/ActivityRecord;->forTokenLocked(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 736
    .local v0, "caller":Lcom/android/server/wm/ActivityRecord;
    iget-object v4, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v4, v4, Lcom/android/server/wm/ActivityStarter$Request;->realCallingUid:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_48

    .line 737
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    goto :goto_4c

    .line 740
    .end local v0    # "caller":Lcom/android/server/wm/ActivityRecord;
    :catchall_45
    move-exception v0

    goto/16 :goto_226

    .line 737
    .restart local v0    # "caller":Lcom/android/server/wm/ActivityRecord;
    :cond_48
    iget-object v4, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget v4, v4, Lcom/android/server/wm/ActivityStarter$Request;->realCallingUid:I

    :goto_4c
    nop

    .line 738
    .local v4, "callingUid":I
    iget-object v5, v1, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v5}, Lcom/android/server/wm/ActivityTaskSupervisor;->getActivityMetricsLogger()Lcom/android/server/wm/ActivityMetricsLogger;

    move-result-object v5

    iget-object v6, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v6, v6, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    invoke-virtual {v5, v6, v0, v4}, Lcom/android/server/wm/ActivityMetricsLogger;->notifyActivityLaunching(Landroid/content/Intent;Lcom/android/server/wm/ActivityRecord;I)Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;

    move-result-object v5

    move-object v4, v5

    .line 740
    .end local v0    # "caller":Lcom/android/server/wm/ActivityRecord;
    .local v4, "launchingState":Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;
    monitor-exit v3
    :try_end_5d
    .catchall {:try_start_31 .. :try_end_5d} :catchall_45

    :try_start_5d
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .line 742
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    const/4 v3, 0x0

    if-eqz v0, :cond_7b

    .line 743
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-boolean v5, v0, Lcom/android/server/wm/ActivityStarter$Request;->componentSpecified:Z

    iget-object v6, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v6, v6, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    invoke-virtual {v6}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    if-eqz v6, :cond_77

    move v6, v2

    goto :goto_78

    :cond_77
    move v6, v3

    :goto_78
    or-int/2addr v5, v6

    iput-boolean v5, v0, Lcom/android/server/wm/ActivityStarter$Request;->componentSpecified:Z

    .line 750
    :cond_7b
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v0, :cond_88

    .line 751
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v5, v1, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v0, v5}, Lcom/android/server/wm/ActivityStarter$Request;->resolveActivity(Lcom/android/server/wm/ActivityTaskSupervisor;)V

    .line 756
    :cond_88
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    const/4 v5, 0x0

    if-eqz v0, :cond_ba

    .line 757
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 758
    .local v0, "intentAction":Ljava/lang/String;
    iget-object v6, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v6, v6, Lcom/android/server/wm/ActivityStarter$Request;->callingPackage:Ljava/lang/String;

    .line 759
    .local v6, "callingPackage":Ljava/lang/String;
    if-eqz v0, :cond_ba

    if-eqz v6, :cond_ba

    const-string v7, "com.android.internal.intent.action.REQUEST_SHUTDOWN"

    .line 760
    invoke-virtual {v7, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b7

    const-string v7, "android.intent.action.ACTION_SHUTDOWN"

    .line 761
    invoke-virtual {v7, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_b7

    const-string v7, "android.intent.action.REBOOT"

    .line 762
    invoke-virtual {v7, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_ba

    .line 763
    :cond_b7
    invoke-static {v0, v6, v5}, Lcom/android/server/power/ShutdownCheckPoints;->recordCheckPoint(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 767
    .end local v0    # "intentAction":Ljava/lang/String;
    .end local v6    # "callingPackage":Ljava/lang/String;
    :cond_ba
    const/16 v6, -0x60

    .line 768
    .local v6, "res":I
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v12, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v12
    :try_end_c4
    .catchall {:try_start_5d .. :try_end_c4} :catchall_1e

    .line 769
    :try_start_c4
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->globalConfig:Landroid/content/res/Configuration;

    if-eqz v0, :cond_df

    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 770
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getGlobalConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v7, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v7, v7, Lcom/android/server/wm/ActivityStarter$Request;->globalConfig:Landroid/content/res/Configuration;

    invoke-virtual {v0, v7}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v0

    if-eqz v0, :cond_df

    move v0, v2

    goto :goto_e0

    .line 829
    :catchall_dc
    move-exception v0

    goto/16 :goto_221

    .line 770
    :cond_df
    move v0, v3

    :goto_e0
    move v13, v0

    .line 771
    .local v13, "globalConfigWillChange":Z
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v0}, Lcom/android/server/wm/RootWindowContainer;->getTopDisplayFocusedRootTask()Lcom/android/server/wm/Task;

    move-result-object v0

    move-object v14, v0

    .line 772
    .local v14, "rootTask":Lcom/android/server/wm/Task;
    if-eqz v14, :cond_ec

    .line 773
    iput-boolean v13, v14, Lcom/android/server/wm/Task;->mConfigWillChange:Z

    .line 775
    :cond_ec
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_CONFIGURATION_enabled:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_109

    move v0, v13

    .local v0, "protoLogParam0":Z
    sget-object v15, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_CONFIGURATION:Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v20

    const-wide v16, 0x171dc0871351371bL

    const/16 v18, 0x3

    const/16 v19, 0x0

    invoke-static/range {v15 .. v20}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 778
    .end local v0    # "protoLogParam0":Z
    :cond_109
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v7
    :try_end_10d
    .catchall {:try_start_c4 .. :try_end_10d} :catchall_dc

    move-wide v15, v7

    .line 780
    .local v15, "origId":J
    :try_start_10e
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->resolveToHeavyWeightSwitcherIfNeeded()I

    move-result v0
    :try_end_112
    .catchall {:try_start_10e .. :try_end_112} :catchall_1fb

    move v6, v0

    .line 781
    if-eqz v6, :cond_141

    .line 782
    nop

    .line 787
    :try_start_116
    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 788
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    const-string v2, " result code="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 789
    const-string v0, "ActivityTaskManager"

    iget-object v2, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v2, v2, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    monitor-exit v12
    :try_end_13a
    .catchall {:try_start_116 .. :try_end_13a} :catchall_dc

    .line 831
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->onExecutionComplete()V

    .line 782
    return v6

    .line 785
    :cond_141
    :try_start_141
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    invoke-direct {v1, v0}, Lcom/android/server/wm/ActivityStarter;->executeRequest(Lcom/android/server/wm/ActivityStarter$Request;)I

    move-result v0
    :try_end_147
    .catchall {:try_start_141 .. :try_end_147} :catchall_1fb

    move v10, v0

    .line 787
    .end local v6    # "res":I
    .local v10, "res":I
    :try_start_148
    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 788
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    const-string v6, " result code="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 789
    const-string v0, "ActivityTaskManager"

    iget-object v6, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v6, v6, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v0, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_16b
    .catchall {:try_start_148 .. :try_end_16b} :catchall_1f7

    .line 791
    nop

    .line 793
    if-eqz v13, :cond_1a1

    .line 798
    :try_start_16e
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mAmInternal:Landroid/app/ActivityManagerInternal;

    const-string v6, "android.permission.CHANGE_CONFIGURATION"

    const-string v7, "updateConfiguration()"

    invoke-virtual {v0, v6, v7}, Landroid/app/ActivityManagerInternal;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 801
    if-eqz v14, :cond_182

    .line 802
    iput-boolean v3, v14, Lcom/android/server/wm/Task;->mConfigWillChange:Z

    goto :goto_182

    .line 829
    .end local v13    # "globalConfigWillChange":Z
    .end local v14    # "rootTask":Lcom/android/server/wm/Task;
    .end local v15    # "origId":J
    :catchall_17e
    move-exception v0

    move v6, v10

    goto/16 :goto_221

    .line 804
    .restart local v13    # "globalConfigWillChange":Z
    .restart local v14    # "rootTask":Lcom/android/server/wm/Task;
    .restart local v15    # "origId":J
    :cond_182
    :goto_182
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_CONFIGURATION_enabled:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_198

    sget-object v17, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_CONFIGURATION:Lcom/android/internal/protolog/ProtoLogGroup;

    const-wide v18, 0x41e4c7b09dde3f7aL    # 2.7890495829452486E9

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    invoke-static/range {v17 .. v22}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 807
    :cond_198
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v6, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v6, v6, Lcom/android/server/wm/ActivityStarter$Request;->globalConfig:Landroid/content/res/Configuration;

    invoke-virtual {v0, v6, v5, v3}, Lcom/android/server/wm/ActivityTaskManagerService;->updateConfigurationLocked(Landroid/content/res/Configuration;Lcom/android/server/wm/ActivityRecord;Z)Z
    :try_end_1a1
    .catchall {:try_start_16e .. :try_end_1a1} :catchall_17e

    .line 812
    :cond_1a1
    :try_start_1a1
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->activityOptions:Lcom/android/server/wm/SafeActivityOptions;
    :try_end_1a5
    .catchall {:try_start_1a1 .. :try_end_1a5} :catchall_1f7

    if-eqz v0, :cond_1b1

    .line 813
    :try_start_1a7
    iget-object v0, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->activityOptions:Lcom/android/server/wm/SafeActivityOptions;

    invoke-virtual {v0}, Lcom/android/server/wm/SafeActivityOptions;->getOriginalOptions()Landroid/app/ActivityOptions;

    move-result-object v0
    :try_end_1af
    .catchall {:try_start_1a7 .. :try_end_1af} :catchall_17e

    move-object v11, v0

    goto :goto_1b2

    :cond_1b1
    move-object v11, v5

    :goto_1b2
    nop

    .line 815
    .local v11, "originalOptions":Landroid/app/ActivityOptions;
    :try_start_1b3
    iget-boolean v0, v1, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z
    :try_end_1b5
    .catchall {:try_start_1b3 .. :try_end_1b5} :catchall_1f7

    if-eqz v0, :cond_1b9

    :try_start_1b7
    iget-object v5, v1, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;
    :try_end_1b9
    .catchall {:try_start_1b7 .. :try_end_1b9} :catchall_17e

    :cond_1b9
    move-object v0, v5

    .line 817
    .local v0, "launchingRecord":Lcom/android/server/wm/ActivityRecord;
    :try_start_1ba
    iget-object v5, v1, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    if-ne v5, v0, :cond_1c0

    move v9, v2

    goto :goto_1c1

    :cond_1c0
    move v9, v3

    .line 821
    .local v9, "newActivityCreated":Z
    :goto_1c1
    iget-object v2, v1, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskSupervisor;->getActivityMetricsLogger()Lcom/android/server/wm/ActivityMetricsLogger;

    move-result-object v6
    :try_end_1c7
    .catchall {:try_start_1ba .. :try_end_1c7} :catchall_1f7

    move-object v7, v4

    move v8, v10

    move v2, v10

    .end local v10    # "res":I
    .local v2, "res":I
    move-object v10, v0

    :try_start_1cb
    invoke-virtual/range {v6 .. v11}, Lcom/android/server/wm/ActivityMetricsLogger;->notifyActivityLaunched(Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;IZLcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;)V

    .line 823
    iget-object v3, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v3, v3, Lcom/android/server/wm/ActivityStarter$Request;->waitResult:Landroid/app/WaitResult;

    if-eqz v3, :cond_1ea

    .line 824
    iget-object v3, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v3, v3, Lcom/android/server/wm/ActivityStarter$Request;->waitResult:Landroid/app/WaitResult;

    iput v2, v3, Landroid/app/WaitResult;->result:I

    .line 825
    iget-object v3, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v3, v3, Lcom/android/server/wm/ActivityStarter$Request;->waitResult:Landroid/app/WaitResult;

    iget-object v5, v1, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-direct {v1, v3, v5, v4}, Lcom/android/server/wm/ActivityStarter;->waitResultIfNeeded(Landroid/app/WaitResult;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;)I

    move-result v3
    :try_end_1e4
    .catchall {:try_start_1cb .. :try_end_1e4} :catchall_1e7

    move v2, v3

    move v6, v2

    goto :goto_1eb

    .line 829
    .end local v0    # "launchingRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v9    # "newActivityCreated":Z
    .end local v11    # "originalOptions":Landroid/app/ActivityOptions;
    .end local v13    # "globalConfigWillChange":Z
    .end local v14    # "rootTask":Lcom/android/server/wm/Task;
    .end local v15    # "origId":J
    :catchall_1e7
    move-exception v0

    move v6, v2

    goto :goto_221

    .line 823
    .restart local v0    # "launchingRecord":Lcom/android/server/wm/ActivityRecord;
    .restart local v9    # "newActivityCreated":Z
    .restart local v11    # "originalOptions":Landroid/app/ActivityOptions;
    .restart local v13    # "globalConfigWillChange":Z
    .restart local v14    # "rootTask":Lcom/android/server/wm/Task;
    .restart local v15    # "origId":J
    :cond_1ea
    move v6, v2

    .line 828
    .end local v2    # "res":I
    .restart local v6    # "res":I
    :goto_1eb
    :try_start_1eb
    invoke-static {v6}, Lcom/android/server/wm/ActivityStarter;->getExternalResult(I)I

    move-result v2

    monitor-exit v12
    :try_end_1f0
    .catchall {:try_start_1eb .. :try_end_1f0} :catchall_dc

    .line 831
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->onExecutionComplete()V

    .line 828
    return v2

    .line 829
    .end local v0    # "launchingRecord":Lcom/android/server/wm/ActivityRecord;
    .end local v6    # "res":I
    .end local v9    # "newActivityCreated":Z
    .end local v11    # "originalOptions":Landroid/app/ActivityOptions;
    .end local v13    # "globalConfigWillChange":Z
    .end local v14    # "rootTask":Lcom/android/server/wm/Task;
    .end local v15    # "origId":J
    .restart local v10    # "res":I
    :catchall_1f7
    move-exception v0

    move v2, v10

    move v6, v2

    .end local v10    # "res":I
    .restart local v2    # "res":I
    goto :goto_221

    .line 787
    .end local v2    # "res":I
    .restart local v6    # "res":I
    .restart local v13    # "globalConfigWillChange":Z
    .restart local v14    # "rootTask":Lcom/android/server/wm/Task;
    .restart local v15    # "origId":J
    :catchall_1fb
    move-exception v0

    :try_start_1fc
    invoke-static/range {v15 .. v16}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 788
    iget-object v2, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v2, v2, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    const-string v5, " result code="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 789
    const-string v2, "ActivityTaskManager"

    iget-object v5, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v5, v5, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 790
    iget-object v2, v1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v2, v2, Lcom/android/server/wm/ActivityStarter$Request;->logMessage:Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 791
    nop

    .end local v4    # "launchingState":Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;
    .end local v6    # "res":I
    .end local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    throw v0

    .line 829
    .end local v13    # "globalConfigWillChange":Z
    .end local v14    # "rootTask":Lcom/android/server/wm/Task;
    .end local v15    # "origId":J
    .restart local v4    # "launchingState":Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;
    .restart local v6    # "res":I
    .restart local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    :goto_221
    monitor-exit v12
    :try_end_222
    .catchall {:try_start_1fc .. :try_end_222} :catchall_dc

    :try_start_222
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    throw v0
    :try_end_226
    .catchall {:try_start_222 .. :try_end_226} :catchall_1e

    .line 740
    .end local v4    # "launchingState":Lcom/android/server/wm/ActivityMetricsLogger$LaunchingState;
    .end local v6    # "res":I
    .restart local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    :goto_226
    :try_start_226
    monitor-exit v3
    :try_end_227
    .catchall {:try_start_226 .. :try_end_227} :catchall_45

    :try_start_227
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    throw v0
    :try_end_22b
    .catchall {:try_start_227 .. :try_end_22b} :catchall_1e

    .line 831
    .restart local p0    # "this":Lcom/android/server/wm/ActivityStarter;
    :goto_22b
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->onExecutionComplete()V

    .line 832
    throw v0
.end method

.method getIntent()Landroid/content/Intent;
    .registers 2

    .line 3196
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v0, v0, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    return-object v0
.end method

.method isAllowedToStart(Lcom/android/server/wm/ActivityRecord;ZLcom/android/server/wm/Task;)I
    .registers 23
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "newTask"    # Z
    .param p3, "targetTask"    # Lcom/android/server/wm/Task;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2060
    move-object/from16 v0, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p3

    iget-object v1, v12, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    if-nez v1, :cond_12

    .line 2061
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-static {v1}, Landroid/app/ActivityOptions;->abort(Landroid/app/ActivityOptions;)V

    .line 2062
    const/16 v1, -0x5c

    return v1

    .line 2068
    :cond_12
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v1

    const/4 v2, 0x1

    const-string v7, "ActivityTaskManager"

    if-eqz v1, :cond_40

    .line 2069
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v3, v12, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v1, v3, v4, v2}, Lcom/android/server/wm/RootWindowContainer;->canStartHomeOnDisplayArea(Landroid/content/pm/ActivityInfo;Lcom/android/server/wm/TaskDisplayArea;Z)Z

    move-result v1

    if-nez v1, :cond_40

    .line 2071
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot launch home on display area "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2072
    const/16 v1, -0x60

    return v1

    .line 2079
    :cond_40
    const/4 v14, 0x0

    nop

    if-nez p2, :cond_5b

    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    .line 2080
    invoke-virtual {v13, v1}, Lcom/android/server/wm/Task;->isUidPresent(I)Z

    move-result v1

    nop

    if-eqz v1, :cond_5b

    const/4 v1, 0x3

    iget v3, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-ne v1, v3, :cond_59

    .line 2081
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wm/ConfigurationContainer;->inPinnedWindowingMode()Z

    move-result v1

    if-eqz v1, :cond_59

    goto :goto_5b

    :cond_59
    move v1, v14

    goto :goto_5c

    :cond_5b
    :goto_5b
    move v1, v2

    :goto_5c
    move v15, v1

    .line 2083
    .local v15, "blockBalInTask":Z
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mBalCode:I

    const/16 v16, 0x66

    if-nez v1, :cond_82

    if-eqz v15, :cond_82

    .line 2084
    invoke-direct/range {p0 .. p1}, Lcom/android/server/wm/ActivityStarter;->handleBackgroundActivityAbort(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v1

    if-eqz v1, :cond_82

    .line 2085
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Abort background activity starts from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2086
    return v16

    .line 2092
    :cond_82
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    const v3, 0x10008000

    and-int/2addr v1, v3

    if-ne v1, v3, :cond_8b

    goto :goto_8c

    :cond_8b
    move v2, v14

    :goto_8c
    move v11, v2

    .line 2095
    .local v11, "isNewClearTask":Z
    const/16 v1, 0x65

    const-string v2, "Attempted Lock Task Mode violation r="

    if-nez p2, :cond_b2

    .line 2096
    iget-object v3, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->getLockTaskController()Lcom/android/server/wm/LockTaskController;

    move-result-object v3

    invoke-virtual {v3, v13, v11}, Lcom/android/server/wm/LockTaskController;->isLockTaskModeViolation(Lcom/android/server/wm/Task;Z)Z

    move-result v3

    if-eqz v3, :cond_d1

    .line 2098
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2099
    return v1

    .line 2102
    :cond_b2
    iget-object v3, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->getLockTaskController()Lcom/android/server/wm/LockTaskController;

    move-result-object v3

    invoke-virtual {v3, v12}, Lcom/android/server/wm/LockTaskController;->isNewTaskLockTaskModeViolation(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v3

    if-eqz v3, :cond_d1

    .line 2103
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v7, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2104
    return v1

    .line 2112
    :cond_d1
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    if-eqz v1, :cond_130

    .line 2113
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 2114
    invoke-virtual {v2}, Lcom/android/server/wm/TaskDisplayArea;->getDisplayId()I

    move-result v2

    .line 2113
    invoke-virtual {v1, v2}, Lcom/android/server/wm/RootWindowContainer;->getDisplayContentOrCreate(I)Lcom/android/server/wm/DisplayContent;

    move-result-object v8

    .line 2115
    .local v8, "displayContent":Lcom/android/server/wm/DisplayContent;
    if-eqz v8, :cond_130

    .line 2116
    if-eqz v13, :cond_eb

    .line 2117
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v1

    :goto_e9
    move v4, v1

    goto :goto_f0

    :cond_eb
    invoke-virtual {v8}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v1

    goto :goto_e9

    .line 2119
    .local v4, "targetWindowingMode":I
    :goto_f0
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v1, :cond_fc

    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getDisplayId()I

    move-result v1

    move v5, v1

    goto :goto_fd

    :cond_fc
    move v5, v14

    .line 2120
    .local v5, "launchingFromDisplayId":I
    :goto_fd
    iget-object v1, v8, Lcom/android/server/wm/DisplayContent;->mDwpcHelper:Lcom/android/server/wm/DisplayWindowPolicyControllerHelper;

    iget-object v2, v12, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v3, v12, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    .line 2121
    move/from16 v6, p2

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wm/DisplayWindowPolicyControllerHelper;->canActivityBeLaunched(Landroid/content/pm/ActivityInfo;Landroid/content/Intent;IIZ)Z

    move-result v1

    if-nez v1, :cond_130

    .line 2123
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Abort to launch "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v12, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v2}, Landroid/content/pm/ActivityInfo;->getComponentName()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " on display area "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2125
    return v16

    .line 2130
    .end local v4    # "targetWindowingMode":I
    .end local v5    # "launchingFromDisplayId":I
    .end local v8    # "displayContent":Lcom/android/server/wm/DisplayContent;
    :cond_130
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskSupervisor;->getBackgroundActivityLaunchController()Lcom/android/server/wm/BackgroundActivityStartController;

    move-result-object v1

    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    .line 2131
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->avoidMoveToFront()Z

    move-result v5

    iget v7, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    iget v8, v0, Lcom/android/server/wm/ActivityStarter;->mBalCode:I

    iget v9, v0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    iget v10, v0, Lcom/android/server/wm/ActivityStarter;->mRealCallingUid:I

    iget-object v6, v0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 2130
    move-object/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v17, v6

    move-object/from16 v6, p3

    move/from16 v18, v11

    .end local v11    # "isNewClearTask":Z
    .local v18, "isNewClearTask":Z
    move-object/from16 v11, v17

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/wm/BackgroundActivityStartController;->checkActivityAllowedToStart(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;ZZLcom/android/server/wm/Task;IIIILcom/android/server/wm/TaskDisplayArea;)Z

    move-result v1

    if-nez v1, :cond_159

    .line 2133
    return v16

    .line 2136
    :cond_159
    return v14
.end method

.method postStartActivityProcessing(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;)V
    .registers 12
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "result"    # I
    .param p3, "startedActivityRootTask"    # Lcom/android/server/wm/Task;

    .line 1478
    invoke-static {p2}, Landroid/app/ActivityManager;->isStartResultSuccessful(I)Z

    move-result v0

    if-nez v0, :cond_11

    .line 1479
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mFrozeTaskList:Z

    if-eqz v0, :cond_11

    .line 1483
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mRecentTasks:Lcom/android/server/wm/RecentTasks;

    invoke-virtual {v0}, Lcom/android/server/wm/RecentTasks;->resetFreezeTaskListReorderingOnTimeout()V

    .line 1486
    :cond_11
    invoke-static {p2}, Landroid/app/ActivityManager;->isStartResultFatalError(I)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 1487
    return-void

    .line 1495
    :cond_18
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wm/ActivityTaskSupervisor;->reportWaitingActivityLaunchedIfNeeded(Lcom/android/server/wm/ActivityRecord;I)V

    .line 1497
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    if-eqz v0, :cond_28

    .line 1498
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    goto :goto_2a

    .line 1499
    :cond_28
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mTargetTask:Lcom/android/server/wm/Task;

    :goto_2a
    nop

    .line 1500
    .local v0, "targetTask":Lcom/android/server/wm/Task;
    if-eqz p3, :cond_35

    if-eqz v0, :cond_35

    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->isAttached()Z

    move-result v1

    if-nez v1, :cond_36

    :cond_35
    goto :goto_80

    .line 1504
    :cond_36
    const/4 v1, 0x2

    if-eq p2, v1, :cond_3c

    const/4 v1, 0x3

    if-ne p2, v1, :cond_70

    .line 1508
    :cond_3c
    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/TaskDisplayArea;->getRootHomeTask()Lcom/android/server/wm/Task;

    move-result-object v1

    .line 1509
    .local v1, "rootHomeTask":Lcom/android/server/wm/Task;
    const/4 v2, 0x0

    const/4 v3, 0x1

    nop

    if-eqz v1, :cond_52

    .line 1510
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Lcom/android/server/wm/TaskFragment;->shouldBeVisible(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v4

    if-eqz v4, :cond_52

    move v4, v3

    goto :goto_53

    :cond_52
    move v4, v2

    :goto_53
    nop

    .line 1511
    .local v4, "homeTaskVisible":Z
    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v5

    .line 1512
    .local v5, "top":Lcom/android/server/wm/ActivityRecord;
    if-eqz v5, :cond_61

    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->isVisible()Z

    move-result v6

    if-eqz v6, :cond_61

    move v2, v3

    .line 1513
    .local v2, "visible":Z
    :cond_61
    iget-object v3, p0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityTaskManagerService;->getTaskChangeNotificationController()Lcom/android/server/wm/TaskChangeNotificationController;

    move-result-object v3

    .line 1514
    invoke-virtual {v0}, Lcom/android/server/wm/Task;->getTaskInfo()Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v6

    iget-boolean v7, p0, Lcom/android/server/wm/ActivityStarter;->mIsTaskCleared:Z

    .line 1513
    invoke-virtual {v3, v6, v4, v7, v2}, Lcom/android/server/wm/TaskChangeNotificationController;->notifyActivityRestartAttempt(Landroid/app/ActivityManager$RunningTaskInfo;ZZZ)V

    .line 1517
    .end local v1    # "rootHomeTask":Lcom/android/server/wm/Task;
    .end local v2    # "visible":Z
    .end local v4    # "homeTaskVisible":Z
    .end local v5    # "top":Lcom/android/server/wm/ActivityRecord;
    :cond_70
    invoke-static {p2}, Landroid/app/ActivityManager;->isStartResultSuccessful(I)Z

    move-result v1

    if-eqz v1, :cond_7f

    .line 1518
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mInterceptor:Lcom/android/server/wm/ActivityStartInterceptor;

    invoke-virtual {v0}, Lcom/android/server/wm/Task;->getTaskInfo()Landroid/app/ActivityManager$RunningTaskInfo;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Lcom/android/server/wm/ActivityStartInterceptor;->onActivityLaunched(Landroid/app/TaskInfo;Lcom/android/server/wm/ActivityRecord;)V

    .line 1520
    :cond_7f
    return-void

    .line 1501
    :goto_80
    return-void
.end method

.method recycleTask(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;Lcom/android/server/uri/NeededUriGrants;Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;)I
    .registers 23
    .param p1, "targetTask"    # Lcom/android/server/wm/Task;
    .param p2, "targetTaskTop"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "reusedTask"    # Lcom/android/server/wm/Task;
    .param p4, "intentGrants"    # Lcom/android/server/uri/NeededUriGrants;
    .param p5, "balVerdict"    # Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2170
    move-object/from16 v0, p0

    move-object/from16 v9, p1

    move-object/from16 v10, p2

    iget v1, v9, Lcom/android/server/wm/Task;->mUserId:I

    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v2, v2, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    const/4 v11, 0x0

    const/4 v3, 0x1

    if-eq v1, v2, :cond_19

    .line 2171
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    iput-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2172
    iput-boolean v3, v0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 2173
    return v11

    .line 2176
    :cond_19
    if-eqz p3, :cond_42

    .line 2177
    iget-object v1, v9, Lcom/android/server/wm/Task;->intent:Landroid/content/Intent;

    if-nez v1, :cond_25

    .line 2181
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v9, v1}, Lcom/android/server/wm/Task;->setIntent(Lcom/android/server/wm/ActivityRecord;)V

    goto :goto_42

    .line 2183
    :cond_25
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    .line 2184
    invoke-virtual {v1}, Landroid/content/Intent;->getFlags()I

    move-result v1

    const/16 v2, 0x4000

    and-int/2addr v1, v2

    if-eqz v1, :cond_34

    move v1, v3

    goto :goto_35

    :cond_34
    move v1, v11

    .line 2185
    .local v1, "taskOnHome":Z
    :goto_35
    if-eqz v1, :cond_3d

    .line 2186
    iget-object v4, v9, Lcom/android/server/wm/Task;->intent:Landroid/content/Intent;

    invoke-virtual {v4, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_42

    .line 2188
    :cond_3d
    iget-object v4, v9, Lcom/android/server/wm/Task;->intent:Landroid/content/Intent;

    invoke-virtual {v4, v2}, Landroid/content/Intent;->removeFlags(I)V

    .line 2193
    .end local v1    # "taskOnHome":Z
    :cond_42
    :goto_42
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v1, v11, v10}, Lcom/android/server/wm/RootWindowContainer;->startPowerModeLaunchIfNeeded(ZLcom/android/server/wm/ActivityRecord;)V

    .line 2196
    invoke-direct {v0, v10}, Lcom/android/server/wm/ActivityStarter;->setTargetRootTaskIfNeeded(Lcom/android/server/wm/ActivityRecord;)V

    .line 2200
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v1, :cond_5c

    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-boolean v1, v1, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    if-nez v1, :cond_5a

    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-boolean v1, v1, Lcom/android/server/wm/ActivityRecord;->noDisplay:Z

    if-eqz v1, :cond_5c

    .line 2202
    :cond_5a
    iput-object v10, v0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 2205
    :cond_5c
    iget v1, v0, Lcom/android/server/wm/ActivityStarter;->mStartFlags:I

    and-int/2addr v1, v3

    const-string v2, "intentActivityFound"

    if-eqz v1, :cond_94

    .line 2209
    iget-boolean v1, v0, Lcom/android/server/wm/ActivityStarter;->mMovedToFront:Z

    if-nez v1, :cond_90

    iget-boolean v1, v0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    if-eqz v1, :cond_90

    .line 2210
    sget-object v1, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_TASKS_enabled:[Z

    aget-boolean v1, v1, v11

    if-eqz v1, :cond_8b

    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .local v1, "protoLogParam0":Ljava/lang/String;
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .local v4, "protoLogParam1":Ljava/lang/String;
    sget-object v11, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_TASKS:Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v15, 0x0

    filled-new-array {v1, v4}, [Ljava/lang/Object;

    move-result-object v16

    const-wide v12, -0xa2fdae6a8ccd9L

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 2212
    .end local v1    # "protoLogParam0":Ljava/lang/String;
    .end local v4    # "protoLogParam1":Ljava/lang/String;
    :cond_8b
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v1, v2}, Lcom/android/server/wm/Task;->moveToFront(Ljava/lang/String;)V

    .line 2215
    :cond_90
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->resumeTargetRootTaskIfNeeded()V

    .line 2216
    return v3

    .line 2218
    :cond_94
    nop

    .line 2219
    if-eqz p3, :cond_9c

    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    goto :goto_9d

    :cond_9c
    const/4 v1, 0x0

    .line 2218
    :goto_9d
    move-object/from16 v12, p4

    invoke-direct {v0, v9, v1, v12}, Lcom/android/server/wm/ActivityStarter;->complyActivityFlags(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/uri/NeededUriGrants;)V

    .line 2221
    iget-boolean v1, v0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    if-eqz v1, :cond_be

    .line 2222
    iget-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskSupervisor;->getBackgroundActivityLaunchController()Lcom/android/server/wm/BackgroundActivityStartController;

    move-result-object v1

    iget-object v3, v0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v4, v0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v5, v0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    iget v6, v0, Lcom/android/server/wm/ActivityStarter;->mRealCallingUid:I

    iget v7, v0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    iget v8, v0, Lcom/android/server/wm/ActivityStarter;->mBalCode:I

    move-object/from16 v2, p1

    invoke-virtual/range {v1 .. v8}, Lcom/android/server/wm/BackgroundActivityStartController;->clearTopIfNeeded(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;IIII)V

    .line 2225
    return v11

    .line 2231
    :cond_be
    iget-boolean v1, v10, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    if-eqz v1, :cond_c7

    .line 2232
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    goto :goto_c8

    .line 2233
    :cond_c7
    move-object v1, v10

    :goto_c8
    nop

    .line 2235
    .end local p2    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .local v1, "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    iget-boolean v4, v0, Lcom/android/server/wm/ActivityStarter;->mMovedToFront:Z

    if-eqz v4, :cond_d1

    .line 2237
    invoke-virtual {v1, v3}, Lcom/android/server/wm/ActivityRecord;->showStartingWindow(Z)V

    goto :goto_da

    .line 2238
    :cond_d1
    iget-boolean v3, v0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    if-eqz v3, :cond_da

    .line 2240
    iget-object v3, v0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v3, v2}, Lcom/android/server/wm/Task;->moveToFront(Ljava/lang/String;)V

    .line 2244
    :cond_da
    :goto_da
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->resumeTargetRootTaskIfNeeded()V

    .line 2248
    iget-object v2, v0, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskManagerService;->isDreaming()Z

    move-result v2

    if-eqz v2, :cond_f2

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->canTurnScreenOn()Z

    move-result v2

    if-eqz v2, :cond_f2

    .line 2249
    iget-object v2, v1, Lcom/android/server/wm/ActivityRecord;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    const-string v3, "recycleTask#turnScreenOnFlag"

    invoke-virtual {v2, v3}, Lcom/android/server/wm/ActivityTaskSupervisor;->wakeUp(Ljava/lang/String;)V

    .line 2252
    :cond_f2
    iput-object v1, v0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 2253
    iget-boolean v2, v0, Lcom/android/server/wm/ActivityStarter;->mMovedToFront:Z

    if-eqz v2, :cond_fa

    const/4 v2, 0x2

    goto :goto_fb

    :cond_fa
    const/4 v2, 0x3

    :goto_fb
    return v2
.end method

.method relatedToPackage(Ljava/lang/String;)Z
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 709
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    nop

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 710
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    :cond_f
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    nop

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 711
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    :cond_1e
    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    .line 709
    :goto_21
    return v0
.end method

.method reset(Z)V
    .registers 5
    .param p1, "clearRequest"    # Z

    .line 2442
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    .line 2443
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    .line 2444
    const/4 v1, -0x1

    iput v1, p0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    .line 2445
    iput v1, p0, Lcom/android/server/wm/ActivityStarter;->mRealCallingUid:I

    .line 2446
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    .line 2447
    const/4 v2, 0x1

    iput v2, p0, Lcom/android/server/wm/ActivityStarter;->mBalCode:I

    .line 2449
    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    .line 2450
    iput v2, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 2451
    iput v1, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    .line 2453
    iget-object v1, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    invoke-virtual {v1}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->reset()V

    .line 2455
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mNotTop:Lcom/android/server/wm/ActivityRecord;

    .line 2456
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    .line 2457
    iput v2, p0, Lcom/android/server/wm/ActivityStarter;->mStartFlags:I

    .line 2458
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    .line 2459
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 2460
    iput v2, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredWindowingMode:I

    .line 2462
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    .line 2463
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 2464
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 2465
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 2467
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRootTask:Lcom/android/server/wm/Task;

    .line 2469
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 2470
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mTargetTask:Lcom/android/server/wm/Task;

    .line 2471
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mIsTaskCleared:Z

    .line 2472
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mMovedToFront:Z

    .line 2473
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mNoAnimation:Z

    .line 2474
    iput v2, p0, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    .line 2475
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mFrozeTaskList:Z

    .line 2476
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mTransientLaunch:Z

    .line 2477
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mPriorAboveTask:Lcom/android/server/wm/Task;

    .line 2478
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mDisplayLockAndOccluded:Z

    .line 2480
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mVoiceSession:Landroid/service/voice/IVoiceInteractionSession;

    .line 2481
    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mVoiceInteractor:Lcom/android/internal/app/IVoiceInteractor;

    .line 2483
    iput-boolean v2, p0, Lcom/android/server/wm/ActivityStarter;->mIntentDelivered:Z

    .line 2485
    if-eqz p1, :cond_52

    .line 2486
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityStarter$Request;->reset()V

    .line 2488
    :cond_52
    return-void
.end method

.method set(Lcom/android/server/wm/ActivityStarter;)V
    .registers 4
    .param p1, "starter"    # Lcom/android/server/wm/ActivityStarter;

    .line 663
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    .line 664
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    .line 665
    iget v0, p1, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    .line 666
    iget v0, p1, Lcom/android/server/wm/ActivityStarter;->mRealCallingUid:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mRealCallingUid:I

    .line 667
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    .line 668
    iget v0, p1, Lcom/android/server/wm/ActivityStarter;->mBalCode:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mBalCode:I

    .line 670
    iget-boolean v0, p1, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    .line 671
    iget v0, p1, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    .line 672
    iget v0, p1, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    .line 674
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    iget-object v1, p1, Lcom/android/server/wm/ActivityStarter;->mLaunchParams:Lcom/android/server/wm/LaunchParamsController$LaunchParams;

    invoke-virtual {v0, v1}, Lcom/android/server/wm/LaunchParamsController$LaunchParams;->set(Lcom/android/server/wm/LaunchParamsController$LaunchParams;)V

    .line 676
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mNotTop:Lcom/android/server/wm/ActivityRecord;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mNotTop:Lcom/android/server/wm/ActivityRecord;

    .line 677
    iget-boolean v0, p1, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    .line 678
    iget v0, p1, Lcom/android/server/wm/ActivityStarter;->mStartFlags:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mStartFlags:I

    .line 679
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    .line 680
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    .line 681
    iget v0, p1, Lcom/android/server/wm/ActivityStarter;->mPreferredWindowingMode:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mPreferredWindowingMode:I

    .line 683
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTask:Lcom/android/server/wm/Task;

    .line 684
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mInTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 685
    iget-boolean v0, p1, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 687
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mSourceRootTask:Lcom/android/server/wm/Task;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mSourceRootTask:Lcom/android/server/wm/Task;

    .line 689
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mTargetTask:Lcom/android/server/wm/Task;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mTargetTask:Lcom/android/server/wm/Task;

    .line 690
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 691
    iget-boolean v0, p1, Lcom/android/server/wm/ActivityStarter;->mIsTaskCleared:Z

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mIsTaskCleared:Z

    .line 692
    iget-boolean v0, p1, Lcom/android/server/wm/ActivityStarter;->mMovedToFront:Z

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mMovedToFront:Z

    .line 693
    iget-boolean v0, p1, Lcom/android/server/wm/ActivityStarter;->mNoAnimation:Z

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mNoAnimation:Z

    .line 694
    iget v0, p1, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    .line 695
    iget-boolean v0, p1, Lcom/android/server/wm/ActivityStarter;->mFrozeTaskList:Z

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mFrozeTaskList:Z

    .line 697
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mVoiceSession:Landroid/service/voice/IVoiceInteractionSession;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mVoiceSession:Landroid/service/voice/IVoiceInteractionSession;

    .line 698
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mVoiceInteractor:Lcom/android/internal/app/IVoiceInteractor;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mVoiceInteractor:Lcom/android/internal/app/IVoiceInteractor;

    .line 700
    iget-boolean v0, p1, Lcom/android/server/wm/ActivityStarter;->mIntentDelivered:Z

    iput-boolean v0, p0, Lcom/android/server/wm/ActivityStarter;->mIntentDelivered:Z

    .line 701
    iget v0, p1, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityResult:I

    iput v0, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityResult:I

    .line 702
    iget-wide v0, p1, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityTimeMs:J

    iput-wide v0, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityTimeMs:J

    .line 703
    iget-object v0, p1, Lcom/android/server/wm/ActivityStarter;->mLastStartReason:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mLastStartReason:Ljava/lang/String;

    .line 705
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iget-object v1, p1, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    invoke-virtual {v0, v1}, Lcom/android/server/wm/ActivityStarter$Request;->set(Lcom/android/server/wm/ActivityStarter$Request;)V

    .line 706
    return-void
.end method

.method setActivityInfo(Landroid/content/pm/ActivityInfo;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "info"    # Landroid/content/pm/ActivityInfo;

    .line 3220
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 3221
    return-object p0
.end method

.method setActivityOptions(Landroid/os/Bundle;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "bOptions"    # Landroid/os/Bundle;

    .line 3322
    invoke-static {p1}, Lcom/android/server/wm/SafeActivityOptions;->fromBundle(Landroid/os/Bundle;)Lcom/android/server/wm/SafeActivityOptions;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/server/wm/ActivityStarter;->setActivityOptions(Lcom/android/server/wm/SafeActivityOptions;)Lcom/android/server/wm/ActivityStarter;

    move-result-object v0

    return-object v0
.end method

.method setActivityOptions(Lcom/android/server/wm/SafeActivityOptions;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "options"    # Lcom/android/server/wm/SafeActivityOptions;

    .line 3317
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->activityOptions:Lcom/android/server/wm/SafeActivityOptions;

    .line 3318
    return-object p0
.end method

.method setAllowPendingRemoteAnimationRegistryLookup(Z)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "allowLookup"    # Z

    .line 3376
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-boolean p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->allowPendingRemoteAnimationRegistryLookup:Z

    .line 3377
    return-object p0
.end method

.method setBackgroundStartPrivileges(Landroid/app/BackgroundStartPrivileges;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "forcedBalByPiSender"    # Landroid/app/BackgroundStartPrivileges;

    .line 3386
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->forcedBalByPiSender:Landroid/app/BackgroundStartPrivileges;

    .line 3387
    return-object p0
.end method

.method setCaller(Landroid/app/IApplicationThread;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "caller"    # Landroid/app/IApplicationThread;

    .line 3210
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->caller:Landroid/app/IApplicationThread;

    .line 3211
    return-object p0
.end method

.method setCallingFeatureId(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "callingFeatureId"    # Ljava/lang/String;

    .line 3283
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->callingFeatureId:Ljava/lang/String;

    .line 3284
    return-object p0
.end method

.method setCallingPackage(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 3278
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->callingPackage:Ljava/lang/String;

    .line 3279
    return-object p0
.end method

.method setCallingPid(I)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "pid"    # I

    .line 3263
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->callingPid:I

    .line 3264
    return-object p0
.end method

.method setCallingUid(I)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "uid"    # I

    .line 3273
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->callingUid:I

    .line 3274
    return-object p0
.end method

.method setComponentSpecified(Z)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "componentSpecified"    # Z

    .line 3336
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-boolean p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->componentSpecified:Z

    .line 3337
    return-object p0
.end method

.method setErrorCallbackToken(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 3396
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->errorCallbackToken:Landroid/os/IBinder;

    .line 3397
    return-object p0
.end method

.method setFilterCallingUid(I)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "filterCallingUid"    # I

    .line 3331
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->filterCallingUid:I

    .line 3332
    return-object p0
.end method

.method setFreezeScreen(Z)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "freezeScreen"    # Z

    .line 3391
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-boolean p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->freezeScreen:Z

    .line 3392
    return-object p0
.end method

.method setGlobalConfiguration(Landroid/content/res/Configuration;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "config"    # Landroid/content/res/Configuration;

    .line 3366
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->globalConfig:Landroid/content/res/Configuration;

    .line 3367
    return-object p0
.end method

.method setIgnoreTargetSecurity(Z)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "ignoreTargetSecurity"    # Z

    .line 3326
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-boolean p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->ignoreTargetSecurity:Z

    .line 3327
    return-object p0
.end method

.method setInTask(Lcom/android/server/wm/Task;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "inTask"    # Lcom/android/server/wm/Task;

    .line 3346
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->inTask:Lcom/android/server/wm/Task;

    .line 3347
    return-object p0
.end method

.method setInTaskFragment(Lcom/android/server/wm/TaskFragment;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "taskFragment"    # Lcom/android/server/wm/TaskFragment;

    .line 3351
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->inTaskFragment:Lcom/android/server/wm/TaskFragment;

    .line 3352
    return-object p0
.end method

.method setIntent(Landroid/content/Intent;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "intent"    # Landroid/content/Intent;

    .line 3191
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->intent:Landroid/content/Intent;

    .line 3192
    return-object p0
.end method

.method setIntentGrants(Lcom/android/server/uri/NeededUriGrants;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "intentGrants"    # Lcom/android/server/uri/NeededUriGrants;

    .line 3200
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->intentGrants:Lcom/android/server/uri/NeededUriGrants;

    .line 3201
    return-object p0
.end method

.method setOriginatingPendingIntent(Lcom/android/server/am/PendingIntentRecord;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "originatingPendingIntent"    # Lcom/android/server/am/PendingIntentRecord;

    .line 3381
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->originatingPendingIntent:Lcom/android/server/am/PendingIntentRecord;

    .line 3382
    return-object p0
.end method

.method setOutActivity([Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "outActivity"    # [Lcom/android/server/wm/ActivityRecord;

    .line 3341
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->outActivity:[Lcom/android/server/wm/ActivityRecord;

    .line 3342
    return-object p0
.end method

.method setProfilerInfo(Landroid/app/ProfilerInfo;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "info"    # Landroid/app/ProfilerInfo;

    .line 3361
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->profilerInfo:Landroid/app/ProfilerInfo;

    .line 3362
    return-object p0
.end method

.method setRealCallingPid(I)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "pid"    # I

    .line 3297
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->realCallingPid:I

    .line 3298
    return-object p0
.end method

.method setRealCallingUid(I)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "uid"    # I

    .line 3307
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->realCallingUid:I

    .line 3308
    return-object p0
.end method

.method setReason(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "reason"    # Ljava/lang/String;

    .line 3205
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->reason:Ljava/lang/String;

    .line 3206
    return-object p0
.end method

.method setRequestCode(I)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "requestCode"    # I

    .line 3250
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->requestCode:I

    .line 3251
    return-object p0
.end method

.method setResolveInfo(Landroid/content/pm/ResolveInfo;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "info"    # Landroid/content/pm/ResolveInfo;

    .line 3225
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->resolveInfo:Landroid/content/pm/ResolveInfo;

    .line 3226
    return-object p0
.end method

.method setResolvedType(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "type"    # Ljava/lang/String;

    .line 3215
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->resolvedType:Ljava/lang/String;

    .line 3216
    return-object p0
.end method

.method setResultTo(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "resultTo"    # Landroid/os/IBinder;

    .line 3240
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->resultTo:Landroid/os/IBinder;

    .line 3241
    return-object p0
.end method

.method setResultWho(Ljava/lang/String;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "resultWho"    # Ljava/lang/String;

    .line 3245
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->resultWho:Ljava/lang/String;

    .line 3246
    return-object p0
.end method

.method setStartFlags(I)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "startFlags"    # I

    .line 3312
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->startFlags:I

    .line 3313
    return-object p0
.end method

.method setUserId(I)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "userId"    # I

    .line 3371
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->userId:I

    .line 3372
    return-object p0
.end method

.method setVoiceInteractor(Lcom/android/internal/app/IVoiceInteractor;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "voiceInteractor"    # Lcom/android/internal/app/IVoiceInteractor;

    .line 3235
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->voiceInteractor:Lcom/android/internal/app/IVoiceInteractor;

    .line 3236
    return-object p0
.end method

.method setVoiceSession(Landroid/service/voice/IVoiceInteractionSession;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "voiceSession"    # Landroid/service/voice/IVoiceInteractionSession;

    .line 3230
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->voiceSession:Landroid/service/voice/IVoiceInteractionSession;

    .line 3231
    return-object p0
.end method

.method setWaitResult(Landroid/app/WaitResult;)Lcom/android/server/wm/ActivityStarter;
    .registers 3
    .param p1, "result"    # Landroid/app/WaitResult;

    .line 3356
    iget-object v0, p0, Lcom/android/server/wm/ActivityStarter;->mRequest:Lcom/android/server/wm/ActivityStarter$Request;

    iput-object p1, v0, Lcom/android/server/wm/ActivityStarter$Request;->waitResult:Landroid/app/WaitResult;

    .line 3357
    return-object p0
.end method

.method startActivityInner(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Landroid/service/voice/IVoiceInteractionSession;Lcom/android/internal/app/IVoiceInteractor;ILandroid/app/ActivityOptions;Lcom/android/server/wm/Task;Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/uri/NeededUriGrants;I)I
    .registers 42
    .param p1, "r"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "voiceSession"    # Landroid/service/voice/IVoiceInteractionSession;
    .param p4, "voiceInteractor"    # Lcom/android/internal/app/IVoiceInteractor;
    .param p5, "startFlags"    # I
    .param p6, "options"    # Landroid/app/ActivityOptions;
    .param p7, "inTask"    # Lcom/android/server/wm/Task;
    .param p8, "inTaskFragment"    # Lcom/android/server/wm/TaskFragment;
    .param p9, "balVerdict"    # Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .param p10, "intentGrants"    # Lcom/android/server/uri/NeededUriGrants;
    .param p11, "realCallingUid"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1742
    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move-object/from16 v14, p10

    .line 1743
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->getCode()I

    move-result v9

    .line 1742
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p6

    move-object/from16 v3, p7

    move-object/from16 v4, p8

    move/from16 v5, p5

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move/from16 v10, p11

    invoke-direct/range {v0 .. v10}, Lcom/android/server/wm/ActivityStarter;->setInitialState(Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Lcom/android/server/wm/Task;Lcom/android/server/wm/TaskFragment;ILcom/android/server/wm/ActivityRecord;Landroid/service/voice/IVoiceInteractionSession;Lcom/android/internal/app/IVoiceInteractor;II)V

    .line 1745
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->computeLaunchingTaskFlags()V

    .line 1746
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    iget v1, v11, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1748
    const/4 v0, 0x0

    .line 1750
    .local v0, "dreamStopping":Z
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskSupervisor;->mStoppingActivities:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_36
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    nop

    if-eqz v2, :cond_4f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/ActivityRecord;

    .line 1751
    .local v2, "stoppingActivity":Lcom/android/server/wm/ActivityRecord;
    invoke-virtual {v2}, Lcom/android/server/wm/ConfigurationContainer;->getActivityType()I

    move-result v3

    const/4 v4, 0x5

    if-ne v3, v4, :cond_4d

    .line 1753
    const/4 v0, 0x1

    .line 1754
    move v7, v0

    goto :goto_50

    .line 1751
    :cond_4d
    nop

    .line 1756
    .end local v2    # "stoppingActivity":Lcom/android/server/wm/ActivityRecord;
    goto :goto_36

    .line 1750
    :cond_4f
    move v7, v0

    .line 1759
    .end local v0    # "dreamStopping":Z
    .local v7, "dreamStopping":Z
    :goto_50
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v0}, Lcom/android/server/wm/TaskDisplayArea;->getFocusedRootTask()Lcom/android/server/wm/Task;

    move-result-object v8

    .line 1760
    .local v8, "prevTopRootTask":Lcom/android/server/wm/Task;
    if-eqz v8, :cond_5d

    invoke-virtual {v8}, Lcom/android/server/wm/Task;->getTopLeafTask()Lcom/android/server/wm/Task;

    move-result-object v0

    goto :goto_5e

    :cond_5d
    const/4 v0, 0x0

    :goto_5e
    move-object v10, v0

    .line 1761
    .local v10, "prevTopTask":Lcom/android/server/wm/Task;
    const/4 v15, 0x0

    const/4 v6, 0x1

    if-eqz v13, :cond_6b

    .line 1762
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ActivityRecord;->getLaunchedFromBubble()Z

    move-result v0

    if-eqz v0, :cond_6b

    move v0, v6

    goto :goto_6c

    :cond_6b
    move v0, v15

    :goto_6c
    move/from16 v16, v0

    .line 1766
    .local v16, "sourceActivityLaunchedFromBubble":Z
    invoke-static {}, Lcom/android/wm/shell/Flags;->onlyReuseBubbledTaskWhenLaunchedFromBubble()Z

    .line 1767
    move v5, v6

    .line 1768
    .local v5, "includeLaunchedFromBubble":Z
    invoke-direct {v11, v5}, Lcom/android/server/wm/ActivityStarter;->resolveReusableTask(Z)Lcom/android/server/wm/Task;

    move-result-object v17

    .line 1771
    .local v17, "reusedTask":Lcom/android/server/wm/Task;
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    if-eqz v0, :cond_a2

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->freezeRecentTasksReordering()Z

    move-result v0

    if-eqz v0, :cond_a2

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mRecentTasks:Lcom/android/server/wm/RecentTasks;

    iget v1, v12, Lcom/android/server/wm/ActivityRecord;->launchedFromUid:I

    .line 1772
    invoke-virtual {v0, v1}, Lcom/android/server/wm/RecentTasks;->isCallerRecents(I)Z

    move-result v0

    nop

    if-eqz v0, :cond_a2

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mRecentTasks:Lcom/android/server/wm/RecentTasks;

    .line 1773
    invoke-virtual {v0}, Lcom/android/server/wm/RecentTasks;->isFreezeTaskListReorderingSet()Z

    move-result v0

    if-nez v0, :cond_a2

    .line 1774
    iput-boolean v6, v11, Lcom/android/server/wm/ActivityStarter;->mFrozeTaskList:Z

    .line 1775
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mRecentTasks:Lcom/android/server/wm/RecentTasks;

    invoke-virtual {v0}, Lcom/android/server/wm/RecentTasks;->setFreezeTaskListReordering()V

    .line 1779
    :cond_a2
    if-eqz v17, :cond_a7

    move-object/from16 v0, v17

    goto :goto_ab

    :cond_a7
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->computeTargetTask()Lcom/android/server/wm/Task;

    move-result-object v0

    :goto_ab
    move-object v4, v0

    .line 1780
    .local v4, "targetTask":Lcom/android/server/wm/Task;
    if-nez v4, :cond_b0

    move v0, v6

    goto :goto_b1

    :cond_b0
    move v0, v15

    :goto_b1
    move v3, v0

    .line 1781
    .local v3, "newTask":Z
    iput-object v4, v11, Lcom/android/server/wm/ActivityStarter;->mTargetTask:Lcom/android/server/wm/Task;

    .line 1783
    invoke-direct {v11, v12, v13, v4}, Lcom/android/server/wm/ActivityStarter;->computeLaunchParams(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;)V

    .line 1786
    invoke-virtual {v11, v12, v3, v4}, Lcom/android/server/wm/ActivityStarter;->isAllowedToStart(Lcom/android/server/wm/ActivityRecord;ZLcom/android/server/wm/Task;)I

    move-result v18

    .line 1787
    .local v18, "startResult":I
    if-eqz v18, :cond_db

    .line 1788
    iget-object v0, v12, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_da

    .line 1789
    iget-object v0, v12, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v12, Lcom/android/server/wm/ActivityRecord;->resultWho:Ljava/lang/String;

    iget v2, v12, Lcom/android/server/wm/ActivityRecord;->requestCode:I

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v20, -0x1

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v19, v0

    move-object/from16 v21, v1

    move/from16 v22, v2

    invoke-virtual/range {v19 .. v26}, Lcom/android/server/wm/ActivityRecord;->sendResult(ILjava/lang/String;IILandroid/content/Intent;Landroid/os/IBinder;Lcom/android/server/uri/NeededUriGrants;)V

    .line 1792
    :cond_da
    return v18

    .line 1795
    :cond_db
    if-eqz v4, :cond_168

    .line 1796
    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->getTreeWeight()I

    move-result v0

    int-to-long v0, v0

    const-wide/16 v19, 0x12c

    cmp-long v0, v0, v19

    if-lez v0, :cond_118

    .line 1797
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Remove "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " because it has contained too many activities or windows (abort starting "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " from uid="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, v11, Lcom/android/server/wm/ActivityStarter;->mCallingUid:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ActivityTaskManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1800
    const-string v0, "bulky-task"

    invoke-virtual {v4, v0}, Lcom/android/server/wm/Task;->removeImmediately(Ljava/lang/String;)V

    .line 1801
    const/16 v0, 0x66

    return v0

    .line 1805
    :cond_118
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->avoidMoveToFront()Z

    move-result v0

    if-nez v0, :cond_147

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mHomeProcess:Lcom/android/server/wm/WindowProcessController;

    if-eqz v0, :cond_12f

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mHomeProcess:Lcom/android/server/wm/WindowProcessController;

    iget v0, v0, Lcom/android/server/wm/WindowProcessController;->mUid:I

    move/from16 v2, p11

    if-eq v0, v2, :cond_149

    :goto_12e
    goto :goto_132

    :cond_12f
    move/from16 v2, p11

    goto :goto_12e

    :goto_132
    if-eqz v10, :cond_149

    .line 1807
    invoke-virtual {v10}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHomeOrRecents()Z

    move-result v0

    nop

    if-eqz v0, :cond_149

    iget-object v0, v12, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    .line 1808
    invoke-virtual {v0, v4}, Lcom/android/server/wm/TransitionController;->isTransientHide(Lcom/android/server/wm/Task;)Z

    move-result v0

    if-eqz v0, :cond_149

    .line 1809
    const/4 v0, 0x2

    iput v0, v11, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    goto :goto_149

    .line 1805
    :cond_147
    move/from16 v2, p11

    .line 1815
    :cond_149
    :goto_149
    invoke-static {}, Lcom/android/window/flags/Flags;->balDontBringExistingBackgroundTaskStackToFg()Z

    move-result v0

    if-eqz v0, :cond_15d

    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->avoidMoveToFront()Z

    move-result v0

    if-nez v0, :cond_15d

    .line 1816
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->onlyCreatorAllows()Z

    move-result v0

    if-eqz v0, :cond_15d

    .line 1817
    iput v6, v11, Lcom/android/server/wm/ActivityStarter;->mCanMoveToFrontCode:I

    .line 1819
    :cond_15d
    invoke-virtual {v4}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wm/TaskDisplayArea;->getRootTaskAbove(Lcom/android/server/wm/Task;)Lcom/android/server/wm/Task;

    move-result-object v0

    iput-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mPriorAboveTask:Lcom/android/server/wm/Task;

    goto :goto_16a

    .line 1795
    :cond_168
    move/from16 v2, p11

    .line 1822
    :goto_16a
    if-eqz v3, :cond_16e

    .line 1823
    const/4 v0, 0x0

    goto :goto_172

    :cond_16e
    invoke-virtual {v4}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    :goto_172
    move-object v1, v0

    .line 1824
    .local v1, "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    if-eqz v1, :cond_1c4

    .line 1827
    const/4 v0, 0x3

    iget v9, v11, Lcom/android/server/wm/ActivityStarter;->mLaunchMode:I

    if-ne v0, v9, :cond_19f

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_19f

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1828
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    if-ne v4, v0, :cond_19f

    .line 1829
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v9, v11, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    iget-object v6, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v6, v6, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v0, v9, v6, v15}, Lcom/android/server/wm/RootWindowContainer;->findActivity(Landroid/content/Intent;Landroid/content/pm/ActivityInfo;Z)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 1831
    .local v0, "activity":Lcom/android/server/wm/ActivityRecord;
    if-eqz v0, :cond_19f

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v6

    if-eq v6, v4, :cond_19f

    .line 1832
    const-string v6, "Removes redundant singleInstance"

    invoke-virtual {v0, v6}, Lcom/android/server/wm/ActivityRecord;->destroyIfPossible(Ljava/lang/String;)Z

    .line 1835
    .end local v0    # "activity":Lcom/android/server/wm/ActivityRecord;
    :cond_19f
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_1a9

    .line 1836
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget v0, v0, Lcom/android/server/wm/ActivityRecord;->mLaunchSourceType:I

    iput v0, v1, Lcom/android/server/wm/ActivityRecord;->mLaunchSourceType:I

    .line 1838
    :cond_1a9
    invoke-direct {v11, v1}, Lcom/android/server/wm/ActivityStarter;->recordTransientLaunchIfNeeded(Lcom/android/server/wm/ActivityRecord;)V

    .line 1840
    nop

    .line 1841
    move-object/from16 v0, p0

    move-object v9, v1

    .end local v1    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .local v9, "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    move-object v1, v4

    move-object v2, v9

    move/from16 v21, v3

    .end local v3    # "newTask":Z
    .local v21, "newTask":Z
    move-object/from16 v3, v17

    move-object v6, v4

    .end local v4    # "targetTask":Lcom/android/server/wm/Task;
    .local v6, "targetTask":Lcom/android/server/wm/Task;
    move-object/from16 v4, p10

    move/from16 v22, v5

    .end local v5    # "includeLaunchedFromBubble":Z
    .local v22, "includeLaunchedFromBubble":Z
    move-object/from16 v5, p9

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/ActivityStarter;->recycleTask(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;Lcom/android/server/uri/NeededUriGrants;Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;)I

    move-result v18

    .line 1842
    if-eqz v18, :cond_1cd

    .line 1843
    return v18

    .line 1846
    .end local v6    # "targetTask":Lcom/android/server/wm/Task;
    .end local v9    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .end local v21    # "newTask":Z
    .end local v22    # "includeLaunchedFromBubble":Z
    .restart local v1    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .restart local v3    # "newTask":Z
    .restart local v4    # "targetTask":Lcom/android/server/wm/Task;
    .restart local v5    # "includeLaunchedFromBubble":Z
    :cond_1c4
    move-object v9, v1

    move/from16 v21, v3

    move-object v6, v4

    move/from16 v22, v5

    .end local v1    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .end local v3    # "newTask":Z
    .end local v4    # "targetTask":Lcom/android/server/wm/Task;
    .end local v5    # "includeLaunchedFromBubble":Z
    .restart local v6    # "targetTask":Lcom/android/server/wm/Task;
    .restart local v9    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .restart local v21    # "newTask":Z
    .restart local v22    # "includeLaunchedFromBubble":Z
    const/4 v0, 0x1

    iput-boolean v0, v11, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    .line 1851
    :cond_1cd
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual {v0}, Lcom/android/server/wm/TaskDisplayArea;->getFocusedRootTask()Lcom/android/server/wm/Task;

    move-result-object v5

    .line 1852
    .local v5, "topRootTask":Lcom/android/server/wm/Task;
    if-eqz v5, :cond_1dc

    .line 1853
    invoke-direct {v11, v5, v14}, Lcom/android/server/wm/ActivityStarter;->deliverToCurrentTopIfNeeded(Lcom/android/server/wm/Task;Lcom/android/server/uri/NeededUriGrants;)I

    move-result v18

    .line 1854
    if-eqz v18, :cond_1dc

    .line 1855
    return v18

    .line 1859
    :cond_1dc
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    if-nez v0, :cond_1ec

    .line 1860
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v1, v11, Lcom/android/server/wm/ActivityStarter;->mLaunchFlags:I

    iget-object v2, v11, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-direct {v11, v0, v1, v6, v2}, Lcom/android/server/wm/ActivityStarter;->getOrCreateRootTask(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/Task;Landroid/app/ActivityOptions;)Lcom/android/server/wm/Task;

    move-result-object v0

    iput-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 1863
    :cond_1ec
    if-eqz v21, :cond_203

    .line 1864
    iget-boolean v0, v11, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    if-eqz v0, :cond_1fd

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v0, :cond_1fd

    .line 1865
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSourceRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    goto :goto_1fe

    :cond_1fd
    const/4 v0, 0x0

    :goto_1fe
    nop

    .line 1866
    .local v0, "taskToAffiliate":Lcom/android/server/wm/Task;
    invoke-direct {v11, v0}, Lcom/android/server/wm/ActivityStarter;->setNewTask(Lcom/android/server/wm/Task;)V

    .line 1867
    .end local v0    # "taskToAffiliate":Lcom/android/server/wm/Task;
    :cond_202
    goto :goto_20c

    :cond_203
    iget-boolean v0, v11, Lcom/android/server/wm/ActivityStarter;->mAddingToTask:Z

    if-eqz v0, :cond_202

    .line 1868
    const-string v0, "adding to task"

    invoke-direct {v11, v6, v0}, Lcom/android/server/wm/ActivityStarter;->addOrReparentStartingActivity(Lcom/android/server/wm/Task;Ljava/lang/String;)V

    .line 1872
    :goto_20c
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mLastStartActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-direct {v11, v0}, Lcom/android/server/wm/ActivityStarter;->recordTransientLaunchIfNeeded(Lcom/android/server/wm/ActivityRecord;)V

    .line 1874
    iget-boolean v0, v11, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    if-eqz v0, :cond_245

    .line 1875
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->avoidMoveToFront()Z

    move-result v0

    if-nez v0, :cond_240

    .line 1876
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v0

    const-string v1, "reuseOrNewTask"

    invoke-virtual {v0, v1, v6}, Lcom/android/server/wm/Task;->moveToFront(Ljava/lang/String;Lcom/android/server/wm/Task;)V

    .line 1877
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v0}, Lcom/android/server/wm/Task;->isTopRootTaskInDisplayArea()Z

    move-result v0

    if-nez v0, :cond_23e

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->isDreaming()Z

    move-result v0

    if-eqz v0, :cond_23e

    if-nez v7, :cond_23e

    .line 1882
    const/4 v0, 0x1

    iput-boolean v0, v11, Lcom/android/server/wm/ActivityStarter;->mLaunchTaskBehind:Z

    .line 1883
    iput-boolean v0, v12, Lcom/android/server/wm/WindowContainer;->mLaunchTaskBehind:Z

    goto :goto_246

    .line 1877
    :cond_23e
    const/4 v0, 0x1

    goto :goto_246

    .line 1886
    :cond_240
    const/4 v0, 0x1

    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->logPIOnlyCreatorAllowsBAL()V

    goto :goto_246

    .line 1874
    :cond_245
    const/4 v0, 0x1

    .line 1890
    :goto_246
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mUgmInternal:Lcom/android/server/uri/UriGrantsManagerInternal;

    iget-object v2, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    .line 1891
    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getUriPermissionsLocked()Lcom/android/server/uri/UriPermissionOwner;

    move-result-object v2

    .line 1890
    invoke-interface {v1, v14, v2}, Lcom/android/server/uri/UriGrantsManagerInternal;->grantUriPermissionUncheckedFromIntent(Lcom/android/server/uri/NeededUriGrants;Lcom/android/server/uri/UriPermissionOwner;)V

    .line 1892
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    if-eqz v1, :cond_29d

    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    if-eqz v1, :cond_29d

    .line 1894
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 1895
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManagerInternalLocked()Landroid/content/pm/PackageManagerInternal;

    move-result-object v1

    .line 1896
    .local v1, "pmInternal":Landroid/content/pm/PackageManagerInternal;
    iget-object v2, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v2, v2, Lcom/android/server/wm/ActivityRecord;->resultTo:Lcom/android/server/wm/ActivityRecord;

    iget-object v2, v2, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    iget-object v3, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v3, v3, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    move-object/from16 v29, v6

    move/from16 v20, v7

    .end local v6    # "targetTask":Lcom/android/server/wm/Task;
    .end local v7    # "dreamStopping":Z
    .local v20, "dreamStopping":Z
    .local v29, "targetTask":Lcom/android/server/wm/Task;
    const-wide/16 v6, 0x0

    invoke-virtual {v1, v2, v6, v7, v3}, Landroid/content/pm/PackageManagerInternal;->getPackageUid(Ljava/lang/String;JI)I

    move-result v2

    .line 1899
    .local v2, "resultToUid":I
    iget-object v3, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v3, v3, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    iget-object v4, v11, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    iget-object v6, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v6, v6, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v6, v6, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1900
    invoke-static {v6}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v26

    .line 1899
    const/16 v28, 0x1

    move-object/from16 v23, v1

    move/from16 v24, v3

    move-object/from16 v25, v4

    move/from16 v27, v2

    invoke-virtual/range {v23 .. v28}, Landroid/content/pm/PackageManagerInternal;->grantImplicitAccess(ILandroid/content/Intent;IIZ)V

    .line 1902
    .end local v1    # "pmInternal":Landroid/content/pm/PackageManagerInternal;
    .end local v2    # "resultToUid":I
    :cond_29c
    goto :goto_2ce

    .line 1892
    .end local v20    # "dreamStopping":Z
    .end local v29    # "targetTask":Lcom/android/server/wm/Task;
    .restart local v6    # "targetTask":Lcom/android/server/wm/Task;
    .restart local v7    # "dreamStopping":Z
    :cond_29d
    move-object/from16 v29, v6

    move/from16 v20, v7

    .line 1902
    .end local v6    # "targetTask":Lcom/android/server/wm/Task;
    .end local v7    # "dreamStopping":Z
    .restart local v20    # "dreamStopping":Z
    .restart local v29    # "targetTask":Lcom/android/server/wm/Task;
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-boolean v1, v1, Lcom/android/server/wm/ActivityRecord;->mShareIdentity:Z

    if-eqz v1, :cond_29c

    .line 1903
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 1904
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManagerInternalLocked()Landroid/content/pm/PackageManagerInternal;

    move-result-object v1

    .line 1905
    .restart local v1    # "pmInternal":Landroid/content/pm/PackageManagerInternal;
    iget-object v2, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v2, v2, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    iget-object v3, v11, Lcom/android/server/wm/ActivityStarter;->mIntent:Landroid/content/Intent;

    iget-object v4, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v4, v4, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v4, v4, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1906
    invoke-static {v4}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v26

    iget v4, v12, Lcom/android/server/wm/ActivityRecord;->launchedFromUid:I

    .line 1905
    const/16 v28, 0x1

    move-object/from16 v23, v1

    move/from16 v24, v2

    move-object/from16 v25, v3

    move/from16 v27, v4

    invoke-virtual/range {v23 .. v28}, Landroid/content/pm/PackageManagerInternal;->grantImplicitAccess(ILandroid/content/Intent;IIZ)V

    .line 1909
    .end local v1    # "pmInternal":Landroid/content/pm/PackageManagerInternal;
    :goto_2ce
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v7

    .line 1910
    .local v7, "startedTask":Lcom/android/server/wm/Task;
    if-eqz v21, :cond_2e7

    .line 1911
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v1, v1, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    iget v2, v7, Lcom/android/server/wm/Task;->mTaskId:I

    .line 1912
    invoke-virtual {v7}, Lcom/android/server/wm/Task;->getRootTaskId()I

    move-result v3

    invoke-virtual {v7}, Lcom/android/server/wm/TaskFragment;->getDisplayId()I

    move-result v4

    .line 1911
    invoke-static {v1, v2, v3, v4}, Lcom/android/server/wm/EventLogTags;->writeWmCreateTask(IIII)V

    .line 1914
    :cond_2e7
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    const/16 v2, 0x7535

    invoke-virtual {v1, v2, v7}, Lcom/android/server/wm/ActivityRecord;->logStartActivity(ILcom/android/server/wm/Task;)V

    .line 1916
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->clearLastPausedActivity()V

    .line 1918
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v2, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v15, v2}, Lcom/android/server/wm/RootWindowContainer;->startPowerModeLaunchIfNeeded(ZLcom/android/server/wm/ActivityRecord;)V

    .line 1921
    if-eq v7, v10, :cond_302

    move v4, v0

    goto :goto_303

    :cond_302
    move v4, v15

    .line 1922
    .local v4, "isTaskSwitch":Z
    :goto_303
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v6, v11, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    move-object v2, v5

    move/from16 v3, v21

    move-object/from16 v23, v5

    .end local v5    # "topRootTask":Lcom/android/server/wm/Task;
    .local v23, "topRootTask":Lcom/android/server/wm/Task;
    move-object v5, v6

    move-object/from16 v24, v29

    .end local v29    # "targetTask":Lcom/android/server/wm/Task;
    .local v24, "targetTask":Lcom/android/server/wm/Task;
    move-object/from16 v6, p2

    invoke-virtual/range {v0 .. v6}, Lcom/android/server/wm/Task;->startActivityLocked(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;ZZLandroid/app/ActivityOptions;Lcom/android/server/wm/ActivityRecord;)V

    .line 1924
    iget-boolean v0, v11, Lcom/android/server/wm/ActivityStarter;->mDoResume:Z

    if-eqz v0, :cond_373

    .line 1925
    invoke-virtual {v7}, Lcom/android/server/wm/Task;->topRunningActivityLocked()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 1926
    .local v0, "topTaskActivity":Lcom/android/server/wm/ActivityRecord;
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->isTopActivityFocusable()Z

    move-result v1

    nop

    if-eqz v1, :cond_366

    if-eqz v0, :cond_334

    .line 1927
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isTaskOverlay()Z

    move-result v1

    if-eqz v1, :cond_334

    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    if-eq v1, v0, :cond_334

    goto :goto_366

    .line 1947
    :cond_334
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->isTopActivityFocusable()Z

    move-result v1

    nop

    if-eqz v1, :cond_358

    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v2, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    .line 1948
    invoke-virtual {v1, v2}, Lcom/android/server/wm/RootWindowContainer;->isTopDisplayFocusedRootTask(Lcom/android/server/wm/Task;)Z

    move-result v1

    if-nez v1, :cond_358

    .line 1949
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->avoidMoveToFront()Z

    move-result v1

    if-nez v1, :cond_355

    .line 1950
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    const-string v2, "startActivityInner"

    invoke-virtual {v1, v2}, Lcom/android/server/wm/Task;->moveToFront(Ljava/lang/String;)V

    goto :goto_358

    .line 1952
    :cond_355
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wm/ActivityStarter;->logPIOnlyCreatorAllowsBAL()V

    .line 1955
    :cond_358
    :goto_358
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v2, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iget-object v3, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget-object v5, v11, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    iget-boolean v6, v11, Lcom/android/server/wm/ActivityStarter;->mTransientLaunch:Z

    invoke-virtual {v1, v2, v3, v5, v6}, Lcom/android/server/wm/RootWindowContainer;->resumeFocusedTasksTopActivities(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;Z)Z

    goto :goto_373

    .line 1937
    :cond_366
    :goto_366
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wm/Task;->ensureActivitiesVisible(Lcom/android/server/wm/ActivityRecord;)V

    .line 1940
    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    iget-object v1, v1, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayContent;->executeAppTransition()V

    .line 1959
    .end local v0    # "topTaskActivity":Lcom/android/server/wm/ActivityRecord;
    :cond_373
    :goto_373
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    iget v1, v1, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    iget-object v2, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wm/RootWindowContainer;->updateUserRootTask(ILcom/android/server/wm/Task;)V

    .line 1962
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskSupervisor;->mRecentTasks:Lcom/android/server/wm/RecentTasks;

    invoke-virtual {v0, v7}, Lcom/android/server/wm/RecentTasks;->add(Lcom/android/server/wm/Task;)V

    .line 1963
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget v1, v11, Lcom/android/server/wm/ActivityStarter;->mPreferredWindowingMode:I

    iget-object v2, v11, Lcom/android/server/wm/ActivityStarter;->mPreferredTaskDisplayArea:Lcom/android/server/wm/TaskDisplayArea;

    iget-object v3, v11, Lcom/android/server/wm/ActivityStarter;->mTargetRootTask:Lcom/android/server/wm/Task;

    invoke-virtual {v0, v7, v1, v2, v3}, Lcom/android/server/wm/ActivityTaskSupervisor;->handleNonResizableTaskIfNeeded(Lcom/android/server/wm/Task;ILcom/android/server/wm/TaskDisplayArea;Lcom/android/server/wm/Task;)V

    .line 1968
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    if-eqz v0, :cond_3b9

    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mOptions:Landroid/app/ActivityOptions;

    invoke-virtual {v0}, Landroid/app/ActivityOptions;->isLaunchIntoPip()Z

    move-result v0

    if-eqz v0, :cond_3b9

    if-eqz v13, :cond_3b9

    .line 1969
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    if-ne v0, v1, :cond_3b9

    .line 1970
    invoke-virtual/range {p9 .. p9}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v0

    if-eqz v0, :cond_3b9

    .line 1971
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    const-string v2, "launch-into-pip"

    invoke-virtual {v0, v1, v13, v2}, Lcom/android/server/wm/RootWindowContainer;->moveActivityToPinnedRootTask(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Ljava/lang/String;)V

    .line 1975
    :cond_3b9
    iget-object v0, v11, Lcom/android/server/wm/ActivityStarter;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskSupervisor;->getBackgroundActivityLaunchController()Lcom/android/server/wm/BackgroundActivityStartController;

    move-result-object v0

    iget-object v1, v11, Lcom/android/server/wm/ActivityStarter;->mStartActivity:Lcom/android/server/wm/ActivityRecord;

    .line 1976
    invoke-virtual {v0, v1}, Lcom/android/server/wm/BackgroundActivityStartController;->onNewActivityLaunched(Lcom/android/server/wm/ActivityRecord;)V

    .line 1978
    return v15
.end method
