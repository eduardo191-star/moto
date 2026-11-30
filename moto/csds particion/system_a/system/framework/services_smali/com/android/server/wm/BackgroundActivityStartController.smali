.class public Lcom/android/server/wm/BackgroundActivityStartController;
.super Ljava/lang/Object;
.source "BackgroundActivityStartController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;,
        Lcom/android/server/wm/BackgroundActivityStartController$BalState;,
        Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;,
        Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;,
        Lcom/android/server/wm/BackgroundActivityStartController$BalCode;
    }
.end annotation


# static fields
.field public static final ACTIVITY_OPTIONS_SYSTEM_DEFINED:Landroid/app/ActivityOptions;

.field private static final ASM_GRACEPERIOD_MAX_REPEATS:I = 0x5

.field private static final ASM_GRACEPERIOD_TIMEOUT_MS:J = 0xbb8L

.field static final AUTO_OPT_IN_CALL_FOR_RESULT:Ljava/lang/String; = "callForResult"

.field static final AUTO_OPT_IN_COMPAT:Ljava/lang/String; = "compatibility"

.field static final AUTO_OPT_IN_NOT_PENDING_INTENT:Ljava/lang/String; = "notPendingIntent"

.field static final AUTO_OPT_IN_SAME_UID:Ljava/lang/String; = "sameUid"

.field static final BAL_ALLOW_ALLOWLISTED_COMPONENT:I = 0x3

.field static final BAL_ALLOW_ALLOWLISTED_UID:I = 0x2

.field static final BAL_ALLOW_DEFAULT:I = 0x1

.field static final BAL_ALLOW_FOREGROUND:I = 0x9

.field static final BAL_ALLOW_GRACE_PERIOD:I = 0x8

.field static final BAL_ALLOW_NON_APP_VISIBLE_WINDOW:I = 0xb

.field static final BAL_ALLOW_PENDING_INTENT:I = 0x5

.field static final BAL_ALLOW_PERMISSION:I = 0x6

.field static final BAL_ALLOW_SAW_PERMISSION:I = 0x7

.field static final BAL_ALLOW_SDK_SANDBOX:I = 0xa

.field static final BAL_ALLOW_VISIBLE_WINDOW:I = 0x4

.field static final BAL_BLOCK:I = 0x0

.field private static final DEFAULT_RESCIND_BAL_PRIVILEGES_FROM_PENDING_INTENT_CREATOR:J = 0x11abe8e7L

.field private static final NO_PROCESS_UID:I = -0x1

.field private static final TAG:Ljava/lang/String; = "ActivityTaskManager"


# instance fields
.field private final mService:Lcom/android/server/wm/ActivityTaskManagerService;

.field private final mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

.field private final mTaskIdToFinishedActivity:Ljava/util/HashMap;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService.mGlobalLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;",
            ">;"
        }
    .end annotation
.end field

.field private mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mService.mGlobalLock"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$4IWZpnuRxXiN3cDlwI31DJDlgMY(ILcom/android/server/wm/ActivityRecord;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$checkTopActivityForAsm$4(ILcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$6hhiu1mP93T-tgYdVrksR7A2UYc(IIILcom/android/server/wm/ActivityRecord;)Z
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$clearTopIfNeeded$2(IIILcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$EIKUC3dP0H7UFdGSyhX9cxU3arY(Ljava/util/StringJoiner;Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$getDebugInfoForActivitySecurity$9(Ljava/util/StringJoiner;Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MQ8-6VgJiK_cs_VPJu_gW7JpTz4(Ljava/util/StringJoiner;Lcom/android/server/wm/Task;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$getDebugInfoForActivitySecurity$10(Ljava/util/StringJoiner;Lcom/android/server/wm/Task;)V

    return-void
.end method

.method public static synthetic $r8$lambda$M_kdlN6XDb7wcY5fUYXWzHPvCXw(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$logAsmFailureAndCheckFeatureEnabled$0(Lcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Q5daAsxgZcWyT9blqennDArtot8(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;)Ljava/lang/String;
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$getDebugInfoForActivitySecurity$6(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$bi-5pDkqGULGmd2n2yJjdeEVRVc(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$checkActivityAllowedToClearTask$3(Lcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$h9St0OWewSAmsfW9Nl0o9GE8XKI(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$checkTopActivityForAsm$5(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$j-4IuR68jQW-bDY4z9dTVBqGlNM(Ljava/util/StringJoiner;Ljava/util/function/Function;Lcom/android/server/wm/ActivityRecord;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$getDebugInfoForActivitySecurity$8(Ljava/util/StringJoiner;Ljava/util/function/Function;Lcom/android/server/wm/ActivityRecord;)V

    return-void
.end method

.method public static synthetic $r8$lambda$rE_KpqWMS0u8Ogn56YbF3qYEsc0(Lcom/android/server/wm/BackgroundActivityStartController;Ljava/lang/String;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$showToast$1(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$wdQ2PRKNLwzAF7-caSTLAjKxX5c(Ljava/util/StringJoiner;Ljava/util/function/Function;Lcom/android/server/wm/ActivityRecord;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/wm/BackgroundActivityStartController;->lambda$getDebugInfoForActivitySecurity$7(Ljava/util/StringJoiner;Ljava/util/function/Function;Lcom/android/server/wm/ActivityRecord;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmService(Lcom/android/server/wm/BackgroundActivityStartController;)Lcom/android/server/wm/ActivityTaskManagerService;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTaskIdToFinishedActivity(Lcom/android/server/wm/BackgroundActivityStartController;)Ljava/util/HashMap;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmTopFinishedActivity(Lcom/android/server/wm/BackgroundActivityStartController;)Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmTopFinishedActivity(Lcom/android/server/wm/BackgroundActivityStartController;Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;)V
    .registers 2

    .line 0
    iput-object p1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetTargetSdk(Lcom/android/server/wm/BackgroundActivityStartController;Ljava/lang/String;)I
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->getTargetSdk(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgetDebugStringForActivityRecord(Lcom/android/server/wm/ActivityRecord;)Ljava/lang/String;
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/BackgroundActivityStartController;->getDebugStringForActivityRecord(Lcom/android/server/wm/ActivityRecord;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .registers 2

    .line 119
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 120
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    move-result-object v0

    .line 122
    invoke-virtual {v0, v1}, Landroid/app/ActivityOptions;->setPendingIntentCreatorBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    move-result-object v0

    sput-object v0, Lcom/android/server/wm/BackgroundActivityStartController;->ACTIVITY_OPTIONS_SYSTEM_DEFINED:Landroid/app/ActivityOptions;

    .line 118
    return-void
.end method

.method constructor <init>(Lcom/android/server/wm/ActivityTaskManagerService;Lcom/android/server/wm/ActivityTaskSupervisor;)V
    .registers 4
    .param p1, "service"    # Lcom/android/server/wm/ActivityTaskManagerService;
    .param p2, "supervisor"    # Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 223
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    .line 219
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    .line 224
    iput-object p1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 225
    iput-object p2, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 226
    return-void
.end method

.method private abortLaunch(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .registers 4
    .param p1, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;

    .line 817
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Background activity launch blocked! "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ActivityTaskManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 818
    invoke-static {}, Lcom/android/window/flags/Flags;->balShowToastsBlocked()Z

    move-result v0

    nop

    if-eqz v0, :cond_36

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmResultForCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v0

    .line 819
    invoke-virtual {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v0

    if-nez v0, :cond_31

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmResultForRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v0

    if-eqz v0, :cond_36

    .line 821
    :cond_31
    const-string v0, "BAL blocked. goo.gle/android-bal"

    invoke-virtual {p0, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->showToast(Ljava/lang/String;)V

    .line 823
    :cond_36
    sget-object v0, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->BLOCK:Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    invoke-direct {p0, v0, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->statsLog(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v0

    return-object v0
.end method

.method private allowBasedOnCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .registers 4
    .param p1, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;

    .line 803
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ACTIVITY_STARTS:Z

    if-eqz v0, :cond_1a

    .line 804
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Background activity launch allowed based on caller. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ActivityTaskManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 806
    :cond_1a
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmResultForCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->statsLog(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v0

    return-object v0
.end method

.method private allowBasedOnRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .registers 4
    .param p1, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;

    .line 810
    sget-boolean v0, Lcom/android/server/wm/ActivityTaskManagerDebugConfig;->DEBUG_ACTIVITY_STARTS:Z

    if-eqz v0, :cond_1a

    .line 811
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Background activity launch allowed based on real caller. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ActivityTaskManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 813
    :cond_1a
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmResultForRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v0

    invoke-direct {p0, v0, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->statsLog(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v0

    return-object v0
.end method

.method private allowedByAsmGracePeriod(ILcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;IZZ)Z
    .registers 11
    .param p1, "callingUid"    # I
    .param p2, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "targetTask"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "balCode"    # I
    .param p5, "taskToFront"    # Z
    .param p6, "avoidMoveTaskToFront"    # Z

    .line 1623
    const/16 v0, 0x8

    const/4 v1, 0x0

    if-ne p4, v0, :cond_4a

    .line 1625
    const/4 v0, 0x1

    if-eqz p5, :cond_13

    iget-object v2, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    if-eqz v2, :cond_13

    iget-object v2, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    iget v2, v2, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;->mUid:I

    if-ne v2, p1, :cond_13

    .line 1627
    return v0

    .line 1639
    :cond_13
    if-eqz p5, :cond_17

    if-eqz p6, :cond_4a

    .line 1640
    :cond_17
    if-eqz p3, :cond_2e

    .line 1641
    iget-object v2, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    iget v3, p3, Lcom/android/server/wm/Task;->mTaskId:I

    .line 1642
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    .line 1643
    .local v2, "finishedEntry":Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;
    if-eqz v2, :cond_2e

    iget v3, v2, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;->mUid:I

    if-ne v3, p1, :cond_2e

    .line 1644
    return v0

    .line 1648
    .end local v2    # "finishedEntry":Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;
    :cond_2e
    if-eqz p2, :cond_4a

    .line 1649
    iget-object v2, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    .line 1650
    invoke-virtual {p2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v3

    iget v3, v3, Lcom/android/server/wm/Task;->mTaskId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    .line 1651
    .restart local v2    # "finishedEntry":Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;
    if-eqz v2, :cond_49

    iget v3, v2, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;->mUid:I

    if-ne v3, p1, :cond_49

    move v1, v0

    :cond_49
    return v1

    .line 1655
    .end local v2    # "finishedEntry":Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;
    :cond_4a
    return v1
.end method

.method static balCodeToString(I)Ljava/lang/String;
    .registers 4
    .param p0, "balCode"    # I

    .line 199
    packed-switch p0, :pswitch_data_3e

    .line 212
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected value: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 205
    :pswitch_1a
    const-string v0, "BAL_ALLOW_NON_APP_VISIBLE_WINDOW"

    goto :goto_3d

    .line 209
    :pswitch_1d
    const-string v0, "BAL_ALLOW_SDK_SANDBOX"

    goto :goto_3d

    .line 203
    :pswitch_20
    const-string v0, "BAL_ALLOW_FOREGROUND"

    goto :goto_3d

    .line 204
    :pswitch_23
    const-string v0, "BAL_ALLOW_GRACE_PERIOD"

    goto :goto_3d

    .line 208
    :pswitch_26
    const-string v0, "BAL_ALLOW_SAW_PERMISSION"

    goto :goto_3d

    .line 207
    :pswitch_29
    const-string v0, "BAL_ALLOW_PERMISSION"

    goto :goto_3d

    .line 206
    :pswitch_2c
    const-string v0, "BAL_ALLOW_PENDING_INTENT"

    goto :goto_3d

    .line 210
    :pswitch_2f
    const-string v0, "BAL_ALLOW_VISIBLE_WINDOW"

    goto :goto_3d

    .line 200
    :pswitch_32
    const-string v0, "BAL_ALLOW_ALLOWLISTED_COMPONENT"

    goto :goto_3d

    .line 201
    :pswitch_35
    const-string v0, "BAL_ALLOW_ALLOWLISTED_UID"

    goto :goto_3d

    .line 202
    :pswitch_38
    const-string v0, "BAL_ALLOW_DEFAULT"

    goto :goto_3d

    .line 211
    :pswitch_3b
    const-string v0, "BAL_BLOCK"

    .line 199
    :goto_3d
    return-object v0

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_26
        :pswitch_23
        :pswitch_20
        :pswitch_1d
        :pswitch_1a
    .end packed-switch
.end method

.method private checkCrossUidActivitySwitchFromBelow(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    .registers 11
    .param p1, "ar"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "sourceUid"    # I
    .param p3, "bas"    # Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    .line 1475
    invoke-virtual {p1, p2}, Lcom/android/server/wm/ActivityRecord;->isUid(I)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1476
    invoke-virtual {p3}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->matchesSource()Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v0

    return-object v0

    .line 1480
    :cond_b
    iget-boolean v0, p1, Lcom/android/server/wm/ActivityRecord;->mAllowCrossUidActivitySwitchFromBelow:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    .line 1481
    invoke-static {p3, v1}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fputmTopActivityOptedIn(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;Z)V

    .line 1482
    invoke-virtual {p3}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->matchesSource()Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v0

    return-object v0

    .line 1485
    :cond_18
    const/16 v0, 0x3e8

    invoke-virtual {p1, v0}, Lcom/android/server/wm/ActivityRecord;->isUid(I)Z

    move-result v0

    if-eqz v0, :cond_2c

    .line 1486
    invoke-static {}, Landroid/security/Flags;->asmOptSystemIntoEnforcement()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 1487
    invoke-virtual {p3, p1}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->optedIn(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v0

    return-object v0

    .line 1489
    :cond_2b
    return-object p3

    .line 1493
    :cond_2c
    const-wide/32 v2, 0xdbe868a

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v0

    invoke-static {v2, v3, v0}, Landroid/app/compat/CompatChanges;->isChangeEnabled(JI)Z

    move-result v0

    if-nez v0, :cond_3a

    .line 1494
    return-object p3

    .line 1498
    :cond_3a
    iget-object v0, p1, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    .line 1499
    .local v0, "packageName":Ljava/lang/String;
    const-string v2, " not found."

    const-string v3, "Package name: "

    const-string v4, "ActivityTaskManager"

    if-nez v0, :cond_5e

    .line 1500
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1501
    invoke-virtual {p3, p1}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->optedIn(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v1

    return-object v1

    .line 1504
    :cond_5e
    iget-object v5, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v5, v5, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    .line 1508
    .local v5, "pm":Landroid/content/pm/PackageManager;
    :try_start_66
    invoke-virtual {v5, v0, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v1
    :try_end_6a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_66 .. :try_end_6a} :catch_76

    .line 1512
    .local v1, "applicationInfo":Landroid/content/pm/ApplicationInfo;
    nop

    .line 1514
    iget-boolean v2, v1, Landroid/content/pm/ApplicationInfo;->allowCrossUidActivitySwitchFromBelow:Z

    if-eqz v2, :cond_71

    move-object v2, p3

    goto :goto_75

    :cond_71
    invoke-virtual {p3, p1}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->optedIn(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v2

    :goto_75
    return-object v2

    .line 1509
    .end local v1    # "applicationInfo":Landroid/content/pm/ApplicationInfo;
    :catch_76
    move-exception v1

    .line 1510
    .local v1, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1511
    invoke-virtual {p3, p1}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->optedIn(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v2

    return-object v2
.end method

.method private checkTopActivityForAsm(Lcom/android/server/wm/Task;ILcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    .registers 10
    .param p1, "task"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uid"    # I
    .param p3, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "bas"    # Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    .line 1395
    if-eqz p3, :cond_d

    invoke-virtual {p3}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 1396
    invoke-virtual {p4}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->matchesSource()Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v0

    return-object v0

    .line 1400
    :cond_d
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getTopMostActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 1401
    .local v0, "topActivity":Lcom/android/server/wm/ActivityRecord;
    if-nez v0, :cond_33

    .line 1402
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Activities for task: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " not found."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ActivityTaskManager"

    invoke-static {v2, v1}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 1403
    invoke-virtual {p4, v0}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->optedIn(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v1

    return-object v1

    .line 1406
    :cond_33
    invoke-direct {p0, v0, p2, p4}, Lcom/android/server/wm/BackgroundActivityStartController;->checkCrossUidActivitySwitchFromBelow(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object p4

    .line 1407
    invoke-static {p4}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmTopActivityMatchesSource(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Z

    move-result v1

    if-eqz v1, :cond_3e

    .line 1408
    return-object p4

    .line 1412
    :cond_3e
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda1;

    invoke-direct {v1, p2}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda1;-><init>(I)V

    invoke-virtual {p1, v1}, Lcom/android/server/wm/WindowContainer;->forAllActivities(Ljava/util/function/Predicate;)Z

    move-result v1

    if-eqz v1, :cond_4e

    .line 1414
    invoke-virtual {p4}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->matchesSource()Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v1

    return-object v1

    .line 1419
    :cond_4e
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda2;

    invoke-direct {v1, p3}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wm/ActivityRecord;)V

    .line 1423
    .local v1, "topOfStackPredicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-virtual {p1, v1}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 1424
    if-nez v0, :cond_5a

    .line 1425
    return-object p4

    .line 1428
    :cond_5a
    invoke-direct {p0, v0, p2, p4}, Lcom/android/server/wm/BackgroundActivityStartController;->checkCrossUidActivitySwitchFromBelow(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object p4

    .line 1429
    invoke-static {p4}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmTopActivityMatchesSource(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Z

    move-result v2

    if-eqz v2, :cond_65

    .line 1430
    return-object p4

    .line 1435
    :cond_65
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v2

    .line 1436
    .local v2, "taskFragment":Lcom/android/server/wm/TaskFragment;
    if-nez v2, :cond_6c

    .line 1437
    return-object p4

    .line 1440
    :cond_6c
    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v3

    .line 1441
    .local v3, "adjacentTaskFragment":Lcom/android/server/wm/TaskFragment;
    if-nez v3, :cond_73

    .line 1442
    return-object p4

    .line 1446
    :cond_73
    invoke-virtual {v3, v1}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 1447
    if-nez v0, :cond_7a

    .line 1448
    return-object p4

    .line 1451
    :cond_7a
    invoke-direct {p0, v0, p2, p4}, Lcom/android/server/wm/BackgroundActivityStartController;->checkCrossUidActivitySwitchFromBelow(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v4

    return-object v4
.end method

.method private getDebugInfoForActivitySecurity(Ljava/lang/String;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;IIZZZZLcom/android/server/wm/ActivityRecord;)Ljava/lang/String;
    .registers 30
    .param p1, "action"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "targetRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "targetTask"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "targetTopActivity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "realCallingUid"    # I
    .param p7, "balCode"    # I
    .param p8, "enforceBlock"    # Z
    .param p9, "taskToFront"    # Z
    .param p10, "avoidMoveTaskToFront"    # Z
    .param p11, "allowedByGracePeriod"    # Z
    .param p12, "activityOptedIn"    # Lcom/android/server/wm/ActivityRecord;

    .line 1527
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move/from16 v6, p7

    move/from16 v7, p8

    const-string v8, "[ASM] "

    .line 1528
    .local v8, "prefix":Ljava/lang/String;
    new-instance v9, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda3;

    invoke-direct {v9, v2, v5, v3}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;)V

    .line 1540
    .local v9, "recordToString":Ljava/util/function/Function;, "Ljava/util/function/Function<Lcom/android/server/wm/ActivityRecord;Ljava/lang/String;>;"
    new-instance v10, Ljava/util/StringJoiner;

    const-string v11, "\n"

    invoke-direct {v10, v11}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 1541
    .local v10, "joiner":Ljava/util/StringJoiner;
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "[ASM] ------ Activity Security "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " Debug Logging Start ------"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1542
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[ASM] Block Enabled: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1543
    if-nez v7, :cond_7d

    .line 1544
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[ASM] Feature Flag Enabled: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1545
    invoke-static {}, Landroid/security/Flags;->asmRestrictionsEnabled()Z

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1544
    invoke-virtual {v10, v11}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1546
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[ASM] Mendel Override: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1547
    invoke-static {}, Lcom/android/server/wm/ActivitySecurityModelFeatureFlags;->asmRestrictionsEnabledForAll()Z

    move-result v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    .line 1546
    invoke-virtual {v10, v11}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1549
    :cond_7d
    const-string v11, "[ASM] ASM Version: 11"

    invoke-virtual {v10, v11}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1550
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[ASM] System Time: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v13

    invoke-virtual {v11, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1551
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "[ASM] Activity Opted In: "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v13, p12

    invoke-interface {v9, v13}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1553
    if-eqz v4, :cond_c2

    if-eqz v2, :cond_c2

    .line 1554
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v11

    if-ne v11, v4, :cond_c2

    const/4 v11, 0x1

    goto :goto_c3

    :cond_c2
    const/4 v11, 0x0

    :goto_c3
    nop

    .line 1556
    .local v11, "targetTaskMatchesSourceTask":Z
    if-nez v2, :cond_102

    .line 1557
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "[ASM] Source Package: "

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v15, v3, Lcom/android/server/wm/ActivityRecord;->launchedFromPackage:Ljava/lang/String;

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v10, v14}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1558
    iget-object v14, v0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v14, v14, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v14}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v14

    move/from16 v15, p6

    invoke-virtual {v14, v15}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v14

    .line 1560
    .local v14, "realCallingPackage":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v8

    .end local v8    # "prefix":Ljava/lang/String;
    .local v16, "prefix":Ljava/lang/String;
    const-string v8, "[ASM] Real Calling Uid Package: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1561
    .end local v14    # "realCallingPackage":Ljava/lang/String;
    goto/16 :goto_195

    .line 1562
    .end local v16    # "prefix":Ljava/lang/String;
    .restart local v8    # "prefix":Ljava/lang/String;
    :cond_102
    move/from16 v15, p6

    move-object/from16 v16, v8

    .end local v8    # "prefix":Ljava/lang/String;
    .restart local v16    # "prefix":Ljava/lang/String;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Source Record: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v9, v2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1563
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Source Launch Package: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v2, Lcom/android/server/wm/ActivityRecord;->launchedFromPackage:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1564
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Source Launch Intent: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v2, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1565
    if-eqz v11, :cond_16c

    .line 1566
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Source/Target Task: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1567
    const-string v7, "[ASM] Source/Target Task Stack: "

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    goto :goto_189

    .line 1569
    :cond_16c
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Source Task: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1570
    const-string v7, "[ASM] Source Task Stack: "

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1572
    :goto_189
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v7

    new-instance v8, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda4;

    invoke-direct {v8, v10, v9}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda4;-><init>(Ljava/util/StringJoiner;Ljava/util/function/Function;)V

    invoke-virtual {v7, v8}, Lcom/android/server/wm/WindowContainer;->forAllActivities(Ljava/util/function/Consumer;)V

    .line 1576
    :goto_195
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Target Task Top: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v9, v5}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1577
    if-nez v11, :cond_1d4

    .line 1578
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Target Task: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1579
    if-eqz v4, :cond_1d4

    .line 1580
    const-string v7, "[ASM] Target Task Stack: "

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1581
    new-instance v7, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda5;

    invoke-direct {v7, v10, v9}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda5;-><init>(Ljava/util/StringJoiner;Ljava/util/function/Function;)V

    invoke-virtual {v4, v7}, Lcom/android/server/wm/WindowContainer;->forAllActivities(Ljava/util/function/Consumer;)V

    .line 1586
    :cond_1d4
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Target Record: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v9, v3}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1587
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Intent: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v8, v3, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1588
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] TaskToFront: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v8, p9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1589
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "[ASM] AvoidMoveToFront: "

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v14, p10

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v10, v7}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1590
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[ASM] BalCode: "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static/range {p7 .. p7}, Lcom/android/server/wm/BackgroundActivityStartController;->balCodeToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1591
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[ASM] Allowed By Grace Period: "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v7, p11

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1592
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ASM] LastResumedActivity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskManagerService;->mLastResumedActivity:Lcom/android/server/wm/ActivityRecord;

    .line 1593
    invoke-interface {v9, v4}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1592
    invoke-virtual {v10, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1594
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ASM] System opted into enforcement: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/security/Flags;->asmOptSystemIntoEnforcement()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1596
    iget-object v3, v0, Lcom/android/server/wm/BackgroundActivityStartController;->mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    if-eqz v3, :cond_2b0

    .line 1597
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[ASM] TopFinishedActivity: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v0, Lcom/android/server/wm/BackgroundActivityStartController;->mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    iget-object v4, v4, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;->mDebugInfo:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1600
    :cond_2b0
    iget-object v3, v0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2cb

    .line 1601
    const-string v3, "[ASM] TaskIdToFinishedActivity: "

    invoke-virtual {v10, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1602
    iget-object v3, v0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    new-instance v4, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda6;

    invoke-direct {v4, v10}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda6;-><init>(Ljava/util/StringJoiner;)V

    invoke-interface {v3, v4}, Ljava/util/Collection;->forEach(Ljava/util/function/Consumer;)V

    .line 1606
    :cond_2cb
    const/4 v3, 0x4

    if-eq v6, v3, :cond_2d6

    const/16 v3, 0xb

    if-eq v6, v3, :cond_2d6

    const/16 v3, 0x9

    if-ne v6, v3, :cond_2f8

    .line 1608
    :cond_2d6
    if-eqz v2, :cond_2dd

    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v3

    goto :goto_2df

    :cond_2dd
    move-object/from16 v3, p4

    .line 1609
    .local v3, "task":Lcom/android/server/wm/Task;
    :goto_2df
    if-eqz v3, :cond_2f8

    invoke-virtual {v3}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v4

    if-eqz v4, :cond_2f8

    .line 1610
    const-string v4, "[ASM] Tasks: "

    invoke-virtual {v10, v4}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1611
    invoke-virtual {v3}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v4

    new-instance v0, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda7;

    invoke-direct {v0, v10}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda7;-><init>(Ljava/util/StringJoiner;)V

    invoke-virtual {v4, v0}, Lcom/android/server/wm/WindowContainer;->forAllTasks(Ljava/util/function/Consumer;)V

    .line 1616
    .end local v3    # "task":Lcom/android/server/wm/Task;
    :cond_2f8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " Debug Logging End ------"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    .line 1617
    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static getDebugStringForActivityRecord(Lcom/android/server/wm/ActivityRecord;)Ljava/lang/String;
    .registers 4
    .param p0, "ar"    # Lcom/android/server/wm/ActivityRecord;

    .line 1825
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, " :: visible="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1826
    invoke-virtual {p0}, Lcom/android/server/wm/ActivityRecord;->isVisible()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", visibleRequested="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1827
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", finishing="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", alwaysOnTop="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1829
    invoke-virtual {p0}, Lcom/android/server/wm/ActivityRecord;->isAlwaysOnTop()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v1, ", lastLaunchTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wm/ActivityRecord;->lastLaunchTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", lastVisibleTime="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v1, p0, Lcom/android/server/wm/ActivityRecord;->lastVisibleTime:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", taskFragment="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1832
    invoke-virtual {p0}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1825
    return-object v0
.end method

.method private getTargetSdk(Ljava/lang/String;)I
    .registers 4
    .param p1, "packageName"    # Ljava/lang/String;

    .line 1837
    const/4 v0, -0x1

    if-nez p1, :cond_4

    .line 1838
    return v0

    .line 1841
    :cond_4
    :try_start_4
    iget-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 1842
    .local v1, "pm":Landroid/content/pm/PackageManager;
    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getTargetSdkVersion(Ljava/lang/String;)I

    move-result v0
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_10} :catch_11

    return v0

    .line 1843
    .end local v1    # "pm":Landroid/content/pm/PackageManager;
    :catch_11
    move-exception v1

    .line 1844
    .local v1, "e":Ljava/lang/Exception;
    return v0
.end method

.method private isHomeApp(ILjava/lang/String;)Z
    .registers 7
    .param p1, "uid"    # I
    .param p2, "packageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 229
    iget-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mHomeProcess:Lcom/android/server/wm/WindowProcessController;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    .line 231
    iget-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mHomeProcess:Lcom/android/server/wm/WindowProcessController;

    iget v0, v0, Lcom/android/server/wm/WindowProcessController;->mUid:I

    if-ne p1, v0, :cond_11

    goto :goto_12

    :cond_11
    move v1, v2

    :goto_12
    return v1

    .line 233
    :cond_13
    if-nez p2, :cond_16

    .line 234
    return v2

    .line 236
    :cond_16
    iget-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 237
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManagerInternalLocked()Landroid/content/pm/PackageManagerInternal;

    move-result-object v0

    .line 238
    invoke-static {p1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManagerInternal;->getDefaultHomeActivity(I)Landroid/content/ComponentName;

    move-result-object v0

    .line 239
    .local v0, "activity":Landroid/content/ComponentName;
    if-eqz v0, :cond_31

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    goto :goto_32

    :cond_31
    move v1, v2

    :goto_32
    return v1
.end method

.method private static isSystemExemptFlagEnabled()Z
    .registers 3

    .line 1659
    const-string v0, "system_exempt_from_activity_bg_start_restriction_enabled"

    const/4 v1, 0x1

    const-string v2, "window_manager"

    invoke-static {v2, v0, v1}, Landroid/provider/DeviceConfig;->getBoolean(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static synthetic lambda$checkActivityAllowedToClearTask$3(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 2
    .param p0, "ar"    # Lcom/android/server/wm/ActivityRecord;

    .line 1317
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lcom/android/server/wm/ActivityRecord;->isAlwaysOnTop()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private static synthetic lambda$checkTopActivityForAsm$4(ILcom/android/server/wm/ActivityRecord;)Z
    .registers 3
    .param p0, "uid"    # I
    .param p1, "ar"    # Lcom/android/server/wm/ActivityRecord;

    .line 1413
    invoke-virtual {p1, p0}, Lcom/android/server/wm/ActivityRecord;->isUid(I)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method private static synthetic lambda$checkTopActivityForAsm$5(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;)Z
    .registers 3
    .param p0, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p1, "ar"    # Lcom/android/server/wm/ActivityRecord;

    .line 1419
    invoke-virtual {p1, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    nop

    if-nez v0, :cond_14

    iget-boolean v0, p1, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    if-nez v0, :cond_12

    .line 1420
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->isAlwaysOnTop()Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_14

    :cond_12
    const/4 v0, 0x0

    goto :goto_15

    :cond_14
    :goto_14
    const/4 v0, 0x1

    .line 1419
    :goto_15
    return v0
.end method

.method private static synthetic lambda$clearTopIfNeeded$2(IIILcom/android/server/wm/ActivityRecord;)Z
    .registers 5
    .param p0, "startingUid"    # I
    .param p1, "callingUid"    # I
    .param p2, "realCallingUid"    # I
    .param p3, "ar"    # Lcom/android/server/wm/ActivityRecord;

    .line 1236
    invoke-virtual {p3, p0}, Lcom/android/server/wm/ActivityRecord;->isUid(I)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p3, p1}, Lcom/android/server/wm/ActivityRecord;->isUid(I)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p3, p2}, Lcom/android/server/wm/ActivityRecord;->isUid(I)Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_12
    goto :goto_15

    :cond_13
    const/4 v0, 0x0

    goto :goto_16

    :goto_15
    const/4 v0, 0x1

    :goto_16
    return v0
.end method

.method private static synthetic lambda$getDebugInfoForActivitySecurity$10(Ljava/util/StringJoiner;Lcom/android/server/wm/Task;)V
    .registers 4
    .param p0, "joiner"    # Ljava/util/StringJoiner;
    .param p1, "t"    # Lcom/android/server/wm/Task;

    .line 1612
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ASM]    T: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/wm/Task;->toFullString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    return-void
.end method

.method private static synthetic lambda$getDebugInfoForActivitySecurity$6(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;)Ljava/lang/String;
    .registers 6
    .param p0, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p1, "targetTopActivity"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "targetRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p3, "ar"    # Lcom/android/server/wm/ActivityRecord;

    .line 1529
    if-nez p3, :cond_4

    .line 1530
    const/4 v0, 0x0

    return-object v0

    .line 1533
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-ne p3, p0, :cond_e

    const-string v1, " [source]=> "

    goto :goto_1a

    .line 1534
    :cond_e
    if-ne p3, p1, :cond_13

    const-string v1, " [ top  ]=> "

    goto :goto_1a

    .line 1535
    :cond_13
    if-ne p3, p2, :cond_18

    const-string v1, " [target]=> "

    goto :goto_1a

    .line 1536
    :cond_18
    const-string v1, "         => "

    :goto_1a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1537
    invoke-static {p3}, Lcom/android/server/wm/BackgroundActivityStartController;->getDebugStringForActivityRecord(Lcom/android/server/wm/ActivityRecord;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1533
    return-object v0
.end method

.method private static synthetic lambda$getDebugInfoForActivitySecurity$7(Ljava/util/StringJoiner;Ljava/util/function/Function;Lcom/android/server/wm/ActivityRecord;)V
    .registers 5
    .param p0, "joiner"    # Ljava/util/StringJoiner;
    .param p1, "recordToString"    # Ljava/util/function/Function;
    .param p2, "ar"    # Lcom/android/server/wm/ActivityRecord;

    .line 1573
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ASM] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1, p2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    return-void
.end method

.method private static synthetic lambda$getDebugInfoForActivitySecurity$8(Ljava/util/StringJoiner;Ljava/util/function/Function;Lcom/android/server/wm/ActivityRecord;)V
    .registers 5
    .param p0, "joiner"    # Ljava/util/StringJoiner;
    .param p1, "recordToString"    # Ljava/util/function/Function;
    .param p2, "ar"    # Lcom/android/server/wm/ActivityRecord;

    .line 1582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ASM] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p1, p2}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    return-void
.end method

.method private static synthetic lambda$getDebugInfoForActivitySecurity$9(Ljava/util/StringJoiner;Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;)V
    .registers 4
    .param p0, "joiner"    # Ljava/util/StringJoiner;
    .param p1, "fae"    # Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    .line 1603
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[ASM]   "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p1, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;->mDebugInfo:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    return-void
.end method

.method private static synthetic lambda$logAsmFailureAndCheckFeatureEnabled$0(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 2
    .param p0, "ar"    # Lcom/android/server/wm/ActivityRecord;

    .line 1137
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lcom/android/server/wm/ActivityRecord;->isAlwaysOnTop()Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    return v0
.end method

.method private synthetic lambda$showToast$1(Ljava/lang/String;)V
    .registers 4
    .param p1, "toastText"    # Ljava/lang/String;

    .line 1215
    iget-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1216
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1215
    return-void
.end method

.method private logAsmFailureAndCheckFeatureEnabled(Lcom/android/server/wm/ActivityRecord;IIZZLcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;IILcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;Z)Z
    .registers 48
    .param p1, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p2, "callingUid"    # I
    .param p3, "realCallingUid"    # I
    .param p4, "newTask"    # Z
    .param p5, "avoidMoveTaskToFront"    # Z
    .param p6, "targetTask"    # Lcom/android/server/wm/Task;
    .param p7, "targetRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p8, "balCode"    # I
    .param p9, "launchFlags"    # I
    .param p10, "bas"    # Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    .param p11, "taskToFront"    # Z

    .line 1136
    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move/from16 v15, p4

    move-object/from16 v12, p6

    move-object/from16 v11, p7

    const/16 v16, 0x0

    if-nez v12, :cond_11

    move-object/from16 v0, v16

    goto :goto_1a

    .line 1137
    :cond_11
    new-instance v0, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda9;-><init>()V

    invoke-virtual {v12, v0}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    :goto_1a
    move-object v10, v0

    .line 1139
    .local v10, "targetTopActivity":Lcom/android/server/wm/ActivityRecord;
    const/16 v17, 0x1

    if-nez v15, :cond_21

    if-nez v14, :cond_22

    :cond_21
    goto :goto_33

    .line 1141
    :cond_22
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    .line 1142
    move/from16 v28, v17

    goto :goto_36

    .line 1143
    :cond_2f
    const/4 v0, 0x2

    move/from16 v28, v0

    goto :goto_36

    .line 1140
    :goto_33
    const/4 v0, 0x3

    move/from16 v28, v0

    .line 1143
    :goto_36
    nop

    .line 1145
    .local v28, "action":I
    invoke-static/range {p10 .. p10}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmTopActivityOptedIn(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Z

    move-result v0

    const/16 v33, 0x0

    if-eqz v0, :cond_48

    .line 1146
    invoke-static/range {p2 .. p2}, Lcom/android/server/wm/ActivitySecurityModelFeatureFlags;->shouldRestrictActivitySwitch(I)Z

    move-result v0

    if-eqz v0, :cond_48

    move/from16 v0, v17

    goto :goto_4a

    :cond_48
    move/from16 v0, v33

    :goto_4a
    move/from16 v34, v0

    .line 1148
    .local v34, "enforceBlock":Z
    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p1

    move-object/from16 v3, p6

    move/from16 v4, p8

    move/from16 v5, p11

    move/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wm/BackgroundActivityStartController;->allowedByAsmGracePeriod(ILcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;IZZ)Z

    move-result v35

    .line 1151
    .local v35, "allowedByGracePeriod":Z
    const-string v1, "Launch"

    invoke-static/range {p10 .. p10}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmActivityOptedIn(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v18

    move-object/from16 v3, p7

    move-object/from16 v4, p6

    move-object v5, v10

    move/from16 v6, p3

    move/from16 v7, p8

    move/from16 v8, v34

    move/from16 v9, p11

    move-object v13, v10

    .end local v10    # "targetTopActivity":Lcom/android/server/wm/ActivityRecord;
    .local v13, "targetTopActivity":Lcom/android/server/wm/ActivityRecord;
    move/from16 v10, p5

    move/from16 v11, v35

    move-object/from16 v12, v18

    invoke-direct/range {v0 .. v12}, Lcom/android/server/wm/BackgroundActivityStartController;->getDebugInfoForActivitySecurity(Ljava/lang/String;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;IIZZZZLcom/android/server/wm/ActivityRecord;)Ljava/lang/String;

    move-result-object v0

    .line 1156
    .local v0, "asmDebugInfo":Ljava/lang/String;
    nop

    .line 1158
    if-eqz v14, :cond_86

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v1

    move/from16 v19, v1

    goto :goto_88

    :cond_86
    move/from16 v19, p2

    .line 1160
    :goto_88
    if-eqz v14, :cond_91

    iget-object v1, v14, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    move-object/from16 v20, v1

    goto :goto_93

    :cond_91
    move-object/from16 v20, v16

    .line 1162
    :goto_93
    if-eqz v13, :cond_9c

    invoke-virtual {v13}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v1

    :goto_99
    move/from16 v21, v1

    goto :goto_9e

    :cond_9c
    const/4 v1, -0x1

    goto :goto_99

    .line 1164
    :goto_9e
    if-eqz v13, :cond_a7

    iget-object v1, v13, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v1, v1, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    move-object/from16 v22, v1

    goto :goto_a9

    :cond_a7
    move-object/from16 v22, v16

    :goto_a9
    if-nez v15, :cond_bf

    if-eqz v14, :cond_bf

    move-object/from16 v1, p6

    if-eqz v1, :cond_c1

    .line 1167
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_bc

    goto :goto_c1

    :cond_bc
    move/from16 v23, v33

    goto :goto_c3

    .line 1164
    :cond_bf
    move-object/from16 v1, p6

    .line 1167
    :cond_c1
    :goto_c1
    move/from16 v23, v17

    .line 1169
    :goto_c3
    invoke-virtual/range {p7 .. p7}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v24

    move-object/from16 v2, p7

    iget-object v3, v2, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v3, v3, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    iget-object v4, v2, Lcom/android/server/wm/ActivityRecord;->intent:Landroid/content/Intent;

    .line 1173
    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v26

    if-eqz v1, :cond_ea

    if-eqz v14, :cond_ea

    .line 1182
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_ea

    invoke-virtual/range {p6 .. p6}, Lcom/android/server/wm/WindowContainer;->isVisible()Z

    move-result v4

    if-eqz v4, :cond_ea

    move/from16 v30, v17

    goto :goto_ec

    :cond_ea
    move/from16 v30, v33

    .line 1156
    :goto_ec
    const/16 v18, 0x1ef

    const/16 v29, 0xb

    move-object/from16 v25, v3

    move/from16 v27, p9

    move/from16 v31, p8

    move-object/from16 v32, v0

    invoke-static/range {v18 .. v32}, Lcom/android/internal/util/FrameworkStatsLog;->write(IILjava/lang/String;ILjava/lang/String;ZILjava/lang/String;Ljava/lang/String;IIIZILjava/lang/String;)V

    .line 1189
    iget-object v3, v2, Lcom/android/server/wm/ActivityRecord;->launchedFromPackage:Ljava/lang/String;

    .line 1190
    .local v3, "launchedFromPackageName":Ljava/lang/String;
    invoke-static/range {p2 .. p2}, Lcom/android/server/wm/ActivitySecurityModelFeatureFlags;->shouldShowToast(I)Z

    move-result v4

    const-string v5, "ActivityTaskManager"

    if-eqz v4, :cond_136

    .line 1191
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "go/android-asm"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1192
    if-eqz v34, :cond_114

    const-string v6, " blocked "

    goto :goto_116

    :cond_114
    const-string v6, " would block "

    :goto_116
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, p0

    move-object v7, v13

    .end local v13    # "targetTopActivity":Lcom/android/server/wm/ActivityRecord;
    .local v7, "targetTopActivity":Lcom/android/server/wm/ActivityRecord;
    iget-object v8, v6, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v8, v8, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    .line 1193
    invoke-virtual {v8}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    invoke-static {v8, v3}, Lcom/android/server/wm/ActivityTaskSupervisor;->getApplicationLabel(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1195
    .local v4, "toastText":Ljava/lang/String;
    invoke-virtual {v6, v4}, Lcom/android/server/wm/BackgroundActivityStartController;->showToast(Ljava/lang/String;)V

    .line 1197
    invoke-static {v5, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_139

    .line 1190
    .end local v4    # "toastText":Ljava/lang/String;
    .end local v7    # "targetTopActivity":Lcom/android/server/wm/ActivityRecord;
    .restart local v13    # "targetTopActivity":Lcom/android/server/wm/ActivityRecord;
    :cond_136
    move-object/from16 v6, p0

    move-object v7, v13

    .line 1200
    .end local v13    # "targetTopActivity":Lcom/android/server/wm/ActivityRecord;
    .restart local v7    # "targetTopActivity":Lcom/android/server/wm/ActivityRecord;
    :goto_139
    if-eqz v34, :cond_179

    .line 1201
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "[ASM] Abort Launching r: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " as source: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1203
    if-eqz v14, :cond_151

    move-object v8, v14

    goto :goto_152

    :cond_151
    move-object v8, v3

    :goto_152
    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " is in background. New task: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v8, ". Top activity: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, ". BAL Code: "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1206
    invoke-static/range {p8 .. p8}, Lcom/android/server/wm/BackgroundActivityStartController;->balCodeToString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1201
    invoke-static {v5, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1208
    return v33

    .line 1211
    :cond_179
    return v17
.end method

.method private statsLog(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .registers 15
    .param p1, "finalVerdict"    # Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .param p2, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;

    .line 1666
    invoke-virtual {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->blocks()Z

    move-result v0

    if-eqz v0, :cond_46

    iget-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->isActivityStartsLoggingEnabled()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 1668
    iget-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 1669
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskSupervisor;->getActivityMetricsLogger()Lcom/android/server/wm/ActivityMetricsLogger;

    move-result-object v1

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmIntent(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Landroid/content/Intent;

    move-result-object v2

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallerApp(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/WindowProcessController;

    move-result-object v3

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v4

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingPackage(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Ljava/lang/String;

    move-result-object v5

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUidProcState(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v6

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUidHasVisibleActivity(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v7

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v8

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUidProcState(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v9

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUidHasVisibleActivity(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v10

    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmOriginatingPendingIntent(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/am/PendingIntentRecord;

    move-result-object v0

    if-eqz v0, :cond_41

    const/4 v0, 0x1

    :goto_3f
    move v11, v0

    goto :goto_43

    :cond_41
    const/4 v0, 0x0

    goto :goto_3f

    .line 1670
    :goto_43
    invoke-virtual/range {v1 .. v11}, Lcom/android/server/wm/ActivityMetricsLogger;->logAbortedBgActivityStart(Landroid/content/Intent;Lcom/android/server/wm/WindowProcessController;ILjava/lang/String;IZIIZZ)V

    .line 1683
    :cond_46
    invoke-static {}, Lcom/android/window/flags/Flags;->balImprovedMetrics()Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 1684
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wm/BackgroundActivityStartController;->shouldLogStats(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v0

    if-eqz v0, :cond_b8

    .line 1686
    invoke-virtual {p0, p1, p2}, Lcom/android/server/wm/BackgroundActivityStartController;->shouldLogIntentActivity(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v0

    if-eqz v0, :cond_71

    .line 1687
    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmIntent(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Landroid/content/Intent;

    move-result-object v0

    .line 1688
    .local v0, "intent":Landroid/content/Intent;
    if-nez v0, :cond_61

    const-string v1, "noIntent"

    goto :goto_6f

    .line 1689
    :cond_61
    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v1

    :goto_6f
    move-object v0, v1

    .line 1690
    .local v0, "activityName":Ljava/lang/String;
    goto :goto_73

    .line 1691
    .end local v0    # "activityName":Ljava/lang/String;
    :cond_71
    const-string v0, ""

    .line 1693
    .restart local v0    # "activityName":Ljava/lang/String;
    :goto_73
    invoke-virtual {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->getCode()I

    move-result v1

    invoke-virtual {p0, v0, v1, p2}, Lcom/android/server/wm/BackgroundActivityStartController;->writeBalAllowedLog(Ljava/lang/String;ILcom/android/server/wm/BackgroundActivityStartController$BalState;)V

    .line 1694
    .end local v0    # "activityName":Ljava/lang/String;
    goto :goto_b8

    .line 1696
    :cond_7b
    invoke-virtual {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->getCode()I

    move-result v0

    .line 1697
    .local v0, "code":I
    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v1

    .line 1698
    .local v1, "callingUid":I
    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v2

    .line 1699
    .local v2, "realCallingUid":I
    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmIntent(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Landroid/content/Intent;

    move-result-object v3

    .line 1701
    .local v3, "intent":Landroid/content/Intent;
    const-string v4, ""

    const/4 v5, 0x5

    if-ne v0, v5, :cond_ab

    const/16 v6, 0x2710

    if-lt v1, v6, :cond_96

    if-ge v2, v6, :cond_ab

    .line 1704
    :cond_96
    if-eqz v3, :cond_a7

    .line 1705
    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v7, v6

    check-cast v7, Landroid/content/ComponentName;

    invoke-virtual {v6}, Landroid/content/ComponentName;->flattenToShortString()Ljava/lang/String;

    move-result-object v6

    goto :goto_a8

    :cond_a7
    move-object v6, v4

    .line 1706
    .local v6, "activityName":Ljava/lang/String;
    :goto_a8
    invoke-virtual {p0, v6, v5, p2}, Lcom/android/server/wm/BackgroundActivityStartController;->writeBalAllowedLog(Ljava/lang/String;ILcom/android/server/wm/BackgroundActivityStartController$BalState;)V

    .line 1709
    .end local v6    # "activityName":Ljava/lang/String;
    :cond_ab
    const/4 v5, 0x6

    if-eq v0, v5, :cond_b5

    const/16 v5, 0x9

    if-eq v0, v5, :cond_b5

    const/4 v5, 0x7

    if-ne v0, v5, :cond_b8

    .line 1712
    :cond_b5
    invoke-virtual {p0, v4, v0, p2}, Lcom/android/server/wm/BackgroundActivityStartController;->writeBalAllowedLog(Ljava/lang/String;ILcom/android/server/wm/BackgroundActivityStartController$BalState;)V

    .line 1715
    .end local v0    # "code":I
    .end local v1    # "callingUid":I
    .end local v2    # "realCallingUid":I
    .end local v3    # "intent":Landroid/content/Intent;
    :cond_b8
    :goto_b8
    return-object p1
.end method


# virtual methods
.method checkActivityAllowedToClearTask(Lcom/android/server/wm/Task;IILjava/lang/String;)V
    .registers 36
    .param p1, "task"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "callingUid"    # I
    .param p3, "callingPid"    # I
    .param p4, "callerActivityClassName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1288
    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move/from16 v15, p2

    const/16 v0, 0x3e8

    if-eq v15, v0, :cond_142

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowContainer;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_142

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ConfigurationContainer;->inMultiWindowMode()Z

    move-result v0

    if-eqz v0, :cond_19

    move v6, v15

    goto/16 :goto_143

    .line 1292
    :cond_19
    iget-object v0, v13, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v15}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v30

    .line 1293
    .local v30, "packageName":Ljava/lang/String;
    new-instance v16, Lcom/android/server/wm/BackgroundActivityStartController$BalState;

    .line 1294
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v12

    const/4 v5, -0x1

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    move-object/from16 v0, v16

    move-object/from16 v1, p0

    move/from16 v2, p2

    move/from16 v3, p3

    move-object/from16 v4, v30

    invoke-direct/range {v0 .. v12}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;-><init>(Lcom/android/server/wm/BackgroundActivityStartController;IILjava/lang/String;IILcom/android/server/wm/WindowProcessController;Lcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;Lcom/android/server/wm/ActivityRecord;Landroid/content/Intent;Landroid/app/ActivityOptions;)V

    .line 1295
    .local v0, "state":Lcom/android/server/wm/BackgroundActivityStartController$BalState;
    invoke-virtual {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->checkBackgroundActivityStartAllowedByCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->-$$Nest$fgetmCode(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;)I

    move-result v1

    .line 1296
    .local v1, "balCode":I
    const/4 v2, 0x2

    if-eq v1, v2, :cond_140

    const/4 v2, 0x3

    if-eq v1, v2, :cond_140

    const/4 v2, 0x6

    if-eq v1, v2, :cond_140

    const/4 v2, 0x7

    if-eq v1, v2, :cond_140

    const/4 v2, 0x4

    if-eq v1, v2, :cond_140

    const/16 v2, 0xb

    if-ne v1, v2, :cond_5d

    move v6, v15

    goto/16 :goto_141

    .line 1305
    :cond_5d
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowContainer;->getTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v2

    .line 1306
    .local v2, "displayArea":Lcom/android/server/wm/TaskDisplayArea;
    if-nez v2, :cond_64

    .line 1308
    return-void

    .line 1311
    :cond_64
    new-instance v3, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;-><init>(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart-IA;)V

    invoke-direct {v13, v14, v15, v4, v3}, Lcom/android/server/wm/BackgroundActivityStartController;->checkTopActivityForAsm(Lcom/android/server/wm/Task;ILcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v3

    .line 1313
    .local v3, "bas":Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    invoke-static {v3}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmTopActivityMatchesSource(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Z

    move-result v5

    if-eqz v5, :cond_75

    .line 1314
    return-void

    .line 1317
    :cond_75
    new-instance v5, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v14, v5}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v5

    .line 1318
    .local v5, "topActivity":Lcom/android/server/wm/ActivityRecord;
    nop

    .line 1324
    if-nez v5, :cond_85

    const/4 v6, -0x1

    :goto_82
    move/from16 v18, v6

    goto :goto_8a

    :cond_85
    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v6

    goto :goto_82

    .line 1326
    :goto_8a
    if-nez v5, :cond_8f

    :goto_8c
    move-object/from16 v19, v4

    goto :goto_94

    :cond_8f
    iget-object v4, v5, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    goto :goto_8c

    .line 1318
    :goto_94
    const/16 v4, 0x1ef

    const/16 v20, 0x0

    const/16 v21, -0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x4

    const/16 v26, 0xb

    const/16 v27, 0x0

    const/16 v28, -0x1

    const/16 v29, 0x0

    move v6, v15

    move v15, v4

    move/from16 v16, p2

    move-object/from16 v17, p4

    invoke-static/range {v15 .. v29}, Lcom/android/internal/util/FrameworkStatsLog;->write(IILjava/lang/String;ILjava/lang/String;ZILjava/lang/String;Ljava/lang/String;IIIZILjava/lang/String;)V

    .line 1349
    nop

    .line 1350
    invoke-static/range {p2 .. p2}, Lcom/android/server/wm/ActivitySecurityModelFeatureFlags;->shouldRestrictActivitySwitch(I)Z

    move-result v4

    if-eqz v4, :cond_c2

    invoke-static {v3}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmTopActivityOptedIn(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Z

    move-result v4

    if-eqz v4, :cond_c2

    const/4 v4, 0x1

    goto :goto_c3

    :cond_c2
    const/4 v4, 0x0

    .line 1352
    .local v4, "restrictActivitySwitch":Z
    :goto_c3
    iget-object v7, v13, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v7, v7, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    .line 1353
    .local v7, "pm":Landroid/content/pm/PackageManager;
    invoke-virtual {v7, v6}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v8

    .line 1355
    .local v8, "callingPackage":Ljava/lang/String;
    if-nez v8, :cond_d7

    .line 1356
    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    .line 1357
    move-object v9, v8

    .local v9, "callingLabel":Ljava/lang/CharSequence;
    goto :goto_db

    .line 1359
    .end local v9    # "callingLabel":Ljava/lang/CharSequence;
    :cond_d7
    invoke-static {v7, v8}, Lcom/android/server/wm/ActivityTaskSupervisor;->getApplicationLabel(Landroid/content/pm/PackageManager;Ljava/lang/String;)Ljava/lang/CharSequence;

    move-result-object v9

    .line 1362
    .restart local v9    # "callingLabel":Ljava/lang/CharSequence;
    :goto_db
    invoke-static/range {p2 .. p2}, Lcom/android/server/wm/ActivitySecurityModelFeatureFlags;->shouldShowToast(I)Z

    move-result v10

    if-eqz v10, :cond_ff

    .line 1363
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "go/android-asm"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1364
    if-eqz v4, :cond_f0

    const-string v11, " returned home due to "

    goto :goto_f2

    .line 1365
    :cond_f0
    const-string v11, " would return home due to "

    :goto_f2
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 1363
    invoke-virtual {v13, v10}, Lcom/android/server/wm/BackgroundActivityStartController;->showToast(Ljava/lang/String;)V

    .line 1372
    :cond_ff
    const-string v10, " is not on top of task t: "

    const-string v11, "ActivityTaskManager"

    if-eqz v4, :cond_125

    .line 1373
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "[ASM] Return to home as source: "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1375
    const-string v10, "taskRemoved"

    invoke-virtual {v2, v10}, Lcom/android/server/wm/TaskDisplayArea;->moveHomeActivityToTop(Ljava/lang/String;)V

    goto :goto_13f

    .line 1377
    :cond_125
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "[ASM] Would return to home as source: "

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v11, v10}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1380
    :goto_13f
    return-void

    .line 1296
    .end local v2    # "displayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v3    # "bas":Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    .end local v4    # "restrictActivitySwitch":Z
    .end local v5    # "topActivity":Lcom/android/server/wm/ActivityRecord;
    .end local v7    # "pm":Landroid/content/pm/PackageManager;
    .end local v8    # "callingPackage":Ljava/lang/String;
    .end local v9    # "callingLabel":Ljava/lang/CharSequence;
    :cond_140
    move v6, v15

    .line 1302
    :goto_141
    return-void

    .line 1288
    .end local v0    # "state":Lcom/android/server/wm/BackgroundActivityStartController$BalState;
    .end local v1    # "balCode":I
    .end local v30    # "packageName":Ljava/lang/String;
    :cond_142
    move v6, v15

    .line 1289
    :goto_143
    return-void
.end method

.method checkActivityAllowedToStart(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;ZZLcom/android/server/wm/Task;IIIILcom/android/server/wm/TaskDisplayArea;)Z
    .registers 29
    .param p1, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "targetRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "newTask"    # Z
    .param p4, "avoidMoveTaskToFront"    # Z
    .param p5, "targetTask"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "launchFlags"    # I
    .param p7, "balCode"    # I
    .param p8, "callingUid"    # I
    .param p9, "realCallingUid"    # I
    .param p10, "preferredTaskDisplayArea"    # Lcom/android/server/wm/TaskDisplayArea;

    .line 1061
    move-object/from16 v12, p0

    move-object/from16 v13, p1

    move-object/from16 v14, p5

    move/from16 v15, p7

    move/from16 v11, p8

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-ne v15, v0, :cond_f

    .line 1062
    return v1

    .line 1067
    :cond_f
    const/4 v0, 0x0

    if-nez p3, :cond_18

    const/high16 v2, 0x10000000

    and-int v3, p6, v2

    if-ne v3, v2, :cond_19

    :cond_18
    goto :goto_1b

    :cond_19
    move v2, v0

    goto :goto_1c

    :goto_1b
    move v2, v1

    :goto_1c
    move/from16 v16, v2

    .line 1071
    .local v16, "taskToFront":Z
    if-eqz v16, :cond_34

    .line 1072
    const/4 v2, 0x3

    if-eq v15, v2, :cond_33

    const/4 v2, 0x6

    if-eq v15, v2, :cond_33

    const/4 v2, 0x5

    if-eq v15, v2, :cond_33

    const/4 v2, 0x7

    if-eq v15, v2, :cond_33

    const/4 v2, 0x4

    if-eq v15, v2, :cond_33

    const/16 v2, 0xb

    if-ne v15, v2, :cond_34

    .line 1078
    :cond_33
    return v1

    .line 1082
    :cond_34
    new-instance v2, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;-><init>(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart-IA;)V

    .line 1083
    .local v2, "bas":Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    if-eqz v13, :cond_68

    .line 1084
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v3

    .line 1086
    .local v3, "sourceTask":Lcom/android/server/wm/Task;
    if-eqz v16, :cond_44

    move-object v4, v3

    goto :goto_45

    :cond_44
    move-object v4, v14

    .line 1087
    .local v4, "taskToCheck":Lcom/android/server/wm/Task;
    :goto_45
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v5

    invoke-direct {v12, v4, v5, v13, v2}, Lcom/android/server/wm/BackgroundActivityStartController;->checkTopActivityForAsm(Lcom/android/server/wm/Task;ILcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v2

    .line 1094
    if-eqz v16, :cond_65

    invoke-static {v2}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmTopActivityMatchesSource(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Z

    move-result v5

    if-eqz v5, :cond_65

    .line 1095
    if-eqz v3, :cond_61

    .line 1096
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->isVisible()Z

    move-result v5

    if-nez v5, :cond_5f

    if-ne v3, v14, :cond_61

    :cond_5f
    move v0, v1

    goto :goto_62

    :cond_61
    nop

    :goto_62
    invoke-static {v2, v0}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fputmTopActivityMatchesSource(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;Z)V

    .line 1098
    .end local v3    # "sourceTask":Lcom/android/server/wm/Task;
    .end local v4    # "taskToCheck":Lcom/android/server/wm/Task;
    :cond_65
    move-object/from16 v17, v2

    goto :goto_b8

    :cond_68
    if-eqz v14, :cond_75

    if-eqz v16, :cond_6e

    if-eqz p4, :cond_75

    .line 1101
    :cond_6e
    invoke-direct {v12, v14, v11, v3, v2}, Lcom/android/server/wm/BackgroundActivityStartController;->checkTopActivityForAsm(Lcom/android/server/wm/Task;ILcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v2

    move-object/from16 v17, v2

    goto :goto_b8

    .line 1105
    :cond_75
    if-eqz v14, :cond_82

    invoke-virtual/range {p5 .. p5}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    if-eqz v0, :cond_82

    .line 1106
    invoke-virtual/range {p5 .. p5}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    goto :goto_84

    .line 1107
    :cond_82
    move-object/from16 v0, p10

    :goto_84
    nop

    .line 1108
    .local v0, "displayArea":Lcom/android/server/wm/TaskDisplayArea;
    if-eqz v0, :cond_b6

    .line 1109
    invoke-virtual {v0}, Lcom/android/server/wm/TaskDisplayArea;->getVisibleTasks()Ljava/util/ArrayList;

    move-result-object v4

    .line 1110
    .local v4, "visibleTasks":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_8c
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_b3

    .line 1111
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wm/Task;

    .line 1112
    .local v6, "task":Lcom/android/server/wm/Task;
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ne v7, v1, :cond_ac

    invoke-virtual {v6}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHomeOrRecents()Z

    move-result v7

    if-eqz v7, :cond_ac

    .line 1113
    invoke-virtual {v6}, Lcom/android/server/wm/WindowContainer;->getTopMostActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v7

    invoke-virtual {v2, v7}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->optedIn(Lcom/android/server/wm/ActivityRecord;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    goto :goto_b0

    .line 1115
    :cond_ac
    invoke-direct {v12, v6, v11, v3, v2}, Lcom/android/server/wm/BackgroundActivityStartController;->checkTopActivityForAsm(Lcom/android/server/wm/Task;ILcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v2

    .line 1110
    .end local v6    # "task":Lcom/android/server/wm/Task;
    :goto_b0
    add-int/lit8 v5, v5, 0x1

    goto :goto_8c

    :cond_b3
    move-object/from16 v17, v2

    goto :goto_b8

    .line 1108
    .end local v4    # "visibleTasks":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    .end local v5    # "i":I
    :cond_b6
    move-object/from16 v17, v2

    .line 1121
    .end local v0    # "displayArea":Lcom/android/server/wm/TaskDisplayArea;
    .end local v2    # "bas":Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    .local v17, "bas":Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    :goto_b8
    invoke-static/range {v17 .. v17}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmTopActivityMatchesSource(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Z

    move-result v0

    if-eqz v0, :cond_bf

    .line 1122
    return v1

    .line 1126
    :cond_bf
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p8

    move/from16 v3, p9

    move/from16 v4, p3

    move/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p2

    move/from16 v8, p7

    move/from16 v9, p6

    move-object/from16 v10, v17

    move/from16 v11, v16

    invoke-direct/range {v0 .. v11}, Lcom/android/server/wm/BackgroundActivityStartController;->logAsmFailureAndCheckFeatureEnabled(Lcom/android/server/wm/ActivityRecord;IIZZLcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;IILcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;Z)Z

    move-result v0

    return v0
.end method

.method checkBackgroundActivityStart(IILjava/lang/String;IILcom/android/server/wm/WindowProcessController;Lcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;Lcom/android/server/wm/ActivityRecord;Landroid/content/Intent;Landroid/app/ActivityOptions;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .registers 28
    .param p1, "callingUid"    # I
    .param p2, "callingPid"    # I
    .param p3, "callingPackage"    # Ljava/lang/String;
    .param p4, "realCallingUid"    # I
    .param p5, "realCallingPid"    # I
    .param p6, "callerApp"    # Lcom/android/server/wm/WindowProcessController;
    .param p7, "originatingPendingIntent"    # Lcom/android/server/am/PendingIntentRecord;
    .param p8, "forcedBalByPiSender"    # Landroid/app/BackgroundStartPrivileges;
    .param p9, "resultRecord"    # Lcom/android/server/wm/ActivityRecord;
    .param p10, "intent"    # Landroid/content/Intent;
    .param p11, "checkedOptions"    # Landroid/app/ActivityOptions;

    .line 713
    move-object/from16 v13, p0

    if-nez p11, :cond_8

    .line 715
    sget-object v0, Lcom/android/server/wm/BackgroundActivityStartController;->ACTIVITY_OPTIONS_SYSTEM_DEFINED:Landroid/app/ActivityOptions;

    move-object v14, v0

    .end local p11    # "checkedOptions":Landroid/app/ActivityOptions;
    .local v0, "checkedOptions":Landroid/app/ActivityOptions;
    goto :goto_a

    .line 713
    .end local v0    # "checkedOptions":Landroid/app/ActivityOptions;
    .restart local p11    # "checkedOptions":Landroid/app/ActivityOptions;
    :cond_8
    move-object/from16 v14, p11

    .line 718
    .end local p11    # "checkedOptions":Landroid/app/ActivityOptions;
    .local v14, "checkedOptions":Landroid/app/ActivityOptions;
    :goto_a
    new-instance v15, Lcom/android/server/wm/BackgroundActivityStartController$BalState;

    move-object v0, v15

    move-object/from16 v1, p0

    move/from16 v2, p1

    move/from16 v3, p2

    move-object/from16 v4, p3

    move/from16 v5, p4

    move/from16 v6, p5

    move-object/from16 v7, p6

    move-object/from16 v8, p7

    move-object/from16 v9, p8

    move-object/from16 v10, p9

    move-object/from16 v11, p10

    move-object v12, v14

    invoke-direct/range {v0 .. v12}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;-><init>(Lcom/android/server/wm/BackgroundActivityStartController;IILjava/lang/String;IILcom/android/server/wm/WindowProcessController;Lcom/android/server/am/PendingIntentRecord;Landroid/app/BackgroundStartPrivileges;Lcom/android/server/wm/ActivityRecord;Landroid/content/Intent;Landroid/app/ActivityOptions;)V

    .line 724
    .local v0, "state":Lcom/android/server/wm/BackgroundActivityStartController$BalState;
    invoke-static {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v1

    invoke-static {v1}, Landroid/os/Process;->isSdkSandboxUid(I)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_53

    .line 725
    invoke-static {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v1

    .line 726
    invoke-static {v1}, Landroid/os/Process;->getAppUidForSdkSandboxUid(I)I

    move-result v1

    .line 729
    .local v1, "realCallingSdkSandboxUidToAppUid":I
    iget-object v3, v13, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v3, v1}, Lcom/android/server/wm/ActivityTaskManagerService;->hasActiveVisibleWindow(I)Z

    move-result v3

    if-eqz v3, :cond_53

    .line 730
    new-instance v3, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/16 v4, 0xa

    const-string v5, "uid in SDK sandbox has visible (non-toast) window"

    invoke-direct {v3, v4, v2, v5}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->setResultForRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;)V

    .line 733
    invoke-direct {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->allowBasedOnRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    return-object v2

    .line 737
    .end local v1    # "realCallingSdkSandboxUidToAppUid":I
    :cond_53
    invoke-virtual {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->checkBackgroundActivityStartAllowedByCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v1

    .line 738
    .local v1, "resultForCaller":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    invoke-virtual {v0, v1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->setResultForCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;)V

    .line 740
    invoke-static {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$mhasRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v3

    if-nez v3, :cond_70

    .line 741
    invoke-virtual {v1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v2

    if-eqz v2, :cond_6b

    .line 742
    invoke-direct {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->allowBasedOnCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    return-object v2

    .line 744
    :cond_6b
    invoke-direct {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->abortLaunch(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    return-object v2

    .line 754
    :cond_70
    invoke-static {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$mcallerIsRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v3

    if-eqz v3, :cond_7e

    invoke-virtual {v1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v3

    if-eqz v3, :cond_7e

    .line 755
    move-object v3, v1

    goto :goto_87

    .line 757
    :cond_7e
    nop

    .line 756
    invoke-virtual {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->checkBackgroundActivityStartAllowedBySender(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v3

    .line 757
    invoke-virtual {v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->setBasedOnRealCaller()Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v3

    :goto_87
    nop

    .line 758
    .local v3, "resultForRealCaller":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    invoke-virtual {v0, v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->setResultForRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;)V

    .line 760
    invoke-virtual {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->isPendingIntent()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_a5

    .line 761
    nop

    .line 762
    invoke-virtual {v1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v4

    if-eqz v4, :cond_a1

    invoke-virtual {v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->blocks()Z

    move-result v4

    if-eqz v4, :cond_a1

    move v4, v5

    goto :goto_a2

    :cond_a1
    move v4, v2

    .line 761
    :goto_a2
    invoke-virtual {v1, v4}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->setOnlyCreatorAllows(Z)V

    .line 766
    :cond_a5
    invoke-virtual {v1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v4

    if-eqz v4, :cond_b6

    invoke-virtual {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->callerExplicitOptInOrAutoOptIn()Z

    move-result v4

    if-eqz v4, :cond_b6

    .line 767
    invoke-direct {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->allowBasedOnCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    return-object v2

    .line 769
    :cond_b6
    invoke-virtual {v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v4

    if-eqz v4, :cond_c7

    invoke-virtual {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->realCallerExplicitOptInOrAutoOptIn()Z

    move-result v4

    if-eqz v4, :cond_c7

    .line 770
    invoke-direct {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->allowBasedOnRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    return-object v2

    .line 773
    :cond_c7
    invoke-virtual {v1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v4

    if-eqz v4, :cond_d5

    invoke-virtual {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->callerExplicitOptOut()Z

    move-result v4

    if-nez v4, :cond_d5

    move v4, v5

    goto :goto_d6

    :cond_d5
    move v4, v2

    .line 774
    .local v4, "callerCanAllow":Z
    :goto_d6
    invoke-virtual {v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v6

    if-eqz v6, :cond_e4

    .line 775
    invoke-virtual {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->realCallerExplicitOptOut()Z

    move-result v6

    if-nez v6, :cond_e4

    move v2, v5

    goto :goto_e5

    :cond_e4
    nop

    :goto_e5
    nop

    .line 776
    .local v2, "realCallerCanAllow":Z
    const-string v5, "ActivityTaskManager"

    if-eqz v4, :cond_10b

    .line 778
    iget-object v6, v0, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->mBalAllowedByPiCreator:Landroid/app/BackgroundStartPrivileges;

    invoke-virtual {v6}, Landroid/app/BackgroundStartPrivileges;->allowsBackgroundActivityStarts()Z

    move-result v6

    if-eqz v6, :cond_10b

    .line 779
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "With Android 15 BAL hardening this activity start may be blocked if the PI creator upgrades target_sdk to 35+!  (missing opt in by PI creator)!"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 782
    invoke-direct {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->allowBasedOnCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v5

    return-object v5

    .line 785
    :cond_10b
    if-eqz v2, :cond_12e

    .line 787
    iget-object v6, v0, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->mBalAllowedByPiSender:Landroid/app/BackgroundStartPrivileges;

    invoke-virtual {v6}, Landroid/app/BackgroundStartPrivileges;->allowsBackgroundActivityStarts()Z

    move-result v6

    if-eqz v6, :cond_12e

    .line 788
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "With Android 14 BAL hardening this activity start will be blocked if the PI sender upgrades target_sdk to 34+!  (missing opt in by PI sender)!"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 791
    invoke-direct {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->allowBasedOnRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v5

    return-object v5

    .line 795
    :cond_12e
    if-nez v4, :cond_132

    if-eqz v2, :cond_137

    .line 796
    :cond_132
    const-string v6, "Without BAL hardening this activity start would be allowed"

    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 799
    :cond_137
    invoke-direct {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->abortLaunch(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v5

    return-object v5
.end method

.method checkBackgroundActivityStartAllowedByCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .registers 12
    .param p1, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;

    .line 836
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmAppSwitchState(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-eq v0, v3, :cond_f

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmAppSwitchState(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v0

    if-ne v0, v2, :cond_10

    :cond_f
    goto :goto_12

    :cond_10
    move v0, v1

    goto :goto_13

    :goto_12
    move v0, v2

    .line 838
    .local v0, "appSwitchAllowedOrFg":Z
    :goto_13
    if-eqz v0, :cond_24

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUidHasVisibleNotPinnedActivity(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v4

    if-eqz v4, :cond_24

    .line 839
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/4 v2, 0x4

    const-string v3, "callingUid has visible non-pinned window"

    invoke-direct {v1, v2, v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(ILjava/lang/String;)V

    return-object v1

    .line 842
    :cond_24
    iget-object v4, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskManagerService;->mActiveUids:Lcom/android/server/wm/MirrorActiveUids;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/android/server/wm/MirrorActiveUids;->hasNonAppVisibleWindow(I)Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 843
    new-instance v2, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/16 v3, 0xb

    const-string v4, "callingUid has non-app visible window"

    invoke-direct {v2, v3, v1, v4}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v2

    .line 848
    :cond_3c
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v4

    invoke-static {v4}, Landroid/os/UserHandle;->getAppId(I)I

    move-result v4

    .line 849
    .local v4, "callingAppId":I
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v5

    if-eqz v5, :cond_52

    const/16 v5, 0x3e8

    if-eq v4, v5, :cond_52

    const/16 v5, 0x403

    if-ne v4, v5, :cond_54

    :cond_52
    goto/16 :goto_172

    .line 858
    :cond_54
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v3

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingPackage(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v3, v5}, Lcom/android/server/wm/BackgroundActivityStartController;->isHomeApp(ILjava/lang/String;)Z

    move-result v3

    const/4 v5, 0x3

    if-eqz v3, :cond_6b

    .line 859
    new-instance v2, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v3, "Home app"

    invoke-direct {v2, v5, v1, v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v2

    .line 865
    :cond_6b
    iget-object v3, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 866
    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->getCurrentInputMethodWindow()Lcom/android/server/wm/WindowState;

    move-result-object v3

    .line 867
    .local v3, "imeWindow":Lcom/android/server/wm/WindowState;
    if-eqz v3, :cond_81

    iget v6, v3, Lcom/android/server/wm/WindowState;->mOwnerUid:I

    if-ne v4, v6, :cond_81

    .line 868
    new-instance v2, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v6, "Active ime"

    invoke-direct {v2, v5, v1, v6}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v2

    .line 874
    :cond_81
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmIsCallingUidPersistentSystemProcess(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v6

    if-eqz v6, :cond_8f

    .line 875
    new-instance v2, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v6, "callingUid is persistent system process"

    invoke-direct {v2, v5, v1, v6}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v2

    .line 880
    :cond_8f
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v1

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingPid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v6

    invoke-virtual {p0, v1, v6}, Lcom/android/server/wm/BackgroundActivityStartController;->hasBalPermission(II)Z

    move-result v1

    const/4 v6, 0x6

    if-eqz v1, :cond_a6

    .line 881
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v5, "START_ACTIVITIES_FROM_BACKGROUND permission granted"

    invoke-direct {v1, v6, v2, v5}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1

    .line 886
    :cond_a6
    iget-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskSupervisor;->mRecentTasks:Lcom/android/server/wm/RecentTasks;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/android/server/wm/RecentTasks;->isCallerRecents(I)Z

    move-result v1

    if-eqz v1, :cond_bc

    .line 887
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v6, "Recents Component"

    invoke-direct {v1, v5, v2, v6}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1

    .line 891
    :cond_bc
    iget-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/android/server/wm/ActivityTaskManagerService;->isDeviceOwner(I)Z

    move-result v1

    if-eqz v1, :cond_d0

    .line 892
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v6, "Device Owner"

    invoke-direct {v1, v5, v2, v6}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1

    .line 896
    :cond_d0
    iget-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v7

    invoke-virtual {v1, v7}, Lcom/android/server/wm/ActivityTaskManagerService;->isAffiliatedProfileOwner(I)Z

    move-result v1

    if-eqz v1, :cond_e4

    .line 897
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v6, "Affiliated Profile Owner"

    invoke-direct {v1, v5, v2, v6}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1

    .line 901
    :cond_e4
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v1

    invoke-static {v1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    .line 902
    .local v1, "callingUserId":I
    iget-object v7, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v8

    invoke-virtual {v7, v1, v8}, Lcom/android/server/wm/ActivityTaskManagerService;->isAssociatedCompanionApp(II)Z

    move-result v7

    if-eqz v7, :cond_100

    .line 903
    new-instance v6, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v7, "Companion App"

    invoke-direct {v6, v5, v2, v7}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v6

    .line 907
    :cond_100
    iget-object v5, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v7

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingPid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v8

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingPackage(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v7, v8, v9}, Lcom/android/server/wm/ActivityTaskManagerService;->hasSystemAlertWindowPermission(IILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_13c

    .line 909
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Background activity start for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingPackage(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " allowed because SYSTEM_ALERT_WINDOW permission is granted."

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ActivityTaskManager"

    invoke-static {v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 914
    new-instance v5, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/4 v6, 0x7

    const-string v7, "SYSTEM_ALERT_WINDOW permission is granted"

    invoke-direct {v5, v6, v2, v7}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v5

    .line 919
    :cond_13c
    invoke-static {}, Lcom/android/server/wm/BackgroundActivityStartController;->isSystemExemptFlagEnabled()Z

    move-result v5

    if-eqz v5, :cond_160

    iget-object v5, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v5}, Lcom/android/server/wm/ActivityTaskManagerService;->getAppOpsManager()Landroid/app/AppOpsManager;

    move-result-object v5

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v7

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingPackage(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x82

    invoke-virtual {v5, v9, v7, v8}, Landroid/app/AppOpsManager;->checkOpNoThrow(IILjava/lang/String;)I

    move-result v5

    if-nez v5, :cond_160

    .line 922
    new-instance v5, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v7, "OP_SYSTEM_EXEMPT_FROM_ACTIVITY_BG_START_RESTRICTION appop is granted"

    invoke-direct {v5, v6, v2, v7}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v5

    .line 930
    :cond_160
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallerApp(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/WindowProcessController;

    move-result-object v2

    invoke-virtual {p0, v2, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->checkProcessAllowsBal(Lcom/android/server/wm/WindowProcessController;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    .line 931
    .local v2, "callerAppAllowsBal":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    invoke-virtual {v2}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v5

    if-eqz v5, :cond_16f

    .line 932
    return-object v2

    .line 936
    :cond_16f
    sget-object v5, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->BLOCK:Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    return-object v5

    .line 852
    .end local v1    # "callingUserId":I
    .end local v2    # "callerAppAllowsBal":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .end local v3    # "imeWindow":Lcom/android/server/wm/WindowState;
    :goto_172
    new-instance v2, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v5, "Important callingUid"

    invoke-direct {v2, v3, v1, v5}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v2
.end method

.method checkBackgroundActivityStartAllowedBySender(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .registers 8
    .param p1, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;

    .line 948
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmAppSwitchState(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x2

    if-eq v0, v3, :cond_20

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmAppSwitchState(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v0

    if-eq v0, v1, :cond_20

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v0

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingPackage(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Ljava/lang/String;

    move-result-object v4

    .line 950
    invoke-direct {p0, v0, v4}, Lcom/android/server/wm/BackgroundActivityStartController;->isHomeApp(ILjava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1e

    goto :goto_20

    :cond_1e
    move v1, v2

    goto :goto_21

    :cond_20
    :goto_20
    nop

    :goto_21
    move v0, v1

    .line 951
    .local v0, "appSwitchAllowedOrFg":Z
    invoke-static {}, Lcom/android/window/flags/Flags;->balImproveRealCallerVisibilityCheck()Z

    move-result v1

    const/4 v4, 0x4

    if-eqz v1, :cond_51

    .line 952
    if-eqz v0, :cond_39

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUidHasVisibleNotPinnedActivity(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v1

    if-eqz v1, :cond_39

    .line 953
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v3, "realCallingUid has visible window"

    invoke-direct {v1, v4, v2, v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1

    .line 956
    :cond_39
    iget-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mActiveUids:Lcom/android/server/wm/MirrorActiveUids;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/android/server/wm/MirrorActiveUids;->hasNonAppVisibleWindow(I)Z

    move-result v1

    if-eqz v1, :cond_67

    .line 957
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/16 v3, 0xb

    const-string v4, "realCallingUid has non-app visible window"

    invoke-direct {v1, v3, v2, v4}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1

    .line 963
    :cond_51
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUidHasVisibleNotPinnedActivity(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v1

    nop

    if-nez v1, :cond_cc

    iget-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mActiveUids:Lcom/android/server/wm/MirrorActiveUids;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v5

    .line 964
    invoke-virtual {v1, v5}, Lcom/android/server/wm/MirrorActiveUids;->hasNonAppVisibleWindow(I)Z

    move-result v1

    if-eqz v1, :cond_67

    goto :goto_cc

    .line 971
    :cond_67
    invoke-virtual {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->isPendingIntentBalAllowedByPermission()Z

    move-result v1

    nop

    if-eqz v1, :cond_85

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v1

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingPid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v4

    .line 972
    invoke-virtual {p0, v1, v4}, Lcom/android/server/wm/BackgroundActivityStartController;->hasBalPermission(II)Z

    move-result v1

    if-eqz v1, :cond_85

    .line 973
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/4 v3, 0x6

    const-string v4, "realCallingUid has BAL permission."

    invoke-direct {v1, v3, v2, v4}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1

    .line 980
    :cond_85
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmForcedBalByPiSender(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Landroid/app/BackgroundStartPrivileges;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/BackgroundStartPrivileges;->allowsBackgroundActivityStarts()Z

    move-result v1

    if-eqz v1, :cond_9d

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmIsRealCallingUidPersistentSystemProcess(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z

    move-result v1

    if-eqz v1, :cond_9d

    .line 982
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v4, "realCallingUid is persistent system process AND intent sender forced to allow."

    invoke-direct {v1, v3, v2, v4}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1

    .line 988
    :cond_9d
    iget-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v3

    .line 989
    invoke-static {v3}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v3

    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v4

    .line 988
    invoke-virtual {v1, v3, v4}, Lcom/android/server/wm/ActivityTaskManagerService;->isAssociatedCompanionApp(II)Z

    move-result v1

    if-eqz v1, :cond_ba

    .line 990
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const/4 v3, 0x3

    const-string v4, "realCallingUid is a companion app."

    invoke-direct {v1, v3, v2, v4}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1

    .line 996
    :cond_ba
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallerApp(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/WindowProcessController;

    move-result-object v1

    .line 997
    invoke-virtual {p0, v1, p1}, Lcom/android/server/wm/BackgroundActivityStartController;->checkProcessAllowsBal(Lcom/android/server/wm/WindowProcessController;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v1

    .line 998
    .local v1, "realCallerAppAllowsBal":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    invoke-virtual {v1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v2

    if-eqz v2, :cond_c9

    .line 999
    return-object v1

    .line 1003
    :cond_c9
    sget-object v2, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->BLOCK:Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    return-object v2

    .line 965
    .end local v1    # "realCallerAppAllowsBal":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    :cond_cc
    :goto_cc
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    const-string v3, "realCallingUid has visible (non-toast) window."

    invoke-direct {v1, v4, v2, v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;-><init>(IZLjava/lang/String;)V

    return-object v1
.end method

.method checkProcessAllowsBal(Lcom/android/server/wm/WindowProcessController;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .registers 9
    .param p1, "app"    # Lcom/android/server/wm/WindowProcessController;
    .param p2, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1020
    if-nez p1, :cond_5

    .line 1021
    sget-object v0, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->BLOCK:Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    return-object v0

    .line 1024
    :cond_5
    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmAppSwitchState(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v0

    .line 1025
    invoke-virtual {p1, v0}, Lcom/android/server/wm/WindowProcessController;->areBackgroundActivityStartsAllowed(I)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v0

    .line 1026
    .local v0, "balAllowedForCaller":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    invoke-virtual {v0}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 1027
    const-string v1, "callerApp process"

    invoke-virtual {v0, v1, p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->withProcessInfo(Ljava/lang/String;Lcom/android/server/wm/WindowProcessController;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v1

    return-object v1

    .line 1030
    :cond_1a
    iget-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mProcessMap:Lcom/android/server/wm/WindowProcessControllerMap;

    iget v2, p1, Lcom/android/server/wm/WindowProcessController;->mUid:I

    .line 1031
    invoke-virtual {v1, v2}, Lcom/android/server/wm/WindowProcessControllerMap;->getProcesses(I)Landroid/util/ArraySet;

    move-result-object v1

    .line 1032
    .local v1, "uidProcesses":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowProcessController;>;"
    if-eqz v1, :cond_4e

    .line 1033
    invoke-virtual {v1}, Landroid/util/ArraySet;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_2c
    if-ltz v2, :cond_4e

    .line 1034
    invoke-virtual {v1, v2}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/WindowProcessController;

    .line 1035
    .local v3, "proc":Lcom/android/server/wm/WindowProcessController;
    if-eq v3, p1, :cond_4b

    .line 1036
    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmAppSwitchState(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/android/server/wm/WindowProcessController;->areBackgroundActivityStartsAllowed(I)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v4

    .line 1038
    .local v4, "balAllowedForUid":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    invoke-virtual {v4}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->allows()Z

    move-result v5

    if-eqz v5, :cond_4b

    .line 1039
    const-string v5, "process"

    invoke-virtual {v4, v5, v3}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->withProcessInfo(Ljava/lang/String;Lcom/android/server/wm/WindowProcessController;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v5

    return-object v5

    .line 1033
    .end local v3    # "proc":Lcom/android/server/wm/WindowProcessController;
    .end local v4    # "balAllowedForUid":Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    :cond_4b
    add-int/lit8 v2, v2, -0x1

    goto :goto_2c

    .line 1045
    .end local v1    # "uidProcesses":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowProcessController;>;"
    .end local v2    # "i":I
    :cond_4e
    sget-object v1, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->BLOCK:Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    return-object v1
.end method

.method clearTopIfNeeded(Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;IIII)V
    .registers 34
    .param p1, "targetTask"    # Lcom/android/server/wm/Task;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "sourceRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "targetRecord"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "callingUid"    # I
    .param p5, "realCallingUid"    # I
    .param p6, "launchFlags"    # I
    .param p7, "balCode"    # I

    .line 1228
    move-object/from16 v13, p0

    move-object/from16 v14, p1

    move/from16 v15, p4

    move/from16 v12, p6

    const/high16 v0, 0x10000000

    and-int v1, v12, v0

    if-ne v1, v0, :cond_13

    const/4 v0, 0x2

    move/from16 v11, p7

    if-ne v11, v0, :cond_15

    :cond_13
    goto/16 :goto_ff

    .line 1234
    :cond_15
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v10

    .line 1235
    .local v10, "startingUid":I
    new-instance v0, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda10;

    move/from16 v9, p5

    invoke-direct {v0, v10, v15, v9}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda10;-><init>(III)V

    move-object v8, v0

    .line 1240
    .local v8, "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowContainer;->getTopMostActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v7

    .line 1241
    .local v7, "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    if-eqz v7, :cond_f8

    invoke-interface {v8, v7}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_35

    move-object/from16 v24, v7

    move-object/from16 v25, v8

    move/from16 v20, v10

    goto/16 :goto_fe

    .line 1247
    :cond_35
    const/4 v0, 0x1

    new-array v6, v0, [I

    .line 1248
    .local v6, "finishCount":[I
    nop

    .line 1249
    invoke-static/range {p4 .. p4}, Lcom/android/server/wm/ActivitySecurityModelFeatureFlags;->shouldRestrictActivitySwitch(I)Z

    move-result v16

    .line 1250
    .local v16, "shouldBlockActivityStart":Z
    new-instance v0, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;-><init>(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart-IA;)V

    invoke-direct {v13, v7, v15, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->checkCrossUidActivitySwitchFromBelow(Lcom/android/server/wm/ActivityRecord;ILcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;

    move-result-object v17

    .line 1252
    .local v17, "bas":Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    const-string v5, "ActivityTaskManager"

    const/4 v0, 0x0

    if-eqz v16, :cond_87

    invoke-static/range {v17 .. v17}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmTopActivityOptedIn(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Z

    move-result v1

    if-eqz v1, :cond_87

    .line 1253
    invoke-virtual {v14, v8}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    .line 1254
    .local v1, "activity":Lcom/android/server/wm/ActivityRecord;
    if-nez v1, :cond_5a

    .line 1256
    move-object/from16 v1, p3

    .line 1259
    :cond_5a
    invoke-virtual {v14, v1, v12, v6}, Lcom/android/server/wm/Task;->performClearTop(Lcom/android/server/wm/ActivityRecord;I[I)Lcom/android/server/wm/ActivityRecord;

    .line 1260
    aget v2, v6, v0

    if-lez v2, :cond_87

    .line 1261
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cleared top n: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v3, v6, v0

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " activities from task t: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " not matching top uid: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1266
    .end local v1    # "activity":Lcom/android/server/wm/ActivityRecord;
    :cond_87
    invoke-static/range {p4 .. p4}, Lcom/android/server/wm/ActivitySecurityModelFeatureFlags;->shouldShowToast(I)Z

    move-result v1

    if-eqz v1, :cond_ef

    if-eqz v16, :cond_93

    aget v0, v6, v0

    if-lez v0, :cond_94

    :cond_93
    goto :goto_9d

    :cond_94
    move-object/from16 v23, v6

    move-object/from16 v24, v7

    move-object/from16 v25, v8

    move/from16 v20, v10

    goto :goto_f7

    .line 1268
    :goto_9d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v16, :cond_a7

    .line 1269
    const-string v1, "Top activities cleared by "

    goto :goto_a9

    .line 1270
    :cond_a7
    const-string v1, "Top activities would be cleared by "

    :goto_a9
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "go/android-asm"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1268
    invoke-virtual {v13, v0}, Lcom/android/server/wm/BackgroundActivityStartController;->showToast(Ljava/lang/String;)V

    .line 1273
    const/16 v18, 0x0

    invoke-static/range {v17 .. v17}, Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;->-$$Nest$fgetmActivityOptedIn(Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v19

    const-string v1, "Clear Top"

    const/16 v20, 0x1

    const/16 v21, 0x0

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p1

    move-object/from16 v22, v5

    move-object v5, v7

    move-object/from16 v23, v6

    .end local v6    # "finishCount":[I
    .local v23, "finishCount":[I
    move/from16 v6, p5

    move-object/from16 v24, v7

    .end local v7    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .local v24, "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    move/from16 v7, p7

    move-object/from16 v25, v8

    .end local v8    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    .local v25, "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    move/from16 v8, v16

    move/from16 v9, v20

    move/from16 v20, v10

    .end local v10    # "startingUid":I
    .local v20, "startingUid":I
    move/from16 v10, v21

    move/from16 v11, v18

    move-object/from16 v12, v19

    invoke-direct/range {v0 .. v12}, Lcom/android/server/wm/BackgroundActivityStartController;->getDebugInfoForActivitySecurity(Ljava/lang/String;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;IIZZZZLcom/android/server/wm/ActivityRecord;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v1, v22

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f7

    .line 1266
    .end local v20    # "startingUid":I
    .end local v23    # "finishCount":[I
    .end local v24    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .end local v25    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    .restart local v6    # "finishCount":[I
    .restart local v7    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .restart local v8    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    .restart local v10    # "startingUid":I
    :cond_ef
    move-object/from16 v23, v6

    move-object/from16 v24, v7

    move-object/from16 v25, v8

    move/from16 v20, v10

    .line 1278
    .end local v6    # "finishCount":[I
    .end local v7    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .end local v8    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    .end local v10    # "startingUid":I
    .restart local v20    # "startingUid":I
    .restart local v23    # "finishCount":[I
    .restart local v24    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .restart local v25    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    :goto_f7
    return-void

    .line 1241
    .end local v16    # "shouldBlockActivityStart":Z
    .end local v17    # "bas":Lcom/android/server/wm/BackgroundActivityStartController$BlockActivityStart;
    .end local v20    # "startingUid":I
    .end local v23    # "finishCount":[I
    .end local v24    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .end local v25    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    .restart local v7    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .restart local v8    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    .restart local v10    # "startingUid":I
    :cond_f8
    move-object/from16 v24, v7

    move-object/from16 v25, v8

    move/from16 v20, v10

    .line 1242
    .end local v7    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .end local v8    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    .end local v10    # "startingUid":I
    .restart local v20    # "startingUid":I
    .restart local v24    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .restart local v25    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    :goto_fe
    return-void

    .line 1231
    .end local v20    # "startingUid":I
    .end local v24    # "targetTaskTop":Lcom/android/server/wm/ActivityRecord;
    .end local v25    # "isLaunchingOrLaunched":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/wm/ActivityRecord;>;"
    :goto_ff
    return-void
.end method

.method hasBalPermission(II)Z
    .registers 4
    .param p1, "uid"    # I
    .param p2, "pid"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1007
    const-string v0, "android.permission.START_ACTIVITIES_FROM_BACKGROUND"

    invoke-static {v0, p2, p1}, Lcom/android/server/wm/ActivityTaskManagerService;->checkPermission(Ljava/lang/String;II)I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method onActivityRequestedFinishing(Lcom/android/server/wm/ActivityRecord;)V
    .registers 6
    .param p1, "finishActivity"    # Lcom/android/server/wm/ActivityRecord;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1766
    iget-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    .line 1767
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    iget v1, v1, Lcom/android/server/wm/Task;->mTaskId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    .line 1768
    .local v0, "entry":Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;
    if-eqz v0, :cond_22

    iget v1, v0, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;->mUid:I

    invoke-virtual {p1, v1}, Lcom/android/server/wm/ActivityRecord;->isUid(I)Z

    move-result v1

    if-eqz v1, :cond_22

    iget v1, v0, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;->mLaunchCount:I

    const/4 v2, 0x5

    if-le v1, v2, :cond_22

    .line 1770
    return-void

    .line 1773
    :cond_22
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v1

    if-nez v1, :cond_33

    .line 1774
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->getTopMostActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    if-eq p1, v1, :cond_33

    .line 1775
    return-void

    .line 1778
    :cond_33
    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;-><init>(Lcom/android/server/wm/BackgroundActivityStartController;Lcom/android/server/wm/ActivityRecord;)V

    .line 1779
    .local v1, "newEntry":Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;
    iget-object v2, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v3

    iget v3, v3, Lcom/android/server/wm/Task;->mTaskId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1780
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    iget-boolean v2, v2, Lcom/android/server/wm/WindowContainer;->mVisibleRequested:Z

    if-eqz v2, :cond_51

    .line 1781
    iput-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    .line 1783
    :cond_51
    return-void
.end method

.method onNewActivityLaunched(Lcom/android/server/wm/ActivityRecord;)V
    .registers 5
    .param p1, "activityStarted"    # Lcom/android/server/wm/ActivityRecord;

    .line 1790
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    if-nez v0, :cond_7

    .line 1791
    return-void

    .line 1794
    :cond_7
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    iget-boolean v0, v0, Lcom/android/server/wm/WindowContainer;->mVisibleRequested:Z

    if-eqz v0, :cond_12

    .line 1795
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTopFinishedActivity:Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    .line 1798
    :cond_12
    iget-object v0, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    .line 1799
    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    iget v1, v1, Lcom/android/server/wm/Task;->mTaskId:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;

    .line 1800
    .local v0, "entry":Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;
    if-eqz v0, :cond_3d

    invoke-virtual {p1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    iget v2, v0, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;->mTaskId:I

    invoke-virtual {v1, v2}, Lcom/android/server/wm/Task;->isTaskId(I)Z

    move-result v1

    if-eqz v1, :cond_3d

    .line 1801
    iget-object v1, p0, Lcom/android/server/wm/BackgroundActivityStartController;->mTaskIdToFinishedActivity:Ljava/util/HashMap;

    iget v2, v0, Lcom/android/server/wm/BackgroundActivityStartController$FinishedActivityEntry;->mTaskId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1803
    :cond_3d
    return-void
.end method

.method shouldLogIntentActivity(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z
    .registers 7
    .param p1, "finalVerdict"    # Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .param p2, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1735
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->-$$Nest$fgetmBasedOnRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/16 v3, 0x2710

    if-eqz v0, :cond_12

    .line 1736
    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v0

    if-ge v0, v3, :cond_19

    move v1, v2

    goto :goto_19

    .line 1737
    :cond_12
    invoke-static {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v0

    if-ge v0, v3, :cond_19

    move v1, v2

    .line 1735
    :cond_19
    :goto_19
    return v1
.end method

.method shouldLogStats(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Z
    .registers 5
    .param p1, "finalVerdict"    # Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;
    .param p2, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1720
    invoke-virtual {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->getRawCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_16

    .line 1721
    invoke-virtual {p2}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->isPendingIntent()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_f

    .line 1723
    return v1

    .line 1725
    :cond_f
    invoke-static {p1}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->-$$Nest$fgetmBasedOnRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;)Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1727
    return v1

    .line 1730
    :cond_16
    const/4 v0, 0x1

    return v0
.end method

.method showToast(Ljava/lang/String;)V
    .registers 4
    .param p1, "toastText"    # Ljava/lang/String;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1215
    invoke-static {}, Lcom/android/server/UiThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wm/BackgroundActivityStartController$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wm/BackgroundActivityStartController;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1217
    return-void
.end method

.method writeBalAllowedLog(Ljava/lang/String;ILcom/android/server/wm/BackgroundActivityStartController$BalState;)V
    .registers 19
    .param p1, "activityName"    # Ljava/lang/String;
    .param p2, "code"    # I
    .param p3, "state"    # Lcom/android/server/wm/BackgroundActivityStartController$BalState;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1741
    move-object v0, p0

    move-object/from16 v1, p3

    invoke-static/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v5

    invoke-static/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingUid(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)I

    move-result v6

    .line 1746
    invoke-static/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmResultForCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_14

    move v7, v3

    goto :goto_1d

    :cond_14
    invoke-static/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmResultForCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->getRawCode()I

    move-result v2

    move v7, v2

    :goto_1d
    iget-object v2, v1, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->mBalAllowedByPiCreator:Landroid/app/BackgroundStartPrivileges;

    .line 1747
    invoke-virtual {v2}, Landroid/app/BackgroundStartPrivileges;->allowsBackgroundActivityStarts()Z

    move-result v8

    .line 1748
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->callerExplicitOptInOrOut()Z

    move-result v9

    .line 1749
    invoke-static/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmResultForRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    if-nez v2, :cond_2f

    move v10, v3

    goto :goto_38

    .line 1750
    :cond_2f
    invoke-static/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmResultForRealCaller(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/BackgroundActivityStartController$BalVerdict;->getRawCode()I

    move-result v2

    move v10, v2

    :goto_38
    iget-object v2, v1, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->mBalAllowedByPiSender:Landroid/app/BackgroundStartPrivileges;

    .line 1751
    invoke-virtual {v2}, Landroid/app/BackgroundStartPrivileges;->allowsBackgroundActivityStarts()Z

    move-result v11

    .line 1752
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->realCallerExplicitOptInOrOut()Z

    move-result v12

    invoke-static/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmCallingPackage(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Ljava/lang/String;

    move-result-object v2

    .line 1753
    invoke-direct {p0, v2}, Lcom/android/server/wm/BackgroundActivityStartController;->getTargetSdk(Ljava/lang/String;)I

    move-result v13

    invoke-static/range {p3 .. p3}, Lcom/android/server/wm/BackgroundActivityStartController$BalState;->-$$Nest$fgetmRealCallingPackage(Lcom/android/server/wm/BackgroundActivityStartController$BalState;)Ljava/lang/String;

    move-result-object v2

    .line 1754
    invoke-direct {p0, v2}, Lcom/android/server/wm/BackgroundActivityStartController;->getTargetSdk(Ljava/lang/String;)I

    move-result v14

    .line 1741
    const/16 v2, 0x278

    move-object/from16 v3, p1

    move/from16 v4, p2

    invoke-static/range {v2 .. v14}, Lcom/android/internal/util/FrameworkStatsLog;->write(ILjava/lang/String;IIIIZZIZZII)V

    .line 1756
    return-void
.end method
