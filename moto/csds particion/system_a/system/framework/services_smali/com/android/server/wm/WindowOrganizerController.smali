.class Lcom/android/server/wm/WindowOrganizerController;
.super Landroid/window/IWindowOrganizerController$Stub;
.source "WindowOrganizerController.java"

# interfaces
.implements Lcom/android/server/wm/BLASTSyncEngine$TransactionReadyListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    }
.end annotation


# static fields
.field static final CONTROLLABLE_CONFIGS:I = 0x20003c00

.field static final CONTROLLABLE_WINDOW_CONFIGS:I = 0x3

.field private static final TAG:Ljava/lang/String; = "WindowOrganizerController"

.field private static final TRANSACT_EFFECTS_CLIENT_CONFIG:I = 0x1

.field private static final TRANSACT_EFFECTS_LIFECYCLE:I = 0x2

.field private static final TRANSACT_EFFECTS_NONE:I


# instance fields
.field final mDisplayAreaOrganizerController:Lcom/android/server/wm/DisplayAreaOrganizerController;

.field private final mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

.field final mLaunchTaskFragments:Landroid/util/ArrayMap;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/wm/TaskFragment;",
            ">;"
        }
    .end annotation
.end field

.field private final mService:Lcom/android/server/wm/ActivityTaskManagerService;

.field final mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

.field final mTaskOrganizerController:Lcom/android/server/wm/TaskOrganizerController;

.field private final mTmpBounds0:Landroid/graphics/Rect;

.field private final mTmpBounds1:Landroid/graphics/Rect;

.field private final mTransactionCallbacksByPendingSyncId:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Integer;",
            "Landroid/window/IWindowContainerTransactionCallback;",
            ">;"
        }
    .end annotation
.end field

.field final mTransitionController:Lcom/android/server/wm/TransitionController;


# direct methods
.method public static synthetic $r8$lambda$A_PWJ4iXE93Fky_gNul_4eLuhB0(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyTaskFragmentOperation$12(Lcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$Ktd0mEZGGdp2G6sUrqEz1G5ckL0(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applySyncTransaction$1(Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;)V

    return-void
.end method

.method public static synthetic $r8$lambda$M2dNrZd9mXVP-luGVFZFYsQnwSw(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyHierarchyOp$11(Lcom/android/server/wm/ActivityRecord;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$OxMmVYZeM4xJh7uJ-Y5zE6BDr8Y(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition$ReadyCondition;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wm/WindowOrganizerController;->lambda$startTransition$4(Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition$ReadyCondition;)V

    return-void
.end method

.method public static synthetic $r8$lambda$PHnU0rj5Bcvaq0dL-Wi7kOJt8bo(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition$ReadyCondition;ZZ)V
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wm/WindowOrganizerController;->lambda$startTransition$3(Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition$ReadyCondition;ZZ)V

    return-void
.end method

.method public static synthetic $r8$lambda$Udo8ccaftdRLBU4kwjIYQuKEt5Y(Lcom/android/server/wm/WindowOrganizerController;[Ljava/lang/Integer;Ljava/util/function/IntSupplier;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wm/WindowOrganizerController;->lambda$waitAsyncStart$15([Ljava/lang/Integer;Ljava/util/function/IntSupplier;)V

    return-void
.end method

.method public static synthetic $r8$lambda$WpZsgFsQkKfWbC5KpiRgRygDo0M(Landroid/window/WindowContainerTransaction$Change;[ILjava/lang/Object;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyDisplayAreaChanges$8(Landroid/window/WindowContainerTransaction$Change;[ILjava/lang/Object;)V

    return-void
.end method

.method public static synthetic $r8$lambda$b6Ho-cI4nosNJGhhnIqATtTV08w(ILcom/android/server/wm/ActivityRecord;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyTaskChanges$7(ILcom/android/server/wm/ActivityRecord;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bKC_sB5Z_Fv5D0RamlN1JR0Y4R4(Lcom/android/server/wm/WindowOrganizerController;Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/WindowOrganizerController$CallerInfo;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applySyncTransaction$2(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/WindowOrganizerController$CallerInfo;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hkQsQ6KHYw9RJcI5qgr8IGd-uZ4(Lcom/android/server/wm/WindowOrganizerController;Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/WindowOrganizerController$CallerInfo;Ljava/lang/Boolean;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applySyncTransaction$0(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/WindowOrganizerController$CallerInfo;Ljava/lang/Boolean;)V

    return-void
.end method

.method public static synthetic $r8$lambda$kEMO_xJ8sOH3dgCgm2Lbfv4rhTI(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/TaskFragment;Landroid/content/Intent;Lcom/android/server/wm/SafeActivityOptions;Landroid/os/IBinder;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/os/IBinder;)I
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyTaskFragmentOperation$13(Lcom/android/server/wm/TaskFragment;Landroid/content/Intent;Lcom/android/server/wm/SafeActivityOptions;Landroid/os/IBinder;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/os/IBinder;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$m9eWnLRjueghfq5g6k4aTionPyM(Lcom/android/server/wm/WindowOrganizerController;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/window/RemoteTransition;Z)V
    .registers 6

    .line 0
    invoke-direct/range {p0 .. p5}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyTaskFragmentTransactionLocked$5(Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/window/RemoteTransition;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$pLNp_awgf8eTzDR3wucBMvfb13c(Lcom/android/server/wm/TaskFragment;)Z
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyTaskFragmentOperation$14(Lcom/android/server/wm/TaskFragment;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$s7aFkCZ6zAzwLh7nMkwc20qg8lg(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;ILcom/android/server/wm/SafeActivityOptions;)I
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyHierarchyOp$9(Lcom/android/server/wm/WindowOrganizerController$CallerInfo;ILcom/android/server/wm/SafeActivityOptions;)I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$uEqvBVRgaS-NbaHAA-Lq0GwoRGY(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/WindowContainer;ZLcom/android/server/wm/TaskDisplayArea;Landroid/window/WindowContainerTransaction$HierarchyOp;Lcom/android/server/wm/WindowContainer;ZLjava/util/ArrayList;Lcom/android/server/wm/Task;)Z
    .registers 9

    .line 0
    invoke-direct/range {p0 .. p8}, Lcom/android/server/wm/WindowOrganizerController;->lambda$reparentChildrenTasksHierarchyOp$16(Lcom/android/server/wm/WindowContainer;ZLcom/android/server/wm/TaskDisplayArea;Landroid/window/WindowContainerTransaction$HierarchyOp;Lcom/android/server/wm/WindowContainer;ZLjava/util/ArrayList;Lcom/android/server/wm/Task;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ypsTPIe3s2bFHjQZlRM_7n4LFuQ(Lcom/android/server/wm/ActivityRecord;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyTransaction$6(Lcom/android/server/wm/ActivityRecord;)V

    return-void
.end method

.method public static synthetic $r8$lambda$zr9VJC0fYmsJ1S59sEsh3nD0PG0(Lcom/android/server/wm/WindowOrganizerController;Landroid/window/WindowContainerTransaction$HierarchyOp;Ljava/lang/String;Landroid/os/Bundle;)I
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wm/WindowOrganizerController;->lambda$applyHierarchyOp$10(Landroid/window/WindowContainerTransaction$HierarchyOp;Ljava/lang/String;Landroid/os/Bundle;)I

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/wm/ActivityTaskManagerService;)V
    .registers 4
    .param p1, "atm"    # Lcom/android/server/wm/ActivityTaskManagerService;

    .line 189
    invoke-direct {p0}, Landroid/window/IWindowOrganizerController$Stub;-><init>()V

    .line 170
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransactionCallbacksByPendingSyncId:Ljava/util/HashMap;

    .line 183
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    .line 186
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTmpBounds0:Landroid/graphics/Rect;

    .line 187
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTmpBounds1:Landroid/graphics/Rect;

    .line 190
    iput-object p1, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 191
    iget-object v0, p1, Lcom/android/server/wm/ActivityTaskManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    iput-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    .line 192
    new-instance v0, Lcom/android/server/wm/TaskOrganizerController;

    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-direct {v0, v1}, Lcom/android/server/wm/TaskOrganizerController;-><init>(Lcom/android/server/wm/ActivityTaskManagerService;)V

    iput-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTaskOrganizerController:Lcom/android/server/wm/TaskOrganizerController;

    .line 193
    new-instance v0, Lcom/android/server/wm/DisplayAreaOrganizerController;

    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-direct {v0, v1}, Lcom/android/server/wm/DisplayAreaOrganizerController;-><init>(Lcom/android/server/wm/ActivityTaskManagerService;)V

    iput-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mDisplayAreaOrganizerController:Lcom/android/server/wm/DisplayAreaOrganizerController;

    .line 194
    new-instance v0, Lcom/android/server/wm/TaskFragmentOrganizerController;

    invoke-direct {v0, p1, p0}, Lcom/android/server/wm/TaskFragmentOrganizerController;-><init>(Lcom/android/server/wm/ActivityTaskManagerService;Lcom/android/server/wm/WindowOrganizerController;)V

    iput-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    .line 195
    new-instance v0, Lcom/android/server/wm/TransitionController;

    invoke-direct {v0, p1}, Lcom/android/server/wm/TransitionController;-><init>(Lcom/android/server/wm/ActivityTaskManagerService;)V

    iput-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    .line 196
    return-void
.end method

.method private adjustTaskFragmentRelativeBoundsForMinDimensionsIfNeeded(Lcom/android/server/wm/TaskFragment;Landroid/graphics/Rect;Landroid/os/IBinder;)V
    .registers 13
    .param p1, "taskFragment"    # Lcom/android/server/wm/TaskFragment;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "inOutRelativeBounds"    # Landroid/graphics/Rect;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1002
    invoke-virtual {p2}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1003
    return-void

    .line 1005
    :cond_7
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->calculateMinDimension()Landroid/graphics/Point;

    move-result-object v0

    .line 1006
    .local v0, "minDimensions":Landroid/graphics/Point;
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget v2, v0, Landroid/graphics/Point;->x:I

    if-lt v1, v2, :cond_1b

    .line 1007
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v1

    iget v2, v0, Landroid/graphics/Point;->y:I

    if-ge v1, v2, :cond_48

    .line 1009
    :cond_1b
    new-instance v8, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "The requested relative bounds:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " does not satisfy minimum dimensions:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v8, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 1012
    .local v8, "exception":Ljava/lang/Throwable;
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getTaskFragmentOrganizer()Landroid/window/ITaskFragmentOrganizer;

    move-result-object v4

    const/16 v7, 0x9

    move-object v3, p0

    move-object v5, p3

    move-object v6, p1

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1016
    invoke-virtual {p2}, Landroid/graphics/Rect;->setEmpty()V

    .line 1018
    .end local v8    # "exception":Ljava/lang/Throwable;
    :cond_48
    return-void
.end method

.method private applyChanges(Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$Change;)I
    .registers 10
    .param p1    # Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "change"    # Landroid/window/WindowContainerTransaction$Change;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/server/wm/WindowContainer<",
            "*>;",
            "Landroid/window/WindowContainerTransaction$Change;",
            ")I"
        }
    .end annotation

    .line 791
    .local p1, "container":Lcom/android/server/wm/WindowContainer;, "Lcom/android/server/wm/WindowContainer<*>;"
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getConfigSetMask()I

    move-result v0

    const v1, 0x20003c00

    and-int/2addr v0, v1

    .line 792
    .local v0, "configMask":I
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getWindowSetMask()I

    move-result v1

    and-int/lit8 v1, v1, 0x3

    .line 793
    .local v1, "windowMask":I
    const/4 v2, 0x0

    .line 794
    .local v2, "effects":I
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getWindowingMode()I

    move-result v3

    .line 795
    .local v3, "windowingMode":I
    const/4 v4, -0x1

    if-eqz v0, :cond_49

    .line 796
    if-le v3, v4, :cond_2a

    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v5

    if-eq v3, v5, :cond_2a

    .line 802
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getRequestedOverrideConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    .line 803
    .local v5, "c":Landroid/content/res/Configuration;
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    invoke-virtual {v5, v6, v0, v1}, Landroid/content/res/Configuration;->setTo(Landroid/content/res/Configuration;II)V

    .line 804
    .end local v5    # "c":Landroid/content/res/Configuration;
    goto :goto_3d

    .line 805
    :cond_2a
    new-instance v5, Landroid/content/res/Configuration;

    .line 806
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getRequestedOverrideConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 807
    .restart local v5    # "c":Landroid/content/res/Configuration;
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v6

    invoke-virtual {v5, v6, v0, v1}, Landroid/content/res/Configuration;->setTo(Landroid/content/res/Configuration;II)V

    .line 808
    invoke-virtual {p1, v5}, Lcom/android/server/wm/WindowContainer;->onRequestedOverrideConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 810
    .end local v5    # "c":Landroid/content/res/Configuration;
    :goto_3d
    or-int/lit8 v2, v2, 0x1

    .line 811
    if-eqz v1, :cond_49

    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->isEmbedded()Z

    move-result v5

    if-eqz v5, :cond_49

    .line 813
    or-int/lit8 v2, v2, 0x2

    .line 816
    :cond_49
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v5

    and-int/lit8 v5, v5, 0x1

    if-eqz v5, :cond_5d

    .line 817
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getFocusable()Z

    move-result v5

    invoke-virtual {p1, v5}, Lcom/android/server/wm/WindowContainer;->setFocusable(Z)Z

    move-result v5

    if-eqz v5, :cond_5d

    .line 818
    or-int/lit8 v2, v2, 0x2

    .line 822
    :cond_5d
    if-le v3, v4, :cond_88

    .line 823
    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v4}, Lcom/android/server/wm/ActivityTaskManagerService;->isInLockTaskMode()Z

    move-result v4

    if-eqz v4, :cond_75

    .line 824
    invoke-static {v3}, Landroid/app/WindowConfiguration;->inMultiWindowMode(I)Z

    move-result v4

    if-eqz v4, :cond_75

    .line 825
    const-string v4, "WindowOrganizerController"

    const-string v5, "Dropping unsupported request to set multi-window windowing mode during locked task mode."

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 827
    return v2

    .line 830
    :cond_75
    const/4 v4, 0x2

    if-ne v3, v4, :cond_79

    .line 834
    return v2

    .line 837
    :cond_79
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getRequestedOverrideWindowingMode()I

    move-result v4

    .line 838
    .local v4, "prevMode":I
    invoke-virtual {p1, v3}, Lcom/android/server/wm/ConfigurationContainer;->setWindowingMode(I)V

    .line 839
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v5

    if-eq v4, v5, :cond_88

    .line 843
    or-int/lit8 v2, v2, 0x2

    .line 846
    .end local v4    # "prevMode":I
    :cond_88
    return v2
.end method

.method private applyDisplayAreaChanges(Lcom/android/server/wm/DisplayArea;Landroid/window/WindowContainerTransaction$Change;)I
    .registers 6
    .param p1, "displayArea"    # Lcom/android/server/wm/DisplayArea;
    .param p2, "c"    # Landroid/window/WindowContainerTransaction$Change;

    .line 922
    const/4 v0, 0x1

    new-array v0, v0, [I

    .line 923
    .local v0, "effects":[I
    invoke-direct {p0, p1, p2}, Lcom/android/server/wm/WindowOrganizerController;->applyChanges(Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$Change;)I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    .line 925
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v1

    and-int/lit8 v1, v1, 0x20

    if-eqz v1, :cond_22

    .line 927
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getIgnoreOrientationRequest()Z

    move-result v1

    invoke-virtual {p1, v1}, Lcom/android/server/wm/DisplayArea;->setIgnoreOrientationRequest(Z)Z

    move-result v1

    if-eqz v1, :cond_22

    .line 928
    aget v1, v0, v2

    or-int/lit8 v1, v1, 0x2

    aput v1, v0, v2

    .line 932
    :cond_22
    new-instance v1, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda6;

    invoke-direct {v1, p2, v0}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda6;-><init>(Landroid/window/WindowContainerTransaction$Change;[I)V

    invoke-virtual {p1, v1}, Lcom/android/server/wm/WindowContainer;->forAllTasks(Ljava/util/function/Consumer;)V

    .line 941
    aget v1, v0, v2

    return v1
.end method

.method private applyHierarchyOp(Landroid/window/WindowContainerTransaction$HierarchyOp;IILcom/android/server/wm/Transition;ZLcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;Lcom/android/server/wm/Transition;)I
    .registers 35
    .param p1, "hop"    # Landroid/window/WindowContainerTransaction$HierarchyOp;
    .param p2, "effects"    # I
    .param p3, "syncId"    # I
    .param p4, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "isInLockTaskMode"    # Z
    .param p6, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p7, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p8, "organizer"    # Landroid/window/ITaskFragmentOrganizer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p9, "finishTransition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1024
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p3

    move-object/from16 v10, p4

    move/from16 v11, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p9

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getType()I

    move-result v14

    .line 1025
    .local v14, "type":I
    const-string v0, "Cannot set non-task as launch root: "

    const-string v1, " while in lock task mode"

    const-string v2, "Skip applying hierarchy operation "

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-string v6, "WindowOrganizerController"

    packed-switch v14, :pswitch_data_574

    .line 1214
    :pswitch_20
    if-eqz v11, :cond_38

    .line 1215
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1217
    return p2

    .line 1214
    :cond_38
    move-object v3, v6

    goto/16 :goto_34e

    .line 1167
    :pswitch_3b
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p4

    move/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v17, v6

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wm/WindowOrganizerController;->applyTaskFragmentOperation(Landroid/window/WindowContainerTransaction$HierarchyOp;Lcom/android/server/wm/Transition;ZLcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)I

    move-result v0

    or-int v0, p2, v0

    .line 1169
    .end local p2    # "effects":I
    .local v0, "effects":I
    move-object/from16 v3, v17

    goto/16 :goto_350

    .line 1089
    .end local v0    # "effects":I
    .restart local p2    # "effects":I
    :pswitch_55
    move-object/from16 v17, v6

    invoke-direct/range {p0 .. p1}, Lcom/android/server/wm/WindowOrganizerController;->clearAdjacentRootsHierarchyOp(Landroid/window/WindowContainerTransaction$HierarchyOp;)I

    move-result v0

    or-int v0, p2, v0

    .line 1090
    .end local p2    # "effects":I
    .restart local v0    # "effects":I
    move-object/from16 v3, v17

    goto/16 :goto_350

    .line 1098
    .end local v0    # "effects":I
    .restart local p2    # "effects":I
    :pswitch_61
    move-object/from16 v17, v6

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wm/ActivityRecord;->forTokenLocked(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 1099
    .local v0, "activity":Lcom/android/server/wm/ActivityRecord;
    nop

    nop

    if-eqz v0, :cond_94

    iget-boolean v1, v0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    if-eqz v1, :cond_77

    .line 1100
    move-object/from16 v3, v17

    goto/16 :goto_34e

    .line 1102
    :cond_77
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isVisible()Z

    move-result v1

    const-string v2, "finish-activity-op"

    if-nez v1, :cond_85

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v1

    if-eqz v1, :cond_86

    :cond_85
    goto :goto_8d

    .line 1107
    :cond_86
    invoke-virtual {v0, v2}, Lcom/android/server/wm/ActivityRecord;->destroyIfPossible(Ljava/lang/String;)Z

    .line 1109
    move-object/from16 v3, v17

    goto/16 :goto_34e

    .line 1105
    :goto_8d
    invoke-virtual {v0, v2, v15}, Lcom/android/server/wm/ActivityRecord;->finishIfPossible(Ljava/lang/String;Z)I

    move-object/from16 v3, v17

    goto/16 :goto_34e

    .line 1099
    :cond_94
    move-object/from16 v3, v17

    goto/16 :goto_34e

    .line 1027
    .end local v0    # "activity":Lcom/android/server/wm/ActivityRecord;
    :pswitch_98
    move-object/from16 v17, v6

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    .line 1028
    .local v0, "wc":Lcom/android/server/wm/WindowContainer;
    if-eqz v0, :cond_b0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v1

    if-eqz v1, :cond_b0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v1

    if-nez v1, :cond_b1

    :cond_b0
    goto :goto_e5

    .line 1032
    :cond_b1
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v1

    .line 1033
    .local v1, "task":Lcom/android/server/wm/Task;
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v2

    if-nez v2, :cond_c1

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_c2

    :cond_c1
    goto :goto_c5

    :cond_c2
    move/from16 v2, p2

    goto :goto_c7

    .line 1034
    :goto_c5
    or-int/lit8 v2, p2, 0x2

    .line 1036
    .end local p2    # "effects":I
    .local v2, "effects":I
    :goto_c7
    invoke-virtual {v1}, Lcom/android/server/wm/Task;->isLeafTask()Z

    move-result v3

    if-eqz v3, :cond_d8

    .line 1037
    iget-object v3, v7, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    .line 1038
    const/4 v4, 0x1

    const-string v5, "remove-task-through-hierarchyOp"

    invoke-virtual {v3, v1, v4, v4, v5}, Lcom/android/server/wm/ActivityTaskSupervisor;->removeTask(Lcom/android/server/wm/Task;ZZLjava/lang/String;)V

    goto :goto_e0

    .line 1041
    :cond_d8
    iget-object v3, v7, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v3, v1}, Lcom/android/server/wm/ActivityTaskSupervisor;->removeRootTask(Lcom/android/server/wm/Task;)V

    .line 1043
    nop

    .line 1222
    .end local v0    # "wc":Lcom/android/server/wm/WindowContainer;
    .end local v1    # "task":Lcom/android/server/wm/Task;
    :goto_e0
    move v0, v2

    move-object/from16 v3, v17

    goto/16 :goto_350

    .line 1029
    .end local v2    # "effects":I
    .restart local v0    # "wc":Lcom/android/server/wm/WindowContainer;
    .restart local p2    # "effects":I
    :goto_e5
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempt to remove invalid task: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    move-object/from16 v3, v17

    invoke-static {v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1030
    goto/16 :goto_34e

    .line 1172
    .end local v0    # "wc":Lcom/android/server/wm/WindowContainer;
    :pswitch_fd
    move-object v3, v6

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getLaunchOptions()Landroid/os/Bundle;

    move-result-object v0

    .line 1173
    .local v0, "launchOpts":Landroid/os/Bundle;
    if-eqz v0, :cond_10a

    .line 1174
    new-instance v1, Landroid/app/ActivityOptions;

    invoke-direct {v1, v0}, Landroid/app/ActivityOptions;-><init>(Landroid/os/Bundle;)V

    goto :goto_10c

    :cond_10a
    move-object/from16 v1, v16

    .line 1175
    .local v1, "activityOptions":Landroid/app/ActivityOptions;
    :goto_10c
    if-eqz v1, :cond_136

    invoke-virtual {v1}, Landroid/app/ActivityOptions;->getTransientLaunch()Z

    move-result v2

    if-eqz v2, :cond_136

    iget-object v2, v7, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 1176
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/PendingIntent;->getCreatorUid()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/android/server/wm/ActivityTaskManagerService;->isCallerRecents(I)Z

    move-result v2

    if-eqz v2, :cond_136

    .line 1177
    iget-object v2, v7, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskManagerService;->getActivityStartController()Lcom/android/server/wm/ActivityStartController;

    move-result-object v2

    .line 1178
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getActivityIntent()Landroid/content/Intent;

    move-result-object v4

    .line 1177
    invoke-virtual {v2, v4, v1}, Lcom/android/server/wm/ActivityStartController;->startExistingRecentsIfPossible(Landroid/content/Intent;Landroid/app/ActivityOptions;)Z

    move-result v2

    if-eqz v2, :cond_136

    .line 1180
    goto/16 :goto_34e

    .line 1184
    :cond_136
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getActivityIntent()Landroid/content/Intent;

    move-result-object v2

    if-eqz v2, :cond_14d

    .line 1185
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getActivityIntent()Landroid/content/Intent;

    move-result-object v2

    iget-object v4, v7, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskManagerService;->mContext:Landroid/content/Context;

    .line 1186
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 1185
    invoke-virtual {v2, v4}, Landroid/content/Intent;->resolveTypeIfNeeded(Landroid/content/ContentResolver;)Ljava/lang/String;

    move-result-object v2

    goto :goto_14f

    .line 1187
    :cond_14d
    move-object/from16 v2, v16

    :goto_14f
    nop

    .line 1189
    .local v2, "resolvedType":Ljava/lang/String;
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/PendingIntent;->isActivity()Z

    move-result v4

    if-eqz v4, :cond_163

    .line 1193
    if-nez v1, :cond_160

    .line 1194
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v1

    .line 1196
    :cond_160
    invoke-virtual {v1, v15}, Landroid/app/ActivityOptions;->setCallerDisplayId(I)Landroid/app/ActivityOptions;

    .line 1198
    :cond_163
    if-eqz v1, :cond_16a

    invoke-virtual {v1}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v4

    goto :goto_16c

    :cond_16a
    move-object/from16 v4, v16

    .line 1199
    .local v4, "options":Landroid/os/Bundle;
    :goto_16c
    new-instance v5, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda1;

    invoke-direct {v5, v7, v8, v2, v4}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wm/WindowOrganizerController;Landroid/window/WindowContainerTransaction$HierarchyOp;Ljava/lang/String;Landroid/os/Bundle;)V

    invoke-direct {v7, v5}, Lcom/android/server/wm/WindowOrganizerController;->waitAsyncStart(Ljava/util/function/IntSupplier;)I

    move-result v5

    .line 1204
    .local v5, "res":I
    invoke-static {v5}, Landroid/app/ActivityManager;->isStartResultSuccessful(I)Z

    move-result v6

    if-eqz v6, :cond_34e

    .line 1205
    or-int/lit8 v6, p2, 0x2

    move v0, v6

    .end local p2    # "effects":I
    .local v6, "effects":I
    goto/16 :goto_350

    .line 1064
    .end local v0    # "launchOpts":Landroid/os/Bundle;
    .end local v1    # "activityOptions":Landroid/app/ActivityOptions;
    .end local v2    # "resolvedType":Ljava/lang/String;
    .end local v4    # "options":Landroid/os/Bundle;
    .end local v5    # "res":I
    .end local v6    # "effects":I
    .restart local p2    # "effects":I
    :pswitch_180
    move-object v3, v6

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    .line 1065
    .local v1, "wc":Lcom/android/server/wm/WindowContainer;
    if-eqz v1, :cond_191

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v2

    if-nez v2, :cond_192

    :cond_191
    goto :goto_1fb

    .line 1069
    :cond_192
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 1070
    .local v2, "task":Lcom/android/server/wm/Task;
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v4

    .line 1071
    .local v4, "clearRoot":Z
    if-eqz v2, :cond_1e6

    .line 1073
    iget-boolean v0, v2, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    if-eqz v0, :cond_1cf

    .line 1076
    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    if-nez v0, :cond_1a8

    if-eqz v4, :cond_1a9

    :cond_1a8
    goto :goto_1c0

    .line 1077
    :cond_1a9
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot set non-adjacent task as adjacent flag root: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1081
    :goto_1c0
    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    if-eqz v4, :cond_1c9

    move-object/from16 v5, v16

    goto :goto_1ca

    :cond_1c9
    move-object v5, v2

    :goto_1ca
    invoke-virtual {v0, v5}, Lcom/android/server/wm/TaskDisplayArea;->setLaunchAdjacentFlagRootTask(Lcom/android/server/wm/Task;)V

    .line 1082
    goto/16 :goto_34e

    .line 1074
    :cond_1cf
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot set non-organized task as adjacent flag root: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1072
    :cond_1e6
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1066
    .end local v2    # "task":Lcom/android/server/wm/Task;
    .end local v4    # "clearRoot":Z
    :goto_1fb
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempt to set launch adjacent to a detached container: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1067
    goto/16 :goto_34e

    .line 1112
    .end local v1    # "wc":Lcom/android/server/wm/WindowContainer;
    :pswitch_211
    move-object v3, v6

    iget-object v0, v7, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mAmInternal:Landroid/app/ActivityManagerInternal;

    const-string v1, "android.permission.START_TASKS_FROM_RECENTS"

    const-string v2, "launchTask HierarchyOp"

    invoke-virtual {v0, v1, v2}, Landroid/app/ActivityManagerInternal;->enforceCallingPermission(Ljava/lang/String;Ljava/lang/String;)V

    .line 1114
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getLaunchOptions()Landroid/os/Bundle;

    move-result-object v0

    .line 1115
    .restart local v0    # "launchOpts":Landroid/os/Bundle;
    const-string v1, "android:transaction.hop.taskId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v2

    .line 1117
    .local v2, "taskId":I
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 1118
    iget v1, v12, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mPid:I

    iget v4, v12, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mUid:I

    .line 1119
    invoke-static {v0, v1, v4}, Lcom/android/server/wm/SafeActivityOptions;->fromBundle(Landroid/os/Bundle;II)Lcom/android/server/wm/SafeActivityOptions;

    move-result-object v1

    .line 1120
    .local v1, "safeOptions":Lcom/android/server/wm/SafeActivityOptions;
    new-instance v4, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda0;

    invoke-direct {v4, v7, v12, v2, v1}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;ILcom/android/server/wm/SafeActivityOptions;)V

    invoke-direct {v7, v4}, Lcom/android/server/wm/WindowOrganizerController;->waitAsyncStart(Ljava/util/function/IntSupplier;)I

    .line 1122
    goto/16 :goto_34e

    .line 1085
    .end local v0    # "launchOpts":Landroid/os/Bundle;
    .end local v1    # "safeOptions":Lcom/android/server/wm/SafeActivityOptions;
    .end local v2    # "taskId":I
    :pswitch_23c
    move-object v3, v6

    invoke-direct/range {p0 .. p1}, Lcom/android/server/wm/WindowOrganizerController;->setAdjacentRootsHierarchyOp(Landroid/window/WindowContainerTransaction$HierarchyOp;)I

    move-result v0

    or-int v0, p2, v0

    .line 1086
    .end local p2    # "effects":I
    .local v0, "effects":I
    goto/16 :goto_350

    .line 1046
    .end local v0    # "effects":I
    .restart local p2    # "effects":I
    :pswitch_245
    move-object v3, v6

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    .line 1047
    .local v1, "wc":Lcom/android/server/wm/WindowContainer;
    if-eqz v1, :cond_256

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v2

    if-nez v2, :cond_257

    :cond_256
    goto :goto_2a0

    .line 1051
    :cond_257
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 1052
    .local v2, "task":Lcom/android/server/wm/Task;
    if-eqz v2, :cond_28b

    .line 1054
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->getTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    if-eqz v0, :cond_274

    .line 1058
    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 1059
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getWindowingModes()[I

    move-result-object v4

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getActivityTypes()[I

    move-result-object v5

    .line 1058
    invoke-virtual {v0, v2, v4, v5}, Lcom/android/server/wm/TaskDisplayArea;->setLaunchRootTask(Lcom/android/server/wm/Task;[I[I)V

    .line 1061
    goto/16 :goto_34e

    .line 1055
    :cond_274
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot set a task without display area as launch root: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1053
    :cond_28b
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 1048
    .end local v2    # "task":Lcom/android/server/wm/Task;
    :goto_2a0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempt to set launch root to a detached container: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1049
    goto/16 :goto_34e

    .line 1093
    .end local v1    # "wc":Lcom/android/server/wm/WindowContainer;
    :pswitch_2b6
    move-object v3, v6

    invoke-direct {v7, v8, v10, v9, v11}, Lcom/android/server/wm/WindowOrganizerController;->reparentChildrenTasksHierarchyOp(Landroid/window/WindowContainerTransaction$HierarchyOp;Lcom/android/server/wm/Transition;IZ)I

    move-result v0

    or-int v0, p2, v0

    .line 1095
    .end local p2    # "effects":I
    .restart local v0    # "effects":I
    goto/16 :goto_350

    .line 1126
    .end local v0    # "effects":I
    .restart local p2    # "effects":I
    :pswitch_2bf
    move-object v3, v6

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    .line 1127
    .local v0, "wc":Lcom/android/server/wm/WindowContainer;
    if-eqz v0, :cond_2d0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v4

    if-nez v4, :cond_2d1

    :cond_2d0
    goto :goto_339

    .line 1133
    :cond_2d1
    if-eqz v11, :cond_2eb

    if-nez v14, :cond_2eb

    .line 1134
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1136
    goto :goto_34e

    .line 1138
    :cond_2eb
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    invoke-direct {v7, v1, v2, v11}, Lcom/android/server/wm/WindowOrganizerController;->isLockTaskModeViolation(Lcom/android/server/wm/WindowContainer;Lcom/android/server/wm/Task;Z)Z

    move-result v1

    if-eqz v1, :cond_2fa

    .line 1139
    goto :goto_34e

    .line 1141
    :cond_2fa
    if-ltz v9, :cond_2ff

    .line 1142
    invoke-virtual {v7, v9, v0}, Lcom/android/server/wm/WindowOrganizerController;->addToSyncSet(ILcom/android/server/wm/WindowContainer;)V

    .line 1144
    :cond_2ff
    if-eqz v10, :cond_331

    .line 1145
    invoke-virtual {v10, v0}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1146
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->isReparent()Z

    move-result v1

    if-eqz v1, :cond_331

    .line 1147
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    if-eqz v1, :cond_317

    .line 1150
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    invoke-virtual {v10, v1}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1152
    :cond_317
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getNewParent()Landroid/os/IBinder;

    move-result-object v1

    if-eqz v1, :cond_331

    .line 1153
    nop

    .line 1154
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getNewParent()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    .line 1155
    .local v1, "parentWc":Lcom/android/server/wm/WindowContainer;
    if-nez v1, :cond_32e

    .line 1156
    const-string v2, "Can\'t resolve parent window from token"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1157
    goto :goto_34e

    .line 1159
    :cond_32e
    invoke-virtual {v10, v1}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1163
    .end local v1    # "parentWc":Lcom/android/server/wm/WindowContainer;
    :cond_331
    invoke-direct {v7, v0, v8}, Lcom/android/server/wm/WindowOrganizerController;->sanitizeAndApplyHierarchyOp(Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$HierarchyOp;)I

    move-result v1

    or-int v1, p2, v1

    .line 1164
    .end local p2    # "effects":I
    .local v1, "effects":I
    move v0, v1

    goto :goto_350

    .line 1128
    .end local v1    # "effects":I
    .restart local p2    # "effects":I
    :goto_339
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Attempt to operate on detached container: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1129
    nop

    .line 1222
    .end local v0    # "wc":Lcom/android/server/wm/WindowContainer;
    :cond_34e
    :goto_34e
    move/from16 v0, p2

    .end local p2    # "effects":I
    .local v0, "effects":I
    :goto_350
    const-string v1, "Attempt to operate on unknown or detached container: "

    packed-switch v14, :pswitch_data_59c

    :pswitch_355
    goto/16 :goto_573

    .line 1352
    :pswitch_357
    if-nez v10, :cond_360

    .line 1353
    const-string v1, "No transition to set animation delegate on"

    invoke-static {v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1354
    goto/16 :goto_573

    .line 1356
    :cond_360
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getInsetsFrameOwner()Landroid/os/IBinder;

    move-result-object v1

    .line 1357
    .local v1, "appThread":Landroid/os/IBinder;
    if-nez v1, :cond_36d

    .line 1358
    const-string v2, "No appThread provided to SET_ANIMATION_DELEGATE"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1359
    goto/16 :goto_573

    .line 1361
    :cond_36d
    invoke-static {v1}, Landroid/app/IApplicationThread$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/IApplicationThread;

    move-result-object v2

    iput-object v2, v10, Lcom/android/server/wm/Transition;->mRemoteDelegate:Landroid/app/IApplicationThread;

    goto/16 :goto_573

    .line 1243
    .end local v1    # "appThread":Landroid/os/IBinder;
    :pswitch_375
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    .line 1244
    .local v1, "container":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 1245
    .local v2, "pipTask":Lcom/android/server/wm/Task;
    if-nez v2, :cond_385

    .line 1246
    goto/16 :goto_573

    .line 1248
    :cond_385
    new-instance v3, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v2, v3}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v3

    .line 1251
    .local v3, "pipActivity":Lcom/android/server/wm/ActivityRecord;
    sget-object v4, Lcom/android/server/wm/ActivityRecord$State;->RESUMED:Lcom/android/server/wm/ActivityRecord$State;

    invoke-virtual {v3, v4}, Lcom/android/server/wm/ActivityRecord;->isState(Lcom/android/server/wm/ActivityRecord$State;)Z

    move-result v4

    if-eqz v4, :cond_39e

    .line 1257
    iget-object v4, v3, Lcom/android/server/wm/ActivityRecord;->pictureInPictureArgs:Landroid/app/PictureInPictureParams;

    .line 1258
    invoke-virtual {v4}, Landroid/app/PictureInPictureParams;->isAutoEnterEnabled()Z

    move-result v4

    iput-boolean v4, v3, Lcom/android/server/wm/ActivityRecord;->mAutoEnteringPip:Z

    .line 1260
    :cond_39e
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    .line 1261
    .local v4, "entryBounds":Landroid/graphics/Rect;
    iget-object v5, v7, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v5, v5, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    const-string v19, "moveActivityToPinnedRootTask"

    const/16 v20, 0x0

    const/16 v18, 0x0

    move-object/from16 v16, v5

    move-object/from16 v17, v3

    move-object/from16 v21, v4

    invoke-virtual/range {v16 .. v21}, Lcom/android/server/wm/RootWindowContainer;->moveActivityToPinnedRootTask(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/ActivityRecord;Ljava/lang/String;Lcom/android/server/wm/Transition;Landroid/graphics/Rect;)V

    .line 1265
    sget-object v5, Lcom/android/server/wm/ActivityRecord$State;->PAUSING:Lcom/android/server/wm/ActivityRecord$State;

    invoke-virtual {v3, v5}, Lcom/android/server/wm/ActivityRecord;->isState(Lcom/android/server/wm/ActivityRecord$State;)Z

    move-result v5

    if-eqz v5, :cond_3d2

    iget-boolean v5, v3, Lcom/android/server/wm/ActivityRecord;->mPauseSchedulePendingForPip:Z

    if-eqz v5, :cond_3d2

    .line 1271
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v16

    const/16 v20, 0x1

    const-string v21, "auto-pip"

    const/16 v18, 0x0

    const/16 v19, 0x0

    move-object/from16 v17, v3

    invoke-virtual/range {v16 .. v21}, Lcom/android/server/wm/TaskFragment;->schedulePauseActivity(Lcom/android/server/wm/ActivityRecord;ZZZLjava/lang/String;)V

    .line 1276
    :cond_3d2
    iput-boolean v15, v3, Lcom/android/server/wm/ActivityRecord;->mAutoEnteringPip:Z

    .line 1278
    or-int/lit8 v0, v0, 0x2

    .line 1279
    goto/16 :goto_573

    .line 1333
    .end local v1    # "container":Lcom/android/server/wm/WindowContainer;
    .end local v2    # "pipTask":Lcom/android/server/wm/Task;
    .end local v3    # "pipActivity":Lcom/android/server/wm/ActivityRecord;
    .end local v4    # "entryBounds":Landroid/graphics/Rect;
    :pswitch_3d8
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v2

    .line 1334
    .local v2, "container":Lcom/android/server/wm/WindowContainer;
    if-eqz v2, :cond_3e6

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v16

    :cond_3e6
    move-object/from16 v4, v16

    .line 1335
    .local v4, "task":Lcom/android/server/wm/Task;
    if-eqz v4, :cond_3f0

    invoke-virtual {v4}, Lcom/android/server/wm/TaskFragment;->isAttached()Z

    move-result v5

    if-nez v5, :cond_3f1

    :cond_3f0
    goto :goto_432

    .line 1340
    :cond_3f1
    iget-boolean v1, v4, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    if-eqz v1, :cond_41b

    .line 1344
    invoke-virtual {v4}, Lcom/android/server/wm/Task;->isRootTask()Z

    move-result v1

    if-eqz v1, :cond_404

    .line 1348
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->isReparentLeafTaskIfRelaunch()Z

    move-result v1

    invoke-virtual {v4, v1}, Lcom/android/server/wm/Task;->setReparentLeafTaskIfRelaunch(Z)V

    .line 1349
    goto/16 :goto_573

    .line 1345
    :cond_404
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot set reparent leaf task flag on non-root task : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1341
    :cond_41b
    new-instance v1, Ljava/lang/UnsupportedOperationException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot set reparent leaf task flag on non-organized task : "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 1336
    :goto_432
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1338
    goto/16 :goto_573

    .line 1317
    .end local v2    # "container":Lcom/android/server/wm/WindowContainer;
    .end local v4    # "task":Lcom/android/server/wm/Task;
    :pswitch_446
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v2

    .line 1318
    .restart local v2    # "container":Lcom/android/server/wm/WindowContainer;
    if-eqz v2, :cond_456

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v4

    if-nez v4, :cond_457

    :cond_456
    goto :goto_484

    .line 1323
    :cond_457
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v1

    if-nez v1, :cond_479

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asDisplayArea()Lcom/android/server/wm/DisplayArea;

    move-result-object v1

    if-nez v1, :cond_479

    .line 1324
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot set always-on-top on non-task or non-display area: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1326
    goto/16 :goto_573

    .line 1328
    :cond_479
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->isAlwaysOnTop()Z

    move-result v1

    invoke-virtual {v2, v1}, Lcom/android/server/wm/ConfigurationContainer;->setAlwaysOnTop(Z)V

    .line 1329
    or-int/lit8 v0, v0, 0x2

    .line 1330
    goto/16 :goto_573

    .line 1319
    :goto_484
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1321
    goto/16 :goto_573

    .line 1306
    .end local v2    # "container":Lcom/android/server/wm/WindowContainer;
    :pswitch_498
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    .line 1307
    .restart local v1    # "container":Lcom/android/server/wm/WindowContainer;
    if-nez v1, :cond_4b8

    .line 1308
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Attempt to remove local insets source provider from unknown: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1310
    goto/16 :goto_573

    .line 1312
    :cond_4b8
    nop

    .line 1313
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getInsetsFrameProvider()Landroid/view/InsetsFrameProvider;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getInsetsFrameOwner()Landroid/os/IBinder;

    move-result-object v3

    .line 1312
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wm/WindowContainer;->removeLocalInsetsFrameProvider(Landroid/view/InsetsFrameProvider;Landroid/os/IBinder;)V

    .line 1314
    goto/16 :goto_573

    .line 1295
    .end local v1    # "container":Lcom/android/server/wm/WindowContainer;
    :pswitch_4c6
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    .line 1296
    .restart local v1    # "container":Lcom/android/server/wm/WindowContainer;
    if-nez v1, :cond_4e6

    .line 1297
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Attempt to add local insets source provider on unknown: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    goto/16 :goto_573

    .line 1301
    :cond_4e6
    nop

    .line 1302
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getInsetsFrameProvider()Landroid/view/InsetsFrameProvider;

    move-result-object v2

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getInsetsFrameOwner()Landroid/os/IBinder;

    move-result-object v3

    .line 1301
    invoke-virtual {v1, v2, v3}, Lcom/android/server/wm/WindowContainer;->addLocalInsetsFrameProvider(Landroid/view/InsetsFrameProvider;Landroid/os/IBinder;)V

    .line 1303
    goto/16 :goto_573

    .line 1282
    .end local v1    # "container":Lcom/android/server/wm/WindowContainer;
    :pswitch_4f4
    if-nez v13, :cond_4f8

    goto/16 :goto_573

    .line 1283
    :cond_4f8
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    .line 1284
    .restart local v1    # "container":Lcom/android/server/wm/WindowContainer;
    if-nez v1, :cond_504

    goto/16 :goto_573

    .line 1285
    :cond_504
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    if-eqz v2, :cond_513

    .line 1286
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asActivityRecord()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    goto :goto_517

    :cond_513
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 1287
    .local v2, "thisTask":Lcom/android/server/wm/Task;
    :goto_517
    if-nez v2, :cond_51a

    goto :goto_573

    .line 1288
    :cond_51a
    invoke-virtual {v13, v1}, Lcom/android/server/wm/Transition;->getTransientLaunchRestoreTarget(Lcom/android/server/wm/WindowContainer;)Lcom/android/server/wm/Task;

    move-result-object v3

    .line 1289
    .local v3, "restoreAt":Lcom/android/server/wm/Task;
    if-nez v3, :cond_521

    goto :goto_573

    .line 1290
    :cond_521
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->getTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v4

    .line 1291
    .local v4, "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v5

    invoke-virtual {v4, v5, v3}, Lcom/android/server/wm/TaskDisplayArea;->moveRootTaskBehindRootTask(Lcom/android/server/wm/Task;Lcom/android/server/wm/Task;)V

    .line 1292
    goto :goto_573

    .line 1224
    .end local v1    # "container":Lcom/android/server/wm/WindowContainer;
    .end local v2    # "thisTask":Lcom/android/server/wm/Task;
    .end local v3    # "restoreAt":Lcom/android/server/wm/Task;
    .end local v4    # "taskDisplayArea":Lcom/android/server/wm/TaskDisplayArea;
    :pswitch_52d
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getLaunchOptions()Landroid/os/Bundle;

    move-result-object v1

    .line 1225
    .local v1, "launchOpts":Landroid/os/Bundle;
    const-string v2, "android:transaction.hop.shortcut_calling_package"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1227
    .local v3, "callingPackage":Ljava/lang/String;
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    .line 1230
    const-class v2, Lcom/android/server/pm/LauncherAppsService$LauncherAppsServiceInternal;

    invoke-static {v2}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/pm/LauncherAppsService$LauncherAppsServiceInternal;

    .line 1233
    .local v2, "launcherApps":Lcom/android/server/pm/LauncherAppsService$LauncherAppsServiceInternal;
    iget v4, v12, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mUid:I

    iget v5, v12, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mPid:I

    .line 1234
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v19

    .line 1235
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object v21

    .line 1236
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getShortcutInfo()Landroid/content/pm/ShortcutInfo;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/pm/ShortcutInfo;->getUserId()I

    move-result v24

    .line 1233
    const/16 v20, 0x0

    const/16 v22, 0x0

    move-object v15, v2

    move/from16 v16, v4

    move/from16 v17, v5

    move-object/from16 v18, v3

    move-object/from16 v23, v1

    invoke-virtual/range {v15 .. v24}, Lcom/android/server/pm/LauncherAppsService$LauncherAppsServiceInternal;->startShortcut(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/Rect;Landroid/os/Bundle;I)Z

    move-result v4

    .line 1237
    .local v4, "success":Z
    if-eqz v4, :cond_573

    .line 1238
    or-int/lit8 v0, v0, 0x2

    .line 1364
    .end local v1    # "launchOpts":Landroid/os/Bundle;
    .end local v2    # "launcherApps":Lcom/android/server/pm/LauncherAppsService$LauncherAppsServiceInternal;
    .end local v3    # "callingPackage":Ljava/lang/String;
    .end local v4    # "success":Z
    :cond_573
    :goto_573
    return v0

    :pswitch_data_574
    .packed-switch 0x0
        :pswitch_2bf
        :pswitch_2bf
        :pswitch_2b6
        :pswitch_245
        :pswitch_23c
        :pswitch_211
        :pswitch_180
        :pswitch_fd
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_20
        :pswitch_98
        :pswitch_61
        :pswitch_55
        :pswitch_20
        :pswitch_3b
    .end packed-switch

    :pswitch_data_59c
    .packed-switch 0x8
        :pswitch_52d
        :pswitch_4f4
        :pswitch_4c6
        :pswitch_498
        :pswitch_446
        :pswitch_355
        :pswitch_355
        :pswitch_355
        :pswitch_3d8
        :pswitch_355
        :pswitch_375
        :pswitch_357
    .end packed-switch
.end method

.method private applyTaskChanges(Lcom/android/server/wm/Task;Landroid/window/WindowContainerTransaction$Change;)I
    .registers 11
    .param p1, "tr"    # Lcom/android/server/wm/Task;
    .param p2, "c"    # Landroid/window/WindowContainerTransaction$Change;

    .line 850
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getBoundsChangeTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    .line 853
    .local v0, "t":Landroid/view/SurfaceControl$Transaction;
    if-eqz v0, :cond_9

    .line 854
    invoke-virtual {p1, v0}, Lcom/android/server/wm/Task;->setMainWindowSizeChangeTransaction(Landroid/view/SurfaceControl$Transaction;)V

    .line 857
    :cond_9
    invoke-direct {p0, p1, p2}, Lcom/android/server/wm/WindowOrganizerController;->applyChanges(Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$Change;)I

    move-result v1

    .line 858
    .local v1, "effects":I
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v2

    and-int/lit8 v2, v2, 0x8

    const/4 v3, 0x2

    if-eqz v2, :cond_22

    .line 859
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getHidden()Z

    move-result v2

    invoke-virtual {p1, v3, v2}, Lcom/android/server/wm/Task;->setForceHidden(IZ)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 860
    or-int/lit8 v1, v1, 0x2

    .line 864
    :cond_22
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v2

    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_36

    .line 865
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getForceTranslucent()Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/server/wm/TaskFragment;->setForceTranslucent(Z)Z

    move-result v2

    if-eqz v2, :cond_36

    .line 866
    or-int/lit8 v1, v1, 0x2

    .line 870
    :cond_36
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v2

    and-int/lit16 v2, v2, 0x100

    if-eqz v2, :cond_45

    .line 871
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getDragResizing()Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/server/wm/Task;->setDragResizing(Z)V

    .line 874
    :cond_45
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getActivityWindowingMode()I

    move-result v2

    .line 875
    .local v2, "childWindowingMode":I
    invoke-static {}, Lcom/android/server/wm/ActivityTaskManagerService;->isPip2ExperimentEnabled()Z

    move-result v4

    if-nez v4, :cond_82

    .line 876
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v4

    if-ne v4, v3, :cond_82

    if-eq v2, v3, :cond_59

    if-nez v2, :cond_82

    .line 881
    :cond_59
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Task and activity windowing modes match, so remove any timeout abort PiP callbacks scheduled if needed; task_win_mode="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 883
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ", activity_win_mode="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 881
    const-string v5, "WindowOrganizerController"

    invoke-static {v5, v4}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 884
    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v4}, Lcom/android/server/wm/RootWindowContainer;->removeAllMaybeAbortPipEnterRunnable()V

    .line 886
    :cond_82
    const/4 v4, -0x1

    if-le v2, v4, :cond_8d

    .line 887
    new-instance v4, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda4;

    invoke-direct {v4, v2}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda4;-><init>(I)V

    invoke-virtual {p1, v4}, Lcom/android/server/wm/WindowContainer;->forAllActivities(Ljava/util/function/Consumer;)V

    .line 890
    :cond_8d
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getEnterPipBounds()Landroid/graphics/Rect;

    move-result-object v4

    .line 891
    .local v4, "enterPipBounds":Landroid/graphics/Rect;
    if-eqz v4, :cond_9a

    .line 892
    iget-object v5, p1, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v5, v5, Lcom/android/server/wm/DisplayContent;->mPinnedTaskController:Lcom/android/server/wm/PinnedTaskController;

    invoke-virtual {v5, v4}, Lcom/android/server/wm/PinnedTaskController;->setEnterPipBounds(Landroid/graphics/Rect;)V

    .line 895
    :cond_9a
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getWindowingMode()I

    move-result v5

    if-ne v5, v3, :cond_c5

    .line 896
    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->inPinnedWindowingMode()Z

    move-result v3

    if-nez v3, :cond_c5

    .line 897
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v3

    .line 898
    .local v3, "activity":Lcom/android/server/wm/ActivityRecord;
    if-eqz v3, :cond_c5

    .line 899
    iget-boolean v5, v3, Lcom/android/server/wm/ActivityRecord;->supportsEnterPipOnTaskSwitch:Z

    .line 903
    .local v5, "lastSupportsEnterPipOnTaskSwitch":Z
    const/4 v6, 0x1

    iput-boolean v6, v3, Lcom/android/server/wm/ActivityRecord;->supportsEnterPipOnTaskSwitch:Z

    .line 904
    const-string v7, "applyTaskChanges"

    invoke-virtual {v3, v7, v6}, Lcom/android/server/wm/ActivityRecord;->checkEnterPictureInPictureState(Ljava/lang/String;Z)Z

    move-result v6

    .line 906
    .local v6, "canEnterPip":Z
    if-eqz v6, :cond_c1

    .line 907
    iget-object v7, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v7, v7, Lcom/android/server/wm/ActivityTaskManagerService;->mActivityClientController:Lcom/android/server/wm/ActivityClientController;

    .line 908
    invoke-virtual {v7, v3}, Lcom/android/server/wm/ActivityClientController;->requestPictureInPictureMode(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v6

    .line 910
    :cond_c1
    if-nez v6, :cond_c5

    .line 912
    iput-boolean v5, v3, Lcom/android/server/wm/ActivityRecord;->supportsEnterPipOnTaskSwitch:Z

    .line 917
    .end local v3    # "activity":Lcom/android/server/wm/ActivityRecord;
    .end local v5    # "lastSupportsEnterPipOnTaskSwitch":Z
    .end local v6    # "canEnterPip":Z
    :cond_c5
    return v1
.end method

.method private applyTaskFragmentChanges(Lcom/android/server/wm/TaskFragment;Landroid/window/WindowContainerTransaction$Change;Landroid/os/IBinder;)I
    .registers 9
    .param p1, "taskFragment"    # Lcom/android/server/wm/TaskFragment;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "c"    # Landroid/window/WindowContainerTransaction$Change;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 946
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->isEmbeddedTaskFragmentInPip()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 948
    const/4 v0, 0x0

    return v0

    .line 951
    :cond_8
    const/4 v0, 0x0

    .line 955
    .local v0, "effects":I
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mTmpBounds0:Landroid/graphics/Rect;

    invoke-virtual {p1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 956
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mTmpBounds1:Landroid/graphics/Rect;

    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getRelativeEmbeddedBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 957
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->deferOrganizedTaskFragmentSurfaceUpdate()V

    .line 958
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getRelativeBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 959
    .local v1, "relBounds":Landroid/graphics/Rect;
    if-eqz v1, :cond_3f

    .line 961
    invoke-direct {p0, p1, v1, p3}, Lcom/android/server/wm/WindowOrganizerController;->adjustTaskFragmentRelativeBoundsForMinDimensionsIfNeeded(Lcom/android/server/wm/TaskFragment;Landroid/graphics/Rect;Landroid/os/IBinder;)V

    .line 967
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 969
    .local v2, "parentBounds":Landroid/graphics/Rect;
    invoke-virtual {p1, v1, v2}, Lcom/android/server/wm/TaskFragment;->translateRelativeBoundsToAbsoluteBounds(Landroid/graphics/Rect;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v3

    .line 971
    .local v3, "absBounds":Landroid/graphics/Rect;
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget-object v4, v4, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v4, v3}, Landroid/app/WindowConfiguration;->setBounds(Landroid/graphics/Rect;)V

    .line 972
    invoke-virtual {p1, v1}, Lcom/android/server/wm/TaskFragment;->setRelativeEmbeddedBounds(Landroid/graphics/Rect;)V

    .line 974
    .end local v2    # "parentBounds":Landroid/graphics/Rect;
    .end local v3    # "absBounds":Landroid/graphics/Rect;
    :cond_3f
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v2

    and-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_55

    .line 975
    nop

    .line 976
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getHidden()Z

    move-result v2

    .line 975
    const/4 v3, 0x4

    invoke-virtual {p1, v3, v2}, Lcom/android/server/wm/TaskFragment;->setForceHidden(IZ)Z

    move-result v2

    if-eqz v2, :cond_55

    .line 977
    or-int/lit8 v0, v0, 0x2

    .line 980
    :cond_55
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v2

    and-int/lit16 v2, v2, 0x80

    if-eqz v2, :cond_69

    .line 981
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$Change;->getForceTranslucent()Z

    move-result v2

    invoke-virtual {p1, v2}, Lcom/android/server/wm/TaskFragment;->setForceTranslucent(Z)Z

    move-result v2

    if-eqz v2, :cond_69

    .line 982
    or-int/lit8 v0, v0, 0x2

    .line 986
    :cond_69
    invoke-direct {p0, p1, p2}, Lcom/android/server/wm/WindowOrganizerController;->applyChanges(Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$Change;)I

    move-result v2

    or-int/2addr v0, v2

    .line 988
    iget-object v2, p0, Lcom/android/server/wm/WindowOrganizerController;->mTmpBounds0:Landroid/graphics/Rect;

    iget-object v3, p0, Lcom/android/server/wm/WindowOrganizerController;->mTmpBounds1:Landroid/graphics/Rect;

    invoke-virtual {p1, v2, v3}, Lcom/android/server/wm/TaskFragment;->shouldStartChangeTransition(Landroid/graphics/Rect;Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_7d

    .line 989
    iget-object v2, p0, Lcom/android/server/wm/WindowOrganizerController;->mTmpBounds0:Landroid/graphics/Rect;

    invoke-virtual {p1, v2}, Lcom/android/server/wm/WindowContainer;->initializeChangeTransition(Landroid/graphics/Rect;)V

    .line 991
    :cond_7d
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->continueOrganizedTaskFragmentSurfaceUpdate()V

    .line 992
    return v0
.end method

.method private applyTaskFragmentOperation(Landroid/window/WindowContainerTransaction$HierarchyOp;Lcom/android/server/wm/Transition;ZLcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)I
    .registers 29
    .param p1, "hop"    # Landroid/window/WindowContainerTransaction$HierarchyOp;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "isInLockTaskMode"    # Z
    .param p4, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "organizer"    # Landroid/window/ITaskFragmentOrganizer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1375
    move-object/from16 v8, p0

    move-object/from16 v9, p2

    move-object/from16 v10, p4

    move-object/from16 v11, p5

    move-object/from16 v12, p6

    move-object/from16 v13, p1

    invoke-direct {v8, v13, v11, v12}, Lcom/android/server/wm/WindowOrganizerController;->validateTaskFragmentOperation(Landroid/window/WindowContainerTransaction$HierarchyOp;Landroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 1376
    return v1

    .line 1378
    :cond_14
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v14

    .line 1379
    .local v14, "fragmentToken":Landroid/os/IBinder;
    iget-object v0, v8, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    invoke-virtual {v0, v14}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v15, v0

    check-cast v15, Lcom/android/server/wm/TaskFragment;

    .line 1380
    .local v15, "taskFragment":Lcom/android/server/wm/TaskFragment;
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getTaskFragmentOperation()Landroid/window/TaskFragmentOperation;

    move-result-object v16

    .line 1381
    .local v16, "operation":Landroid/window/TaskFragmentOperation;
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getOpType()I

    move-result v17

    .line 1383
    .local v17, "opType":I
    const/16 v18, 0x0

    .line 1384
    .local v18, "effects":I
    const-string v0, "WindowOrganizerController"

    const/4 v2, 0x1

    const/4 v3, 0x0

    packed-switch v17, :pswitch_data_36a

    :pswitch_32
    goto/16 :goto_368

    .line 1685
    :pswitch_34
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getBooleanValue()Z

    move-result v0

    .line 1686
    .local v0, "pinned":Z
    invoke-virtual {v15, v0}, Lcom/android/server/wm/TaskFragment;->setPinned(Z)V

    .line 1687
    goto/16 :goto_368

    .line 1658
    .end local v0    # "pinned":Z
    :pswitch_3d
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingInteractiveDividerFlag()Z

    move-result v0

    if-eqz v0, :cond_368

    .line 1659
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 1660
    .local v0, "task":Lcom/android/server/wm/Task;
    if-nez v0, :cond_4b

    .line 1661
    goto/16 :goto_368

    .line 1663
    :cond_4b
    nop

    .line 1664
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getSurfaceTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    .line 1665
    .local v1, "clientTransaction":Landroid/view/SurfaceControl$Transaction;
    if-eqz v1, :cond_59

    .line 1669
    iget v2, v10, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mPid:I

    iget v3, v10, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mUid:I

    invoke-virtual {v1, v2, v3}, Landroid/view/SurfaceControl$Transaction;->sanitize(II)V

    .line 1672
    :cond_59
    nop

    .line 1674
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getBooleanValue()Z

    move-result v2

    .line 1672
    invoke-virtual {v0, v15, v2, v1}, Lcom/android/server/wm/Task;->requestDecorSurfaceBoosted(Lcom/android/server/wm/TaskFragment;ZLandroid/view/SurfaceControl$Transaction;)V

    .line 1680
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda17;

    invoke-direct {v2, v0}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wm/Task;)V

    invoke-static {v9, v2}, Lcom/android/server/wm/WindowOrganizerController;->runAfterTransition(Lcom/android/server/wm/Transition;Ljava/lang/Runnable;)V

    .line 1681
    .end local v0    # "task":Lcom/android/server/wm/Task;
    .end local v1    # "clientTransaction":Landroid/view/SurfaceControl$Transaction;
    goto/16 :goto_368

    .line 1654
    :pswitch_6e
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getBooleanValue()Z

    move-result v0

    invoke-virtual {v15, v0}, Lcom/android/server/wm/TaskFragment;->setMoveToBottomIfClearWhenLaunch(Z)V

    .line 1655
    goto/16 :goto_368

    .line 1648
    :pswitch_77
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getBooleanValue()Z

    move-result v0

    .line 1649
    .local v0, "dimOnTask":Z
    if-eqz v0, :cond_7f

    move v1, v2

    goto :goto_80

    .line 1650
    :cond_7f
    nop

    .line 1649
    :goto_80
    invoke-virtual {v15, v1}, Lcom/android/server/wm/TaskFragment;->setEmbeddedDimArea(I)V

    .line 1651
    goto/16 :goto_368

    .line 1640
    .end local v0    # "dimOnTask":Z
    :pswitch_85
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 1641
    .local v0, "task":Lcom/android/server/wm/Task;
    if-nez v0, :cond_8d

    .line 1642
    goto/16 :goto_368

    .line 1644
    :cond_8d
    invoke-virtual {v0}, Lcom/android/server/wm/Task;->removeDecorSurface()V

    .line 1645
    goto/16 :goto_368

    .line 1620
    .end local v0    # "task":Lcom/android/server/wm/Task;
    :pswitch_92
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 1621
    .restart local v0    # "task":Lcom/android/server/wm/Task;
    if-nez v0, :cond_9a

    .line 1622
    goto/16 :goto_368

    .line 1627
    :cond_9a
    if-eqz v9, :cond_ab

    .line 1628
    iget-object v3, v9, Lcom/android/server/wm/Transition;->mParticipants:Landroid/util/ArraySet;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda16;

    invoke-direct {v4, v3}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda16;-><init>(Landroid/util/ArraySet;)V

    invoke-virtual {v0, v4}, Lcom/android/server/wm/TaskFragment;->getTaskFragment(Ljava/util/function/Predicate;)Lcom/android/server/wm/TaskFragment;

    move-result-object v3

    goto :goto_ac

    .line 1629
    :cond_ab
    nop

    :goto_ac
    nop

    .line 1631
    .local v3, "syncTaskFragment":Lcom/android/server/wm/TaskFragment;
    if-eqz v3, :cond_bb

    .line 1632
    invoke-virtual {v0, v15, v1}, Lcom/android/server/wm/Task;->moveOrCreateDecorSurfaceFor(Lcom/android/server/wm/TaskFragment;Z)V

    .line 1633
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->getSyncTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/wm/Task;->setDecorSurfaceVisible(Landroid/view/SurfaceControl$Transaction;)V

    goto/16 :goto_368

    .line 1635
    :cond_bb
    invoke-virtual {v0, v15, v2}, Lcom/android/server/wm/Task;->moveOrCreateDecorSurfaceFor(Lcom/android/server/wm/TaskFragment;Z)V

    .line 1637
    goto/16 :goto_368

    .line 1604
    .end local v0    # "task":Lcom/android/server/wm/Task;
    .end local v3    # "syncTaskFragment":Lcom/android/server/wm/TaskFragment;
    :pswitch_c0
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 1605
    .restart local v0    # "task":Lcom/android/server/wm/Task;
    if-eqz v0, :cond_368

    .line 1606
    iget-object v1, v0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v1}, Lcom/android/server/wm/WindowList;->peekLast()Ljava/lang/Object;

    move-result-object v1

    if-eq v1, v15, :cond_368

    .line 1607
    iget-object v1, v0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v1, v15}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1608
    iget-object v1, v0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v1, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1609
    invoke-virtual {v15}, Lcom/android/server/wm/ConfigurationContainer;->hasChild()Z

    move-result v1

    if-nez v1, :cond_e1

    .line 1612
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->assignChildLayers()V

    .line 1614
    :cond_e1
    or-int/lit8 v18, v18, 0x2

    goto/16 :goto_368

    .line 1588
    .end local v0    # "task":Lcom/android/server/wm/Task;
    :pswitch_e5
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 1589
    .restart local v0    # "task":Lcom/android/server/wm/Task;
    if-eqz v0, :cond_368

    .line 1590
    iget-object v2, v0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v2}, Lcom/android/server/wm/WindowList;->peekFirst()Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v15, :cond_368

    .line 1591
    iget-object v2, v0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1592
    iget-object v2, v0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v2, v1, v15}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1593
    invoke-virtual {v15}, Lcom/android/server/wm/ConfigurationContainer;->hasChild()Z

    move-result v1

    if-nez v1, :cond_106

    .line 1596
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->assignChildLayers()V

    .line 1598
    :cond_106
    or-int/lit8 v18, v18, 0x2

    goto/16 :goto_368

    .line 1583
    .end local v0    # "task":Lcom/android/server/wm/Task;
    :pswitch_10a
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getBooleanValue()Z

    move-result v0

    .line 1584
    .local v0, "isolatedNav":Z
    invoke-virtual {v15, v0}, Lcom/android/server/wm/TaskFragment;->setIsolatedNav(Z)V

    .line 1585
    goto/16 :goto_368

    .line 1565
    .end local v0    # "isolatedNav":Z
    :pswitch_113
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 1566
    .local v0, "task":Lcom/android/server/wm/Task;
    if-eqz v0, :cond_368

    .line 1567
    new-instance v1, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda15;

    invoke-direct {v1}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda15;-><init>()V

    invoke-virtual {v0, v1}, Lcom/android/server/wm/TaskFragment;->getTaskFragment(Ljava/util/function/Predicate;)Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    .line 1569
    .local v1, "topTaskFragment":Lcom/android/server/wm/TaskFragment;
    if-eqz v1, :cond_141

    if-eq v1, v15, :cond_141

    .line 1570
    iget-object v2, v0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v2

    .line 1571
    .local v2, "index":I
    iget-object v3, v0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v3, v15}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1572
    iget-object v3, v0, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v3, v2, v15}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    .line 1573
    invoke-virtual {v15}, Lcom/android/server/wm/ConfigurationContainer;->hasChild()Z

    move-result v3

    if-nez v3, :cond_13f

    .line 1575
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->assignChildLayers()V

    .line 1577
    :cond_13f
    or-int/lit8 v18, v18, 0x2

    .line 1579
    .end local v1    # "topTaskFragment":Lcom/android/server/wm/TaskFragment;
    .end local v2    # "index":I
    :cond_141
    goto/16 :goto_368

    .line 1553
    .end local v0    # "task":Lcom/android/server/wm/Task;
    :pswitch_143
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getAnimationParams()Landroid/window/TaskFragmentAnimationParams;

    move-result-object v6

    .line 1554
    .local v6, "animationParams":Landroid/window/TaskFragmentAnimationParams;
    if-nez v6, :cond_15e

    .line 1555
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v0, "TaskFragmentAnimationParams must be non-null"

    invoke-direct {v5, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 1557
    .local v5, "exception":Ljava/lang/Throwable;
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p5

    move-object v3, v15

    move/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1559
    goto/16 :goto_368

    .line 1561
    .end local v5    # "exception":Ljava/lang/Throwable;
    :cond_15e
    invoke-virtual {v15, v6}, Lcom/android/server/wm/TaskFragment;->setAnimationParams(Landroid/window/TaskFragmentAnimationParams;)V

    .line 1562
    goto/16 :goto_368

    .line 1545
    .end local v6    # "animationParams":Landroid/window/TaskFragmentAnimationParams;
    :pswitch_163
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getSecondaryFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    .line 1546
    .local v0, "companionFragmentToken":Landroid/os/IBinder;
    if-eqz v0, :cond_173

    .line 1547
    iget-object v1, v8, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Lcom/android/server/wm/TaskFragment;

    goto :goto_174

    .line 1548
    :cond_173
    nop

    :goto_174
    move-object v1, v3

    .line 1549
    .local v1, "companionTaskFragment":Lcom/android/server/wm/TaskFragment;
    invoke-virtual {v15, v1}, Lcom/android/server/wm/TaskFragment;->setCompanionTaskFragment(Lcom/android/server/wm/TaskFragment;)V

    .line 1550
    goto/16 :goto_368

    .line 1527
    .end local v0    # "companionFragmentToken":Landroid/os/IBinder;
    .end local v1    # "companionTaskFragment":Lcom/android/server/wm/TaskFragment;
    :pswitch_17a
    invoke-virtual {v15}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/wm/DisplayContent;->mFocusedApp:Lcom/android/server/wm/ActivityRecord;

    .line 1528
    .local v1, "curFocus":Lcom/android/server/wm/ActivityRecord;
    if-eqz v1, :cond_18f

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v2

    if-ne v2, v15, :cond_18f

    .line 1529
    const-string v2, "The requested TaskFragment already has the focus."

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1530
    goto/16 :goto_368

    .line 1532
    :cond_18f
    if-eqz v1, :cond_1a2

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v3

    if-eq v2, v3, :cond_1a2

    .line 1533
    const-string v2, "The Task of the requested TaskFragment doesn\'t have focus."

    invoke-static {v0, v2}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1534
    goto/16 :goto_368

    .line 1536
    :cond_1a2
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getTopResumedActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 1537
    .local v2, "targetFocus":Lcom/android/server/wm/ActivityRecord;
    if-nez v2, :cond_1af

    .line 1538
    const-string v3, "There is no resumed activity in the requested TaskFragment."

    invoke-static {v0, v3}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1539
    goto/16 :goto_368

    .line 1541
    :cond_1af
    invoke-virtual {v15}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/android/server/wm/DisplayContent;->setFocusedApp(Lcom/android/server/wm/ActivityRecord;)Z

    .line 1542
    goto/16 :goto_368

    .line 1506
    .end local v1    # "curFocus":Lcom/android/server/wm/ActivityRecord;
    .end local v2    # "targetFocus":Lcom/android/server/wm/ActivityRecord;
    :pswitch_1b8
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    .line 1507
    .local v0, "adjacentTaskFragment":Lcom/android/server/wm/TaskFragment;
    if-nez v0, :cond_1c0

    .line 1508
    goto/16 :goto_368

    .line 1510
    :cond_1c0
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->resetAdjacentTaskFragment()V

    .line 1511
    or-int/lit8 v18, v18, 0x2

    .line 1515
    invoke-virtual {v15}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v1

    iget-object v1, v1, Lcom/android/server/wm/DisplayContent;->mFocusedApp:Lcom/android/server/wm/ActivityRecord;

    .line 1516
    .local v1, "focusedApp":Lcom/android/server/wm/ActivityRecord;
    if-eqz v1, :cond_1d2

    .line 1517
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v2

    goto :goto_1d3

    .line 1518
    :cond_1d2
    move-object v2, v3

    :goto_1d3
    nop

    .line 1519
    .local v2, "focusedTaskFragment":Lcom/android/server/wm/TaskFragment;
    if-eq v2, v15, :cond_1d8

    if-ne v2, v0, :cond_368

    .line 1521
    :cond_1d8
    invoke-virtual {v2, v3}, Lcom/android/server/wm/TaskFragment;->shouldBeVisible(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v4

    if-nez v4, :cond_368

    .line 1522
    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v4

    invoke-virtual {v4, v3}, Lcom/android/server/wm/DisplayContent;->setFocusedApp(Lcom/android/server/wm/ActivityRecord;)Z

    goto/16 :goto_368

    .line 1478
    .end local v0    # "adjacentTaskFragment":Lcom/android/server/wm/TaskFragment;
    .end local v1    # "focusedApp":Lcom/android/server/wm/ActivityRecord;
    .end local v2    # "focusedTaskFragment":Lcom/android/server/wm/TaskFragment;
    :pswitch_1e7
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getSecondaryFragmentToken()Landroid/os/IBinder;

    move-result-object v6

    .line 1479
    .local v6, "secondaryFragmentToken":Landroid/os/IBinder;
    iget-object v0, v8, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    .line 1480
    invoke-virtual {v0, v6}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lcom/android/server/wm/TaskFragment;

    .line 1481
    .local v7, "secondaryTaskFragment":Lcom/android/server/wm/TaskFragment;
    if-nez v7, :cond_20b

    .line 1482
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v0, "SecondaryFragmentToken must be set for setAdjacentTaskFragments."

    invoke-direct {v5, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 1484
    .restart local v5    # "exception":Ljava/lang/Throwable;
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p5

    move-object v3, v15

    move/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1486
    goto/16 :goto_368

    .line 1488
    .end local v5    # "exception":Ljava/lang/Throwable;
    :cond_20b
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    if-eq v0, v7, :cond_216

    .line 1490
    invoke-virtual {v15, v7}, Lcom/android/server/wm/TaskFragment;->setAdjacentTaskFragment(Lcom/android/server/wm/TaskFragment;)V

    .line 1491
    or-int/lit8 v18, v18, 0x2

    .line 1494
    :cond_216
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getLaunchOptions()Landroid/os/Bundle;

    move-result-object v0

    .line 1496
    .local v0, "bundle":Landroid/os/Bundle;
    if-eqz v0, :cond_222

    .line 1497
    new-instance v3, Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;

    invoke-direct {v3, v0}, Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;-><init>(Landroid/os/Bundle;)V

    goto :goto_223

    .line 1498
    :cond_222
    nop

    :goto_223
    nop

    .line 1499
    .local v3, "adjacentParams":Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;
    if-eqz v3, :cond_22e

    .line 1500
    invoke-virtual {v3}, Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;->shouldDelayPrimaryLastActivityRemoval()Z

    move-result v4

    if-eqz v4, :cond_22e

    move v4, v2

    goto :goto_22f

    :cond_22e
    move v4, v1

    .line 1499
    :goto_22f
    invoke-virtual {v15, v4}, Lcom/android/server/wm/TaskFragment;->setDelayLastActivityRemoval(Z)V

    .line 1501
    if-eqz v3, :cond_23c

    .line 1502
    invoke-virtual {v3}, Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;->shouldDelaySecondaryLastActivityRemoval()Z

    move-result v4

    if-eqz v4, :cond_23c

    move v1, v2

    goto :goto_23d

    :cond_23c
    nop

    .line 1501
    :goto_23d
    invoke-virtual {v7, v1}, Lcom/android/server/wm/TaskFragment;->setDelayLastActivityRemoval(Z)V

    .line 1503
    goto/16 :goto_368

    .line 1435
    .end local v0    # "bundle":Landroid/os/Bundle;
    .end local v3    # "adjacentParams":Landroid/window/WindowContainerTransaction$TaskFragmentAdjacentParams;
    .end local v6    # "secondaryFragmentToken":Landroid/os/IBinder;
    .end local v7    # "secondaryTaskFragment":Lcom/android/server/wm/TaskFragment;
    :pswitch_242
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getActivityToken()Landroid/os/IBinder;

    move-result-object v6

    .line 1436
    .local v6, "activityToken":Landroid/os/IBinder;
    invoke-static {v6}, Lcom/android/server/wm/ActivityRecord;->forTokenLocked(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 1437
    .local v0, "activity":Lcom/android/server/wm/ActivityRecord;
    if-nez v0, :cond_254

    .line 1440
    iget-object v1, v8, Lcom/android/server/wm/WindowOrganizerController;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    .line 1441
    invoke-virtual {v1, v12, v6}, Lcom/android/server/wm/TaskFragmentOrganizerController;->getReparentActivityFromTemporaryToken(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    move-object v7, v0

    goto :goto_255

    .line 1437
    :cond_254
    move-object v7, v0

    .line 1443
    .end local v0    # "activity":Lcom/android/server/wm/ActivityRecord;
    .local v7, "activity":Lcom/android/server/wm/ActivityRecord;
    :goto_255
    if-nez v7, :cond_26c

    .line 1444
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v0, "Not allowed to operate with invalid activity."

    invoke-direct {v5, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 1446
    .restart local v5    # "exception":Ljava/lang/Throwable;
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p5

    move-object v3, v15

    move/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1448
    goto/16 :goto_368

    .line 1450
    .end local v5    # "exception":Ljava/lang/Throwable;
    :cond_26c
    invoke-virtual {v15, v7}, Lcom/android/server/wm/TaskFragment;->isAllowedToEmbedActivity(Lcom/android/server/wm/ActivityRecord;)I

    move-result v0

    if-eqz v0, :cond_287

    .line 1451
    new-instance v5, Ljava/lang/SecurityException;

    const-string v0, "The task fragment is not allowed to embed the given activity."

    invoke-direct {v5, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 1453
    .restart local v5    # "exception":Ljava/lang/Throwable;
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p5

    move-object v3, v15

    move/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1455
    goto/16 :goto_368

    .line 1457
    .end local v5    # "exception":Ljava/lang/Throwable;
    :cond_287
    invoke-virtual {v15}, Lcom/android/server/wm/TaskFragment;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    invoke-virtual {v7}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v1

    if-eq v0, v1, :cond_2a6

    .line 1458
    new-instance v5, Ljava/lang/SecurityException;

    const-string v0, "The reparented activity is not in the same Task as the target TaskFragment."

    invoke-direct {v5, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 1460
    .restart local v5    # "exception":Ljava/lang/Throwable;
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p5

    move-object v3, v15

    move/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1462
    goto/16 :goto_368

    .line 1464
    .end local v5    # "exception":Ljava/lang/Throwable;
    :cond_2a6
    if-eqz v9, :cond_2bb

    .line 1465
    invoke-virtual {v9, v7}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1466
    invoke-virtual {v7}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    if-eqz v0, :cond_2b8

    .line 1469
    invoke-virtual {v7}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    invoke-virtual {v9, v0}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1471
    :cond_2b8
    invoke-virtual {v9, v15}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1473
    :cond_2bb
    const v0, 0x7fffffff

    invoke-virtual {v7, v15, v0}, Lcom/android/server/wm/WindowContainer;->reparent(Lcom/android/server/wm/WindowContainer;I)V

    .line 1474
    or-int/lit8 v18, v18, 0x2

    .line 1475
    goto/16 :goto_368

    .line 1417
    .end local v6    # "activityToken":Landroid/os/IBinder;
    .end local v7    # "activity":Lcom/android/server/wm/ActivityRecord;
    :pswitch_2c5
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getActivityToken()Landroid/os/IBinder;

    move-result-object v19

    .line 1418
    .local v19, "callerActivityToken":Landroid/os/IBinder;
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getActivityIntent()Landroid/content/Intent;

    move-result-object v7

    .line 1419
    .local v7, "activityIntent":Landroid/content/Intent;
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getBundle()Landroid/os/Bundle;

    move-result-object v6

    .line 1420
    .local v6, "activityOptions":Landroid/os/Bundle;
    iget v0, v10, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mPid:I

    iget v1, v10, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mUid:I

    .line 1421
    invoke-static {v6, v0, v1}, Lcom/android/server/wm/SafeActivityOptions;->fromBundle(Landroid/os/Bundle;II)Lcom/android/server/wm/SafeActivityOptions;

    move-result-object v20

    .line 1422
    .local v20, "safeOptions":Lcom/android/server/wm/SafeActivityOptions;
    new-instance v5, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda14;

    move-object v0, v5

    move-object/from16 v1, p0

    move-object v2, v15

    move-object v3, v7

    move-object/from16 v4, v20

    move-object v12, v5

    move-object/from16 v5, v19

    move-object/from16 v21, v6

    .end local v6    # "activityOptions":Landroid/os/Bundle;
    .local v21, "activityOptions":Landroid/os/Bundle;
    move-object/from16 v6, p4

    move-object v13, v7

    .end local v7    # "activityIntent":Landroid/content/Intent;
    .local v13, "activityIntent":Landroid/content/Intent;
    move-object/from16 v7, p5

    invoke-direct/range {v0 .. v7}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/TaskFragment;Landroid/content/Intent;Lcom/android/server/wm/SafeActivityOptions;Landroid/os/IBinder;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/os/IBinder;)V

    invoke-direct {v8, v12}, Lcom/android/server/wm/WindowOrganizerController;->waitAsyncStart(Ljava/util/function/IntSupplier;)I

    move-result v6

    .line 1426
    .local v6, "result":I
    invoke-static {v6}, Landroid/app/ActivityManager;->isStartResultSuccessful(I)Z

    move-result v0

    if-nez v0, :cond_30b

    .line 1427
    nop

    .line 1428
    invoke-direct {v8, v6, v13}, Lcom/android/server/wm/WindowOrganizerController;->convertStartFailureToThrowable(ILandroid/content/Intent;)Ljava/lang/Throwable;

    move-result-object v5

    .line 1427
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p5

    move-object v3, v15

    move/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    goto :goto_368

    .line 1430
    :cond_30b
    or-int/lit8 v18, v18, 0x2

    .line 1432
    goto :goto_368

    .line 1400
    .end local v6    # "result":I
    .end local v13    # "activityIntent":Landroid/content/Intent;
    .end local v19    # "callerActivityToken":Landroid/os/IBinder;
    .end local v20    # "safeOptions":Lcom/android/server/wm/SafeActivityOptions;
    .end local v21    # "activityOptions":Landroid/os/Bundle;
    :pswitch_30e
    if-eqz p3, :cond_342

    .line 1401
    new-instance v2, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda13;

    invoke-direct {v2}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda13;-><init>()V

    invoke-virtual {v15, v2, v1}, Lcom/android/server/wm/WindowContainer;->getActivity(Ljava/util/function/Predicate;Z)Lcom/android/server/wm/ActivityRecord;

    move-result-object v6

    .line 1403
    .local v6, "bottomActivity":Lcom/android/server/wm/ActivityRecord;
    nop

    nop

    if-eqz v6, :cond_342

    iget-object v1, v8, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 1404
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityTaskManagerService;->getLockTaskController()Lcom/android/server/wm/LockTaskController;

    move-result-object v1

    invoke-virtual {v1, v6}, Lcom/android/server/wm/LockTaskController;->activityBlockedFromFinish(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v1

    if-eqz v1, :cond_342

    .line 1406
    const-string v1, "Skip removing TaskFragment due in lock task mode."

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1407
    new-instance v5, Ljava/lang/IllegalStateException;

    const-string v0, "Not allow to delete task fragment in lock task mode."

    invoke-direct {v5, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p5

    move-object v3, v15

    move/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1410
    goto :goto_368

    .line 1413
    .end local v6    # "bottomActivity":Lcom/android/server/wm/ActivityRecord;
    :cond_342
    invoke-direct {v8, v15, v9}, Lcom/android/server/wm/WindowOrganizerController;->deleteTaskFragment(Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/Transition;)I

    move-result v0

    or-int v18, v18, v0

    .line 1414
    goto :goto_368

    .line 1386
    :pswitch_349
    nop

    .line 1387
    invoke-virtual/range {v16 .. v16}, Landroid/window/TaskFragmentOperation;->getTaskFragmentCreationParams()Landroid/window/TaskFragmentCreationParams;

    move-result-object v6

    .line 1388
    .local v6, "taskFragmentCreationParams":Landroid/window/TaskFragmentCreationParams;
    if-nez v6, :cond_364

    .line 1389
    new-instance v5, Ljava/lang/IllegalArgumentException;

    const-string v0, "TaskFragmentCreationParams must be non-null"

    invoke-direct {v5, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 1391
    .restart local v5    # "exception":Ljava/lang/Throwable;
    move-object/from16 v0, p0

    move-object/from16 v1, p6

    move-object/from16 v2, p5

    move-object v3, v15

    move/from16 v4, v17

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1393
    goto :goto_368

    .line 1395
    .end local v5    # "exception":Ljava/lang/Throwable;
    :cond_364
    invoke-direct {v8, v6, v11, v10, v9}, Lcom/android/server/wm/WindowOrganizerController;->createTaskFragment(Landroid/window/TaskFragmentCreationParams;Landroid/os/IBinder;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition;)V

    .line 1397
    nop

    .line 1690
    .end local v6    # "taskFragmentCreationParams":Landroid/window/TaskFragmentCreationParams;
    :cond_368
    :goto_368
    return v18

    nop

    :pswitch_data_36a
    .packed-switch 0x0
        :pswitch_349
        :pswitch_30e
        :pswitch_2c5
        :pswitch_242
        :pswitch_1e7
        :pswitch_1b8
        :pswitch_17a
        :pswitch_163
        :pswitch_143
        :pswitch_32
        :pswitch_113
        :pswitch_10a
        :pswitch_e5
        :pswitch_c0
        :pswitch_92
        :pswitch_85
        :pswitch_77
        :pswitch_6e
        :pswitch_3d
        :pswitch_34
    .end packed-switch
.end method

.method private applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I
    .registers 11
    .param p1, "t"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "syncId"    # I
    .param p3, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 581
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition;)I

    move-result v0

    return v0
.end method

.method private applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition;)I
    .registers 31
    .param p1, "t"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "syncId"    # I
    .param p3, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "finishTransition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 611
    move-object/from16 v11, p0

    move/from16 v12, p2

    move-object/from16 v0, p3

    move-object/from16 v13, p5

    const/4 v1, 0x0

    .line 612
    .local v1, "effects":I
    sget-object v2, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WINDOW_ORGANIZER_enabled:[Z

    const/4 v14, 0x1

    aget-boolean v2, v2, v14

    if-eqz v2, :cond_25

    int-to-long v2, v12

    .local v2, "protoLogParam0":J
    sget-object v4, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_ORGANIZER:Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v9

    const-wide v5, 0x7fae65e581513769L    # 1.0673112428514985E307

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-static/range {v4 .. v9}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 613
    .end local v2    # "protoLogParam0":J
    :cond_25
    iget-object v2, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskManagerService;->deferWindowLayout()V

    .line 614
    iget-object v2, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v2, v2, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v2, v14}, Lcom/android/server/wm/ActivityTaskSupervisor;->setDeferRootVisibilityUpdate(Z)V

    .line 615
    const/4 v2, 0x0

    .line 616
    .local v2, "deferTransitionReady":Z
    const-string v15, "WindowOrganizerController"

    if-eqz v0, :cond_75

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_75

    .line 617
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wm/Transition;->isCollecting()Z

    move-result v3

    if-eqz v3, :cond_4a

    .line 618
    const/4 v2, 0x1

    .line 619
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wm/Transition;->deferTransitionReady()V

    move-object v10, v0

    move/from16 v16, v2

    goto :goto_78

    .line 620
    :cond_4a
    invoke-static {}, Lcom/android/window/flags/Flags;->alwaysDeferTransitionWhenApplyWct()Z

    move-result v3

    if-eqz v3, :cond_75

    .line 621
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Transition is not collecting when applyTransaction. transition="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " state="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 622
    invoke-virtual/range {p3 .. p3}, Lcom/android/server/wm/Transition;->getState()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 621
    invoke-static {v15, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 623
    const/4 v0, 0x0

    move-object v10, v0

    move/from16 v16, v2

    .end local p3    # "transition":Lcom/android/server/wm/Transition;
    .local v0, "transition":Lcom/android/server/wm/Transition;
    goto :goto_78

    .line 627
    .end local v0    # "transition":Lcom/android/server/wm/Transition;
    .restart local p3    # "transition":Lcom/android/server/wm/Transition;
    :cond_75
    move-object v10, v0

    move/from16 v16, v2

    .end local v2    # "deferTransitionReady":Z
    .end local p3    # "transition":Lcom/android/server/wm/Transition;
    .local v10, "transition":Lcom/android/server/wm/Transition;
    .local v16, "deferTransitionReady":Z
    :goto_78
    const/4 v9, 0x0

    :try_start_79
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V
    :try_end_7e
    .catchall {:try_start_79 .. :try_end_7e} :catchall_372

    .line 628
    .local v0, "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    if-eqz v10, :cond_92

    .line 629
    :try_start_80
    invoke-virtual {v10, v0}, Lcom/android/server/wm/Transition;->applyDisplayChangeIfNeeded(Landroid/util/ArraySet;)V

    .line 630
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v2
    :try_end_87
    .catchall {:try_start_80 .. :try_end_87} :catchall_8c

    if-nez v2, :cond_92

    .line 631
    or-int/lit8 v1, v1, 0x1

    goto :goto_92

    .line 778
    .end local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    :catchall_8c
    move-exception v0

    move v4, v9

    move-object/from16 v19, v10

    goto/16 :goto_376

    .line 634
    .restart local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    :cond_92
    :goto_92
    :try_start_92
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->getHierarchyOps()Ljava/util/List;

    move-result-object v2

    move-object v8, v2

    .line 635
    .local v8, "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2
    :try_end_9b
    .catchall {:try_start_92 .. :try_end_9b} :catchall_372

    move v7, v2

    .line 637
    .local v7, "hopSize":I
    if-eqz v10, :cond_db

    .line 640
    :try_start_9e
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->getChanges()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 641
    .local v2, "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :goto_aa
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_db

    .line 642
    nop

    .line 643
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 644
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/window/WindowContainerTransaction$Change;

    invoke-virtual {v4}, Landroid/window/WindowContainerTransaction$Change;->getConfigAtTransitionEnd()Z

    move-result v4

    if-nez v4, :cond_c4

    goto :goto_aa

    .line 645
    :cond_c4
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/IBinder;

    invoke-static {v4}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v4

    .line 646
    .local v4, "wc":Lcom/android/server/wm/WindowContainer;
    if-eqz v4, :cond_d6

    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v5

    if-nez v5, :cond_d7

    :cond_d6
    goto :goto_aa

    .line 647
    :cond_d7
    invoke-virtual {v10, v4}, Lcom/android/server/wm/Transition;->setConfigAtEnd(Lcom/android/server/wm/WindowContainer;)V
    :try_end_da
    .catchall {:try_start_9e .. :try_end_da} :catchall_8c

    .line 648
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .end local v4    # "wc":Lcom/android/server/wm/WindowContainer;
    goto :goto_aa

    .line 650
    .end local v2    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :cond_db
    :try_start_db
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->getChanges()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object/from16 v17, v2

    .line 651
    .local v17, "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :goto_e9
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->hasNext()Z

    move-result v2
    :try_end_ed
    .catchall {:try_start_db .. :try_end_ed} :catchall_372

    const-string v5, "Attempt to operate on detached container: "

    if-eqz v2, :cond_1e6

    .line 652
    :try_start_f1
    invoke-interface/range {v17 .. v17}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 653
    .local v2, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/IBinder;

    invoke-static {v3}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v3

    .line 654
    .local v3, "wc":Lcom/android/server/wm/WindowContainer;
    if-eqz v3, :cond_1cf

    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v6
    :try_end_107
    .catchall {:try_start_f1 .. :try_end_107} :catchall_1cc

    if-nez v6, :cond_10c

    move v14, v9

    goto/16 :goto_1d0

    .line 661
    :cond_10c
    if-ltz v12, :cond_111

    .line 662
    :try_start_10e
    invoke-virtual {v11, v12, v3}, Lcom/android/server/wm/WindowOrganizerController;->addToSyncSet(ILcom/android/server/wm/WindowContainer;)V

    .line 664
    :cond_111
    if-eqz v10, :cond_116

    invoke-virtual {v10, v3}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V
    :try_end_116
    .catchall {:try_start_10e .. :try_end_116} :catchall_8c

    .line 666
    :cond_116
    :try_start_116
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/window/WindowContainerTransaction$Change;

    invoke-virtual {v5}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v5
    :try_end_120
    .catchall {:try_start_116 .. :try_end_120} :catchall_1cc

    and-int/lit8 v5, v5, 0x40

    if-eqz v5, :cond_12f

    .line 669
    if-eqz v13, :cond_12a

    .line 670
    :try_start_126
    invoke-virtual {v13, v9}, Lcom/android/server/wm/Transition;->setCanPipOnFinish(Z)V

    goto :goto_12f

    .line 671
    :cond_12a
    if-eqz v10, :cond_12f

    .line 672
    invoke-virtual {v10, v9}, Lcom/android/server/wm/Transition;->setCanPipOnFinish(Z)V
    :try_end_12f
    .catchall {:try_start_126 .. :try_end_12f} :catchall_8c

    .line 677
    :cond_12f
    :goto_12f
    const/4 v5, 0x0

    .line 678
    .local v5, "forceHiddenForPip":Z
    :try_start_130
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v6
    :try_end_134
    .catchall {:try_start_130 .. :try_end_134} :catchall_1cc

    if-eqz v6, :cond_17a

    :try_start_136
    invoke-virtual {v3}, Lcom/android/server/wm/ConfigurationContainer;->inPinnedWindowingMode()Z

    move-result v6

    if-eqz v6, :cond_17a

    .line 679
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/window/WindowContainerTransaction$Change;

    invoke-virtual {v6}, Landroid/window/WindowContainerTransaction$Change;->getWindowingMode()I

    move-result v6

    const/4 v9, 0x2

    if-eq v6, v9, :cond_17a

    .line 682
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_14a
    if-ge v6, v7, :cond_17a

    .line 683
    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/window/WindowContainerTransaction$HierarchyOp;

    .line 684
    .local v9, "hop":Landroid/window/WindowContainerTransaction$HierarchyOp;
    invoke-virtual {v9}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getType()I

    move-result v4

    if-eq v4, v14, :cond_159

    goto :goto_171

    .line 685
    :cond_159
    nop

    .line 686
    invoke-virtual {v9}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v4

    .line 685
    invoke-static {v4}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v4

    .line 687
    .local v4, "hopWc":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-nez v18, :cond_169

    goto :goto_171

    .line 688
    :cond_169
    invoke-virtual {v9}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v18

    xor-int/lit8 v18, v18, 0x1

    move/from16 v5, v18

    .line 682
    .end local v4    # "hopWc":Lcom/android/server/wm/WindowContainer;
    .end local v9    # "hop":Landroid/window/WindowContainerTransaction$HierarchyOp;
    :goto_171
    add-int/lit8 v6, v6, 0x1

    goto :goto_14a

    .line 778
    .end local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .end local v3    # "wc":Lcom/android/server/wm/WindowContainer;
    .end local v5    # "forceHiddenForPip":Z
    .end local v6    # "i":I
    .end local v7    # "hopSize":I
    .end local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .end local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :catchall_174
    move-exception v0

    move-object/from16 v19, v10

    const/4 v4, 0x0

    goto/16 :goto_376

    .line 691
    .restart local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .restart local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .restart local v3    # "wc":Lcom/android/server/wm/WindowContainer;
    .restart local v5    # "forceHiddenForPip":Z
    .restart local v7    # "hopSize":I
    .restart local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .restart local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :cond_17a
    if-eqz v5, :cond_198

    .line 692
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v4

    invoke-virtual {v4, v14, v14}, Lcom/android/server/wm/Task;->setForceHidden(IZ)Z

    .line 696
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Lcom/android/server/wm/Task;->ensureActivitiesVisible(Lcom/android/server/wm/ActivityRecord;)V

    .line 697
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v4

    iget-object v4, v4, Lcom/android/server/wm/TaskFragment;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    const-string v6, "force-stop-on-removing-pip"

    const/4 v9, 0x0

    const/4 v14, 0x0

    invoke-virtual {v4, v14, v9, v6}, Lcom/android/server/wm/ActivityTaskSupervisor;->processStoppingAndFinishingActivities(Lcom/android/server/wm/ActivityRecord;ZLjava/lang/String;)V
    :try_end_198
    .catchall {:try_start_136 .. :try_end_198} :catchall_174

    .line 702
    :cond_198
    :try_start_198
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/window/WindowContainerTransaction$Change;

    .line 703
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->getErrorCallbackToken()Landroid/os/IBinder;

    move-result-object v6

    .line 702
    invoke-direct {v11, v3, v4, v6}, Lcom/android/server/wm/WindowOrganizerController;->applyWindowContainerChange(Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$Change;Landroid/os/IBinder;)I

    move-result v4

    .line 704
    .local v4, "containerEffect":I
    or-int/2addr v1, v4

    .line 706
    if-eqz v5, :cond_1bc

    .line 707
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v6
    :try_end_1ad
    .catchall {:try_start_198 .. :try_end_1ad} :catchall_1b9

    const/4 v9, 0x1

    const/4 v14, 0x0

    :try_start_1af
    invoke-virtual {v6, v9, v14}, Lcom/android/server/wm/Task;->setForceHidden(IZ)Z

    goto :goto_1bd

    .line 778
    .end local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .end local v3    # "wc":Lcom/android/server/wm/WindowContainer;
    .end local v4    # "containerEffect":I
    .end local v5    # "forceHiddenForPip":Z
    .end local v7    # "hopSize":I
    .end local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .end local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :catchall_1b3
    move-exception v0

    :goto_1b4
    move-object/from16 v19, v10

    move v4, v14

    goto/16 :goto_376

    :catchall_1b9
    move-exception v0

    const/4 v14, 0x0

    goto :goto_1b4

    .line 706
    .restart local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .restart local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .restart local v3    # "wc":Lcom/android/server/wm/WindowContainer;
    .restart local v4    # "containerEffect":I
    .restart local v5    # "forceHiddenForPip":Z
    .restart local v7    # "hopSize":I
    .restart local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .restart local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :cond_1bc
    const/4 v14, 0x0

    .line 711
    :goto_1bd
    and-int/lit8 v6, v1, 0x2

    if-nez v6, :cond_1c8

    and-int/lit8 v6, v4, 0x1

    if-eqz v6, :cond_1c8

    .line 713
    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 715
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .end local v3    # "wc":Lcom/android/server/wm/WindowContainer;
    .end local v4    # "containerEffect":I
    .end local v5    # "forceHiddenForPip":Z
    :cond_1c8
    move v9, v14

    const/4 v14, 0x1

    goto/16 :goto_e9

    .line 778
    .end local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .end local v7    # "hopSize":I
    .end local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .end local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :catchall_1cc
    move-exception v0

    move v14, v9

    goto :goto_1b4

    .line 654
    .restart local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .restart local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .restart local v3    # "wc":Lcom/android/server/wm/WindowContainer;
    .restart local v7    # "hopSize":I
    .restart local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .restart local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :cond_1cf
    move v14, v9

    .line 655
    :goto_1d0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v15, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1e2
    .catchall {:try_start_1af .. :try_end_1e2} :catchall_1b3

    .line 656
    move v9, v14

    const/4 v14, 0x1

    goto/16 :goto_e9

    .line 717
    .end local v2    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .end local v3    # "wc":Lcom/android/server/wm/WindowContainer;
    :cond_1e6
    const/4 v14, 0x0

    if-lez v7, :cond_250

    .line 718
    :try_start_1e9
    iget-object v2, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskManagerService;->isInLockTaskMode()Z

    move-result v6
    :try_end_1ef
    .catchall {:try_start_1e9 .. :try_end_1ef} :catchall_24a

    .line 719
    .local v6, "isInLockTaskMode":Z
    const/4 v2, 0x0

    move/from16 v18, v1

    move v4, v2

    .end local v1    # "effects":I
    .local v4, "i":I
    .local v18, "effects":I
    :goto_1f3
    if-ge v4, v7, :cond_23d

    .line 720
    :try_start_1f5
    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Landroid/window/WindowContainerTransaction$HierarchyOp;

    .line 721
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->getErrorCallbackToken()Landroid/os/IBinder;

    move-result-object v19

    .line 722
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->getTaskFragmentOrganizer()Landroid/window/ITaskFragmentOrganizer;

    move-result-object v20
    :try_end_204
    .catchall {:try_start_1f5 .. :try_end_204} :catchall_235

    .line 720
    move-object/from16 v1, p0

    move/from16 v3, v18

    move/from16 v21, v4

    .end local v4    # "i":I
    .local v21, "i":I
    move/from16 v4, p2

    move-object/from16 v22, v5

    move-object v5, v10

    move/from16 v23, v7

    .end local v7    # "hopSize":I
    .local v23, "hopSize":I
    move-object/from16 v7, p4

    move-object/from16 v24, v8

    .end local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .local v24, "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    move-object/from16 v8, v19

    move-object/from16 v9, v20

    move-object/from16 v19, v10

    .end local v10    # "transition":Lcom/android/server/wm/Transition;
    .local v19, "transition":Lcom/android/server/wm/Transition;
    move-object/from16 v10, p5

    :try_start_21d
    invoke-direct/range {v1 .. v10}, Lcom/android/server/wm/WindowOrganizerController;->applyHierarchyOp(Landroid/window/WindowContainerTransaction$HierarchyOp;IILcom/android/server/wm/Transition;ZLcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;Lcom/android/server/wm/Transition;)I

    move-result v1
    :try_end_221
    .catchall {:try_start_21d .. :try_end_221} :catchall_22f

    or-int v18, v18, v1

    .line 719
    add-int/lit8 v4, v21, 0x1

    move-object/from16 v10, v19

    move-object/from16 v5, v22

    move/from16 v7, v23

    move-object/from16 v8, v24

    const/4 v9, 0x0

    .end local v21    # "i":I
    .restart local v4    # "i":I
    goto :goto_1f3

    .line 778
    .end local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .end local v4    # "i":I
    .end local v6    # "isInLockTaskMode":Z
    .end local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    .end local v23    # "hopSize":I
    .end local v24    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    :catchall_22f
    move-exception v0

    move/from16 v1, v18

    const/4 v4, 0x0

    goto/16 :goto_376

    .end local v19    # "transition":Lcom/android/server/wm/Transition;
    .restart local v10    # "transition":Lcom/android/server/wm/Transition;
    :catchall_235
    move-exception v0

    move-object/from16 v19, v10

    move/from16 v1, v18

    const/4 v4, 0x0

    .end local v10    # "transition":Lcom/android/server/wm/Transition;
    .restart local v19    # "transition":Lcom/android/server/wm/Transition;
    goto/16 :goto_376

    .line 719
    .end local v19    # "transition":Lcom/android/server/wm/Transition;
    .restart local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .restart local v4    # "i":I
    .restart local v6    # "isInLockTaskMode":Z
    .restart local v7    # "hopSize":I
    .restart local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .restart local v10    # "transition":Lcom/android/server/wm/Transition;
    .restart local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :cond_23d
    move/from16 v21, v4

    move-object/from16 v22, v5

    move/from16 v23, v7

    move-object/from16 v24, v8

    move-object/from16 v19, v10

    .end local v4    # "i":I
    .end local v7    # "hopSize":I
    .end local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .end local v10    # "transition":Lcom/android/server/wm/Transition;
    .restart local v19    # "transition":Lcom/android/server/wm/Transition;
    .restart local v21    # "i":I
    .restart local v23    # "hopSize":I
    .restart local v24    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    move/from16 v1, v18

    goto :goto_258

    .line 778
    .end local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .end local v6    # "isInLockTaskMode":Z
    .end local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    .end local v18    # "effects":I
    .end local v19    # "transition":Lcom/android/server/wm/Transition;
    .end local v21    # "i":I
    .end local v23    # "hopSize":I
    .end local v24    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .restart local v1    # "effects":I
    .restart local v10    # "transition":Lcom/android/server/wm/Transition;
    :catchall_24a
    move-exception v0

    move-object/from16 v19, v10

    const/4 v4, 0x0

    .end local v10    # "transition":Lcom/android/server/wm/Transition;
    .restart local v19    # "transition":Lcom/android/server/wm/Transition;
    goto/16 :goto_376

    .line 717
    .end local v19    # "transition":Lcom/android/server/wm/Transition;
    .restart local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .restart local v7    # "hopSize":I
    .restart local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .restart local v10    # "transition":Lcom/android/server/wm/Transition;
    .restart local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :cond_250
    move-object/from16 v22, v5

    move/from16 v23, v7

    move-object/from16 v24, v8

    move-object/from16 v19, v10

    .line 727
    .end local v7    # "hopSize":I
    .end local v8    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    .end local v10    # "transition":Lcom/android/server/wm/Transition;
    .restart local v19    # "transition":Lcom/android/server/wm/Transition;
    .restart local v23    # "hopSize":I
    .restart local v24    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    :goto_258
    :try_start_258
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->getChanges()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 728
    .end local v17    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    .local v2, "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :cond_264
    :goto_264
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_319

    .line 729
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 730
    .local v3, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/IBinder;

    invoke-static {v4}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v4

    .line 731
    .local v4, "wc":Lcom/android/server/wm/WindowContainer;
    if-eqz v4, :cond_282

    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v5

    if-nez v5, :cond_284

    :cond_282
    goto/16 :goto_301

    .line 735
    :cond_284
    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v5

    .line 736
    .local v5, "task":Lcom/android/server/wm/Task;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/window/WindowContainerTransaction$Change;

    invoke-virtual {v6}, Landroid/window/WindowContainerTransaction$Change;->getBoundsChangeSurfaceBounds()Landroid/graphics/Rect;

    move-result-object v6

    .line 737
    .local v6, "surfaceBounds":Landroid/graphics/Rect;
    if-eqz v5, :cond_264

    invoke-virtual {v5}, Lcom/android/server/wm/TaskFragment;->isAttached()Z

    move-result v7

    if-eqz v7, :cond_264

    if-nez v6, :cond_29d

    .line 738
    goto :goto_264

    .line 740
    :cond_29d
    invoke-virtual {v5}, Lcom/android/server/wm/Task;->isOrganized()Z

    move-result v7

    if-nez v7, :cond_2d5

    .line 741
    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v7

    if-eqz v7, :cond_2b6

    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v7

    invoke-virtual {v7}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v7

    goto :goto_2b7

    .line 778
    .end local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .end local v2    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .end local v4    # "wc":Lcom/android/server/wm/WindowContainer;
    .end local v5    # "task":Lcom/android/server/wm/Task;
    .end local v6    # "surfaceBounds":Landroid/graphics/Rect;
    .end local v23    # "hopSize":I
    .end local v24    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    :catchall_2b2
    move-exception v0

    const/4 v4, 0x0

    goto/16 :goto_376

    .line 741
    .restart local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .restart local v2    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    .restart local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .restart local v4    # "wc":Lcom/android/server/wm/WindowContainer;
    .restart local v5    # "task":Lcom/android/server/wm/Task;
    .restart local v6    # "surfaceBounds":Landroid/graphics/Rect;
    .restart local v23    # "hopSize":I
    .restart local v24    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    :cond_2b6
    move-object v7, v14

    .line 744
    .local v7, "parent":Lcom/android/server/wm/Task;
    :goto_2b7
    if-eqz v7, :cond_2be

    iget-boolean v8, v7, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    if-eqz v8, :cond_2be

    goto :goto_2d5

    .line 745
    :cond_2be
    new-instance v8, Ljava/lang/IllegalArgumentException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Can\'t manipulate non-organized task surface "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v8, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v1    # "effects":I
    .end local v16    # "deferTransitionReady":Z
    .end local v19    # "transition":Lcom/android/server/wm/Transition;
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "t":Landroid/window/WindowContainerTransaction;
    .end local p2    # "syncId":I
    .end local p4    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local p5    # "finishTransition":Lcom/android/server/wm/Transition;
    throw v8

    .line 749
    .end local v7    # "parent":Lcom/android/server/wm/Task;
    .restart local v1    # "effects":I
    .restart local v16    # "deferTransitionReady":Z
    .restart local v19    # "transition":Lcom/android/server/wm/Transition;
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "t":Landroid/window/WindowContainerTransaction;
    .restart local p2    # "syncId":I
    .restart local p4    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local p5    # "finishTransition":Lcom/android/server/wm/Transition;
    :cond_2d5
    :goto_2d5
    new-instance v7, Landroid/view/SurfaceControl$Transaction;

    invoke-direct {v7}, Landroid/view/SurfaceControl$Transaction;-><init>()V

    .line 750
    .local v7, "sft":Landroid/view/SurfaceControl$Transaction;
    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v8

    .line 751
    .local v8, "sc":Landroid/view/SurfaceControl;
    iget v9, v6, Landroid/graphics/Rect;->left:I

    int-to-float v9, v9

    iget v10, v6, Landroid/graphics/Rect;->top:I

    int-to-float v10, v10

    invoke-virtual {v7, v8, v9, v10}, Landroid/view/SurfaceControl$Transaction;->setPosition(Landroid/view/SurfaceControl;FF)Landroid/view/SurfaceControl$Transaction;

    .line 752
    invoke-virtual {v6}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_2f1

    .line 753
    invoke-virtual {v7, v8, v14}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;Landroid/graphics/Rect;)Landroid/view/SurfaceControl$Transaction;

    goto :goto_2fc

    .line 755
    :cond_2f1
    invoke-virtual {v6}, Landroid/graphics/Rect;->width()I

    move-result v9

    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    move-result v10

    invoke-virtual {v7, v8, v9, v10}, Landroid/view/SurfaceControl$Transaction;->setWindowCrop(Landroid/view/SurfaceControl;II)Landroid/view/SurfaceControl$Transaction;

    .line 757
    :goto_2fc
    invoke-virtual {v5, v7}, Lcom/android/server/wm/Task;->setMainWindowSizeChangeTransaction(Landroid/view/SurfaceControl$Transaction;)V

    .line 758
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .end local v4    # "wc":Lcom/android/server/wm/WindowContainer;
    .end local v5    # "task":Lcom/android/server/wm/Task;
    .end local v6    # "surfaceBounds":Landroid/graphics/Rect;
    .end local v7    # "sft":Landroid/view/SurfaceControl$Transaction;
    .end local v8    # "sc":Landroid/view/SurfaceControl;
    goto/16 :goto_264

    .line 732
    .restart local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .restart local v4    # "wc":Lcom/android/server/wm/WindowContainer;
    :goto_301
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, v22

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v15, v5}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 733
    move-object/from16 v22, v6

    goto/16 :goto_264

    .line 759
    .end local v3    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .end local v4    # "wc":Lcom/android/server/wm/WindowContainer;
    :cond_319
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_336

    .line 760
    iget-object v3, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;
    :try_end_321
    .catchall {:try_start_258 .. :try_end_321} :catchall_2b2

    const/4 v4, 0x0

    :try_start_322
    invoke-virtual {v3, v4}, Lcom/android/server/wm/ActivityTaskSupervisor;->setDeferRootVisibilityUpdate(Z)V

    .line 762
    iget-object v3, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->ensureActivitiesVisible()V

    .line 763
    iget-object v3, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    invoke-virtual {v3}, Lcom/android/server/wm/RootWindowContainer;->resumeFocusedTasksTopActivities()Z

    goto :goto_354

    .line 778
    .end local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .end local v2    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    .end local v23    # "hopSize":I
    .end local v24    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    :catchall_334
    move-exception v0

    goto :goto_376

    .line 764
    .restart local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .restart local v2    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    .restart local v23    # "hopSize":I
    .restart local v24    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    :cond_336
    const/4 v4, 0x0

    and-int/lit8 v3, v1, 0x1

    if-eqz v3, :cond_354

    .line 765
    invoke-virtual {v0}, Landroid/util/ArraySet;->size()I

    move-result v3

    const/4 v5, 0x1

    sub-int/2addr v3, v5

    .local v3, "i":I
    :goto_341
    if-ltz v3, :cond_354

    .line 766
    invoke-virtual {v0, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wm/WindowContainer;

    new-instance v6, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda5;

    invoke-direct {v6}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda5;-><init>()V

    invoke-virtual {v5, v6}, Lcom/android/server/wm/WindowContainer;->forAllActivities(Ljava/util/function/Consumer;)V

    .line 765
    add-int/lit8 v3, v3, -0x1

    goto :goto_341

    .line 774
    .end local v3    # "i":I
    :cond_354
    :goto_354
    if-eqz v1, :cond_35f

    .line 775
    iget-object v3, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v3, v3, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v3, Lcom/android/server/wm/WindowManagerService;->mWindowPlacerLocked:Lcom/android/server/wm/WindowSurfacePlacer;

    invoke-virtual {v3}, Lcom/android/server/wm/WindowSurfacePlacer;->requestTraversal()V
    :try_end_35f
    .catchall {:try_start_322 .. :try_end_35f} :catchall_334

    .line 778
    .end local v0    # "haveConfigChanges":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/WindowContainer<*>;>;"
    .end local v2    # "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    .end local v23    # "hopSize":I
    .end local v24    # "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    :cond_35f
    if-eqz v16, :cond_364

    .line 779
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/wm/Transition;->continueTransitionReady()V

    .line 781
    :cond_364
    iget-object v0, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v0, v4}, Lcom/android/server/wm/ActivityTaskSupervisor;->setDeferRootVisibilityUpdate(Z)V

    .line 782
    iget-object v0, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 783
    nop

    .line 784
    return v1

    .line 778
    .end local v19    # "transition":Lcom/android/server/wm/Transition;
    .restart local v10    # "transition":Lcom/android/server/wm/Transition;
    :catchall_372
    move-exception v0

    move v4, v9

    move-object/from16 v19, v10

    .end local v10    # "transition":Lcom/android/server/wm/Transition;
    .restart local v19    # "transition":Lcom/android/server/wm/Transition;
    :goto_376
    if-eqz v16, :cond_37b

    .line 779
    invoke-virtual/range {v19 .. v19}, Lcom/android/server/wm/Transition;->continueTransitionReady()V

    .line 781
    :cond_37b
    iget-object v2, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v2, v2, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v2, v4}, Lcom/android/server/wm/ActivityTaskSupervisor;->setDeferRootVisibilityUpdate(Z)V

    .line 782
    iget-object v2, v11, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityTaskManagerService;->continueWindowLayout()V

    .line 783
    throw v0
.end method

.method private applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Z)I
    .registers 9
    .param p1, "t"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "syncId"    # I
    .param p3, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "deferred"    # Z

    .line 586
    if-eqz p5, :cond_11

    .line 588
    :try_start_2
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    move-result v0
    :try_end_6
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_6} :catch_7

    return v0

    .line 589
    :catch_7
    move-exception v0

    .line 594
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "WindowOrganizerController"

    const-string v2, "Failed to execute deferred applyTransaction"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 596
    .end local v0    # "e":Ljava/lang/RuntimeException;
    const/4 v0, 0x0

    return v0

    .line 598
    :cond_11
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    move-result v0

    return v0
.end method

.method private applyWindowContainerChange(Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$Change;Landroid/os/IBinder;)I
    .registers 5
    .param p1, "wc"    # Lcom/android/server/wm/WindowContainer;
    .param p2, "c"    # Landroid/window/WindowContainerTransaction$Change;
    .param p3, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2061
    invoke-direct {p0, p1}, Lcom/android/server/wm/WindowOrganizerController;->sanitizeWindowContainer(Lcom/android/server/wm/WindowContainer;)V

    .line 2062
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asDisplayArea()Lcom/android/server/wm/DisplayArea;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 2063
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asDisplayArea()Lcom/android/server/wm/DisplayArea;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/android/server/wm/WindowOrganizerController;->applyDisplayAreaChanges(Lcom/android/server/wm/DisplayArea;Landroid/window/WindowContainerTransaction$Change;)I

    move-result v0

    return v0

    .line 2064
    :cond_12
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 2065
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Lcom/android/server/wm/WindowOrganizerController;->applyTaskChanges(Lcom/android/server/wm/Task;Landroid/window/WindowContainerTransaction$Change;)I

    move-result v0

    return v0

    .line 2066
    :cond_21
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    if-eqz v0, :cond_3a

    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->isEmbedded()Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 2067
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v0

    invoke-direct {p0, v0, p2, p3}, Lcom/android/server/wm/WindowOrganizerController;->applyTaskFragmentChanges(Lcom/android/server/wm/TaskFragment;Landroid/window/WindowContainerTransaction$Change;Landroid/os/IBinder;)I

    move-result v0

    return v0

    .line 2069
    :cond_3a
    invoke-direct {p0, p1, p2}, Lcom/android/server/wm/WindowOrganizerController;->applyChanges(Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$Change;)I

    move-result v0

    return v0
.end method

.method private clearAdjacentRootsHierarchyOp(Landroid/window/WindowContainerTransaction$HierarchyOp;)I
    .registers 7
    .param p1, "hop"    # Landroid/window/WindowContainerTransaction$HierarchyOp;

    .line 2036
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    .line 2037
    .local v0, "wc":Lcom/android/server/wm/WindowContainer;
    const/4 v1, 0x0

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v2

    if-nez v2, :cond_12

    :cond_11
    goto :goto_3d

    .line 2041
    :cond_12
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v2

    .line 2042
    .local v2, "root":Lcom/android/server/wm/TaskFragment;
    iget-boolean v3, v2, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    if-eqz v3, :cond_26

    .line 2046
    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v3

    if-nez v3, :cond_21

    .line 2047
    return v1

    .line 2049
    :cond_21
    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->resetAdjacentTaskFragment()V

    .line 2050
    const/4 v1, 0x2

    return v1

    .line 2043
    :cond_26
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "clearAdjacentRootsHierarchyOp: Not created by organizer root="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2038
    .end local v2    # "root":Lcom/android/server/wm/TaskFragment;
    :goto_3d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Attempt to operate on unknown or detached container: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WindowOrganizerController"

    invoke-static {v3, v2}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2039
    return v1
.end method

.method static configurationsAreEqualForOrganizer(Landroid/content/res/Configuration;Landroid/content/res/Configuration;)Z
    .registers 8
    .param p0, "newConfig"    # Landroid/content/res/Configuration;
    .param p1, "oldConfig"    # Landroid/content/res/Configuration;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2183
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 2184
    return v0

    .line 2186
    :cond_4
    invoke-virtual {p0, p1}, Landroid/content/res/Configuration;->diff(Landroid/content/res/Configuration;)I

    move-result v1

    .line 2187
    .local v1, "cfgChanges":I
    const/high16 v2, 0x20000000

    and-int/2addr v2, v1

    const/4 v3, 0x1

    if-eqz v2, :cond_18

    .line 2188
    iget-object v2, p0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    iget-object v4, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2, v4, v3}, Landroid/app/WindowConfiguration;->diff(Landroid/app/WindowConfiguration;Z)J

    move-result-wide v4

    long-to-int v2, v4

    goto :goto_19

    .line 2189
    :cond_18
    move v2, v0

    :goto_19
    nop

    .line 2190
    .local v2, "winCfgChanges":I
    and-int/lit8 v4, v2, 0x3

    if-nez v4, :cond_22

    .line 2191
    const v4, -0x20000001

    and-int/2addr v1, v4

    .line 2193
    :cond_22
    const v4, 0x20003c00

    and-int/2addr v4, v1

    if-nez v4, :cond_29

    move v0, v3

    :cond_29
    return v0
.end method

.method private convertStartFailureToThrowable(ILandroid/content/Intent;)Ljava/lang/Throwable;
    .registers 6
    .param p1, "result"    # I
    .param p2, "intent"    # Landroid/content/Intent;

    .line 2473
    packed-switch p1, :pswitch_data_70

    .line 2484
    :pswitch_3
    new-instance v0, Landroid/util/AndroidRuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Start activity failed with error code : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " when starting "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 2476
    :pswitch_22
    new-instance v0, Landroid/content/ActivityNotFoundException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No Activity found to handle "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/ActivityNotFoundException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 2478
    :pswitch_39
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Permission denied and not allowed to start activity "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 2481
    :pswitch_50
    new-instance v0, Landroid/util/AndroidRuntimeException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Activity could not be started for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " with error code : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/AndroidRuntimeException;-><init>(Ljava/lang/String;)V

    return-object v0

    nop

    :pswitch_data_70
    .packed-switch -0x60
        :pswitch_50
        :pswitch_3
        :pswitch_39
        :pswitch_3
        :pswitch_22
        :pswitch_22
    .end packed-switch
.end method

.method private createTaskFragment(Landroid/window/TaskFragmentCreationParams;Landroid/os/IBinder;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition;)V
    .registers 14
    .param p1, "creationParams"    # Landroid/window/TaskFragmentCreationParams;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2339
    nop

    .line 2340
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getOwnerToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wm/ActivityRecord;->forTokenLocked(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v0

    .line 2341
    .local v0, "ownerActivity":Lcom/android/server/wm/ActivityRecord;
    nop

    .line 2342
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getOrganizer()Landroid/window/TaskFragmentOrganizerToken;

    move-result-object v1

    invoke-virtual {v1}, Landroid/window/TaskFragmentOrganizerToken;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2341
    invoke-static {v1}, Landroid/window/ITaskFragmentOrganizer$Stub;->asInterface(Landroid/os/IBinder;)Landroid/window/ITaskFragmentOrganizer;

    move-result-object v1

    .line 2344
    .local v1, "organizer":Landroid/window/ITaskFragmentOrganizer;
    iget-object v2, p0, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_32

    .line 2345
    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v2, "TaskFragment token must be unique"

    invoke-direct {v7, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 2347
    .local v7, "exception":Ljava/lang/Throwable;
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, v1

    move-object v4, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 2349
    return-void

    .line 2351
    .end local v7    # "exception":Ljava/lang/Throwable;
    :cond_32
    if-eqz v0, :cond_3a

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    if-nez v2, :cond_3c

    :cond_3a
    goto/16 :goto_13e

    .line 2358
    :cond_3c
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isResizeable()Z

    move-result v2

    if-nez v2, :cond_52

    .line 2359
    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v2, "Not allowed to operate with non-resizable owner Activity"

    invoke-direct {v7, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 2361
    .local v7, "exception":Ljava/lang/IllegalArgumentException;
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, v1

    move-object v4, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 2363
    return-void

    .line 2366
    .end local v7    # "exception":Ljava/lang/IllegalArgumentException;
    :cond_52
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v8

    .line 2367
    .local v8, "ownerTask":Lcom/android/server/wm/Task;
    iget v2, v8, Lcom/android/server/wm/Task;->effectiveUid:I

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v3

    if-ne v2, v3, :cond_64

    iget v2, v8, Lcom/android/server/wm/Task;->effectiveUid:I

    iget v3, p3, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mUid:I

    if-eq v2, v3, :cond_66

    :cond_64
    goto/16 :goto_12e

    .line 2376
    :cond_66
    invoke-virtual {v8}, Lcom/android/server/wm/ConfigurationContainer;->inPinnedWindowingMode()Z

    move-result v2

    if-eqz v2, :cond_7c

    .line 2377
    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v2, "Not allowed to create TaskFragment in PIP Task"

    invoke-direct {v7, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 2379
    .local v7, "exception":Ljava/lang/Throwable;
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, v1

    move-object v4, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 2381
    return-void

    .line 2383
    .end local v7    # "exception":Ljava/lang/Throwable;
    :cond_7c
    new-instance v2, Lcom/android/server/wm/TaskFragment;

    iget-object v3, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 2384
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v4

    const/4 v5, 0x1

    invoke-direct {v2, v3, v4, v5}, Lcom/android/server/wm/TaskFragment;-><init>(Lcom/android/server/wm/ActivityTaskManagerService;Landroid/os/IBinder;Z)V

    .line 2385
    .local v2, "taskFragment":Lcom/android/server/wm/TaskFragment;
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getAllowTransitionWhenEmpty()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/server/wm/TaskFragment;->setAllowTransitionWhenEmpty(Z)V

    .line 2388
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getOrganizer()Landroid/window/TaskFragmentOrganizerToken;

    move-result-object v3

    .line 2389
    .local v3, "organizerToken":Landroid/window/TaskFragmentOrganizerToken;
    nop

    .line 2390
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getUid()I

    move-result v4

    iget-object v5, v0, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    iget-object v5, v5, Landroid/content/pm/ActivityInfo;->processName:Ljava/lang/String;

    .line 2389
    invoke-virtual {v2, v3, v4, v5}, Lcom/android/server/wm/TaskFragment;->setTaskFragmentOrganizer(Landroid/window/TaskFragmentOrganizerToken;ILjava/lang/String;)V

    .line 2391
    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    invoke-virtual {v3}, Landroid/window/TaskFragmentOrganizerToken;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/wm/TaskFragmentOrganizerController;->isSystemOrganizer(Landroid/os/IBinder;)Z

    move-result v4

    if-eqz v4, :cond_b2

    .line 2392
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getOverrideOrientation()I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/android/server/wm/WindowContainer;->setOverrideOrientation(I)V

    .line 2395
    :cond_b2
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getPairedPrimaryFragmentToken()Landroid/os/IBinder;

    move-result-object v4

    const v5, 0x7fffffff

    const/4 v6, -0x1

    if-eqz v4, :cond_d1

    .line 2398
    nop

    .line 2399
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getPairedPrimaryFragmentToken()Landroid/os/IBinder;

    move-result-object v4

    .line 2398
    invoke-virtual {p0, v4}, Lcom/android/server/wm/WindowOrganizerController;->getTaskFragment(Landroid/os/IBinder;)Lcom/android/server/wm/TaskFragment;

    move-result-object v4

    .line 2400
    .local v4, "pairedPrimaryTaskFragment":Lcom/android/server/wm/TaskFragment;
    iget-object v7, v8, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v7

    .line 2401
    .local v7, "pairedPosition":I
    if-eq v7, v6, :cond_cf

    add-int/lit8 v5, v7, 0x1

    :cond_cf
    move v4, v5

    .line 2402
    .end local v7    # "pairedPosition":I
    .local v4, "position":I
    goto :goto_ef

    .end local v4    # "position":I
    :cond_d1
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getPairedActivityToken()Landroid/os/IBinder;

    move-result-object v4

    if-eqz v4, :cond_ec

    .line 2405
    nop

    .line 2406
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getPairedActivityToken()Landroid/os/IBinder;

    move-result-object v4

    .line 2405
    invoke-static {v4}, Lcom/android/server/wm/ActivityRecord;->forTokenLocked(Landroid/os/IBinder;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v4

    .line 2407
    .local v4, "pairedActivity":Lcom/android/server/wm/ActivityRecord;
    iget-object v7, v8, Lcom/android/server/wm/WindowContainer;->mChildren:Lcom/android/server/wm/WindowList;

    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v7

    .line 2408
    .restart local v7    # "pairedPosition":I
    if-eq v7, v6, :cond_ea

    add-int/lit8 v5, v7, 0x1

    :cond_ea
    move v4, v5

    .line 2409
    .end local v7    # "pairedPosition":I
    .local v4, "position":I
    goto :goto_ef

    .line 2410
    .end local v4    # "position":I
    :cond_ec
    const v4, 0x7fffffff

    .line 2412
    .restart local v4    # "position":I
    :goto_ef
    invoke-virtual {v8, v2, v4}, Lcom/android/server/wm/Task;->addChild(Lcom/android/server/wm/WindowContainer;I)V

    .line 2413
    invoke-static {v2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v5

    iget v6, v8, Lcom/android/server/wm/Task;->mTaskId:I

    invoke-static {v5, v6}, Lcom/android/server/wm/EventLogTags;->writeWmTfCreated(II)V

    .line 2414
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getWindowingMode()I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/android/server/wm/ConfigurationContainer;->setWindowingMode(I)V

    .line 2415
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getInitialRelativeBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v5}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_11f

    .line 2418
    if-eqz p4, :cond_115

    .line 2419
    invoke-virtual {p4}, Lcom/android/server/wm/Transition;->getSyncId()I

    move-result v5

    invoke-virtual {p0, v5, v2}, Lcom/android/server/wm/WindowOrganizerController;->addToSyncSet(ILcom/android/server/wm/WindowContainer;)V

    .line 2423
    :cond_115
    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getInitialRelativeBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/android/server/wm/TaskFragment;->setRelativeEmbeddedBounds(Landroid/graphics/Rect;)V

    .line 2426
    invoke-virtual {v2}, Lcom/android/server/wm/TaskFragment;->recomputeConfiguration()V

    .line 2428
    :cond_11f
    iget-object v5, p0, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Landroid/window/TaskFragmentCreationParams;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v6

    invoke-virtual {v5, v6, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2430
    if-eqz p4, :cond_12d

    invoke-virtual {p4, v2}, Lcom/android/server/wm/Transition;->collectExistenceChange(Lcom/android/server/wm/WindowContainer;)V

    .line 2431
    :cond_12d
    return-void

    .line 2369
    .end local v2    # "taskFragment":Lcom/android/server/wm/TaskFragment;
    .end local v3    # "organizerToken":Landroid/window/TaskFragmentOrganizerToken;
    .end local v4    # "position":I
    :goto_12e
    new-instance v7, Ljava/lang/SecurityException;

    const-string v2, "Not allowed to operate with the ownerToken while the root activity of the target task belong to the different app"

    invoke-direct {v7, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 2372
    .local v7, "exception":Ljava/lang/Throwable;
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, v1

    move-object v4, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 2374
    return-void

    .line 2352
    .end local v7    # "exception":Ljava/lang/Throwable;
    .end local v8    # "ownerTask":Lcom/android/server/wm/Task;
    :goto_13e
    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v2, "Not allowed to operate with invalid ownerToken"

    invoke-direct {v7, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 2354
    .restart local v7    # "exception":Ljava/lang/Throwable;
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p0

    move-object v3, v1

    move-object v4, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 2356
    return-void
.end method

.method private deleteTaskFragment(Lcom/android/server/wm/TaskFragment;Lcom/android/server/wm/Transition;)I
    .registers 5
    .param p1, "taskFragment"    # Lcom/android/server/wm/TaskFragment;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 2435
    if-eqz p2, :cond_5

    invoke-virtual {p2, p1}, Lcom/android/server/wm/Transition;->collectExistenceChange(Lcom/android/server/wm/WindowContainer;)V

    .line 2437
    :cond_5
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2438
    const/4 v0, 0x1

    const-string v1, "deleteTaskFragment"

    invoke-virtual {p1, v0, v1}, Lcom/android/server/wm/TaskFragment;->remove(ZLjava/lang/String;)V

    .line 2439
    const/4 v0, 0x2

    return v0
.end method

.method private enforceTaskFragmentConfigChangeAllowed(Ljava/lang/String;Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$Change;Landroid/window/ITaskFragmentOrganizer;)V
    .registers 21
    .param p1, "func"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "wc"    # Lcom/android/server/wm/WindowContainer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "change"    # Landroid/window/WindowContainerTransaction$Change;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "organizer"    # Landroid/window/ITaskFragmentOrganizer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2275
    move-object/from16 v0, p1

    move-object/from16 v1, p4

    const-string v2, "WindowOrganizerController"

    if-nez p2, :cond_e

    .line 2276
    const-string v3, "Attempt to operate on task fragment that no longer exists"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2277
    return-void

    .line 2279
    :cond_e
    invoke-virtual/range {p2 .. p2}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v3

    .line 2280
    .local v3, "tf":Lcom/android/server/wm/TaskFragment;
    const-string v4, ", uid="

    const-string v5, " from pid="

    const-string v6, "Permission Denial: "

    if-eqz v3, :cond_b3

    invoke-virtual {v3, v1}, Lcom/android/server/wm/TaskFragment;->hasTaskFragmentOrganizer(Landroid/window/ITaskFragmentOrganizer;)Z

    move-result v7

    if-eqz v7, :cond_b3

    .line 2289
    invoke-virtual/range {p3 .. p3}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v7

    .line 2290
    .local v7, "originalChangeMask":I
    invoke-virtual/range {p3 .. p3}, Landroid/window/WindowContainerTransaction$Change;->getConfigSetMask()I

    move-result v8

    .line 2291
    .local v8, "originalConfigSetMask":I
    invoke-virtual/range {p3 .. p3}, Landroid/window/WindowContainerTransaction$Change;->getWindowSetMask()I

    move-result v9

    .line 2293
    .local v9, "originalWindowSetMask":I
    move v10, v7

    .line 2294
    .local v10, "changeMaskToBeChecked":I
    move v11, v8

    .line 2295
    .local v11, "configSetMaskToBeChecked":I
    move v12, v9

    .line 2297
    .local v12, "windowSetMaskToBeChecked":I
    move-object/from16 v13, p0

    iget-object v14, v13, Lcom/android/server/wm/WindowOrganizerController;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    invoke-interface/range {p4 .. p4}, Landroid/window/ITaskFragmentOrganizer;->asBinder()Landroid/os/IBinder;

    move-result-object v15

    invoke-virtual {v14, v15}, Lcom/android/server/wm/TaskFragmentOrganizerController;->isSystemOrganizer(Landroid/os/IBinder;)Z

    move-result v14

    if-eqz v14, :cond_43

    .line 2301
    and-int/lit8 v10, v10, -0x9

    .line 2302
    and-int/lit8 v10, v10, -0x2

    .line 2303
    and-int/lit16 v10, v10, -0x81

    .line 2307
    :cond_43
    and-int/lit16 v14, v10, 0x200

    if-eqz v14, :cond_58

    const/high16 v14, 0x20000000

    and-int/2addr v14, v11

    if-eqz v14, :cond_58

    and-int/lit8 v14, v12, 0x1

    if-eqz v14, :cond_58

    .line 2314
    and-int/lit16 v10, v10, -0x201

    .line 2315
    const v14, -0x20000001

    and-int/2addr v11, v14

    .line 2316
    and-int/lit8 v12, v12, -0x2

    .line 2319
    :cond_58
    if-nez v10, :cond_5f

    if-nez v11, :cond_5f

    if-nez v12, :cond_5f

    .line 2323
    return-void

    .line 2326
    :cond_5f
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2327
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v5

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " trying to apply changes of changeMask="

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " configSetMask="

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " windowSetMask="

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " to TaskFragment="

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " TaskFragmentOrganizer="

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2332
    .local v4, "msg":Ljava/lang/String;
    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2333
    new-instance v2, Ljava/lang/SecurityException;

    invoke-direct {v2, v4}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2280
    .end local v4    # "msg":Ljava/lang/String;
    .end local v7    # "originalChangeMask":I
    .end local v8    # "originalConfigSetMask":I
    .end local v9    # "originalWindowSetMask":I
    .end local v10    # "changeMaskToBeChecked":I
    .end local v11    # "configSetMaskToBeChecked":I
    .end local v12    # "windowSetMaskToBeChecked":I
    :cond_b3
    move-object/from16 v13, p0

    .line 2282
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v5

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2283
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v4

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " trying to modify window container not belonging to the TaskFragmentOrganizer="

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 2285
    .restart local v4    # "msg":Ljava/lang/String;
    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2286
    new-instance v2, Ljava/lang/SecurityException;

    invoke-direct {v2, v4}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2
.end method

.method private enforceTaskFragmentOrganized(Ljava/lang/String;Landroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)V
    .registers 7
    .param p1, "func"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "fragmentToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "organizer"    # Landroid/window/ITaskFragmentOrganizer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2248
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2249
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/TaskFragment;

    .line 2253
    .local v0, "tf":Lcom/android/server/wm/TaskFragment;
    if-eqz v0, :cond_13

    invoke-virtual {v0, p3}, Lcom/android/server/wm/TaskFragment;->hasTaskFragmentOrganizer(Landroid/window/ITaskFragmentOrganizer;)Z

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    goto :goto_50

    .line 2254
    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Permission Denial: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " from pid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", uid="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2255
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " trying to modify TaskFragment not belonging to the TaskFragmentOrganizer="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2257
    .local v1, "msg":Ljava/lang/String;
    const-string v2, "WindowOrganizerController"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2258
    new-instance v2, Ljava/lang/SecurityException;

    invoke-direct {v2, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2260
    .end local v1    # "msg":Ljava/lang/String;
    :goto_50
    return-void
.end method

.method private enforceTaskFragmentOrganizerPermission(Ljava/lang/String;Landroid/window/ITaskFragmentOrganizer;Landroid/window/WindowContainerTransaction;)V
    .registers 11
    .param p1, "func"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "organizer"    # Landroid/window/ITaskFragmentOrganizer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "t"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2203
    nop

    .line 2204
    invoke-virtual {p3}, Landroid/window/WindowContainerTransaction;->getChanges()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 2205
    .local v0, "entries":Ljava/util/Iterator;, "Ljava/util/Iterator<Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;>;"
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    .line 2206
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 2207
    .local v1, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/IBinder;

    invoke-static {v2}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v2

    .line 2208
    .local v2, "wc":Lcom/android/server/wm/WindowContainer;
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/window/WindowContainerTransaction$Change;

    invoke-direct {p0, p1, v2, v3, p2}, Lcom/android/server/wm/WindowOrganizerController;->enforceTaskFragmentConfigChangeAllowed(Ljava/lang/String;Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$Change;Landroid/window/ITaskFragmentOrganizer;)V

    .line 2209
    .end local v1    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<Landroid/os/IBinder;Landroid/window/WindowContainerTransaction$Change;>;"
    .end local v2    # "wc":Lcom/android/server/wm/WindowContainer;
    goto :goto_d

    .line 2212
    :cond_2d
    invoke-virtual {p3}, Landroid/window/WindowContainerTransaction;->getHierarchyOps()Ljava/util/List;

    move-result-object v1

    .line 2213
    .local v1, "hops":Ljava/util/List;, "Ljava/util/List<Landroid/window/WindowContainerTransaction$HierarchyOp;>;"
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_37
    if-ltz v2, :cond_aa

    .line 2214
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/window/WindowContainerTransaction$HierarchyOp;

    .line 2215
    .local v3, "hop":Landroid/window/WindowContainerTransaction$HierarchyOp;
    invoke-virtual {v3}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getType()I

    move-result v4

    .line 2217
    .local v4, "type":I
    sparse-switch v4, :sswitch_data_ac

    .line 2232
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Permission Denial: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " from pid="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2233
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", uid="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " trying to apply a hierarchy change that is not allowed for TaskFragmentOrganizer="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 2236
    .local v5, "msg":Ljava/lang/String;
    const-string v6, "WindowOrganizerController"

    invoke-static {v6, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2237
    new-instance v6, Ljava/lang/SecurityException;

    invoke-direct {v6, v5}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 2219
    .end local v5    # "msg":Ljava/lang/String;
    :sswitch_82
    invoke-virtual {v3}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v5

    invoke-direct {p0, p1, v5, p2}, Lcom/android/server/wm/WindowOrganizerController;->enforceTaskFragmentOrganized(Ljava/lang/String;Landroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)V

    .line 2220
    invoke-virtual {v3}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getTaskFragmentOperation()Landroid/window/TaskFragmentOperation;

    move-result-object v5

    if-eqz v5, :cond_a7

    .line 2221
    invoke-virtual {v3}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getTaskFragmentOperation()Landroid/window/TaskFragmentOperation;

    move-result-object v5

    invoke-virtual {v5}, Landroid/window/TaskFragmentOperation;->getSecondaryFragmentToken()Landroid/os/IBinder;

    move-result-object v5

    if-eqz v5, :cond_a7

    .line 2222
    nop

    .line 2223
    invoke-virtual {v3}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getTaskFragmentOperation()Landroid/window/TaskFragmentOperation;

    move-result-object v5

    invoke-virtual {v5}, Landroid/window/TaskFragmentOperation;->getSecondaryFragmentToken()Landroid/os/IBinder;

    move-result-object v5

    .line 2222
    invoke-direct {p0, p1, v5, p2}, Lcom/android/server/wm/WindowOrganizerController;->enforceTaskFragmentOrganized(Ljava/lang/String;Landroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)V

    goto :goto_a7

    .line 2229
    :sswitch_a6
    nop

    .line 2213
    .end local v3    # "hop":Landroid/window/WindowContainerTransaction$HierarchyOp;
    .end local v4    # "type":I
    :cond_a7
    :goto_a7
    add-int/lit8 v2, v2, -0x1

    goto :goto_37

    :cond_aa
    nop

    .line 2240
    .end local v2    # "i":I
    return-void

    :sswitch_data_ac
    .sparse-switch
        0xe -> :sswitch_a6
        0x11 -> :sswitch_82
    .end sparse-switch
.end method

.method private static hasActivityLaunch(Landroid/window/WindowContainerTransaction;)Z
    .registers 4
    .param p0, "wct"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 393
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p0}, Landroid/window/WindowContainerTransaction;->getHierarchyOps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_21

    .line 394
    invoke-virtual {p0}, Landroid/window/WindowContainerTransaction;->getHierarchyOps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/window/WindowContainerTransaction$HierarchyOp;

    invoke-virtual {v1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getType()I

    move-result v1

    const/4 v2, 0x5

    if-ne v1, v2, :cond_1e

    .line 395
    const/4 v1, 0x1

    return v1

    .line 393
    :cond_1e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_21
    nop

    .line 398
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0
.end method

.method private isCreatedTaskFragmentReady(Landroid/window/WindowContainerTransaction;)Z
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 402
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction;->getHierarchyOps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_45

    .line 403
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction;->getHierarchyOps()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/window/WindowContainerTransaction$HierarchyOp;

    .line 404
    .local v1, "op":Landroid/window/WindowContainerTransaction$HierarchyOp;
    invoke-virtual {v1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getType()I

    move-result v2

    const/16 v3, 0x11

    if-ne v2, v3, :cond_42

    .line 405
    invoke-virtual {v1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getTaskFragmentOperation()Landroid/window/TaskFragmentOperation;

    move-result-object v2

    invoke-virtual {v2}, Landroid/window/TaskFragmentOperation;->getOpType()I

    move-result v2

    if-eqz v2, :cond_28

    .line 407
    goto :goto_42

    .line 409
    :cond_28
    invoke-virtual {v1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getTaskFragmentOperation()Landroid/window/TaskFragmentOperation;

    move-result-object v2

    .line 410
    invoke-virtual {v2}, Landroid/window/TaskFragmentOperation;->getTaskFragmentCreationParams()Landroid/window/TaskFragmentCreationParams;

    move-result-object v2

    invoke-virtual {v2}, Landroid/window/TaskFragmentCreationParams;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v2

    .line 411
    .local v2, "tfToken":Landroid/os/IBinder;
    invoke-virtual {p0, v2}, Lcom/android/server/wm/WindowOrganizerController;->getTaskFragment(Landroid/os/IBinder;)Lcom/android/server/wm/TaskFragment;

    move-result-object v3

    .line 412
    .local v3, "taskFragment":Lcom/android/server/wm/TaskFragment;
    if-eqz v3, :cond_42

    invoke-virtual {v3}, Lcom/android/server/wm/TaskFragment;->isReadyToTransit()Z

    move-result v4

    if-nez v4, :cond_42

    .line 413
    const/4 v4, 0x0

    return v4

    .line 402
    .end local v1    # "op":Landroid/window/WindowContainerTransaction$HierarchyOp;
    .end local v2    # "tfToken":Landroid/os/IBinder;
    .end local v3    # "taskFragment":Lcom/android/server/wm/TaskFragment;
    :cond_42
    :goto_42
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_45
    nop

    .line 416
    .end local v0    # "i":I
    const/4 v0, 0x1

    return v0
.end method

.method private isLockTaskModeViolation(Lcom/android/server/wm/WindowContainer;Lcom/android/server/wm/Task;Z)Z
    .registers 8
    .param p1, "parent"    # Lcom/android/server/wm/WindowContainer;
    .param p2, "task"    # Lcom/android/server/wm/Task;
    .param p3, "isInLockTaskMode"    # Z

    .line 1894
    if-eqz p3, :cond_6

    if-eqz p1, :cond_6

    if-nez p2, :cond_7

    :cond_6
    goto :goto_42

    .line 1897
    :cond_7
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getLockTaskController()Lcom/android/server/wm/LockTaskController;

    move-result-object v0

    .line 1898
    .local v0, "lockTaskController":Lcom/android/server/wm/LockTaskController;
    invoke-virtual {v0, p2}, Lcom/android/server/wm/LockTaskController;->isLockTaskModeViolation(Lcom/android/server/wm/Task;)Z

    move-result v1

    .line 1899
    .local v1, "taskViolation":Z
    if-nez v1, :cond_21

    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    if-eqz v2, :cond_21

    .line 1900
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/server/wm/LockTaskController;->isLockTaskModeViolation(Lcom/android/server/wm/Task;)Z

    move-result v1

    .line 1902
    :cond_21
    if-eqz v1, :cond_41

    .line 1903
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t support the operation since in lock task mode violation.  Task: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, " Parent : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WindowOrganizerController"

    invoke-static {v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1906
    :cond_41
    return v1

    .line 1895
    .end local v0    # "lockTaskController":Lcom/android/server/wm/LockTaskController;
    .end local v1    # "taskViolation":Z
    :goto_42
    const/4 v0, 0x0

    return v0
.end method

.method private static synthetic lambda$applyDisplayAreaChanges$8(Landroid/window/WindowContainerTransaction$Change;[ILjava/lang/Object;)V
    .registers 7
    .param p0, "c"    # Landroid/window/WindowContainerTransaction$Change;
    .param p1, "effects"    # [I
    .param p2, "task"    # Ljava/lang/Object;

    .line 933
    move-object v0, p2

    check-cast v0, Lcom/android/server/wm/Task;

    .line 934
    .local v0, "tr":Lcom/android/server/wm/Task;
    invoke-virtual {p0}, Landroid/window/WindowContainerTransaction$Change;->getChangeMask()I

    move-result v1

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_1c

    .line 935
    invoke-virtual {p0}, Landroid/window/WindowContainerTransaction$Change;->getHidden()Z

    move-result v1

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wm/Task;->setForceHidden(IZ)Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 936
    const/4 v1, 0x0

    aget v3, p1, v1

    or-int/2addr v2, v3

    aput v2, p1, v1

    .line 939
    :cond_1c
    return-void
.end method

.method private synthetic lambda$applyHierarchyOp$10(Landroid/window/WindowContainerTransaction$HierarchyOp;Ljava/lang/String;Landroid/os/Bundle;)I
    .registers 14
    .param p1, "hop"    # Landroid/window/WindowContainerTransaction$HierarchyOp;
    .param p2, "resolvedType"    # Ljava/lang/String;
    .param p3, "options"    # Landroid/os/Bundle;

    .line 1199
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mAmInternal:Landroid/app/ActivityManagerInternal;

    .line 1200
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/PendingIntent;->getTarget()Landroid/content/IIntentSender;

    move-result-object v2

    .line 1201
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getPendingIntent()Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/PendingIntent;->getWhitelistToken()Landroid/os/IBinder;

    move-result-object v3

    .line 1202
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getActivityIntent()Landroid/content/Intent;

    move-result-object v5

    .line 1199
    const/4 v4, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, p2

    move-object v9, p3

    invoke-virtual/range {v1 .. v9}, Landroid/app/ActivityManagerInternal;->sendIntentSender(Landroid/content/IIntentSender;Landroid/os/IBinder;ILandroid/content/Intent;Ljava/lang/String;Landroid/content/IIntentReceiver;Ljava/lang/String;Landroid/os/Bundle;)I

    move-result v0

    return v0
.end method

.method private static synthetic lambda$applyHierarchyOp$11(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 2
    .param p0, "activity"    # Lcom/android/server/wm/ActivityRecord;

    .line 1249
    iget-object v0, p0, Lcom/android/server/wm/ActivityRecord;->pictureInPictureArgs:Landroid/app/PictureInPictureParams;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method private synthetic lambda$applyHierarchyOp$9(Lcom/android/server/wm/WindowOrganizerController$CallerInfo;ILcom/android/server/wm/SafeActivityOptions;)I
    .registers 7
    .param p1, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .param p2, "taskId"    # I
    .param p3, "safeOptions"    # Lcom/android/server/wm/SafeActivityOptions;

    .line 1120
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    iget v1, p1, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mPid:I

    iget v2, p1, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mUid:I

    invoke-virtual {v0, v1, v2, p2, p3}, Lcom/android/server/wm/ActivityTaskSupervisor;->startActivityFromRecents(IIILcom/android/server/wm/SafeActivityOptions;)I

    move-result v0

    return v0
.end method

.method private synthetic lambda$applySyncTransaction$0(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/WindowOrganizerController$CallerInfo;Ljava/lang/Boolean;)V
    .registers 11
    .param p1, "t"    # Landroid/window/WindowContainerTransaction;
    .param p2, "syncId"    # I
    .param p3, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .param p4, "deferred"    # Ljava/lang/Boolean;

    .line 261
    const/4 v3, 0x0

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v5

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Z)I

    .line 262
    invoke-virtual {p0, p2}, Lcom/android/server/wm/WindowOrganizerController;->setSyncReady(I)V

    .line 263
    return-void
.end method

.method private synthetic lambda$applySyncTransaction$1(Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;)V
    .registers 3
    .param p1, "syncGroup"    # Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;

    .line 273
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/BLASTSyncEngine;->startSyncSet(Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;)V

    return-void
.end method

.method private synthetic lambda$applySyncTransaction$2(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/WindowOrganizerController$CallerInfo;)V
    .registers 5
    .param p1, "t"    # Landroid/window/WindowContainerTransaction;
    .param p2, "syncId"    # I
    .param p3, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;

    .line 275
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    .line 276
    invoke-virtual {p0, p2}, Lcom/android/server/wm/WindowOrganizerController;->setSyncReady(I)V

    .line 277
    return-void
.end method

.method private static synthetic lambda$applyTaskChanges$7(ILcom/android/server/wm/ActivityRecord;)V
    .registers 2
    .param p0, "childWindowingMode"    # I
    .param p1, "a"    # Lcom/android/server/wm/ActivityRecord;

    .line 887
    invoke-virtual {p1, p0}, Lcom/android/server/wm/ConfigurationContainer;->setWindowingMode(I)V

    return-void
.end method

.method private static synthetic lambda$applyTaskFragmentOperation$12(Lcom/android/server/wm/ActivityRecord;)Z
    .registers 2
    .param p0, "a"    # Lcom/android/server/wm/ActivityRecord;

    .line 1402
    iget-boolean v0, p0, Lcom/android/server/wm/ActivityRecord;->finishing:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private synthetic lambda$applyTaskFragmentOperation$13(Lcom/android/server/wm/TaskFragment;Landroid/content/Intent;Lcom/android/server/wm/SafeActivityOptions;Landroid/os/IBinder;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/os/IBinder;)I
    .registers 16
    .param p1, "taskFragment"    # Lcom/android/server/wm/TaskFragment;
    .param p2, "activityIntent"    # Landroid/content/Intent;
    .param p3, "safeOptions"    # Lcom/android/server/wm/SafeActivityOptions;
    .param p4, "callerActivityToken"    # Landroid/os/IBinder;
    .param p5, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .param p6, "errorCallbackToken"    # Landroid/os/IBinder;

    .line 1422
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getActivityStartController()Lcom/android/server/wm/ActivityStartController;

    move-result-object v1

    iget v6, p5, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mUid:I

    iget v7, p5, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mPid:I

    .line 1423
    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v8, p6

    invoke-virtual/range {v1 .. v8}, Lcom/android/server/wm/ActivityStartController;->startActivityInTaskFragment(Lcom/android/server/wm/TaskFragment;Landroid/content/Intent;Lcom/android/server/wm/SafeActivityOptions;Landroid/os/IBinder;IILandroid/os/IBinder;)I

    move-result v0

    .line 1422
    return v0
.end method

.method private static synthetic lambda$applyTaskFragmentOperation$14(Lcom/android/server/wm/TaskFragment;)Z
    .registers 2
    .param p0, "tf"    # Lcom/android/server/wm/TaskFragment;

    .line 1568
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    return v0
.end method

.method private synthetic lambda$applyTaskFragmentTransactionLocked$5(Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/window/RemoteTransition;Z)V
    .registers 13
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "transition"    # Lcom/android/server/wm/Transition;
    .param p3, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .param p4, "remoteTransition"    # Landroid/window/RemoteTransition;
    .param p5, "deferred"    # Z

    .line 560
    if-eqz p5, :cond_e

    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/TaskFragmentOrganizerController;->isValidTransaction(Landroid/window/WindowContainerTransaction;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 561
    invoke-virtual {p2}, Lcom/android/server/wm/Transition;->abort()V

    .line 562
    return-void

    .line 564
    :cond_e
    const/4 v3, -0x1

    move-object v1, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Z)I

    move-result v0

    nop

    if-nez v0, :cond_27

    iget-object v0, p2, Lcom/android/server/wm/Transition;->mParticipants:Landroid/util/ArraySet;

    .line 565
    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_27

    .line 566
    invoke-virtual {p2}, Lcom/android/server/wm/Transition;->abort()V

    .line 567
    return-void

    .line 569
    :cond_27
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1, p4, v1}, Lcom/android/server/wm/TransitionController;->requestStartTransition(Lcom/android/server/wm/Transition;Lcom/android/server/wm/Task;Landroid/window/RemoteTransition;Landroid/window/TransitionRequestInfo$DisplayChange;)Lcom/android/server/wm/Transition;

    .line 571
    invoke-direct {p0, p2, p1}, Lcom/android/server/wm/WindowOrganizerController;->setAllReadyIfNeeded(Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;)V

    .line 572
    return-void
.end method

.method private static synthetic lambda$applyTransaction$6(Lcom/android/server/wm/ActivityRecord;)V
    .registers 2
    .param p0, "r"    # Lcom/android/server/wm/ActivityRecord;

    .line 767
    invoke-virtual {p0}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 768
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/server/wm/ActivityRecord;->ensureActivityConfiguration(Z)Z

    .line 770
    :cond_a
    return-void
.end method

.method private synthetic lambda$reparentChildrenTasksHierarchyOp$16(Lcom/android/server/wm/WindowContainer;ZLcom/android/server/wm/TaskDisplayArea;Landroid/window/WindowContainerTransaction$HierarchyOp;Lcom/android/server/wm/WindowContainer;ZLjava/util/ArrayList;Lcom/android/server/wm/Task;)Z
    .registers 13
    .param p1, "finalCurrentParent"    # Lcom/android/server/wm/WindowContainer;
    .param p2, "newParentInMultiWindow"    # Z
    .param p3, "newParentTda"    # Lcom/android/server/wm/TaskDisplayArea;
    .param p4, "hop"    # Landroid/window/WindowContainerTransaction$HierarchyOp;
    .param p5, "finalNewParent"    # Lcom/android/server/wm/WindowContainer;
    .param p6, "isInLockTaskMode"    # Z
    .param p7, "tasksToReparent"    # Ljava/util/ArrayList;
    .param p8, "task"    # Lcom/android/server/wm/Task;

    .line 1956
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " Processing task="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "WindowOrganizerController"

    invoke-static {v1, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1958
    iget-boolean v0, p8, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    const/4 v2, 0x0

    if-nez v0, :cond_21

    invoke-virtual {p8}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    if-eq v0, p1, :cond_23

    :cond_21
    goto/16 :goto_95

    .line 1963
    :cond_23
    if-eqz p2, :cond_40

    invoke-virtual {p8, p3}, Lcom/android/server/wm/TaskFragment;->supportsMultiWindowInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;)Z

    move-result v0

    if-nez v0, :cond_40

    .line 1964
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "reparentChildrenTasksHierarchyOp non-resizeable task to multi window, task="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1966
    return v2

    .line 1968
    :cond_40
    invoke-virtual {p4}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getActivityTypes()[I

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v0

    if-nez v0, :cond_59

    .line 1969
    invoke-virtual {p4}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getActivityTypes()[I

    move-result-object v0

    invoke-virtual {p8}, Lcom/android/server/wm/TaskFragment;->getActivityType()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v0

    if-nez v0, :cond_59

    .line 1970
    return v2

    .line 1972
    :cond_59
    invoke-virtual {p4}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getWindowingModes()[I

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/util/ArrayUtils;->isEmpty([I)Z

    move-result v0

    if-nez v0, :cond_72

    .line 1973
    invoke-virtual {p4}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getWindowingModes()[I

    move-result-object v0

    invoke-virtual {p8}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/internal/util/ArrayUtils;->contains([II)Z

    move-result v0

    if-nez v0, :cond_72

    .line 1974
    return v2

    .line 1976
    :cond_72
    invoke-direct {p0, p5, p8, p6}, Lcom/android/server/wm/WindowOrganizerController;->isLockTaskModeViolation(Lcom/android/server/wm/WindowContainer;Lcom/android/server/wm/Task;Z)Z

    move-result v0

    if-eqz v0, :cond_79

    .line 1977
    return v2

    .line 1980
    :cond_79
    invoke-virtual {p4}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v0

    if-eqz v0, :cond_83

    .line 1981
    invoke-virtual {p7, v2, p8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_86

    .line 1983
    :cond_83
    invoke-virtual {p7, p8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1985
    :goto_86
    invoke-virtual {p4}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getReparentTopOnly()Z

    move-result v0

    if-eqz v0, :cond_94

    invoke-virtual {p7}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_94

    move v2, v1

    :cond_94
    return v2

    .line 1961
    :goto_95
    return v2
.end method

.method private synthetic lambda$startTransition$3(Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition$ReadyCondition;ZZ)V
    .registers 14
    .param p1, "nextTransition"    # Lcom/android/server/wm/Transition;
    .param p2, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p3, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .param p4, "wctApplied"    # Lcom/android/server/wm/Transition$ReadyCondition;
    .param p5, "needsSetReady"    # Z
    .param p6, "deferred"    # Z

    .line 333
    invoke-virtual {p1}, Lcom/android/server/wm/Transition;->start()V

    .line 334
    iget-object v0, p1, Lcom/android/server/wm/Transition;->mLogger:Lcom/android/server/wm/TransitionController$Logger;

    iput-object p2, v0, Lcom/android/server/wm/TransitionController$Logger;->mStartWCT:Landroid/window/WindowContainerTransaction;

    .line 335
    const/4 v3, -0x1

    move-object v1, p0

    move-object v2, p2

    move-object v4, p1

    move-object v5, p3

    move v6, p6

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Z)I

    .line 337
    invoke-virtual {p4}, Lcom/android/server/wm/Transition$ReadyCondition;->meet()V

    .line 338
    if-eqz p5, :cond_18

    .line 339
    invoke-direct {p0, p1, p2}, Lcom/android/server/wm/WindowOrganizerController;->setAllReadyIfNeeded(Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;)V

    .line 341
    :cond_18
    return-void
.end method

.method private synthetic lambda$startTransition$4(Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition$ReadyCondition;)V
    .registers 7
    .param p1, "transition"    # Lcom/android/server/wm/Transition;
    .param p2, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p3, "caller"    # Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .param p4, "wctApplied"    # Lcom/android/server/wm/Transition$ReadyCondition;

    .line 368
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 369
    :try_start_8
    invoke-virtual {p1}, Lcom/android/server/wm/Transition;->start()V

    .line 370
    const/4 v1, -0x1

    invoke-direct {p0, p2, v1, p1, p3}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    .line 371
    if-eqz p4, :cond_17

    .line 372
    invoke-virtual {p4}, Lcom/android/server/wm/Transition$ReadyCondition;->meet()V

    goto :goto_17

    .line 374
    :catchall_15
    move-exception v1

    goto :goto_1c

    :cond_17
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_8 .. :try_end_18} :catchall_15

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .line 375
    return-void

    .line 374
    :goto_1c
    :try_start_1c
    monitor-exit v0
    :try_end_1d
    .catchall {:try_start_1c .. :try_end_1d} :catchall_15

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private synthetic lambda$waitAsyncStart$15([Ljava/lang/Integer;Ljava/util/function/IntSupplier;)V
    .registers 6
    .param p1, "starterResult"    # [Ljava/lang/Integer;
    .param p2, "startActivity"    # Ljava/util/function/IntSupplier;

    .line 1798
    const/4 v0, 0x0

    :try_start_1
    invoke-interface {p2}, Ljava/util/function/IntSupplier;->getAsInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, p1, v0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    .line 1802
    goto :goto_1a

    .line 1799
    :catchall_c
    move-exception v1

    .line 1800
    .local v1, "t":Ljava/lang/Throwable;
    const/16 v2, -0x60

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, p1, v0

    .line 1801
    const-string v0, "WindowOrganizerController"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1803
    .end local v1    # "t":Ljava/lang/Throwable;
    :goto_1a
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 1804
    :try_start_20
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    .line 1805
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_20 .. :try_end_26} :catchall_2a

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .line 1806
    return-void

    .line 1805
    :catchall_2a
    move-exception v1

    :try_start_2b
    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_2b .. :try_end_2c} :catchall_2a

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v1
.end method

.method private prepareSyncWithOrganizer(Landroid/window/IWindowContainerTransactionCallback;)Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;
    .registers 5
    .param p1, "callback"    # Landroid/window/IWindowContainerTransactionCallback;

    .line 2097
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    .line 2098
    const-string v1, "Organizer"

    invoke-virtual {v0, p0, v1}, Lcom/android/server/wm/BLASTSyncEngine;->prepareSyncSet(Lcom/android/server/wm/BLASTSyncEngine$TransactionReadyListener;Ljava/lang/String;)Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;

    move-result-object v0

    .line 2099
    .local v0, "s":Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransactionCallbacksByPendingSyncId:Ljava/util/HashMap;

    iget v2, v0, Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;->mSyncId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2100
    return-object v0
.end method

.method private reparentChildrenTasksHierarchyOp(Landroid/window/WindowContainerTransaction$HierarchyOp;Lcom/android/server/wm/Transition;IZ)I
    .registers 23
    .param p1, "hop"    # Landroid/window/WindowContainerTransaction$HierarchyOp;
    .param p2, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "syncId"    # I
    .param p4, "isInLockTaskMode"    # Z

    .line 1911
    move-object/from16 v9, p1

    move-object/from16 v10, p2

    move/from16 v11, p3

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    .line 1912
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    goto :goto_17

    :cond_16
    move-object v0, v1

    .line 1913
    .local v0, "currentParent":Lcom/android/server/wm/WindowContainer;, "Lcom/android/server/wm/WindowContainer<*>;"
    :goto_17
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getNewParent()Landroid/os/IBinder;

    move-result-object v2

    if-eqz v2, :cond_26

    .line 1914
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getNewParent()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    goto :goto_27

    :cond_26
    nop

    .line 1915
    .local v1, "newParent":Lcom/android/server/wm/WindowContainer;
    :goto_27
    if-nez v0, :cond_2b

    if-eqz v1, :cond_2c

    :cond_2b
    goto :goto_43

    .line 1916
    :cond_2c
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "reparentChildrenTasksHierarchyOp: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1917
    :goto_43
    if-nez v0, :cond_54

    .line 1918
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/DisplayContent;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    move-object v12, v0

    move-object v13, v1

    goto :goto_67

    .line 1919
    :cond_54
    if-nez v1, :cond_65

    .line 1920
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/DisplayContent;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v1

    move-object v12, v0

    move-object v13, v1

    goto :goto_67

    .line 1919
    :cond_65
    move-object v12, v0

    move-object v13, v1

    .line 1923
    .end local v0    # "currentParent":Lcom/android/server/wm/WindowContainer;, "Lcom/android/server/wm/WindowContainer<*>;"
    .end local v1    # "newParent":Lcom/android/server/wm/WindowContainer;
    .local v12, "currentParent":Lcom/android/server/wm/WindowContainer;, "Lcom/android/server/wm/WindowContainer<*>;"
    .local v13, "newParent":Lcom/android/server/wm/WindowContainer;
    :goto_67
    const/4 v14, 0x0

    const-string v0, "WindowOrganizerController"

    if-ne v12, v13, :cond_81

    .line 1924
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reparentChildrenTasksHierarchyOp parent not changing: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1925
    return v14

    .line 1927
    :cond_81
    invoke-virtual {v12}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v1

    const-string v3, " hop="

    if-nez v1, :cond_a4

    .line 1928
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reparentChildrenTasksHierarchyOp currentParent detached="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1930
    return v14

    .line 1932
    :cond_a4
    invoke-virtual {v13}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v1

    if-nez v1, :cond_c5

    .line 1933
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reparentChildrenTasksHierarchyOp newParent detached="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1935
    return v14

    .line 1937
    :cond_c5
    invoke-virtual {v13}, Lcom/android/server/wm/ConfigurationContainer;->inPinnedWindowingMode()Z

    move-result v1

    if-eqz v1, :cond_e6

    .line 1938
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "reparentChildrenTasksHierarchyOp newParent in PIP="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1940
    return v14

    .line 1943
    :cond_e6
    invoke-virtual {v13}, Lcom/android/server/wm/ConfigurationContainer;->inMultiWindowMode()Z

    move-result v15

    .line 1944
    .local v15, "newParentInMultiWindow":Z
    invoke-virtual {v13}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v1

    if-eqz v1, :cond_fa

    .line 1945
    invoke-virtual {v13}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v1

    move-object v4, v1

    goto :goto_ff

    .line 1946
    :cond_fa
    invoke-virtual {v13}, Lcom/android/server/wm/WindowContainer;->asTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v1

    move-object v4, v1

    :goto_ff
    nop

    .line 1947
    .local v4, "newParentTda":Lcom/android/server/wm/TaskDisplayArea;
    move-object v2, v12

    .line 1948
    .local v2, "finalCurrentParent":Lcom/android/server/wm/WindowContainer;
    move-object v6, v13

    .line 1949
    .local v6, "finalNewParent":Lcom/android/server/wm/WindowContainer;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "reparentChildrenTasksHierarchyOp currentParent="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " newParent="

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1953
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v0

    .line 1955
    .local v8, "tasksToReparent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    new-instance v7, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda3;

    move-object v0, v7

    move-object/from16 v1, p0

    move v3, v15

    move-object/from16 v5, p1

    move-object v14, v7

    move/from16 v7, p4

    move-object/from16 v16, v8

    .end local v8    # "tasksToReparent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    .local v16, "tasksToReparent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    invoke-direct/range {v0 .. v8}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/WindowContainer;ZLcom/android/server/wm/TaskDisplayArea;Landroid/window/WindowContainerTransaction$HierarchyOp;Lcom/android/server/wm/WindowContainer;ZLjava/util/ArrayList;)V

    invoke-virtual {v12, v14}, Lcom/android/server/wm/WindowContainer;->forAllTasks(Ljava/util/function/Predicate;)Z

    .line 1988
    invoke-virtual/range {v16 .. v16}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 1989
    .local v0, "count":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_142
    if-ge v1, v0, :cond_191

    .line 1990
    move-object/from16 v3, v16

    .end local v16    # "tasksToReparent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    .local v3, "tasksToReparent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wm/Task;

    .line 1991
    .local v5, "task":Lcom/android/server/wm/Task;
    if-ltz v11, :cond_154

    .line 1992
    move-object/from16 v7, p0

    invoke-virtual {v7, v11, v5}, Lcom/android/server/wm/WindowOrganizerController;->addToSyncSet(ILcom/android/server/wm/WindowContainer;)V

    goto :goto_156

    .line 1991
    :cond_154
    move-object/from16 v7, p0

    .line 1994
    :goto_156
    if-eqz v10, :cond_15b

    invoke-virtual {v10, v5}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 1996
    :cond_15b
    instance-of v8, v13, Lcom/android/server/wm/TaskDisplayArea;

    if-eqz v8, :cond_16f

    .line 1998
    move-object v8, v13

    check-cast v8, Lcom/android/server/wm/TaskDisplayArea;

    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v14

    invoke-virtual {v5, v8, v14}, Lcom/android/server/wm/Task;->reparent(Lcom/android/server/wm/TaskDisplayArea;Z)V

    move/from16 v16, v0

    move-object/from16 v17, v2

    const/4 v2, 0x0

    goto :goto_188

    .line 2000
    :cond_16f
    move-object v8, v13

    check-cast v8, Lcom/android/server/wm/Task;

    .line 2001
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v14

    if-eqz v14, :cond_17c

    const v14, 0x7fffffff

    goto :goto_17e

    :cond_17c
    const/high16 v14, -0x80000000

    .line 2000
    :goto_17e
    move/from16 v16, v0

    .end local v0    # "count":I
    .local v16, "count":I
    const-string v0, "processChildrenTaskReparentHierarchyOp"

    move-object/from16 v17, v2

    const/4 v2, 0x0

    .end local v2    # "finalCurrentParent":Lcom/android/server/wm/WindowContainer;
    .local v17, "finalCurrentParent":Lcom/android/server/wm/WindowContainer;
    invoke-virtual {v5, v8, v14, v2, v0}, Lcom/android/server/wm/Task;->reparent(Lcom/android/server/wm/Task;IZLjava/lang/String;)V

    .line 1989
    .end local v5    # "task":Lcom/android/server/wm/Task;
    :goto_188
    add-int/lit8 v1, v1, 0x1

    move/from16 v0, v16

    move-object/from16 v2, v17

    move-object/from16 v16, v3

    goto :goto_142

    .end local v3    # "tasksToReparent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    .end local v17    # "finalCurrentParent":Lcom/android/server/wm/WindowContainer;
    .restart local v0    # "count":I
    .restart local v2    # "finalCurrentParent":Lcom/android/server/wm/WindowContainer;
    .local v16, "tasksToReparent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    :cond_191
    move-object/from16 v7, p0

    move-object/from16 v17, v2

    move-object/from16 v3, v16

    move/from16 v16, v0

    .line 2006
    .end local v0    # "count":I
    .end local v1    # "i":I
    .end local v2    # "finalCurrentParent":Lcom/android/server/wm/WindowContainer;
    .restart local v3    # "tasksToReparent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/server/wm/Task;>;"
    .local v16, "count":I
    .restart local v17    # "finalCurrentParent":Lcom/android/server/wm/WindowContainer;
    if-eqz v10, :cond_19e

    invoke-virtual {v10, v13}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 2008
    :cond_19e
    const/4 v0, 0x2

    return v0
.end method

.method private static runAfterTransition(Lcom/android/server/wm/Transition;Ljava/lang/Runnable;)V
    .registers 2
    .param p0, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p1, "runnable"    # Ljava/lang/Runnable;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 1699
    if-nez p0, :cond_6

    .line 1700
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    goto :goto_9

    .line 1702
    :cond_6
    invoke-virtual {p0, p1}, Lcom/android/server/wm/Transition;->addTransitionEndedListener(Ljava/lang/Runnable;)V

    .line 1704
    :goto_9
    return-void
.end method

.method private sanitizeAndApplyHierarchyOp(Lcom/android/server/wm/WindowContainer;Landroid/window/WindowContainerTransaction$HierarchyOp;)I
    .registers 14
    .param p1, "container"    # Lcom/android/server/wm/WindowContainer;
    .param p2, "hop"    # Landroid/window/WindowContainerTransaction$HierarchyOp;

    .line 1818
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 1819
    .local v0, "task":Lcom/android/server/wm/Task;
    if-eqz v0, :cond_168

    .line 1822
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getDisplayContent()Lcom/android/server/wm/DisplayContent;

    move-result-object v1

    .line 1823
    .local v1, "dc":Lcom/android/server/wm/DisplayContent;
    const-string v2, "WindowOrganizerController"

    const/4 v3, 0x0

    if-nez v1, :cond_24

    .line 1824
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Container is no longer attached: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1825
    return v3

    .line 1827
    :cond_24
    move-object v4, v0

    .line 1829
    .local v4, "as":Lcom/android/server/wm/Task;
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$HierarchyOp;->isReparent()Z

    move-result v5

    const/high16 v6, -0x80000000

    const v7, 0x7fffffff

    if-eqz v5, :cond_137

    .line 1830
    nop

    .line 1831
    invoke-virtual {v0}, Lcom/android/server/wm/Task;->isRootTask()Z

    move-result v5

    if-nez v5, :cond_43

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v5

    iget-boolean v5, v5, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    if-eqz v5, :cond_44

    :cond_43
    goto :goto_46

    :cond_44
    move v5, v3

    goto :goto_47

    :goto_46
    const/4 v5, 0x1

    .line 1832
    .local v5, "isNonOrganizedRootableTask":Z
    :goto_47
    if-eqz v5, :cond_120

    .line 1833
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getNewParent()Landroid/os/IBinder;

    move-result-object v8

    if-nez v8, :cond_54

    .line 1834
    invoke-virtual {v1}, Lcom/android/server/wm/DisplayContent;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v8

    goto :goto_5c

    .line 1835
    :cond_54
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getNewParent()Landroid/os/IBinder;

    move-result-object v8

    invoke-static {v8}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v8

    :goto_5c
    nop

    .line 1836
    .local v8, "newParent":Lcom/android/server/wm/WindowContainer;
    if-nez v8, :cond_65

    .line 1837
    const-string v6, "Can\'t resolve parent window from token"

    invoke-static {v2, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1838
    return v3

    .line 1840
    :cond_65
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v9

    if-eq v9, v8, :cond_104

    .line 1841
    invoke-virtual {v8}, Lcom/android/server/wm/WindowContainer;->asTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v9

    if-eqz v9, :cond_7e

    .line 1843
    invoke-virtual {v8}, Lcom/android/server/wm/WindowContainer;->asTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v2

    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v3

    invoke-virtual {v4, v2, v3}, Lcom/android/server/wm/Task;->reparent(Lcom/android/server/wm/TaskDisplayArea;Z)V

    goto/16 :goto_11e

    .line 1844
    :cond_7e
    invoke-virtual {v8}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v9

    if-eqz v9, :cond_ed

    .line 1845
    invoke-virtual {v8}, Lcom/android/server/wm/ConfigurationContainer;->inMultiWindowMode()Z

    move-result v9

    if-eqz v9, :cond_dd

    invoke-virtual {v0}, Lcom/android/server/wm/Task;->isLeafTask()Z

    move-result v9

    if-eqz v9, :cond_dd

    .line 1846
    invoke-virtual {v8}, Lcom/android/server/wm/ConfigurationContainer;->inPinnedWindowingMode()Z

    move-result v9

    const-string v10, " task="

    if-eqz v9, :cond_b3

    .line 1847
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Can\'t support moving a task to another PIP window... newParent="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1849
    return v3

    .line 1851
    :cond_b3
    nop

    .line 1852
    invoke-virtual {v8}, Lcom/android/server/wm/WindowContainer;->asTask()Lcom/android/server/wm/Task;

    move-result-object v9

    invoke-virtual {v9}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v9

    .line 1851
    invoke-virtual {v0, v9}, Lcom/android/server/wm/TaskFragment;->supportsMultiWindowInDisplayArea(Lcom/android/server/wm/TaskDisplayArea;)Z

    move-result v9

    if-nez v9, :cond_dd

    .line 1853
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Can\'t support task that doesn\'t support multi-window mode in multi-window mode... newParent="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1856
    return v3

    .line 1859
    :cond_dd
    move-object v2, v8

    check-cast v2, Lcom/android/server/wm/Task;

    .line 1860
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v9

    if-eqz v9, :cond_e7

    move v6, v7

    .line 1859
    :cond_e7
    const-string v7, "sanitizeAndApplyHierarchyOp"

    invoke-virtual {v0, v2, v6, v3, v7}, Lcom/android/server/wm/Task;->reparent(Lcom/android/server/wm/Task;IZLjava/lang/String;)V

    goto :goto_11e

    .line 1863
    :cond_ed
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Can only reparent task to another task or taskDisplayArea, but not "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1868
    :cond_104
    instance-of v2, v8, Lcom/android/server/wm/TaskDisplayArea;

    if-nez v2, :cond_10a

    .line 1869
    move-object v2, v8

    goto :goto_10e

    :cond_10a
    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v2

    :goto_10e
    check-cast v2, Lcom/android/server/wm/Task;

    .line 1870
    .local v2, "rootTask":Lcom/android/server/wm/Task;
    invoke-virtual {v4}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v9

    .line 1871
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v10

    if-eqz v10, :cond_11b

    move v6, v7

    .line 1870
    :cond_11b
    invoke-virtual {v9, v6, v2, v3}, Lcom/android/server/wm/TaskDisplayArea;->positionChildAt(ILcom/android/server/wm/WindowContainer;Z)V

    .line 1874
    .end local v2    # "rootTask":Lcom/android/server/wm/Task;
    .end local v8    # "newParent":Lcom/android/server/wm/WindowContainer;
    :goto_11e
    nop

    .line 1877
    .end local v5    # "isNonOrganizedRootableTask":Z
    goto :goto_166

    .line 1875
    .restart local v5    # "isNonOrganizedRootableTask":Z
    :cond_120
    new-instance v2, Ljava/lang/RuntimeException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Reparenting leaf Tasks is not supported now. "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 1878
    .end local v5    # "isNonOrganizedRootableTask":Z
    :cond_137
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v2

    if-eqz v2, :cond_154

    invoke-virtual {v0}, Lcom/android/server/wm/Task;->isRootTask()Z

    move-result v2

    if-eqz v2, :cond_154

    .line 1879
    nop

    .line 1880
    invoke-virtual {v0}, Lcom/android/server/wm/TaskFragment;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/server/wm/TaskDisplayArea;->getTopRootTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 1879
    invoke-static {v2}, Lcom/android/server/wm/Task;->findEnterPipOnTaskSwitchCandidate(Lcom/android/server/wm/Task;)Lcom/android/server/wm/ActivityRecord;

    move-result-object v2

    .line 1881
    .local v2, "pipCandidate":Lcom/android/server/wm/ActivityRecord;
    const/4 v3, 0x0

    invoke-static {v2, v0, v3, v3}, Lcom/android/server/wm/Task;->enableEnterPipOnTaskSwitch(Lcom/android/server/wm/ActivityRecord;Lcom/android/server/wm/Task;Lcom/android/server/wm/ActivityRecord;Landroid/app/ActivityOptions;)V

    .line 1885
    .end local v2    # "pipCandidate":Lcom/android/server/wm/ActivityRecord;
    :cond_154
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v2

    .line 1886
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getToTop()Z

    move-result v3

    if-eqz v3, :cond_15f

    move v6, v7

    .line 1887
    :cond_15f
    invoke-virtual {p2}, Landroid/window/WindowContainerTransaction$HierarchyOp;->includingParents()Z

    move-result v3

    .line 1885
    invoke-virtual {v2, v6, v0, v3}, Lcom/android/server/wm/WindowContainer;->positionChildAt(ILcom/android/server/wm/WindowContainer;Z)V

    .line 1889
    :goto_166
    const/4 v2, 0x2

    return v2

    .line 1820
    .end local v1    # "dc":Lcom/android/server/wm/DisplayContent;
    .end local v4    # "as":Lcom/android/server/wm/Task;
    :cond_168
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid container in hierarchy op"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private sanitizeWindowContainer(Lcom/android/server/wm/WindowContainer;)V
    .registers 4
    .param p1, "wc"    # Lcom/android/server/wm/WindowContainer;

    .line 2054
    instance-of v0, p1, Lcom/android/server/wm/TaskFragment;

    if-nez v0, :cond_8

    instance-of v0, p1, Lcom/android/server/wm/DisplayArea;

    if-eqz v0, :cond_9

    :cond_8
    goto :goto_11

    .line 2055
    :cond_9
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Invalid token in task fragment or displayArea transaction"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2057
    :goto_11
    return-void
.end method

.method private setAdjacentRootsHierarchyOp(Landroid/window/WindowContainerTransaction$HierarchyOp;)I
    .registers 9
    .param p1, "hop"    # Landroid/window/WindowContainerTransaction$HierarchyOp;

    .line 2012
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    .line 2013
    .local v0, "wc1":Lcom/android/server/wm/WindowContainer;
    const-string v1, "Attempt to operate on unknown or detached container: "

    const-string v2, "WindowOrganizerController"

    const/4 v3, 0x0

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v4

    if-nez v4, :cond_16

    :cond_15
    goto :goto_75

    .line 2017
    :cond_16
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v4

    .line 2018
    .local v4, "root1":Lcom/android/server/wm/TaskFragment;
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getAdjacentRoot()Landroid/os/IBinder;

    move-result-object v5

    invoke-static {v5}, Lcom/android/server/wm/WindowContainer;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/WindowContainer;

    move-result-object v5

    .line 2019
    .local v5, "wc2":Lcom/android/server/wm/WindowContainer;
    if-eqz v5, :cond_2a

    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->isAttached()Z

    move-result v6

    if-nez v6, :cond_2b

    :cond_2a
    goto :goto_62

    .line 2023
    :cond_2b
    invoke-virtual {v5}, Lcom/android/server/wm/WindowContainer;->asTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    .line 2024
    .local v1, "root2":Lcom/android/server/wm/TaskFragment;
    iget-boolean v2, v4, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    if-eqz v2, :cond_43

    iget-boolean v2, v1, Lcom/android/server/wm/TaskFragment;->mCreatedByOrganizer:Z

    if-eqz v2, :cond_43

    .line 2028
    invoke-virtual {v4}, Lcom/android/server/wm/TaskFragment;->getAdjacentTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v2

    if-ne v2, v1, :cond_3e

    .line 2029
    return v3

    .line 2031
    :cond_3e
    invoke-virtual {v4, v1}, Lcom/android/server/wm/TaskFragment;->setAdjacentTaskFragment(Lcom/android/server/wm/TaskFragment;)V

    .line 2032
    const/4 v2, 0x2

    return v2

    .line 2025
    :cond_43
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "setAdjacentRootsHierarchyOp: Not created by organizer root1="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " root2="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 2020
    .end local v1    # "root2":Lcom/android/server/wm/TaskFragment;
    :goto_62
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2021
    return v3

    .line 2014
    .end local v4    # "root1":Lcom/android/server/wm/TaskFragment;
    .end local v5    # "wc2":Lcom/android/server/wm/WindowContainer;
    :goto_75
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2015
    return v3
.end method

.method private setAllReadyIfNeeded(Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;)V
    .registers 4
    .param p1, "transition"    # Lcom/android/server/wm/Transition;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "wct"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 422
    invoke-static {p2}, Lcom/android/server/wm/WindowOrganizerController;->hasActivityLaunch(Landroid/window/WindowContainerTransaction;)Z

    move-result v0

    nop

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 423
    invoke-virtual {v0}, Lcom/android/server/wm/RootWindowContainer;->allPausedActivitiesComplete()Z

    move-result v0

    if-nez v0, :cond_12

    .line 426
    return-void

    .line 428
    :cond_12
    invoke-direct {p0, p2}, Lcom/android/server/wm/WindowOrganizerController;->isCreatedTaskFragmentReady(Landroid/window/WindowContainerTransaction;)Z

    move-result v0

    if-nez v0, :cond_19

    .line 435
    return-void

    .line 438
    :cond_19
    invoke-virtual {p1}, Lcom/android/server/wm/Transition;->setAllReady()V

    .line 439
    return-void
.end method

.method private startTransition(ILandroid/os/IBinder;Landroid/window/WindowContainerTransaction;)Landroid/os/IBinder;
    .registers 22
    .param p1, "type"    # I
    .param p2, "transitionToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "t"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 300
    move-object/from16 v8, p0

    move/from16 v9, p1

    move-object/from16 v10, p3

    const-string v0, "startTransition()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 301
    new-instance v0, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;

    invoke-direct {v0}, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;-><init>()V

    move-object v11, v0

    .line 302
    .local v11, "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v12

    .line 304
    .local v12, "ident":J
    :try_start_15
    iget-object v14, v8, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v14
    :try_end_1b
    .catchall {:try_start_15 .. :try_end_1b} :catchall_12d

    .line 305
    :try_start_1b
    invoke-static/range {p2 .. p2}, Lcom/android/server/wm/Transition;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/Transition;

    move-result-object v0

    .line 306
    .local v0, "transition":Lcom/android/server/wm/Transition;
    iget-object v1, v8, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v1}, Lcom/android/server/wm/TransitionController;->getTransitionPlayer()Landroid/window/ITransitionPlayer;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-nez v1, :cond_4a

    if-nez v0, :cond_4a

    .line 307
    const-string v1, "WindowOrganizerController"

    const-string v4, "Using shell transitions API for legacy transitions."

    invoke-static {v1, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 308
    if-eqz v10, :cond_42

    .line 312
    invoke-direct {v8, v10, v3, v2, v11}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    .line 313
    monitor-exit v14
    :try_end_38
    .catchall {:try_start_1b .. :try_end_38} :catchall_3f

    .line 388
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 313
    return-object v2

    .line 386
    .end local v0    # "transition":Lcom/android/server/wm/Transition;
    :catchall_3f
    move-exception v0

    goto/16 :goto_128

    .line 309
    .restart local v0    # "transition":Lcom/android/server/wm/Transition;
    :cond_42
    :try_start_42
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Can\'t use legacy transitions in compatibility mode with no WCT."

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v11    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v12    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "type":I
    .end local p2    # "transitionToken":Landroid/os/IBinder;
    .end local p3    # "t":Landroid/window/WindowContainerTransaction;
    throw v1

    .line 316
    .restart local v11    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local v12    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "type":I
    .restart local p2    # "transitionToken":Landroid/os/IBinder;
    .restart local p3    # "t":Landroid/window/WindowContainerTransaction;
    :cond_4a
    if-eqz v10, :cond_4e

    move-object v1, v10

    goto :goto_53

    :cond_4e
    new-instance v1, Landroid/window/WindowContainerTransaction;

    invoke-direct {v1}, Landroid/window/WindowContainerTransaction;-><init>()V
    :try_end_53
    .catchall {:try_start_42 .. :try_end_53} :catchall_3f

    :goto_53
    move-object v15, v1

    .line 317
    .local v15, "wct":Landroid/window/WindowContainerTransaction;
    if-nez v0, :cond_af

    .line 318
    if-ltz v9, :cond_a5

    .line 324
    :try_start_58
    new-instance v1, Lcom/android/server/wm/Transition$ReadyCondition;

    const-string v2, "start WCT applied"

    invoke-direct {v1, v2}, Lcom/android/server/wm/Transition$ReadyCondition;-><init>(Ljava/lang/String;)V

    move-object v6, v1

    .line 326
    .local v6, "wctApplied":Lcom/android/server/wm/Transition$ReadyCondition;
    const/4 v1, 0x0

    if-eqz v10, :cond_66

    const/4 v2, 0x1

    move v7, v2

    goto :goto_67

    :cond_66
    move v7, v1

    .line 327
    .local v7, "needsSetReady":Z
    :goto_67
    new-instance v2, Lcom/android/server/wm/Transition;

    iget-object v3, v8, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    iget-object v4, v8, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v4, v4, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    invoke-direct {v2, v9, v1, v3, v4}, Lcom/android/server/wm/Transition;-><init>(IILcom/android/server/wm/TransitionController;Lcom/android/server/wm/BLASTSyncEngine;)V

    move-object v5, v2

    .line 329
    .local v5, "nextTransition":Lcom/android/server/wm/Transition;
    iget-object v1, v5, Lcom/android/server/wm/Transition;->mReadyTracker:Lcom/android/server/wm/Transition$ReadyTracker;

    invoke-virtual {v1, v6}, Lcom/android/server/wm/Transition$ReadyTracker;->add(Lcom/android/server/wm/Transition$ReadyCondition;)V

    .line 330
    invoke-virtual {v5, v15}, Lcom/android/server/wm/Transition;->calcParallelCollectType(Landroid/window/WindowContainerTransaction;)V

    .line 331
    iget-object v4, v8, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    new-instance v3, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda11;

    move-object v1, v3

    move-object/from16 v2, p0

    move-object v9, v3

    move-object v3, v5

    move-object v8, v4

    move-object v4, v15

    move-object/from16 v16, v15

    move-object v15, v5

    .end local v5    # "nextTransition":Lcom/android/server/wm/Transition;
    .local v15, "nextTransition":Lcom/android/server/wm/Transition;
    .local v16, "wct":Landroid/window/WindowContainerTransaction;
    move-object v5, v11

    move-object/from16 v17, v6

    .end local v6    # "wctApplied":Lcom/android/server/wm/Transition$ReadyCondition;
    .local v17, "wctApplied":Lcom/android/server/wm/Transition$ReadyCondition;
    invoke-direct/range {v1 .. v7}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition$ReadyCondition;Z)V

    invoke-virtual {v8, v15, v9}, Lcom/android/server/wm/TransitionController;->startCollectOrQueue(Lcom/android/server/wm/Transition;Lcom/android/server/wm/TransitionController$OnStartCollect;)Z

    .line 342
    invoke-virtual {v15}, Lcom/android/server/wm/Transition;->getToken()Landroid/os/IBinder;

    move-result-object v1

    monitor-exit v14
    :try_end_99
    .catchall {:try_start_58 .. :try_end_99} :catchall_a0

    .line 388
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 342
    return-object v1

    .line 386
    .end local v0    # "transition":Lcom/android/server/wm/Transition;
    .end local v7    # "needsSetReady":Z
    .end local v15    # "nextTransition":Lcom/android/server/wm/Transition;
    .end local v16    # "wct":Landroid/window/WindowContainerTransaction;
    .end local v17    # "wctApplied":Lcom/android/server/wm/Transition$ReadyCondition;
    :catchall_a0
    move-exception v0

    move-object/from16 v8, p0

    goto/16 :goto_128

    .line 319
    .restart local v0    # "transition":Lcom/android/server/wm/Transition;
    .local v15, "wct":Landroid/window/WindowContainerTransaction;
    :cond_a5
    move-object/from16 v16, v15

    .end local v15    # "wct":Landroid/window/WindowContainerTransaction;
    .restart local v16    # "wct":Landroid/window/WindowContainerTransaction;
    :try_start_a7
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v2, "Can\'t create transition with no type"

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v11    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v12    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "type":I
    .end local p2    # "transitionToken":Landroid/os/IBinder;
    .end local p3    # "t":Landroid/window/WindowContainerTransaction;
    throw v1

    .line 347
    .end local v16    # "wct":Landroid/window/WindowContainerTransaction;
    .restart local v11    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local v12    # "ident":J
    .restart local v15    # "wct":Landroid/window/WindowContainerTransaction;
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "type":I
    .restart local p2    # "transitionToken":Landroid/os/IBinder;
    .restart local p3    # "t":Landroid/window/WindowContainerTransaction;
    :cond_af
    move-object/from16 v16, v15

    .end local v15    # "wct":Landroid/window/WindowContainerTransaction;
    .restart local v16    # "wct":Landroid/window/WindowContainerTransaction;
    if-eqz v10, :cond_c1

    .line 348
    new-instance v1, Lcom/android/server/wm/Transition$ReadyCondition;

    const-string v4, "start WCT applied"

    invoke-direct {v1, v4}, Lcom/android/server/wm/Transition$ReadyCondition;-><init>(Ljava/lang/String;)V

    .line 349
    .local v1, "wctApplied":Lcom/android/server/wm/Transition$ReadyCondition;
    iget-object v4, v0, Lcom/android/server/wm/Transition;->mReadyTracker:Lcom/android/server/wm/Transition$ReadyTracker;

    invoke-virtual {v4, v1}, Lcom/android/server/wm/Transition$ReadyTracker;->add(Lcom/android/server/wm/Transition$ReadyCondition;)V

    move-object v7, v1

    goto :goto_c3

    .line 351
    .end local v1    # "wctApplied":Lcom/android/server/wm/Transition$ReadyCondition;
    :cond_c1
    const/4 v1, 0x0

    move-object v7, v1

    .line 355
    .local v7, "wctApplied":Lcom/android/server/wm/Transition$ReadyCondition;
    :goto_c3
    invoke-virtual {v0}, Lcom/android/server/wm/Transition;->isCollecting()Z

    move-result v1

    if-nez v1, :cond_ee

    invoke-virtual {v0}, Lcom/android/server/wm/Transition;->isForcePlaying()Z

    move-result v1

    if-nez v1, :cond_ee

    .line 356
    const-string v1, "WindowOrganizerController"

    const-string v4, "Trying to start a transition that isn\'t collecting. This probably means Shell took too long to respond to a request. WM State may be incorrect now, please file a bug"

    invoke-static {v1, v4}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d6
    .catchall {:try_start_a7 .. :try_end_d6} :catchall_a0

    .line 359
    move-object/from16 v8, p0

    move-object/from16 v9, v16

    .end local v16    # "wct":Landroid/window/WindowContainerTransaction;
    .local v9, "wct":Landroid/window/WindowContainerTransaction;
    :try_start_da
    invoke-direct {v8, v9, v3, v2, v11}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    .line 360
    if-eqz v7, :cond_e2

    .line 361
    invoke-virtual {v7}, Lcom/android/server/wm/Transition$ReadyCondition;->meet()V

    .line 363
    :cond_e2
    invoke-virtual {v0}, Lcom/android/server/wm/Transition;->getToken()Landroid/os/IBinder;

    move-result-object v1

    monitor-exit v14
    :try_end_e7
    .catchall {:try_start_da .. :try_end_e7} :catchall_3f

    .line 388
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 363
    return-object v1

    .line 355
    .end local v9    # "wct":Landroid/window/WindowContainerTransaction;
    .restart local v16    # "wct":Landroid/window/WindowContainerTransaction;
    :cond_ee
    move-object/from16 v8, p0

    move-object/from16 v9, v16

    .line 365
    .end local v16    # "wct":Landroid/window/WindowContainerTransaction;
    .restart local v9    # "wct":Landroid/window/WindowContainerTransaction;
    :try_start_f2
    iget-object v1, v0, Lcom/android/server/wm/Transition;->mLogger:Lcom/android/server/wm/TransitionController$Logger;

    iput-object v9, v1, Lcom/android/server/wm/TransitionController$Logger;->mStartWCT:Landroid/window/WindowContainerTransaction;

    .line 366
    invoke-virtual {v0}, Lcom/android/server/wm/Transition;->shouldApplyOnDisplayThread()Z

    move-result v1

    if-eqz v1, :cond_111

    .line 367
    iget-object v1, v8, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v15, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mH:Lcom/android/server/wm/ActivityTaskManagerService$H;

    new-instance v6, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda12;

    move-object v1, v6

    move-object/from16 v2, p0

    move-object v3, v0

    move-object v4, v9

    move-object v5, v11

    move-object v10, v6

    move-object v6, v7

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/Transition;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition$ReadyCondition;)V

    invoke-virtual {v15, v10}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_11c

    .line 377
    :cond_111
    invoke-virtual {v0}, Lcom/android/server/wm/Transition;->start()V

    .line 378
    invoke-direct {v8, v9, v3, v0, v11}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    .line 379
    if-eqz v7, :cond_11c

    .line 380
    invoke-virtual {v7}, Lcom/android/server/wm/Transition$ReadyCondition;->meet()V

    .line 385
    :cond_11c
    :goto_11c
    invoke-virtual {v0}, Lcom/android/server/wm/Transition;->getToken()Landroid/os/IBinder;

    move-result-object v1

    monitor-exit v14
    :try_end_121
    .catchall {:try_start_f2 .. :try_end_121} :catchall_3f

    .line 388
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 385
    return-object v1

    .line 386
    .end local v0    # "transition":Lcom/android/server/wm/Transition;
    .end local v7    # "wctApplied":Lcom/android/server/wm/Transition$ReadyCondition;
    .end local v9    # "wct":Landroid/window/WindowContainerTransaction;
    :goto_128
    :try_start_128
    monitor-exit v14
    :try_end_129
    .catchall {:try_start_128 .. :try_end_129} :catchall_3f

    :try_start_129
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v11    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v12    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "type":I
    .end local p2    # "transitionToken":Landroid/os/IBinder;
    .end local p3    # "t":Landroid/window/WindowContainerTransaction;
    throw v0
    :try_end_12d
    .catchall {:try_start_129 .. :try_end_12d} :catchall_12d

    .line 388
    .restart local v11    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local v12    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "type":I
    .restart local p2    # "transitionToken":Landroid/os/IBinder;
    .restart local p3    # "t":Landroid/window/WindowContainerTransaction;
    :catchall_12d
    move-exception v0

    invoke-static {v12, v13}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 389
    throw v0
.end method

.method private validateTaskFragment(Lcom/android/server/wm/TaskFragment;ILandroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)Z
    .registers 14
    .param p1, "taskFragment"    # Lcom/android/server/wm/TaskFragment;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "opType"    # I
    .param p3, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "organizer"    # Landroid/window/ITaskFragmentOrganizer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1761
    const/4 v0, 0x0

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->isAttached()Z

    move-result v1

    if-nez v1, :cond_a

    :cond_9
    goto :goto_2b

    .line 1769
    :cond_a
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->isEmbeddedTaskFragmentInPip()Z

    move-result v1

    const/4 v2, 0x1

    nop

    if-eqz v1, :cond_2a

    if-ne p2, v2, :cond_1a

    .line 1773
    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getTopNonFinishingActivity()Lcom/android/server/wm/ActivityRecord;

    move-result-object v1

    if-eqz v1, :cond_2a

    .line 1774
    :cond_1a
    new-instance v8, Ljava/lang/IllegalArgumentException;

    const-string v1, "Not allowed to apply operation on PIP TaskFragment"

    invoke-direct {v8, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 1776
    .local v8, "exception":Ljava/lang/Throwable;
    move-object v3, p0

    move-object v4, p4

    move-object v5, p3

    move-object v6, p1

    move v7, p2

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1778
    return v0

    .line 1780
    .end local v8    # "exception":Ljava/lang/Throwable;
    :cond_2a
    return v2

    .line 1763
    :goto_2b
    new-instance v7, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Not allowed to apply operation on invalid fragment tokens opType="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v7, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 1765
    .local v7, "exception":Ljava/lang/Throwable;
    move-object v2, p0

    move-object v3, p4

    move-object v4, p3

    move-object v5, p1

    move v6, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1767
    return v0
.end method

.method private validateTaskFragmentOperation(Landroid/window/WindowContainerTransaction$HierarchyOp;Landroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)Z
    .registers 15
    .param p1, "hop"    # Landroid/window/WindowContainerTransaction$HierarchyOp;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "organizer"    # Landroid/window/ITaskFragmentOrganizer;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 1709
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getTaskFragmentOperation()Landroid/window/TaskFragmentOperation;

    move-result-object v0

    .line 1710
    .local v0, "operation":Landroid/window/TaskFragmentOperation;
    invoke-virtual {p1}, Landroid/window/WindowContainerTransaction$HierarchyOp;->getContainer()Landroid/os/IBinder;

    move-result-object v1

    .line 1711
    .local v1, "fragmentToken":Landroid/os/IBinder;
    iget-object v2, p0, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/TaskFragment;

    .line 1712
    .local v2, "taskFragment":Lcom/android/server/wm/TaskFragment;
    const/4 v9, 0x0

    if-nez v0, :cond_23

    .line 1713
    new-instance v8, Ljava/lang/IllegalArgumentException;

    const-string v3, "TaskFragmentOperation must be non-null"

    invoke-direct {v8, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 1715
    .local v8, "exception":Ljava/lang/Throwable;
    const/4 v7, -0x1

    move-object v3, p0

    move-object v4, p3

    move-object v5, p2

    move-object v6, v2

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1717
    return v9

    .line 1719
    .end local v8    # "exception":Ljava/lang/Throwable;
    :cond_23
    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation;->getOpType()I

    move-result v10

    .line 1720
    .local v10, "opType":I
    const/4 v3, 0x1

    if-nez v10, :cond_2b

    .line 1722
    return v3

    .line 1725
    :cond_2b
    invoke-direct {p0, v2, v10, p2, p3}, Lcom/android/server/wm/WindowOrganizerController;->validateTaskFragment(Lcom/android/server/wm/TaskFragment;ILandroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)Z

    move-result v4

    if-nez v4, :cond_32

    .line 1726
    return v9

    .line 1729
    :cond_32
    const/16 v4, 0xc

    if-eq v10, v4, :cond_3a

    const/16 v4, 0xd

    if-ne v10, v4, :cond_56

    :cond_3a
    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    .line 1731
    invoke-interface {p3}, Landroid/window/ITaskFragmentOrganizer;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/wm/TaskFragmentOrganizerController;->isSystemOrganizer(Landroid/os/IBinder;)Z

    move-result v4

    if-nez v4, :cond_56

    .line 1732
    new-instance v8, Ljava/lang/SecurityException;

    const-string v3, "Only a system organizer can perform OP_TYPE_REORDER_TO_BOTTOM_OF_TASK or OP_TYPE_REORDER_TO_TOP_OF_TASK."

    invoke-direct {v8, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 1736
    .restart local v8    # "exception":Ljava/lang/Throwable;
    move-object v3, p0

    move-object v4, p3

    move-object v5, p2

    move-object v6, v2

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1738
    return v9

    .line 1741
    .end local v8    # "exception":Ljava/lang/Throwable;
    :cond_56
    const/16 v4, 0x11

    nop

    if-ne v10, v4, :cond_77

    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    .line 1742
    invoke-interface {p3}, Landroid/window/ITaskFragmentOrganizer;->asBinder()Landroid/os/IBinder;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/android/server/wm/TaskFragmentOrganizerController;->isSystemOrganizer(Landroid/os/IBinder;)Z

    move-result v4

    if-nez v4, :cond_77

    .line 1743
    new-instance v8, Ljava/lang/SecurityException;

    const-string v3, "Only a system organizer can perform OP_TYPE_SET_MOVE_TO_BOTTOM_IF_CLEAR_WHEN_LAUNCH."

    invoke-direct {v8, v3}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 1747
    .restart local v8    # "exception":Ljava/lang/Throwable;
    move-object v3, p0

    move-object v4, p3

    move-object v5, p2

    move-object v6, v2

    move v7, v10

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wm/WindowOrganizerController;->sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 1749
    return v9

    .line 1752
    .end local v8    # "exception":Ljava/lang/Throwable;
    :cond_77
    invoke-virtual {v0}, Landroid/window/TaskFragmentOperation;->getSecondaryFragmentToken()Landroid/os/IBinder;

    move-result-object v4

    .line 1753
    .local v4, "secondaryFragmentToken":Landroid/os/IBinder;
    nop

    nop

    if-eqz v4, :cond_8d

    iget-object v5, p0, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    .line 1754
    invoke-virtual {v5, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wm/TaskFragment;

    invoke-direct {p0, v5, v10, p2, p3}, Lcom/android/server/wm/WindowOrganizerController;->validateTaskFragment(Lcom/android/server/wm/TaskFragment;ILandroid/os/IBinder;Landroid/window/ITaskFragmentOrganizer;)Z

    move-result v5

    if-eqz v5, :cond_8e

    :cond_8d
    move v9, v3

    .line 1753
    :cond_8e
    return v9
.end method

.method private waitAsyncStart(Ljava/util/function/IntSupplier;)I
    .registers 6
    .param p1, "startActivity"    # Ljava/util/function/IntSupplier;

    .line 1788
    const/4 v0, 0x0

    filled-new-array {v0}, [Ljava/lang/Integer;

    move-result-object v0

    .line 1789
    .local v0, "starterResult":[Ljava/lang/Integer;
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v2, v2, Lcom/android/server/wm/ActivityTaskManagerService;->mH:Lcom/android/server/wm/ActivityTaskManagerService$H;

    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_1a

    .line 1793
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v1, v1, Lcom/android/server/wm/WindowManagerService;->mAnimationHandler:Landroid/os/Handler;

    goto :goto_1e

    .line 1795
    :cond_1a
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mH:Lcom/android/server/wm/ActivityTaskManagerService$H;

    :goto_1e
    nop

    .line 1796
    .local v1, "handler":Landroid/os/Handler;
    new-instance v2, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wm/WindowOrganizerController;[Ljava/lang/Integer;Ljava/util/function/IntSupplier;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1807
    :goto_27
    const/4 v2, 0x0

    aget-object v3, v0, v2

    if-nez v3, :cond_34

    .line 1809
    :try_start_2c
    iget-object v2, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_31
    .catch Ljava/lang/InterruptedException; {:try_start_2c .. :try_end_31} :catch_32

    .line 1811
    :goto_31
    goto :goto_27

    .line 1810
    :catch_32
    move-exception v2

    goto :goto_31

    .line 1813
    :cond_34
    aget-object v2, v0, v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    return v2
.end method


# virtual methods
.method addToSyncSet(ILcom/android/server/wm/WindowContainer;)V
    .registers 4
    .param p1, "syncId"    # I
    .param p2, "wc"    # Lcom/android/server/wm/WindowContainer;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2118
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wm/BLASTSyncEngine;->addToSyncSet(ILcom/android/server/wm/WindowContainer;)V

    .line 2119
    return-void
.end method

.method public applySyncTransaction(Landroid/window/WindowContainerTransaction;Landroid/window/IWindowContainerTransactionCallback;)I
    .registers 12
    .param p1, "t"    # Landroid/window/WindowContainerTransaction;
    .param p2, "callback"    # Landroid/window/IWindowContainerTransactionCallback;

    .line 232
    if-eqz p1, :cond_81

    .line 235
    const-string v0, "applySyncTransaction()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 236
    new-instance v0, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;

    invoke-direct {v0}, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;-><init>()V

    .line 237
    .local v0, "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 239
    .local v1, "ident":J
    :try_start_10
    iget-object v3, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v3
    :try_end_16
    .catchall {:try_start_10 .. :try_end_16} :catchall_7c

    .line 240
    const/4 v4, 0x0

    if-nez p2, :cond_27

    .line 241
    const/4 v5, -0x1

    :try_start_1a
    invoke-direct {p0, p1, v5, v4, v0}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    .line 242
    monitor-exit v3
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_25

    .line 283
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 242
    return v5

    .line 281
    :catchall_25
    move-exception v4

    goto :goto_77

    .line 257
    :cond_27
    :try_start_27
    invoke-direct {p0, p2}, Lcom/android/server/wm/WindowOrganizerController;->prepareSyncWithOrganizer(Landroid/window/IWindowContainerTransactionCallback;)Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;

    move-result-object v5

    .line 258
    .local v5, "syncGroup":Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;
    iget v6, v5, Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;->mSyncId:I

    .line 259
    .local v6, "syncId":I
    iget-object v7, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v7}, Lcom/android/server/wm/TransitionController;->isShellTransitionsEnabled()Z

    move-result v7

    if-eqz v7, :cond_40

    .line 260
    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    new-instance v7, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda7;

    invoke-direct {v7, p0, p1, v6, v0}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wm/WindowOrganizerController;Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/WindowOrganizerController$CallerInfo;)V

    invoke-virtual {v4, v5, v7}, Lcom/android/server/wm/TransitionController;->startLegacySyncOrQueue(Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;Ljava/util/function/Consumer;)V

    goto :goto_6f

    .line 265
    :cond_40
    iget-object v7, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v7, v7, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v7, v7, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    invoke-virtual {v7}, Lcom/android/server/wm/BLASTSyncEngine;->hasActiveSync()Z

    move-result v7

    if-nez v7, :cond_5c

    .line 266
    iget-object v7, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v7, v7, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v7, v7, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    invoke-virtual {v7, v5}, Lcom/android/server/wm/BLASTSyncEngine;->startSyncSet(Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;)V

    .line 267
    invoke-direct {p0, p1, v6, v4, v0}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    .line 268
    invoke-virtual {p0, v6}, Lcom/android/server/wm/WindowOrganizerController;->setSyncReady(I)V

    goto :goto_6f

    .line 272
    :cond_5c
    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v4, v4, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    new-instance v7, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda8;

    invoke-direct {v7, p0, v5}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wm/WindowOrganizerController;Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;)V

    new-instance v8, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda9;

    invoke-direct {v8, p0, p1, v6, v0}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wm/WindowOrganizerController;Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/WindowOrganizerController$CallerInfo;)V

    invoke-virtual {v4, v7, v8}, Lcom/android/server/wm/BLASTSyncEngine;->queueSyncSet(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 280
    :goto_6f
    monitor-exit v3
    :try_end_70
    .catchall {:try_start_27 .. :try_end_70} :catchall_25

    .line 283
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 280
    return v6

    .line 281
    .end local v5    # "syncGroup":Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;
    .end local v6    # "syncId":I
    :goto_77
    :try_start_77
    monitor-exit v3
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_25

    :try_start_78
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v1    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "t":Landroid/window/WindowContainerTransaction;
    .end local p2    # "callback":Landroid/window/IWindowContainerTransactionCallback;
    throw v4
    :try_end_7c
    .catchall {:try_start_78 .. :try_end_7c} :catchall_7c

    .line 283
    .restart local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local v1    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "t":Landroid/window/WindowContainerTransaction;
    .restart local p2    # "callback":Landroid/window/IWindowContainerTransactionCallback;
    :catchall_7c
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 284
    throw v3

    .line 233
    .end local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v1    # "ident":J
    :cond_81
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Null transaction passed to applySyncTransaction"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method applyTaskFragmentTransactionLocked(Landroid/window/WindowContainerTransaction;IZLandroid/window/RemoteTransition;)V
    .registers 23
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "type"    # I
    .param p3, "shouldApplyIndependently"    # Z
    .param p4, "remoteTransition"    # Landroid/window/RemoteTransition;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 520
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    .line 521
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->getTaskFragmentOrganizer()Landroid/window/ITaskFragmentOrganizer;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v0, Landroid/window/ITaskFragmentOrganizer;

    .line 522
    invoke-static/range {p1 .. p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v8

    check-cast v1, Landroid/window/WindowContainerTransaction;

    .line 520
    const-string v2, "applyTaskFragmentTransaction()"

    invoke-direct {v7, v2, v0, v1}, Lcom/android/server/wm/WindowOrganizerController;->enforceTaskFragmentOrganizerPermission(Ljava/lang/String;Landroid/window/ITaskFragmentOrganizer;Landroid/window/WindowContainerTransaction;)V

    .line 523
    if-eqz p4, :cond_2a

    iget-object v0, v7, Lcom/android/server/wm/WindowOrganizerController;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    .line 524
    invoke-virtual/range {p1 .. p1}, Landroid/window/WindowContainerTransaction;->getTaskFragmentOrganizer()Landroid/window/ITaskFragmentOrganizer;

    move-result-object v1

    invoke-interface {v1}, Landroid/window/ITaskFragmentOrganizer;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 523
    invoke-virtual {v0, v1}, Lcom/android/server/wm/TaskFragmentOrganizerController;->isSystemOrganizer(Landroid/os/IBinder;)Z

    move-result v0

    if-eqz v0, :cond_2b

    :cond_2a
    goto :goto_33

    .line 525
    :cond_2b
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Only a system organizer is allowed to use remote transition!"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 528
    :goto_33
    new-instance v0, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;

    invoke-direct {v0}, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;-><init>()V

    move-object v9, v0

    .line 529
    .local v9, "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v10

    .line 531
    .local v10, "ident":J
    :try_start_3d
    iget-object v0, v7, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v0}, Lcom/android/server/wm/TransitionController;->getTransitionPlayer()Landroid/window/ITransitionPlayer;

    move-result-object v0

    const/4 v1, -0x1

    if-nez v0, :cond_52

    .line 533
    const/4 v0, 0x0

    invoke-direct {v7, v8, v1, v0, v9}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I
    :try_end_4a
    .catchall {:try_start_3d .. :try_end_4a} :catchall_4e

    .line 575
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 534
    return-void

    .line 575
    :catchall_4e
    move-exception v0

    move/from16 v12, p2

    goto :goto_b0

    .line 537
    :cond_52
    :try_start_52
    iget-object v0, v7, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    invoke-virtual {v0}, Lcom/android/server/wm/BLASTSyncEngine;->hasActiveSync()Z

    move-result v0

    if-eqz v0, :cond_85

    if-nez p3, :cond_85

    .line 542
    iget-object v0, v7, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v0}, Lcom/android/server/wm/TransitionController;->getCollectingTransition()Lcom/android/server/wm/Transition;

    move-result-object v0

    .line 543
    .local v0, "transition":Lcom/android/server/wm/Transition;
    if-nez v0, :cond_7e

    .line 548
    sget-object v2, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WINDOW_TRANSITIONS_enabled:[Z

    const/4 v3, 0x3

    aget-boolean v2, v2, v3

    if-eqz v2, :cond_7e

    sget-object v12, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_TRANSITIONS:Lcom/android/internal/protolog/ProtoLogGroup;

    const-wide v13, 0x54cde495c22f3cd2L    # 3.269164467809003E100

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    invoke-static/range {v12 .. v17}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->w(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 553
    :cond_7e
    invoke-direct {v7, v8, v1, v0, v9}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I
    :try_end_81
    .catchall {:try_start_52 .. :try_end_81} :catchall_4e

    .line 575
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 554
    return-void

    .line 557
    .end local v0    # "transition":Lcom/android/server/wm/Transition;
    :cond_85
    :try_start_85
    new-instance v0, Lcom/android/server/wm/Transition;

    iget-object v1, v7, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    iget-object v2, v7, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v2, v2, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v2, v2, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;
    :try_end_8f
    .catchall {:try_start_85 .. :try_end_8f} :catchall_4e

    const/4 v3, 0x0

    move/from16 v12, p2

    :try_start_92
    invoke-direct {v0, v12, v3, v1, v2}, Lcom/android/server/wm/Transition;-><init>(IILcom/android/server/wm/TransitionController;Lcom/android/server/wm/BLASTSyncEngine;)V

    .line 559
    .restart local v0    # "transition":Lcom/android/server/wm/Transition;
    new-instance v13, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda10;

    move-object v1, v13

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object v4, v0

    move-object v5, v9

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wm/WindowOrganizerController$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wm/WindowOrganizerController;Landroid/window/WindowContainerTransaction;Lcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Landroid/window/RemoteTransition;)V

    move-object v1, v13

    .line 573
    .local v1, "doApply":Lcom/android/server/wm/TransitionController$OnStartCollect;
    iget-object v2, v7, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v2, v0, v1}, Lcom/android/server/wm/TransitionController;->startCollectOrQueue(Lcom/android/server/wm/Transition;Lcom/android/server/wm/TransitionController$OnStartCollect;)Z
    :try_end_a9
    .catchall {:try_start_92 .. :try_end_a9} :catchall_af

    .line 575
    nop

    .end local v0    # "transition":Lcom/android/server/wm/Transition;
    .end local v1    # "doApply":Lcom/android/server/wm/TransitionController$OnStartCollect;
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 576
    nop

    .line 577
    return-void

    .line 575
    :catchall_af
    move-exception v0

    :goto_b0
    invoke-static {v10, v11}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 576
    throw v0
.end method

.method public applyTransaction(Landroid/window/WindowContainerTransaction;)V
    .registers 8
    .param p1, "t"    # Landroid/window/WindowContainerTransaction;

    .line 214
    if-eqz p1, :cond_30

    .line 217
    const-string v0, "applyTransaction()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 218
    new-instance v0, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;

    invoke-direct {v0}, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;-><init>()V

    .line 219
    .local v0, "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 221
    .local v1, "ident":J
    :try_start_10
    iget-object v3, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v3
    :try_end_16
    .catchall {:try_start_10 .. :try_end_16} :catchall_24

    .line 222
    const/4 v4, -0x1

    const/4 v5, 0x0

    :try_start_18
    invoke-direct {p0, p1, v4, v5, v0}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    .line 223
    monitor-exit v3
    :try_end_1c
    .catchall {:try_start_18 .. :try_end_1c} :catchall_26

    :try_start_1c
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_1f
    .catchall {:try_start_1c .. :try_end_1f} :catchall_24

    .line 225
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 226
    nop

    .line 227
    return-void

    .line 225
    :catchall_24
    move-exception v3

    goto :goto_2c

    .line 223
    :catchall_26
    move-exception v4

    :try_start_27
    monitor-exit v3
    :try_end_28
    .catchall {:try_start_27 .. :try_end_28} :catchall_26

    :try_start_28
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v1    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "t":Landroid/window/WindowContainerTransaction;
    throw v4
    :try_end_2c
    .catchall {:try_start_28 .. :try_end_2c} :catchall_24

    .line 225
    .restart local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local v1    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "t":Landroid/window/WindowContainerTransaction;
    :goto_2c
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 226
    throw v3

    .line 215
    .end local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v1    # "ident":J
    :cond_30
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Null transaction passed to applyTransaction"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method cleanUpEmbeddedTaskFragment(Lcom/android/server/wm/TaskFragment;)V
    .registers 4
    .param p1, "taskFragment"    # Lcom/android/server/wm/TaskFragment;

    .line 2448
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    invoke-virtual {p1}, Lcom/android/server/wm/TaskFragment;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2449
    return-void
.end method

.method public finishTransition(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction;)V
    .registers 13
    .param p1, "transitionToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "t"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 481
    const-string v0, "finishTransition()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 482
    new-instance v5, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;

    invoke-direct {v5}, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;-><init>()V

    .line 483
    .local v5, "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v7

    .line 485
    .local v7, "ident":J
    :try_start_e
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0
    :try_end_14
    .catchall {:try_start_e .. :try_end_14} :catchall_3d

    .line 486
    :try_start_14
    invoke-static {p1}, Lcom/android/server/wm/Transition;->fromBinder(Landroid/os/IBinder;)Lcom/android/server/wm/Transition;

    move-result-object v1

    move-object v9, v1

    .line 489
    .local v9, "transition":Lcom/android/server/wm/Transition;
    if-eqz p2, :cond_2a

    .line 493
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    iput-object v9, v1, Lcom/android/server/wm/TransitionController;->mFinishingTransition:Lcom/android/server/wm/Transition;

    .line 494
    const/4 v3, -0x1

    const/4 v4, 0x0

    move-object v1, p0

    move-object v2, p2

    move-object v6, v9

    invoke-direct/range {v1 .. v6}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;Lcom/android/server/wm/Transition;)I

    goto :goto_2a

    .line 498
    .end local v9    # "transition":Lcom/android/server/wm/Transition;
    :catchall_28
    move-exception v1

    goto :goto_3f

    .line 496
    .restart local v9    # "transition":Lcom/android/server/wm/Transition;
    :cond_2a
    :goto_2a
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v1, v9}, Lcom/android/server/wm/TransitionController;->finishTransition(Lcom/android/server/wm/Transition;)V

    .line 497
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/android/server/wm/TransitionController;->mFinishingTransition:Lcom/android/server/wm/Transition;

    .line 498
    .end local v9    # "transition":Lcom/android/server/wm/Transition;
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_14 .. :try_end_35} :catchall_28

    :try_start_35
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_38
    .catchall {:try_start_35 .. :try_end_38} :catchall_3d

    .line 500
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 501
    nop

    .line 502
    return-void

    .line 500
    :catchall_3d
    move-exception v0

    goto :goto_44

    .line 498
    :goto_3f
    :try_start_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_28

    :try_start_40
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v5    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v7    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "transitionToken":Landroid/os/IBinder;
    .end local p2    # "t":Landroid/window/WindowContainerTransaction;
    throw v1
    :try_end_44
    .catchall {:try_start_40 .. :try_end_44} :catchall_3d

    .line 500
    .restart local v5    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local v7    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "transitionToken":Landroid/os/IBinder;
    .restart local p2    # "t":Landroid/window/WindowContainerTransaction;
    :goto_44
    invoke-static {v7, v8}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 501
    throw v0
.end method

.method public getApplyToken()Landroid/os/IBinder;
    .registers 2

    .line 2176
    const-string v0, "getApplyToken()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 2177
    invoke-static {}, Landroid/view/SurfaceControl$Transaction;->getDefaultApplyToken()Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method public getDisplayAreaOrganizerController()Landroid/window/IDisplayAreaOrganizerController;
    .registers 2

    .line 2081
    const-string v0, "getDisplayAreaOrganizerController()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 2082
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mDisplayAreaOrganizerController:Lcom/android/server/wm/DisplayAreaOrganizerController;

    return-object v0
.end method

.method getTaskFragment(Landroid/os/IBinder;)Lcom/android/server/wm/TaskFragment;
    .registers 3
    .param p1, "tfToken"    # Landroid/os/IBinder;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 2444
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mLaunchTaskFragments:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wm/TaskFragment;

    return-object v0
.end method

.method public getTaskFragmentOrganizerController()Landroid/window/ITaskFragmentOrganizerController;
    .registers 2

    .line 2087
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    return-object v0
.end method

.method public getTaskOrganizerController()Landroid/window/ITaskOrganizerController;
    .registers 2

    .line 2075
    const-string v0, "getTaskOrganizerController()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 2076
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTaskOrganizerController:Lcom/android/server/wm/TaskOrganizerController;

    return-object v0
.end method

.method getTransitionController()Lcom/android/server/wm/TransitionController;
    .registers 2

    .line 199
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    return-object v0
.end method

.method public getTransitionMetricsReporter()Landroid/window/ITransitionMetricsReporter;
    .registers 2

    .line 2171
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    iget-object v0, v0, Lcom/android/server/wm/TransitionController;->mTransitionMetricsReporter:Lcom/android/server/wm/TransitionController$TransitionMetricsReporter;

    return-object v0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 7
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 206
    :try_start_0
    invoke-super {p0, p1, p2, p3, p4}, Landroid/window/IWindowOrganizerController$Stub;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_4} :catch_5

    return v0

    .line 207
    :catch_5
    move-exception v0

    .line 208
    .local v0, "e":Ljava/lang/RuntimeException;
    const-string v1, "WindowOrganizerController"

    invoke-static {v1, v0}, Lcom/android/server/wm/ActivityTaskManagerService;->logAndRethrowRuntimeExceptionOnTransact(Ljava/lang/String;Ljava/lang/RuntimeException;)Ljava/lang/RuntimeException;

    move-result-object v1

    throw v1
.end method

.method public onTransactionReady(ILandroid/view/SurfaceControl$Transaction;)V
    .registers 11
    .param p1, "syncId"    # I
    .param p2, "t"    # Landroid/view/SurfaceControl$Transaction;

    .line 2123
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WINDOW_ORGANIZER_enabled:[Z

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1c

    int-to-long v0, p1

    .local v0, "protoLogParam0":J
    sget-object v2, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_ORGANIZER:Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v7

    const-wide v3, 0x5aed84692c233a99L    # 1.0230191066375382E130

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static/range {v2 .. v7}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 2124
    .end local v0    # "protoLogParam0":J
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransactionCallbacksByPendingSyncId:Ljava/util/HashMap;

    .line 2125
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/window/IWindowContainerTransactionCallback;

    .line 2128
    .local v0, "callback":Landroid/window/IWindowContainerTransactionCallback;
    :try_start_28
    invoke-interface {v0, p1, p2}, Landroid/window/IWindowContainerTransactionCallback;->onTransactionReady(ILandroid/view/SurfaceControl$Transaction;)V
    :try_end_2b
    .catch Landroid/os/RemoteException; {:try_start_28 .. :try_end_2b} :catch_2c

    .line 2134
    goto :goto_4b

    .line 2129
    :catch_2c
    move-exception v1

    .line 2130
    .local v1, "e":Landroid/os/RemoteException;
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Failed to notify transaction ("

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") ready"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "WindowOrganizerController"

    invoke-static {v3, v2, v1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2133
    invoke-virtual {p2}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 2136
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_4b
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransactionCallbacksByPendingSyncId:Ljava/util/HashMap;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2137
    return-void
.end method

.method public registerTransitionPlayer(Landroid/window/ITransitionPlayer;)V
    .registers 9
    .param p1, "player"    # Landroid/window/ITransitionPlayer;

    .line 2141
    const-string v0, "registerTransitionPlayer()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 2142
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    .line 2143
    .local v0, "callerPid":I
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    .line 2144
    .local v1, "callerUid":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 2146
    .local v2, "ident":J
    :try_start_11
    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v4
    :try_end_17
    .catchall {:try_start_11 .. :try_end_17} :catchall_2b

    .line 2147
    :try_start_17
    iget-object v5, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    .line 2148
    invoke-virtual {v5, v0, v1}, Lcom/android/server/wm/ActivityTaskManagerService;->getProcessController(II)Lcom/android/server/wm/WindowProcessController;

    move-result-object v5

    .line 2149
    .local v5, "wpc":Lcom/android/server/wm/WindowProcessController;
    iget-object v6, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v6, p1, v5}, Lcom/android/server/wm/TransitionController;->registerTransitionPlayer(Landroid/window/ITransitionPlayer;Lcom/android/server/wm/WindowProcessController;)V

    .line 2150
    .end local v5    # "wpc":Lcom/android/server/wm/WindowProcessController;
    monitor-exit v4
    :try_end_23
    .catchall {:try_start_17 .. :try_end_23} :catchall_2d

    :try_start_23
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_26
    .catchall {:try_start_23 .. :try_end_26} :catchall_2b

    .line 2152
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2153
    nop

    .line 2154
    return-void

    .line 2152
    :catchall_2b
    move-exception v4

    goto :goto_33

    .line 2150
    :catchall_2d
    move-exception v5

    :try_start_2e
    monitor-exit v4
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    :try_start_2f
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "callerPid":I
    .end local v1    # "callerUid":I
    .end local v2    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "player":Landroid/window/ITransitionPlayer;
    throw v5
    :try_end_33
    .catchall {:try_start_2f .. :try_end_33} :catchall_2b

    .line 2152
    .restart local v0    # "callerPid":I
    .restart local v1    # "callerUid":I
    .restart local v2    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "player":Landroid/window/ITransitionPlayer;
    :goto_33
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2153
    throw v4
.end method

.method sendTaskFragmentOperationFailure(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V
    .registers 13
    .param p1, "organizer"    # Landroid/window/ITaskFragmentOrganizer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "errorCallbackToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "taskFragment"    # Lcom/android/server/wm/TaskFragment;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "opType"    # I
    .param p5, "exception"    # Ljava/lang/Throwable;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2464
    if-eqz p1, :cond_f

    .line 2467
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mTaskFragmentOrganizerController:Lcom/android/server/wm/TaskFragmentOrganizerController;

    .line 2468
    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    move-object v6, p5

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wm/TaskFragmentOrganizerController;->onTaskFragmentError(Landroid/window/ITaskFragmentOrganizer;Landroid/os/IBinder;Lcom/android/server/wm/TaskFragment;ILjava/lang/Throwable;)V

    .line 2470
    return-void

    .line 2465
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Not allowed to operate with invalid organizer"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method setSyncReady(I)V
    .registers 10
    .param p1, "id"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2112
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WINDOW_ORGANIZER_enabled:[Z

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1c

    int-to-long v0, p1

    .local v0, "protoLogParam0":J
    sget-object v2, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WINDOW_ORGANIZER:Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v7

    const-wide v3, 0x603e95f9b0c32d8L

    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-static/range {v2 .. v7}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 2113
    .end local v0    # "protoLogParam0":J
    :cond_1c
    iget-object v0, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/BLASTSyncEngine;->setReady(I)V

    .line 2114
    return-void
.end method

.method public startLegacyTransition(ILandroid/view/RemoteAnimationAdapter;Landroid/window/IWindowContainerTransactionCallback;Landroid/window/WindowContainerTransaction;)I
    .registers 13
    .param p1, "type"    # I
    .param p2, "adapter"    # Landroid/view/RemoteAnimationAdapter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "callback"    # Landroid/window/IWindowContainerTransactionCallback;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "t"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 445
    const-string v0, "startLegacyTransition()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 446
    new-instance v0, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;

    invoke-direct {v0}, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;-><init>()V

    .line 447
    .local v0, "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 450
    .local v1, "ident":J
    :try_start_e
    iget-object v3, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v3
    :try_end_14
    .catchall {:try_start_e .. :try_end_14} :catchall_5e

    .line 451
    if-ltz p1, :cond_68

    .line 454
    :try_start_16
    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v4}, Lcom/android/server/wm/TransitionController;->getTransitionPlayer()Landroid/window/ITransitionPlayer;

    move-result-object v4

    if-nez v4, :cond_60

    .line 458
    iget-object v4, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v4, v4, Lcom/android/server/wm/ActivityTaskManagerService;->mRootWindowContainer:Lcom/android/server/wm/RootWindowContainer;

    .line 459
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/android/server/wm/RootWindowContainer;->getDisplayContent(I)Lcom/android/server/wm/DisplayContent;

    move-result-object v4

    .line 460
    .local v4, "dc":Lcom/android/server/wm/DisplayContent;
    iget-object v6, v4, Lcom/android/server/wm/DisplayContent;->mAppTransition:Lcom/android/server/wm/AppTransition;

    invoke-virtual {v6}, Lcom/android/server/wm/AppTransition;->isTransitionSet()Z

    move-result v6

    if-eqz v6, :cond_3a

    .line 462
    monitor-exit v3
    :try_end_30
    .catchall {:try_start_16 .. :try_end_30} :catchall_38

    .line 473
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 462
    const/4 v3, -0x1

    return v3

    .line 471
    .end local v4    # "dc":Lcom/android/server/wm/DisplayContent;
    :catchall_38
    move-exception v4

    goto :goto_70

    .line 464
    .restart local v4    # "dc":Lcom/android/server/wm/DisplayContent;
    :cond_3a
    :try_start_3a
    iget v6, v0, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mPid:I

    iget v7, v0, Lcom/android/server/wm/WindowOrganizerController$CallerInfo;->mUid:I

    invoke-virtual {p2, v6, v7}, Landroid/view/RemoteAnimationAdapter;->setCallingPidUid(II)V

    .line 465
    invoke-virtual {v4, p1}, Lcom/android/server/wm/DisplayContent;->prepareAppTransition(I)V

    .line 466
    iget-object v6, v4, Lcom/android/server/wm/DisplayContent;->mAppTransition:Lcom/android/server/wm/AppTransition;

    const/4 v7, 0x1

    invoke-virtual {v6, p2, v7, v5}, Lcom/android/server/wm/AppTransition;->overridePendingAppTransitionRemote(Landroid/view/RemoteAnimationAdapter;ZZ)V

    .line 468
    invoke-virtual {p0, p3}, Lcom/android/server/wm/WindowOrganizerController;->startSyncWithOrganizer(Landroid/window/IWindowContainerTransactionCallback;)I

    move-result v5

    .line 469
    .local v5, "syncId":I
    const/4 v6, 0x0

    invoke-direct {p0, p4, v5, v6, v0}, Lcom/android/server/wm/WindowOrganizerController;->applyTransaction(Landroid/window/WindowContainerTransaction;ILcom/android/server/wm/Transition;Lcom/android/server/wm/WindowOrganizerController$CallerInfo;)I

    .line 470
    invoke-virtual {p0, v5}, Lcom/android/server/wm/WindowOrganizerController;->setSyncReady(I)V

    .line 471
    .end local v4    # "dc":Lcom/android/server/wm/DisplayContent;
    monitor-exit v3
    :try_end_56
    .catchall {:try_start_3a .. :try_end_56} :catchall_38

    :try_start_56
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_59
    .catchall {:try_start_56 .. :try_end_59} :catchall_5e

    .line 473
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 474
    nop

    .line 475
    return v5

    .line 473
    .end local v5    # "syncId":I
    :catchall_5e
    move-exception v3

    goto :goto_75

    .line 455
    :cond_60
    :try_start_60
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Can\'t use legacy transitions in when shell transitions are enabled."

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v1    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "type":I
    .end local p2    # "adapter":Landroid/view/RemoteAnimationAdapter;
    .end local p3    # "callback":Landroid/window/IWindowContainerTransactionCallback;
    .end local p4    # "t":Landroid/window/WindowContainerTransaction;
    throw v4

    .line 452
    .restart local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local v1    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "type":I
    .restart local p2    # "adapter":Landroid/view/RemoteAnimationAdapter;
    .restart local p3    # "callback":Landroid/window/IWindowContainerTransactionCallback;
    .restart local p4    # "t":Landroid/window/WindowContainerTransaction;
    :cond_68
    new-instance v4, Ljava/lang/IllegalArgumentException;

    const-string v5, "Can\'t create transition with no type"

    invoke-direct {v4, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v1    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "type":I
    .end local p2    # "adapter":Landroid/view/RemoteAnimationAdapter;
    .end local p3    # "callback":Landroid/window/IWindowContainerTransactionCallback;
    .end local p4    # "t":Landroid/window/WindowContainerTransaction;
    throw v4

    .line 471
    .restart local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local v1    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "type":I
    .restart local p2    # "adapter":Landroid/view/RemoteAnimationAdapter;
    .restart local p3    # "callback":Landroid/window/IWindowContainerTransactionCallback;
    .restart local p4    # "t":Landroid/window/WindowContainerTransaction;
    :goto_70
    monitor-exit v3
    :try_end_71
    .catchall {:try_start_60 .. :try_end_71} :catchall_38

    :try_start_71
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .end local v1    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "type":I
    .end local p2    # "adapter":Landroid/view/RemoteAnimationAdapter;
    .end local p3    # "callback":Landroid/window/IWindowContainerTransactionCallback;
    .end local p4    # "t":Landroid/window/WindowContainerTransaction;
    throw v4
    :try_end_75
    .catchall {:try_start_71 .. :try_end_75} :catchall_5e

    .line 473
    .restart local v0    # "caller":Lcom/android/server/wm/WindowOrganizerController$CallerInfo;
    .restart local v1    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "type":I
    .restart local p2    # "adapter":Landroid/view/RemoteAnimationAdapter;
    .restart local p3    # "callback":Landroid/window/IWindowContainerTransactionCallback;
    .restart local p4    # "t":Landroid/window/WindowContainerTransaction;
    :goto_75
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 474
    throw v3
.end method

.method public startNewTransition(ILandroid/window/WindowContainerTransaction;)Landroid/os/IBinder;
    .registers 4
    .param p1, "type"    # I
    .param p2, "t"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 289
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wm/WindowOrganizerController;->startTransition(ILandroid/os/IBinder;Landroid/window/WindowContainerTransaction;)Landroid/os/IBinder;

    move-result-object v0

    return-object v0
.end method

.method startSyncWithOrganizer(Landroid/window/IWindowContainerTransactionCallback;)I
    .registers 4
    .param p1, "callback"    # Landroid/window/IWindowContainerTransactionCallback;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 2105
    invoke-direct {p0, p1}, Lcom/android/server/wm/WindowOrganizerController;->prepareSyncWithOrganizer(Landroid/window/IWindowContainerTransactionCallback;)Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;

    move-result-object v0

    .line 2106
    .local v0, "s":Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;
    iget-object v1, p0, Lcom/android/server/wm/WindowOrganizerController;->mService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v1, v1, Lcom/android/server/wm/ActivityTaskManagerService;->mWindowManager:Lcom/android/server/wm/WindowManagerService;

    iget-object v1, v1, Lcom/android/server/wm/WindowManagerService;->mSyncEngine:Lcom/android/server/wm/BLASTSyncEngine;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/BLASTSyncEngine;->startSyncSet(Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;)V

    .line 2107
    iget v1, v0, Lcom/android/server/wm/BLASTSyncEngine$SyncGroup;->mSyncId:I

    return v1
.end method

.method public startTransition(Landroid/os/IBinder;Landroid/window/WindowContainerTransaction;)V
    .registers 4
    .param p1, "transitionToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "t"    # Landroid/window/WindowContainerTransaction;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 295
    const/4 v0, -0x1

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/wm/WindowOrganizerController;->startTransition(ILandroid/os/IBinder;Landroid/window/WindowContainerTransaction;)Landroid/os/IBinder;

    .line 296
    return-void
.end method

.method public unregisterTransitionPlayer(Landroid/window/ITransitionPlayer;)V
    .registers 6
    .param p1, "player"    # Landroid/window/ITransitionPlayer;

    .line 2158
    const-string v0, "unregisterTransitionPlayer()"

    invoke-static {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->enforceTaskPermission(Ljava/lang/String;)V

    .line 2159
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 2161
    .local v0, "ident":J
    :try_start_9
    iget-object v2, p0, Lcom/android/server/wm/WindowOrganizerController;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v2
    :try_end_f
    .catchall {:try_start_9 .. :try_end_f} :catchall_1d

    .line 2162
    :try_start_f
    iget-object v3, p0, Lcom/android/server/wm/WindowOrganizerController;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v3, p1}, Lcom/android/server/wm/TransitionController;->unregisterTransitionPlayer(Landroid/window/ITransitionPlayer;)V

    .line 2163
    monitor-exit v2
    :try_end_15
    .catchall {:try_start_f .. :try_end_15} :catchall_1f

    :try_start_15
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V
    :try_end_18
    .catchall {:try_start_15 .. :try_end_18} :catchall_1d

    .line 2165
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2166
    nop

    .line 2167
    return-void

    .line 2165
    :catchall_1d
    move-exception v2

    goto :goto_25

    .line 2163
    :catchall_1f
    move-exception v3

    :try_start_20
    monitor-exit v2
    :try_end_21
    .catchall {:try_start_20 .. :try_end_21} :catchall_1f

    :try_start_21
    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    .end local v0    # "ident":J
    .end local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .end local p1    # "player":Landroid/window/ITransitionPlayer;
    throw v3
    :try_end_25
    .catchall {:try_start_21 .. :try_end_25} :catchall_1d

    .line 2165
    .restart local v0    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wm/WindowOrganizerController;
    .restart local p1    # "player":Landroid/window/ITransitionPlayer;
    :goto_25
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2166
    throw v2
.end method
