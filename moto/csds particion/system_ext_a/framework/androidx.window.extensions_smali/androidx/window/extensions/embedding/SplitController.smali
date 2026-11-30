.class public Landroidx/window/extensions/embedding/SplitController;
.super Ljava/lang/Object;
.source "SplitController.java"

# interfaces
.implements Landroidx/window/extensions/embedding/JetpackTaskFragmentOrganizer$TaskFragmentCallback;
.implements Landroidx/window/extensions/embedding/ActivityEmbeddingComponent;
.implements Landroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;,
        Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;,
        Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;,
        Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;
    }
.end annotation


# static fields
.field static final ENABLE_SHELL_TRANSITIONS:Z = true

.field private static final KEY_OVERLAY_ASSOCIATE_WITH_LAUNCHING_ACTIVITY:Ljava/lang/String; = "androidx.window.extensions.embedding.shouldAssociateWithLaunchingActivity"

.field static final TAG:Ljava/lang/String; = "SplitController"


# instance fields
.field private mActivityStackAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Function<",
            "Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;",
            "Landroidx/window/extensions/embedding/ActivityStackAttributes;",
            ">;"
        }
    .end annotation
.end field

.field private final mActivityStackCallbacks:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/ActivityStack;",
            ">;>;",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private final mActivityStartMonitor:Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;

.field private final mActivityWindowInfoListener:Ljava/util/function/BiConsumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/BiConsumer<",
            "Landroid/os/IBinder;",
            "Landroid/window/ActivityWindowInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final mDividerPresenters:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/window/extensions/embedding/DividerPresenter;",
            ">;"
        }
    .end annotation
.end field

.field private mEmbeddedActivityWindowInfoCallback:Landroid/util/Pair;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/Pair<",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mExecutor:Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;

.field private final mHandler:Landroid/os/Handler;

.field private final mLastReportedActivityStacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/ActivityStack;",
            ">;"
        }
    .end annotation
.end field

.field private final mLastReportedSplitStates:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitInfo;",
            ">;"
        }
    .end annotation
.end field

.field final mLock:Ljava/lang/Object;

.field final mOverlayRestoreParams:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/IBinder;",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;",
            ">;"
        }
    .end annotation
.end field

.field final mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

.field private mSplitAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Function<",
            "Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            ">;"
        }
    .end annotation
.end field

.field private mSplitInfoCallback:Landroidx/window/extensions/core/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitInfo;",
            ">;>;"
        }
    .end annotation
.end field

.field private final mSplitRules:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/EmbeddingRule;",
            ">;"
        }
    .end annotation
.end field

.field final mTaskContainers:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/window/extensions/embedding/TaskContainer;",
            ">;"
        }
    .end annotation
.end field

.field final mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;


# direct methods
.method public static synthetic $r8$lambda$8mFzk05EAmiRhRQs06v6JTcHXyk(Landroidx/window/extensions/embedding/SplitController;Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 2

    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->lambda$finishActivityStacks$0(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$WzvOp1O7KF3JIYP0esSskBskaNw(Landroidx/window/extensions/embedding/SplitController;Ljava/util/List;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroidx/window/extensions/embedding/SplitController;->lambda$finishActivityStacks$1(Ljava/util/List;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    return-void
.end method

.method public static synthetic $r8$lambda$jpa3yVdJAKzINIRLbhSgv-R5iEI(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->lambda$invalidateTopVisibleSplitAttributes$2(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monActivityConfigurationChanged(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->onActivityConfigurationChanged(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monActivityPaused(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->onActivityPaused(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mresolveStartActivityIntentFromNonActivityContext(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroid/content/Intent;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->resolveStartActivityIntentFromNonActivityContext(Landroid/window/WindowContainerTransaction;Landroid/content/Intent;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mupdateContainersInTask(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->updateContainersInTask(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smisInPictureInPicture(Landroid/app/Activity;)Z
    .registers 1

    invoke-static {p0}, Landroidx/window/extensions/embedding/SplitController;->isInPictureInPicture(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method public constructor <init>(Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;)V
    .registers 8
    .param p1, "windowLayoutComponent"    # Landroidx/window/extensions/layout/WindowLayoutComponentImpl;
    .param p2, "foldingFeatureProducer"    # Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;

    .line 221
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 134
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitRules:Ljava/util/List;

    .line 141
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mOverlayRestoreParams:Landroid/util/ArrayMap;

    .line 176
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    .line 181
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mDividerPresenters:Landroid/util/SparseArray;

    .line 188
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLastReportedSplitStates:Ljava/util/List;

    .line 194
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackCallbacks:Landroid/util/ArrayMap;

    .line 199
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLastReportedActivityStacks:Ljava/util/List;

    .line 208
    nop

    .line 211
    invoke-static {}, Lcom/android/window/flags/Flags;->activityWindowInfoFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_42

    .line 212
    new-instance v0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda1;-><init>(Landroidx/window/extensions/embedding/SplitController;)V

    goto :goto_43

    .line 213
    :cond_42
    move-object v0, v1

    :goto_43
    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityWindowInfoListener:Ljava/util/function/BiConsumer;

    .line 217
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    .line 222
    const-string v0, "SplitController"

    const-string v2, "Initializing Activity Embedding Controller."

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 223
    new-instance v0, Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;

    invoke-direct {v0, v1}, Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;-><init>(Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor-IA;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mExecutor:Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;

    .line 224
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mExecutor:Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;

    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;->-$$Nest$fgetmHandler(Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;)Landroid/os/Handler;

    move-result-object v0

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mHandler:Landroid/os/Handler;

    .line 225
    new-instance v0, Landroidx/window/extensions/embedding/SplitPresenter;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mExecutor:Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;

    invoke-direct {v0, v2, p1, p0}, Landroidx/window/extensions/embedding/SplitPresenter;-><init>(Ljava/util/concurrent/Executor;Landroidx/window/extensions/layout/WindowLayoutComponentImpl;Landroidx/window/extensions/embedding/SplitController;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 226
    new-instance v0, Landroidx/window/extensions/embedding/TransactionManager;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-direct {v0, v2}, Landroidx/window/extensions/embedding/TransactionManager;-><init>(Landroid/window/TaskFragmentOrganizer;)V

    iput-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 227
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    .line 228
    .local v0, "activityThread":Landroid/app/ActivityThread;
    invoke-virtual {v0}, Landroid/app/ActivityThread;->getApplication()Landroid/app/Application;

    move-result-object v2

    .line 230
    .local v2, "application":Landroid/app/Application;
    new-instance v3, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;

    invoke-direct {v3, p0, v1}, Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks;-><init>(Landroidx/window/extensions/embedding/SplitController;Landroidx/window/extensions/embedding/SplitController$LifecycleCallbacks-IA;)V

    invoke-virtual {v2, v3}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 232
    invoke-virtual {v0}, Landroid/app/ActivityThread;->getInstrumentation()Landroid/app/Instrumentation;

    move-result-object v3

    .line 234
    .local v3, "instrumentation":Landroid/app/Instrumentation;
    new-instance v4, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;

    invoke-direct {v4, p0}, Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;-><init>(Landroidx/window/extensions/embedding/SplitController;)V

    iput-object v4, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStartMonitor:Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;

    .line 235
    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStartMonitor:Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;

    invoke-virtual {v3, v4}, Landroid/app/Instrumentation;->addMonitor(Landroid/app/Instrumentation$ActivityMonitor;)V

    .line 236
    new-instance v4, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;

    invoke-direct {v4, p0, v1}, Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener;-><init>(Landroidx/window/extensions/embedding/SplitController;Landroidx/window/extensions/embedding/SplitController$FoldingFeatureListener-IA;)V

    invoke-virtual {p2, v4}, Landroidx/window/common/DeviceStateManagerFoldingFeatureProducer;->addDataChangedCallback(Ljava/util/function/Consumer;)V

    .line 237
    return-void
.end method

.method private allowLaunchPlaceholder(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 6
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2224
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 2226
    return v1

    .line 2229
    :cond_8
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 2230
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 2231
    .local v0, "topContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eq p1, v0, :cond_20

    .line 2233
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isVisible()Z

    move-result v2

    if-nez v2, :cond_19

    .line 2236
    return v1

    .line 2238
    :cond_19
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isWaitingActivityAppear()Z

    move-result v2

    if-eqz v2, :cond_20

    .line 2241
    return v1

    .line 2245
    :cond_20
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v2

    .line 2246
    .local v2, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    if-eqz v2, :cond_31

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_31

    .line 2248
    return v1

    .line 2250
    :cond_31
    instance-of v3, v2, Landroidx/window/extensions/embedding/SplitPinContainer;

    if-eqz v3, :cond_36

    .line 2252
    return v1

    .line 2254
    :cond_36
    const/4 v1, 0x1

    return v1
.end method

.method static areRulesSamePresentation(Landroidx/window/extensions/embedding/SplitPairRule;Landroidx/window/extensions/embedding/SplitPairRule;Landroid/view/WindowMetrics;)Z
    .registers 5
    .param p0, "rule1"    # Landroidx/window/extensions/embedding/SplitPairRule;
    .param p1, "rule2"    # Landroidx/window/extensions/embedding/SplitPairRule;
    .param p2, "parentWindowMetrics"    # Landroid/view/WindowMetrics;

    .line 3232
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPairRule;->getTag()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3d

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitPairRule;->getTag()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d

    goto :goto_3d

    .line 3241
    :cond_d
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPairRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitPairRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitAttributes;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 3242
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitPairRule;->checkParentMetrics(Landroid/view/WindowMetrics;)Z

    move-result v0

    .line 3243
    invoke-virtual {p1, p2}, Landroidx/window/extensions/embedding/SplitPairRule;->checkParentMetrics(Landroid/view/WindowMetrics;)Z

    move-result v1

    if-ne v0, v1, :cond_3b

    .line 3244
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPairRule;->getFinishPrimaryWithSecondary()I

    move-result v0

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitPairRule;->getFinishPrimaryWithSecondary()I

    move-result v1

    if-ne v0, v1, :cond_3b

    .line 3245
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPairRule;->getFinishSecondaryWithPrimary()I

    move-result v0

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitPairRule;->getFinishSecondaryWithPrimary()I

    move-result v1

    if-ne v0, v1, :cond_3b

    const/4 v0, 0x1

    goto :goto_3c

    :cond_3b
    const/4 v0, 0x0

    .line 3241
    :goto_3c
    return v0

    .line 3236
    :cond_3d
    :goto_3d
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitPairRule;->getTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitPairRule;->getTag()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private static canReuseContainer(Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitRule;Landroid/view/WindowMetrics;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/SplitAttributes;)Z
    .registers 8
    .param p0, "rule1"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p1, "rule2"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p2, "parentWindowMetrics"    # Landroid/view/WindowMetrics;
    .param p3, "calculatedSplitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p4, "containerSplitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 3214
    invoke-static {p0}, Landroidx/window/extensions/embedding/SplitController;->isContainerReusableRule(Landroidx/window/extensions/embedding/SplitRule;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    invoke-static {p1}, Landroidx/window/extensions/embedding/SplitController;->isContainerReusableRule(Landroidx/window/extensions/embedding/SplitRule;)Z

    move-result v0

    if-nez v0, :cond_e

    goto :goto_24

    .line 3217
    :cond_e
    move-object v0, p0

    check-cast v0, Landroidx/window/extensions/embedding/SplitPairRule;

    move-object v2, p1

    check-cast v2, Landroidx/window/extensions/embedding/SplitPairRule;

    invoke-static {v0, v2, p2}, Landroidx/window/extensions/embedding/SplitController;->areRulesSamePresentation(Landroidx/window/extensions/embedding/SplitPairRule;Landroidx/window/extensions/embedding/SplitPairRule;Landroid/view/WindowMetrics;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 3223
    invoke-virtual {p3, p4}, Landroidx/window/extensions/embedding/SplitAttributes;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const/4 v1, 0x1

    goto :goto_23

    :cond_22
    nop

    .line 3217
    :goto_23
    return v1

    .line 3215
    :cond_24
    :goto_24
    return v1
.end method

.method private cleanupForEnterPip(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 11
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1864
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 1865
    .local v0, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    if-nez v0, :cond_7

    .line 1866
    return-void

    .line 1868
    :cond_7
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1869
    .local v1, "splitsToRemove":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitContainers()Ljava/util/List;

    move-result-object v2

    .line 1870
    .local v2, "splitContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    new-instance v3, Landroid/util/ArraySet;

    invoke-direct {v3}, Landroid/util/ArraySet;-><init>()V

    .line 1871
    .local v3, "containersToUpdate":Ljava/util/Set;, "Ljava/util/Set<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_19
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_59

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/window/extensions/embedding/SplitContainer;

    .line 1872
    .local v5, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    if-eq v6, p2, :cond_32

    .line 1873
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    if-eq v6, p2, :cond_32

    .line 1874
    goto :goto_19

    .line 1876
    :cond_32
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1877
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    if-ne v6, p2, :cond_40

    .line 1878
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    goto :goto_44

    .line 1879
    :cond_40
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    :goto_44
    nop

    .line 1880
    .local v6, "splitTf":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-interface {v3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1883
    invoke-virtual {v6, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->removeContainerToFinishOnExit(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 1884
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v7

    if-eqz v7, :cond_58

    .line 1885
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->removeActivityToFinishOnExit(Landroid/app/Activity;)V

    .line 1887
    .end local v5    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    .end local v6    # "splitTf":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_58
    goto :goto_19

    .line 1888
    :cond_59
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->resetDependencies()V

    .line 1889
    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TaskContainer;->removeSplitContainers(Ljava/util/List;)V

    .line 1893
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_63
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_73

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1894
    .local v5, "containerToUpdate":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {p0, p1, v5}, Landroidx/window/extensions/embedding/SplitController;->updateContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 1895
    .end local v5    # "containerToUpdate":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_63

    .line 1896
    :cond_73
    return-void
.end method

.method private cleanupTaskFragment(Landroid/os/IBinder;)V
    .registers 6
    .param p1, "taskFragmentToken"    # Landroid/os/IBinder;

    .line 1106
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_37

    .line 1107
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskContainer;

    .line 1108
    .local v1, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    iget-object v2, v1, Landroidx/window/extensions/embedding/TaskContainer;->mFinishedContainer:Ljava/util/Set;

    invoke-interface {v2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1e

    .line 1109
    nop

    .line 1106
    .end local v1    # "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 1111
    .restart local v1    # "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    :cond_1e
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_36

    .line 1113
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->remove(I)V

    .line 1114
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mDividerPresenters:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskId()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->remove(I)V

    .line 1116
    :cond_36
    return-void

    .line 1118
    .end local v0    # "i":I
    .end local v1    # "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    :cond_37
    return-void
.end method

.method private createEmptyExpandedContainer(Landroid/window/WindowContainerTransaction;Landroid/content/Intent;ILandroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 15
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "taskId"    # I
    .param p4, "launchingActivity"    # Landroid/app/Activity;

    .line 1719
    new-instance v0, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;

    invoke-direct {v0}, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;-><init>()V

    .line 1720
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;->build()Landroidx/window/extensions/embedding/ActivityStackAttributes;

    move-result-object v5

    .line 1719
    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v6, p4

    invoke-virtual/range {v1 .. v9}, Landroidx/window/extensions/embedding/SplitController;->createEmptyContainer(Landroid/window/WindowContainerTransaction;Landroid/content/Intent;ILandroidx/window/extensions/embedding/ActivityStackAttributes;Landroid/app/Activity;Ljava/lang/String;Landroid/os/Bundle;Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    return-object v0
.end method

.method private dismissAlwaysOnTopOverlayIfNeeded(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)Z
    .registers 8
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskContainer"    # Landroidx/window/extensions/embedding/TaskContainer;

    .line 2055
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskFragmentContainers()Ljava/util/List;

    move-result-object v0

    .line 2056
    .local v0, "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_26

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskContainer;->hasDirectActivity()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_26

    .line 2060
    :cond_13
    invoke-interface {v0}, Ljava/util/List;->getLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2061
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isAlwaysOnTopOverlay()Z

    move-result v4

    if-nez v4, :cond_20

    .line 2062
    return v2

    .line 2065
    :cond_20
    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v4, p1, v1, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 2066
    return v3

    .line 2057
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_26
    :goto_26
    return v2
.end method

.method private expandActivity(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activity"    # Landroid/app/Activity;

    .line 1329
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 1330
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->shouldContainerBeExpanded(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v1

    if-eqz v1, :cond_10

    .line 1332
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1, p1, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->expandTaskFragment(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    goto :goto_2a

    .line 1335
    :cond_10
    new-instance v1, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    .line 1336
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getTaskId(Landroid/app/Activity;)I

    move-result v2

    invoke-direct {v1, p0, v2, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;-><init>(Landroidx/window/extensions/embedding/SplitController;ILandroid/app/Activity;)V

    .line 1337
    invoke-virtual {v1, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setPendingAppearedActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->build()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    .line 1338
    .local v1, "newContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v2, p1, v3, p2}, Landroidx/window/extensions/embedding/SplitPresenter;->expandActivity(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/app/Activity;)V

    .line 1340
    .end local v1    # "newContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :goto_2a
    return-void
.end method

.method private forAllTaskContainers(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/embedding/TaskContainer;",
            ">;)V"
        }
    .end annotation

    .line 556
    .local p1, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/embedding/TaskContainer;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_18

    .line 557
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskContainer;

    invoke-interface {p1, v1}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 556
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 559
    .end local v0    # "i":I
    :cond_18
    return-void
.end method

.method private getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;
    .registers 3
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2127
    if-nez p1, :cond_4

    .line 2128
    const/4 v0, 0x0

    return-object v0

    .line 2130
    :cond_4
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroidx/window/extensions/embedding/TaskContainer;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v0

    return-object v0
.end method

.method private getActiveSplitStatesIfStable()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitInfo;",
            ">;"
        }
    .end annotation

    .line 2392
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2393
    .local v0, "splitStates":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;"
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_d
    if-ltz v1, :cond_25

    .line 2394
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    .line 2395
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitStatesIfStable()Ljava/util/List;

    move-result-object v2

    .line 2396
    .local v2, "taskSplitStates":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;"
    if-nez v2, :cond_1f

    .line 2397
    const/4 v3, 0x0

    return-object v3

    .line 2399
    :cond_1f
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2393
    .end local v2    # "taskSplitStates":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;"
    add-int/lit8 v1, v1, -0x1

    goto :goto_d

    .line 2401
    .end local v1    # "i":I
    :cond_25
    return-object v0
.end method

.method private getActivityStacksIfStable()Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/ActivityStack;",
            ">;"
        }
    .end annotation

    .line 2413
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2414
    .local v0, "activityStacks":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;"
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_d
    if-ltz v1, :cond_25

    .line 2415
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    .line 2416
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->getActivityStacksIfStable()Ljava/util/List;

    move-result-object v2

    .line 2417
    .local v2, "taskActivityStacks":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;"
    if-nez v2, :cond_1f

    .line 2418
    const/4 v3, 0x0

    return-object v3

    .line 2420
    :cond_1f
    invoke-interface {v0, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2414
    .end local v2    # "taskActivityStacks":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;"
    add-int/lit8 v1, v1, -0x1

    goto :goto_d

    .line 2422
    .end local v1    # "i":I
    :cond_25
    return-object v0
.end method

.method private getActivityWindowInfo(Landroid/app/Activity;)Landroid/window/ActivityWindowInfo;
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;

    .line 3188
    invoke-virtual {p1}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 3189
    return-object v1

    .line 3191
    :cond_8
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getActivityClientRecord(Landroid/app/Activity;)Landroid/app/ActivityThread$ActivityClientRecord;

    move-result-object v0

    .line 3192
    .local v0, "record":Landroid/app/ActivityThread$ActivityClientRecord;
    if-eqz v0, :cond_12

    invoke-virtual {v0}, Landroid/app/ActivityThread$ActivityClientRecord;->getActivityWindowInfo()Landroid/window/ActivityWindowInfo;

    move-result-object v1

    :cond_12
    return-object v1
.end method

.method private getPlaceholderRule(Landroid/app/Activity;)Landroidx/window/extensions/embedding/SplitPlaceholderRule;
    .registers 6
    .param p1, "activity"    # Landroid/app/Activity;

    .line 2319
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/EmbeddingRule;

    .line 2320
    .local v1, "rule":Landroidx/window/extensions/embedding/EmbeddingRule;
    instance-of v2, v1, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    if-nez v2, :cond_17

    .line 2321
    goto :goto_6

    .line 2323
    :cond_17
    move-object v2, v1

    check-cast v2, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    .line 2324
    .local v2, "placeholderRule":Landroidx/window/extensions/embedding/SplitPlaceholderRule;
    invoke-virtual {v2, p1}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->matchesActivity(Landroid/app/Activity;)Z

    move-result v3

    if-eqz v3, :cond_21

    .line 2325
    return-object v2

    .line 2327
    .end local v1    # "rule":Landroidx/window/extensions/embedding/EmbeddingRule;
    .end local v2    # "placeholderRule":Landroidx/window/extensions/embedding/SplitPlaceholderRule;
    :cond_21
    goto :goto_6

    .line 2328
    :cond_22
    const/4 v0, 0x0

    return-object v0
.end method

.method private getSecondaryContainerForSplitIfAny(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 20
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primaryActivity"    # Landroid/app/Activity;
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "respectClearTop"    # Z

    .line 1786
    move-object v0, p0

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    invoke-direct {p0, v7, v8}, Landroidx/window/extensions/embedding/SplitController;->getSplitRule(Landroid/app/Activity;Landroid/content/Intent;)Landroidx/window/extensions/embedding/SplitPairRule;

    move-result-object v9

    .line 1787
    .local v9, "splitRule":Landroidx/window/extensions/embedding/SplitPairRule;
    if-nez v9, :cond_d

    .line 1788
    const/4 v1, 0x0

    return-object v1

    .line 1790
    :cond_d
    invoke-virtual {p0, v7}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v10

    .line 1791
    .local v10, "existingContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-direct {p0, v10}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v11

    .line 1792
    .local v11, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    iget-object v1, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 1793
    invoke-virtual {v1, v7}, Landroidx/window/extensions/embedding/SplitPresenter;->getTaskProperties(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v12

    .line 1794
    .local v12, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    invoke-virtual {v12}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getTaskMetrics()Landroid/view/WindowMetrics;

    move-result-object v13

    .line 1795
    .local v13, "taskWindowMetrics":Landroid/view/WindowMetrics;
    iget-object v1, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 1796
    invoke-virtual {v9}, Landroidx/window/extensions/embedding/SplitPairRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v2

    .line 1797
    invoke-static/range {p2 .. p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getActivityIntentMinDimensionsPair(Landroid/app/Activity;Landroid/content/Intent;)Landroid/util/Pair;

    move-result-object v3

    .line 1795
    invoke-virtual {v1, v12, v9, v2, v3}, Landroidx/window/extensions/embedding/SplitPresenter;->computeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v14

    .line 1798
    .local v14, "calculatedSplitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    if-eqz v11, :cond_5b

    invoke-virtual {v11}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    if-ne v10, v1, :cond_5b

    .line 1799
    invoke-virtual {v11}, Landroidx/window/extensions/embedding/SplitContainer;->getSplitRule()Landroidx/window/extensions/embedding/SplitRule;

    move-result-object v1

    .line 1800
    invoke-virtual {v11}, Landroidx/window/extensions/embedding/SplitContainer;->getCurrentSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v2

    .line 1799
    invoke-static {v9, v1, v13, v14, v2}, Landroidx/window/extensions/embedding/SplitController;->canReuseContainer(Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitRule;Landroid/view/WindowMetrics;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v1

    if-nez v1, :cond_45

    if-nez p4, :cond_5b

    :cond_45
    iget-object v1, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 1803
    const/4 v5, 0x0

    move-object/from16 v2, p1

    move-object v3, v11

    move-object/from16 v4, p2

    move-object/from16 v6, p3

    invoke-virtual/range {v1 .. v6}, Landroidx/window/extensions/embedding/SplitPresenter;->expandSplitContainerIfNeeded(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitContainer;Landroid/app/Activity;Landroid/app/Activity;Landroid/content/Intent;)I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_5b

    .line 1807
    invoke-virtual {v11}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    return-object v1

    .line 1810
    :cond_5b
    iget-object v1, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v9

    move-object v6, v14

    invoke-virtual/range {v1 .. v6}, Landroidx/window/extensions/embedding/SplitPresenter;->createNewSplitWithEmptySideContainer(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Landroidx/window/extensions/embedding/SplitPairRule;Landroidx/window/extensions/embedding/SplitAttributes;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    return-object v1
.end method

.method private getSplitRule(Landroid/app/Activity;Landroid/app/Activity;)Landroidx/window/extensions/embedding/SplitPairRule;
    .registers 8
    .param p1, "primaryActivity"    # Landroid/app/Activity;
    .param p2, "secondaryActivity"    # Landroid/app/Activity;

    .line 2477
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/EmbeddingRule;

    .line 2478
    .local v1, "rule":Landroidx/window/extensions/embedding/EmbeddingRule;
    instance-of v2, v1, Landroidx/window/extensions/embedding/SplitPairRule;

    if-nez v2, :cond_17

    .line 2479
    goto :goto_6

    .line 2481
    :cond_17
    move-object v2, v1

    check-cast v2, Landroidx/window/extensions/embedding/SplitPairRule;

    .line 2482
    .local v2, "pairRule":Landroidx/window/extensions/embedding/SplitPairRule;
    invoke-virtual {p2}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    .line 2483
    .local v3, "intent":Landroid/content/Intent;
    invoke-virtual {v2, p1, p2}, Landroidx/window/extensions/embedding/SplitPairRule;->matchesActivityPair(Landroid/app/Activity;Landroid/app/Activity;)Z

    move-result v4

    if-eqz v4, :cond_2d

    if-eqz v3, :cond_2c

    .line 2485
    invoke-virtual {v2, p1, v3}, Landroidx/window/extensions/embedding/SplitPairRule;->matchesActivityIntentPair(Landroid/app/Activity;Landroid/content/Intent;)Z

    move-result v4

    if-eqz v4, :cond_2d

    .line 2486
    :cond_2c
    return-object v2

    .line 2488
    .end local v1    # "rule":Landroidx/window/extensions/embedding/EmbeddingRule;
    .end local v2    # "pairRule":Landroidx/window/extensions/embedding/SplitPairRule;
    .end local v3    # "intent":Landroid/content/Intent;
    :cond_2d
    goto :goto_6

    .line 2489
    :cond_2e
    const/4 v0, 0x0

    return-object v0
.end method

.method private getSplitRule(Landroid/app/Activity;Landroid/content/Intent;)Landroidx/window/extensions/embedding/SplitPairRule;
    .registers 7
    .param p1, "primaryActivity"    # Landroid/app/Activity;
    .param p2, "secondaryActivityIntent"    # Landroid/content/Intent;

    .line 2458
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/EmbeddingRule;

    .line 2459
    .local v1, "rule":Landroidx/window/extensions/embedding/EmbeddingRule;
    instance-of v2, v1, Landroidx/window/extensions/embedding/SplitPairRule;

    if-nez v2, :cond_17

    .line 2460
    goto :goto_6

    .line 2462
    :cond_17
    move-object v2, v1

    check-cast v2, Landroidx/window/extensions/embedding/SplitPairRule;

    .line 2463
    .local v2, "pairRule":Landroidx/window/extensions/embedding/SplitPairRule;
    invoke-virtual {v2, p1, p2}, Landroidx/window/extensions/embedding/SplitPairRule;->matchesActivityIntentPair(Landroid/app/Activity;Landroid/content/Intent;)Z

    move-result v3

    if-eqz v3, :cond_21

    .line 2464
    return-object v2

    .line 2466
    .end local v1    # "rule":Landroidx/window/extensions/embedding/EmbeddingRule;
    .end local v2    # "pairRule":Landroidx/window/extensions/embedding/SplitPairRule;
    :cond_21
    goto :goto_6

    .line 2467
    :cond_22
    const/4 v0, 0x0

    return-object v0
.end method

.method private isActivityFromSplit(Landroid/app/Activity;)Z
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;

    .line 2833
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 2834
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 2835
    return v1

    .line 2837
    :cond_8
    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v2

    if-eqz v2, :cond_f

    const/4 v1, 0x1

    :cond_f
    return v1
.end method

.method private isAssociatedWithOverlay(Landroid/app/Activity;)Z
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;

    .line 2678
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getTaskId(Landroid/app/Activity;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 2679
    .local v0, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    const/4 v1, 0x0

    if-nez v0, :cond_c

    .line 2680
    return v1

    .line 2682
    :cond_c
    new-instance v2, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda13;

    invoke-direct {v2, p1}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda13;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v2}, Landroidx/window/extensions/embedding/TaskContainer;->getContainer(Landroidx/window/extensions/core/util/function/Predicate;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    if-eqz v2, :cond_18

    const/4 v1, 0x1

    :cond_18
    return v1
.end method

.method private static isContainerReusableRule(Landroidx/window/extensions/embedding/SplitRule;)Z
    .registers 3
    .param p0, "rule"    # Landroidx/window/extensions/embedding/SplitRule;

    .line 3254
    instance-of v0, p0, Landroidx/window/extensions/embedding/SplitPairRule;

    if-nez v0, :cond_6

    .line 3255
    const/4 v0, 0x0

    return v0

    .line 3257
    :cond_6
    move-object v0, p0

    check-cast v0, Landroidx/window/extensions/embedding/SplitPairRule;

    .line 3260
    .local v0, "pairRule":Landroidx/window/extensions/embedding/SplitPairRule;
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitPairRule;->shouldClearTop()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    return v1
.end method

.method private static isInPictureInPicture(Landroid/app/Activity;)Z
    .registers 2
    .param p0, "activity"    # Landroid/app/Activity;

    .line 3264
    invoke-virtual {p0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitController;->isInPictureInPicture(Landroid/content/res/Configuration;)Z

    move-result v0

    return v0
.end method

.method private static isInPictureInPicture(Landroid/content/res/Configuration;)Z
    .registers 3
    .param p0, "configuration"    # Landroid/content/res/Configuration;

    .line 3272
    if-eqz p0, :cond_d

    iget-object v0, p0, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 3273
    invoke-virtual {v0}, Landroid/app/WindowConfiguration;->getWindowingMode()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    .line 3272
    :goto_e
    return v0
.end method

.method private static isInPictureInPicture(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 2
    .param p0, "tf"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 3268
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getInfo()Landroid/window/TaskFragmentInfo;

    move-result-object v0

    invoke-virtual {v0}, Landroid/window/TaskFragmentInfo;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitController;->isInPictureInPicture(Landroid/content/res/Configuration;)Z

    move-result v0

    return v0
.end method

.method private isNewActivityInSplitWithRuleMatched(Landroid/app/Activity;)Z
    .registers 10
    .param p1, "launchedActivity"    # Landroid/app/Activity;

    .line 1350
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 1351
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-direct {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v1

    .line 1352
    .local v1, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    const/4 v2, 0x0

    if-nez v1, :cond_c

    .line 1353
    return v2

    .line 1356
    :cond_c
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    const/4 v4, 0x1

    if-ne v0, v3, :cond_35

    .line 1359
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    .line 1360
    .local v3, "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getPendingAppearedIntent()Landroid/content/Intent;

    move-result-object v5

    .line 1361
    .local v5, "secondaryIntent":Landroid/content/Intent;
    if-eqz v5, :cond_25

    .line 1365
    invoke-direct {p0, p1, v5}, Landroidx/window/extensions/embedding/SplitController;->getSplitRule(Landroid/app/Activity;Landroid/content/Intent;)Landroidx/window/extensions/embedding/SplitPairRule;

    move-result-object v6

    if-eqz v6, :cond_24

    move v2, v4

    :cond_24
    return v2

    .line 1367
    :cond_25
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v6

    .line 1368
    .local v6, "secondaryActivity":Landroid/app/Activity;
    if-eqz v6, :cond_33

    .line 1369
    invoke-direct {p0, p1, v6}, Landroidx/window/extensions/embedding/SplitController;->getSplitRule(Landroid/app/Activity;Landroid/app/Activity;)Landroidx/window/extensions/embedding/SplitPairRule;

    move-result-object v7

    if-eqz v7, :cond_33

    move v2, v4

    goto :goto_34

    :cond_33
    nop

    .line 1368
    :goto_34
    return v2

    .line 1373
    .end local v3    # "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v5    # "secondaryIntent":Landroid/content/Intent;
    .end local v6    # "secondaryActivity":Landroid/app/Activity;
    :cond_35
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitContainer;->getSplitRule()Landroidx/window/extensions/embedding/SplitRule;

    move-result-object v3

    instance-of v3, v3, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    if-eqz v3, :cond_68

    .line 1374
    nop

    .line 1375
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitContainer;->getSplitRule()Landroidx/window/extensions/embedding/SplitRule;

    move-result-object v3

    check-cast v3, Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    .line 1376
    .local v3, "placeholderRule":Landroidx/window/extensions/embedding/SplitPlaceholderRule;
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->getPlaceholderIntent()Landroid/content/Intent;

    move-result-object v5

    .line 1377
    invoke-virtual {v5}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v5

    .line 1379
    .local v5, "placeholderName":Landroid/content/ComponentName;
    if-eqz v5, :cond_66

    .line 1380
    invoke-virtual {p1}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_66

    .line 1381
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->getPlaceholderIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_67

    :cond_66
    move v2, v4

    .line 1379
    :cond_67
    return v2

    .line 1385
    .end local v3    # "placeholderRule":Landroidx/window/extensions/embedding/SplitPlaceholderRule;
    .end local v5    # "placeholderName":Landroid/content/ComponentName;
    :cond_68
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    .line 1386
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v3

    .line 1387
    .local v3, "primaryActivity":Landroid/app/Activity;
    if-nez v3, :cond_73

    .line 1388
    return v2

    .line 1399
    :cond_73
    invoke-direct {p0, v3, p1}, Landroidx/window/extensions/embedding/SplitController;->getSplitRule(Landroid/app/Activity;Landroid/app/Activity;)Landroidx/window/extensions/embedding/SplitPairRule;

    move-result-object v5

    if-eqz v5, :cond_7a

    move v2, v4

    :cond_7a
    return v2
.end method

.method private isTopMostSplit(Landroidx/window/extensions/embedding/SplitContainer;)Z
    .registers 5
    .param p1, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;

    .line 2117
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 2118
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitContainers()Ljava/util/List;

    move-result-object v0

    .line 2119
    .local v0, "splitContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-ne p1, v1, :cond_19

    goto :goto_1a

    :cond_19
    const/4 v2, 0x0

    :goto_1a
    return v2
.end method

.method private synthetic lambda$finishActivityStacks$0(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 4
    .param p1, "token"    # Landroid/os/IBinder;

    .line 501
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 502
    :try_start_3
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 503
    :catchall_9
    move-exception v1

    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw v1
.end method

.method private synthetic lambda$finishActivityStacks$1(Ljava/util/List;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V
    .registers 14
    .param p1, "pendingFinishingContainers"    # Ljava/util/List;
    .param p2, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p3, "taskContainer"    # Landroidx/window/extensions/embedding/TaskContainer;

    .line 515
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 516
    nop

    .line 517
    :try_start_4
    invoke-virtual {p3}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskFragmentContainers()Ljava/util/List;

    move-result-object v1

    .line 519
    .local v1, "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_9
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_28

    .line 520
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 521
    .local v3, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_25

    .line 523
    iget-object v6, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    const/4 v9, 0x0

    const/4 v5, 0x0

    move-object v4, v3

    move-object v7, p2

    move-object v8, p0

    invoke-virtual/range {v4 .. v9}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finish(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;Z)V

    .line 519
    .end local v3    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 528
    .end local v2    # "i":I
    :cond_28
    invoke-virtual {p0, p3, p1}, Landroidx/window/extensions/embedding/SplitController;->removeContainers(Landroidx/window/extensions/embedding/TaskContainer;Ljava/util/List;)V

    .line 530
    invoke-virtual {p3}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskId()I

    move-result v2

    invoke-virtual {p0, p2, v2}, Landroidx/window/extensions/embedding/SplitController;->updateContainersInTaskIfVisible(Landroid/window/WindowContainerTransaction;I)V

    .line 531
    .end local v1    # "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    monitor-exit v0

    .line 532
    return-void

    .line 531
    :catchall_34
    move-exception v1

    monitor-exit v0
    :try_end_36
    .catchall {:try_start_4 .. :try_end_36} :catchall_34

    throw v1
.end method

.method static synthetic lambda$getActivityStackToken$3(Ljava/lang/String;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 3
    .param p0, "tag"    # Ljava/lang/String;
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 643
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getOverlayTag()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method static synthetic lambda$getAllNonFinishingOverlayContainers$7(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 2
    .param p0, "c"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2669
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method static synthetic lambda$getContainer$6(Landroid/os/IBinder;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 3
    .param p0, "fragmentToken"    # Landroid/os/IBinder;
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2495
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/os/IBinder;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method private synthetic lambda$invalidateTopVisibleSplitAttributes$2(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskContainer"    # Landroidx/window/extensions/embedding/TaskContainer;

    .line 545
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 546
    :try_start_3
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskId()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroidx/window/extensions/embedding/SplitController;->updateContainersInTaskIfVisible(Landroid/window/WindowContainerTransaction;I)V

    .line 547
    monitor-exit v0

    .line 548
    return-void

    .line 547
    :catchall_c
    move-exception v1

    monitor-exit v0
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_c

    throw v1
.end method

.method static synthetic lambda$isAssociatedWithOverlay$8(Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 4
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "c"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2682
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v0

    if-nez v0, :cond_18

    .line 2683
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getAssociatedActivityToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v1

    if-ne v0, v1, :cond_18

    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 2682
    :goto_19
    return v0
.end method

.method static synthetic lambda$onActivityWindowInfoChanged$9(Landroidx/window/extensions/core/util/function/Consumer;Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;)V
    .registers 2
    .param p0, "callback"    # Landroidx/window/extensions/core/util/function/Consumer;
    .param p1, "info"    # Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;

    .line 3182
    invoke-interface {p0, p1}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$removeContainers$4(Landroidx/window/extensions/embedding/SplitContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 3
    .param p0, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1928
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    .line 1929
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    .line 1928
    :goto_18
    return v0
.end method

.method static synthetic lambda$updateActivityStackCallbackIfNecessary$5(Landroidx/window/extensions/core/util/function/Consumer;Ljava/util/List;)V
    .registers 2
    .param p0, "callback"    # Landroidx/window/extensions/core/util/function/Consumer;
    .param p1, "currentActivityStacks"    # Ljava/util/List;

    .line 2379
    invoke-interface {p0, p1}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private launchPlaceholderIfNecessary(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2162
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v0

    .line 2163
    .local v0, "topActivity":Landroid/app/Activity;
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 2164
    return v1

    .line 2167
    :cond_8
    invoke-virtual {p0, p1, v0, v1}, Landroidx/window/extensions/embedding/SplitController;->launchPlaceholderIfNecessary(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Z)Z

    move-result v1

    return v1
.end method

.method private onActivityConfigurationChanged(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activity"    # Landroid/app/Activity;

    .line 1483
    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1485
    return-void

    .line 1488
    :cond_7
    invoke-static {p2}, Landroidx/window/extensions/embedding/SplitController;->isInPictureInPicture(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1490
    return-void

    .line 1492
    :cond_e
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 1494
    .local v0, "currentContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_15

    .line 1497
    return-void

    .line 1501
    :cond_15
    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v1}, Landroidx/window/extensions/embedding/SplitController;->launchPlaceholderIfNecessary(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Z)Z

    .line 1502
    return-void
.end method

.method private onActivityPaused(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activity"    # Landroid/app/Activity;

    .line 1510
    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_7

    .line 1512
    return-void

    .line 1515
    :cond_7
    invoke-virtual {p2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    .line 1516
    .local v0, "activityToken":Landroid/os/IBinder;
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_13
    if-ltz v1, :cond_23

    .line 1517
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v2, p1, v0}, Landroidx/window/extensions/embedding/TaskContainer;->onFinishingActivityPaused(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 1516
    add-int/lit8 v1, v1, -0x1

    goto :goto_13

    .line 1520
    .end local v1    # "i":I
    :cond_23
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mOverlayRestoreParams:Landroid/util/ArrayMap;

    invoke-virtual {p2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1521
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitController;->updateCallbackIfNecessary()V

    .line 1522
    return-void
.end method

.method private putActivitiesIntoSplitIfNecessary(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/app/Activity;)Z
    .registers 20
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primaryActivity"    # Landroid/app/Activity;
    .param p3, "secondaryActivity"    # Landroid/app/Activity;

    .line 1441
    move-object/from16 v0, p0

    move-object/from16 v7, p2

    move-object/from16 v8, p3

    invoke-direct {v0, v7, v8}, Landroidx/window/extensions/embedding/SplitController;->getSplitRule(Landroid/app/Activity;Landroid/app/Activity;)Landroidx/window/extensions/embedding/SplitPairRule;

    move-result-object v9

    .line 1442
    .local v9, "splitRule":Landroidx/window/extensions/embedding/SplitPairRule;
    if-nez v9, :cond_e

    .line 1443
    const/4 v1, 0x0

    return v1

    .line 1445
    :cond_e
    invoke-virtual {v0, v7}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v10

    .line 1447
    .local v10, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-direct {v0, v10}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v11

    .line 1448
    .local v11, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    iget-object v1, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 1449
    invoke-virtual {v1, v7}, Landroidx/window/extensions/embedding/SplitPresenter;->getTaskProperties(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v12

    .line 1450
    .local v12, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    iget-object v1, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 1451
    invoke-virtual {v9}, Landroidx/window/extensions/embedding/SplitPairRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v2

    .line 1452
    invoke-static/range {p2 .. p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getActivitiesMinDimensionsPair(Landroid/app/Activity;Landroid/app/Activity;)Landroid/util/Pair;

    move-result-object v3

    .line 1450
    invoke-virtual {v1, v12, v9, v2, v3}, Landroidx/window/extensions/embedding/SplitPresenter;->computeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v13

    .line 1453
    .local v13, "calculatedSplitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    const/4 v14, 0x1

    if-eqz v11, :cond_79

    invoke-virtual {v11}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    if-ne v10, v1, :cond_79

    .line 1454
    invoke-virtual {v11}, Landroidx/window/extensions/embedding/SplitContainer;->getSplitRule()Landroidx/window/extensions/embedding/SplitRule;

    move-result-object v1

    .line 1455
    invoke-virtual {v12}, Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;->getTaskMetrics()Landroid/view/WindowMetrics;

    move-result-object v2

    .line 1456
    invoke-virtual {v11}, Landroidx/window/extensions/embedding/SplitContainer;->getCurrentSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v3

    .line 1454
    invoke-static {v9, v1, v2, v13, v3}, Landroidx/window/extensions/embedding/SplitController;->canReuseContainer(Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitRule;Landroid/view/WindowMetrics;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 1459
    invoke-virtual {v11}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v15

    .line 1460
    .local v15, "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v0, v8}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    if-ne v15, v1, :cond_50

    .line 1462
    return v14

    .line 1464
    :cond_50
    invoke-virtual {v15, v8}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->addPendingAppearedActivity(Landroid/app/Activity;)V

    .line 1465
    iget-object v1, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    const/4 v6, 0x0

    move-object/from16 v2, p1

    move-object v3, v11

    move-object/from16 v4, p2

    move-object/from16 v5, p3

    invoke-virtual/range {v1 .. v6}, Landroidx/window/extensions/embedding/SplitPresenter;->expandSplitContainerIfNeeded(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitContainer;Landroid/app/Activity;Landroid/app/Activity;Landroid/content/Intent;)I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_73

    .line 1468
    nop

    .line 1469
    invoke-virtual {v15}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    .line 1470
    invoke-virtual/range {p3 .. p3}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v2

    .line 1468
    move-object/from16 v6, p1

    invoke-virtual {v6, v1, v2}, Landroid/window/WindowContainerTransaction;->reparentActivityToTaskFragment(Landroid/os/IBinder;Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 1471
    return v14

    .line 1465
    :cond_73
    move-object/from16 v6, p1

    goto :goto_7b

    .line 1454
    .end local v15    # "secondaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_76
    move-object/from16 v6, p1

    goto :goto_7b

    .line 1453
    :cond_79
    move-object/from16 v6, p1

    .line 1475
    :goto_7b
    iget-object v1, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object v5, v9

    move-object v6, v13

    invoke-virtual/range {v1 .. v6}, Landroidx/window/extensions/embedding/SplitPresenter;->createNewSplitContainer(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/app/Activity;Landroidx/window/extensions/embedding/SplitPairRule;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 1477
    return v14
.end method

.method private readyToReportToClient()Z
    .registers 4

    .line 2430
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_1d

    .line 2431
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->isInIntermediateState()Z

    move-result v2

    if-eqz v2, :cond_1a

    .line 2433
    const/4 v1, 0x0

    return v1

    .line 2430
    :cond_1a
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 2436
    .end local v0    # "i":I
    :cond_1d
    return v1
.end method

.method private removeExistingSecondaryContainers(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 8
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1956
    invoke-direct {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v0

    .line 1958
    .local v0, "existingSplitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    if-eqz v0, :cond_26

    .line 1959
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    if-ne p2, v1, :cond_d

    goto :goto_26

    .line 1964
    :cond_d
    nop

    .line 1965
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    invoke-direct {p0, v1}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v1

    .line 1966
    .local v1, "activeContainer":Landroidx/window/extensions/embedding/SplitContainer;
    instance-of v2, v1, Landroidx/window/extensions/embedding/SplitPinContainer;

    if-eqz v2, :cond_1b

    .line 1967
    return-void

    .line 1970
    :cond_1b
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    const/4 v3, 0x0

    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v2, v3, v4, p1, p0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->finish(ZLandroidx/window/extensions/embedding/SplitPresenter;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitController;)V

    .line 1972
    return-void

    .line 1960
    .end local v1    # "activeContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_26
    :goto_26
    return-void
.end method

.method private resolveStartActivityIntentFromNonActivityContext(Landroid/window/WindowContainerTransaction;Landroid/content/Intent;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 8
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 1573
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 1574
    .local v0, "taskCount":I
    const/4 v1, 0x0

    if-nez v0, :cond_a

    .line 1576
    return-object v1

    .line 1578
    :cond_a
    const/4 v2, 0x1

    if-le v0, v2, :cond_15

    .line 1579
    const-string v2, "SplitController"

    const-string v3, "App is calling startActivity from a non-Activity context when it has more than one Task. If the new launch Activity is in a different process, and it is expected to be embedded, please start it from an Activity instead."

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1583
    return-object v1

    .line 1587
    :cond_15
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskContainer;

    .line 1588
    .local v2, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->isInPictureInPicture()Z

    move-result v4

    if-nez v4, :cond_34

    .line 1589
    invoke-virtual {v2, v3}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingActivity(Z)Landroid/app/Activity;

    move-result-object v3

    if-nez v3, :cond_2b

    goto :goto_34

    .line 1595
    :cond_2b
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskId()I

    move-result v3

    invoke-virtual {p0, p1, v3, p2, v1}, Landroidx/window/extensions/embedding/SplitController;->resolveStartActivityIntent(Landroid/window/WindowContainerTransaction;ILandroid/content/Intent;Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    return-object v1

    .line 1592
    :cond_34
    :goto_34
    return-object v1
.end method

.method private startActivityToSide(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Landroid/os/Bundle;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/core/util/function/Consumer;Z)V
    .registers 20
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "launchingActivity"    # Landroid/app/Activity;
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "options"    # Landroid/os/Bundle;
    .param p5, "sideRule"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p6, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;
    .param p8, "isPlaceholder"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/window/WindowContainerTransaction;",
            "Landroid/app/Activity;",
            "Landroid/content/Intent;",
            "Landroid/os/Bundle;",
            "Landroidx/window/extensions/embedding/SplitRule;",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/lang/Exception;",
            ">;Z)V"
        }
    .end annotation

    .line 1313
    .local p7, "failureCallback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/lang/Exception;>;"
    move-object/from16 v1, p7

    move-object v2, p0

    :try_start_3
    iget-object v3, v2, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move/from16 v10, p8

    invoke-virtual/range {v3 .. v10}, Landroidx/window/extensions/embedding/SplitPresenter;->startActivityToSide(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Landroid/os/Bundle;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Z)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_12} :catch_13

    .line 1319
    goto :goto_19

    .line 1315
    :catch_13
    move-exception v0

    .line 1316
    .local v0, "e":Ljava/lang/Exception;
    if-eqz v1, :cond_19

    .line 1317
    invoke-interface {v1, v0}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 1320
    .end local v0    # "e":Ljava/lang/Exception;
    :cond_19
    :goto_19
    return-void
.end method

.method private static translateActivityWindowInfo(Landroid/app/Activity;Landroid/window/ActivityWindowInfo;)Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;
    .registers 6
    .param p0, "activity"    # Landroid/app/Activity;
    .param p1, "activityWindowInfo"    # Landroid/window/ActivityWindowInfo;

    .line 3198
    invoke-virtual {p1}, Landroid/window/ActivityWindowInfo;->isEmbedded()Z

    move-result v0

    .line 3199
    .local v0, "isEmbedded":Z
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/window/ActivityWindowInfo;->getTaskBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 3200
    .local v1, "taskBounds":Landroid/graphics/Rect;
    new-instance v2, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/window/ActivityWindowInfo;->getTaskFragmentBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 3201
    .local v2, "activityStackBounds":Landroid/graphics/Rect;
    new-instance v3, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;

    invoke-direct {v3, p0, v0, v1, v2}, Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;-><init>(Landroid/app/Activity;ZLandroid/graphics/Rect;Landroid/graphics/Rect;)V

    return-object v3
.end method

.method private updateActivityStackCallbackIfNecessary()V
    .registers 7

    .line 2363
    invoke-direct {p0}, Landroidx/window/extensions/embedding/SplitController;->readyToReportToClient()Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_50

    .line 2366
    :cond_f
    invoke-direct {p0}, Landroidx/window/extensions/embedding/SplitController;->getActivityStacksIfStable()Ljava/util/List;

    move-result-object v0

    .line 2367
    .local v0, "currentActivityStacks":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;"
    if-eqz v0, :cond_4f

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mLastReportedActivityStacks:Ljava/util/List;

    .line 2368
    invoke-interface {v1, v0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    goto :goto_4f

    .line 2371
    :cond_1e
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mLastReportedActivityStacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2372
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mLastReportedActivityStacks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2374
    new-instance v1, Landroid/util/ArrayMap;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackCallbacks:Landroid/util/ArrayMap;

    invoke-direct {v1, v2}, Landroid/util/ArrayMap;-><init>(Landroid/util/ArrayMap;)V

    .line 2376
    .local v1, "callbacks":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;>;Ljava/util/concurrent/Executor;>;"
    invoke-virtual {v1}, Landroid/util/ArrayMap;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_35
    if-ltz v2, :cond_4e

    .line 2377
    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/Executor;

    .line 2378
    .local v3, "executor":Ljava/util/concurrent/Executor;
    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/extensions/core/util/function/Consumer;

    .line 2379
    .local v4, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;>;"
    new-instance v5, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda0;

    invoke-direct {v5, v4, v0}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda0;-><init>(Landroidx/window/extensions/core/util/function/Consumer;Ljava/util/List;)V

    invoke-interface {v3, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 2376
    .end local v3    # "executor":Ljava/util/concurrent/Executor;
    .end local v4    # "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;>;"
    add-int/lit8 v2, v2, -0x1

    goto :goto_35

    .line 2381
    .end local v2    # "i":I
    :cond_4e
    return-void

    .line 2369
    .end local v1    # "callbacks":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;>;Ljava/util/concurrent/Executor;>;"
    :cond_4f
    :goto_4f
    return-void

    .line 2364
    .end local v0    # "currentActivityStacks":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;"
    :cond_50
    :goto_50
    return-void
.end method

.method private updateContainersInTask(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskContainer"    # Landroidx/window/extensions/embedding/TaskContainer;

    .line 918
    const/4 v0, 0x0

    iput-boolean v0, p2, Landroidx/window/extensions/embedding/TaskContainer;->mTaskFragmentContainersNeedsUpdate:Z

    .line 922
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskFragmentContainers()Ljava/util/List;

    move-result-object v0

    .line 923
    .local v0, "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_d
    if-ltz v1, :cond_27

    .line 924
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 926
    .local v2, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v3

    if-nez v3, :cond_24

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isWaitingActivityAppear()Z

    move-result v3

    if-nez v3, :cond_24

    .line 927
    invoke-virtual {p0, p1, v2}, Landroidx/window/extensions/embedding/SplitController;->updateContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 923
    .end local v2    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_24
    add-int/lit8 v1, v1, -0x1

    goto :goto_d

    .line 930
    .end local v1    # "i":I
    :cond_27
    return-void
.end method

.method private updateSplitInfoCallbackIfNecessary()V
    .registers 3

    .line 2346
    invoke-direct {p0}, Landroidx/window/extensions/embedding/SplitController;->readyToReportToClient()Z

    move-result v0

    if-eqz v0, :cond_2b

    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitInfoCallback:Landroidx/window/extensions/core/util/function/Consumer;

    if-nez v0, :cond_b

    goto :goto_2b

    .line 2349
    :cond_b
    invoke-direct {p0}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitStatesIfStable()Ljava/util/List;

    move-result-object v0

    .line 2350
    .local v0, "currentSplitStates":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;"
    if-eqz v0, :cond_2a

    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mLastReportedSplitStates:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_2a

    .line 2353
    :cond_1a
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mLastReportedSplitStates:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 2354
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mLastReportedSplitStates:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2355
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitInfoCallback:Landroidx/window/extensions/core/util/function/Consumer;

    invoke-interface {v1, v0}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 2356
    return-void

    .line 2351
    :cond_2a
    :goto_2a
    return-void

    .line 2347
    .end local v0    # "currentSplitStates":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;"
    :cond_2b
    :goto_2b
    return-void
.end method


# virtual methods
.method addTaskContainer(ILandroidx/window/extensions/embedding/TaskContainer;)V
    .registers 6
    .param p1, "taskId"    # I
    .param p2, "taskContainer"    # Landroidx/window/extensions/embedding/TaskContainer;

    .line 2534
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2535
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mDividerPresenters:Landroid/util/SparseArray;

    new-instance v1, Landroidx/window/extensions/embedding/DividerPresenter;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mExecutor:Landroidx/window/extensions/embedding/SplitController$MainThreadExecutor;

    invoke-direct {v1, p1, p0, v2}, Landroidx/window/extensions/embedding/DividerPresenter;-><init>(ILandroidx/window/extensions/embedding/DividerPresenter$DragEventCallback;Ljava/util/concurrent/Executor;)V

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2536
    return-void
.end method

.method public clearActivityStackAttributesCalculator()V
    .registers 3

    .line 398
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingOverlayPresentationFlag()Z

    move-result v0

    if-nez v0, :cond_7

    .line 399
    return-void

    .line 401
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 402
    const/4 v1, 0x0

    :try_start_b
    iput-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    .line 403
    monitor-exit v0

    .line 404
    return-void

    .line 403
    :catchall_f
    move-exception v1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_b .. :try_end_11} :catchall_f

    throw v1
.end method

.method public clearEmbeddedActivityWindowInfoCallback()V
    .registers 4

    .line 3130
    invoke-static {}, Lcom/android/window/flags/Flags;->activityWindowInfoFlag()Z

    move-result v0

    if-nez v0, :cond_7

    .line 3131
    return-void

    .line 3133
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3134
    :try_start_a
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mEmbeddedActivityWindowInfoCallback:Landroid/util/Pair;

    if-nez v1, :cond_10

    .line 3135
    monitor-exit v0

    return-void

    .line 3137
    :cond_10
    const/4 v1, 0x0

    iput-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mEmbeddedActivityWindowInfoCallback:Landroid/util/Pair;

    .line 3138
    invoke-static {}, Landroid/app/servertransaction/ClientTransactionListenerController;->getInstance()Landroid/app/servertransaction/ClientTransactionListenerController;

    move-result-object v1

    .line 3139
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitController;->getActivityWindowInfoListener()Ljava/util/function/BiConsumer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/servertransaction/ClientTransactionListenerController;->unregisterActivityWindowInfoChangedListener(Ljava/util/function/BiConsumer;)V

    .line 3140
    monitor-exit v0

    .line 3141
    return-void

    .line 3140
    :catchall_20
    move-exception v1

    monitor-exit v0
    :try_end_22
    .catchall {:try_start_a .. :try_end_22} :catchall_20

    throw v1
.end method

.method public clearSplitAttributesCalculator()V
    .registers 3

    .line 379
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 380
    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    .line 381
    monitor-exit v0

    .line 382
    return-void

    .line 381
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method public clearSplitInfoCallback()V
    .registers 3

    .line 459
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 460
    const/4 v1, 0x0

    :try_start_4
    iput-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitInfoCallback:Landroidx/window/extensions/core/util/function/Consumer;

    .line 461
    monitor-exit v0

    .line 462
    return-void

    .line 461
    :catchall_8
    move-exception v1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_4 .. :try_end_a} :catchall_8

    throw v1
.end method

.method createEmptyContainer(Landroid/window/WindowContainerTransaction;Landroid/content/Intent;ILandroidx/window/extensions/embedding/ActivityStackAttributes;Landroid/app/Activity;Ljava/lang/String;Landroid/os/Bundle;Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 26
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "intent"    # Landroid/content/Intent;
    .param p3, "taskId"    # I
    .param p4, "activityStackAttributes"    # Landroidx/window/extensions/embedding/ActivityStackAttributes;
    .param p5, "launchingActivity"    # Landroid/app/Activity;
    .param p6, "overlayTag"    # Ljava/lang/String;
    .param p7, "launchOptions"    # Landroid/os/Bundle;
    .param p8, "associateLaunchingActivity"    # Z

    .line 1741
    move-object/from16 v0, p0

    move/from16 v1, p3

    const/4 v2, 0x0

    if-eqz p5, :cond_a

    .line 1742
    move-object/from16 v3, p5

    .local v3, "activityInTask":Landroid/app/Activity;
    goto :goto_18

    .line 1744
    .end local v3    # "activityInTask":Landroid/app/Activity;
    :cond_a
    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v3

    .line 1745
    .local v3, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    if-eqz v3, :cond_16

    .line 1746
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingActivity(Z)Landroid/app/Activity;

    move-result-object v4

    goto :goto_17

    .line 1747
    :cond_16
    move-object v4, v2

    :goto_17
    move-object v3, v4

    .line 1749
    .local v3, "activityInTask":Landroid/app/Activity;
    :goto_18
    if-nez v3, :cond_1b

    .line 1751
    return-object v2

    .line 1753
    :cond_1b
    new-instance v4, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    invoke-direct {v4, v0, v1, v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;-><init>(Landroidx/window/extensions/embedding/SplitController;ILandroid/app/Activity;)V

    .line 1755
    move-object/from16 v5, p2

    invoke-virtual {v4, v5}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setPendingAppearedIntent(Landroid/content/Intent;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v4

    .line 1756
    move-object/from16 v6, p6

    invoke-virtual {v4, v6}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setOverlayTag(Ljava/lang/String;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v4

    .line 1757
    move-object/from16 v7, p7

    invoke-virtual {v4, v7}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setLaunchOptions(Landroid/os/Bundle;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v4

    .line 1758
    if-eqz p8, :cond_35

    move-object v2, v3

    :cond_35
    invoke-virtual {v4, v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->setAssociatedActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;

    move-result-object v2

    .line 1759
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer$Builder;->build()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    .line 1760
    .local v2, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v4

    .line 1763
    .local v4, "taskFragmentToken":Landroid/os/IBinder;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v14

    .line 1765
    .local v14, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    invoke-virtual/range {p4 .. p4}, Landroidx/window/extensions/embedding/ActivityStackAttributes;->getRelativeBounds()Landroid/graphics/Rect;

    move-result-object v8

    .line 1766
    invoke-static/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/content/Intent;)Landroid/util/Size;

    move-result-object v9

    .line 1765
    invoke-static {v8, v9, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->sanitizeBounds(Landroid/graphics/Rect;Landroid/util/Size;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroid/graphics/Rect;

    move-result-object v15

    .line 1767
    .local v15, "sanitizedBounds":Landroid/graphics/Rect;
    nop

    .line 1768
    invoke-virtual {v14, v15}, Landroidx/window/extensions/embedding/TaskContainer;->getWindowingModeForTaskFragment(Landroid/graphics/Rect;)I

    move-result v16

    .line 1769
    .local v16, "windowingMode":I
    iget-object v8, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v3}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v11

    move-object/from16 v9, p1

    move-object v10, v4

    move-object v12, v15

    move/from16 v13, v16

    invoke-virtual/range {v8 .. v13}, Landroidx/window/extensions/embedding/SplitPresenter;->createTaskFragment(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/graphics/Rect;I)V

    .line 1771
    iget-object v8, v0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 1772
    invoke-static/range {p2 .. p2}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/content/Intent;)Landroid/util/Size;

    move-result-object v9

    .line 1771
    move-object/from16 v10, p1

    move-object/from16 v11, p4

    invoke-virtual {v8, v10, v2, v11, v9}, Landroidx/window/extensions/embedding/SplitPresenter;->applyActivityStackAttributes(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/ActivityStackAttributes;Landroid/util/Size;)V

    .line 1774
    return-object v2
.end method

.method createOrUpdateOverlayTaskFragmentIfNeeded(Landroid/window/WindowContainerTransaction;Landroid/os/Bundle;Landroid/content/Intent;Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 24
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "options"    # Landroid/os/Bundle;
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "launchActivity"    # Landroid/app/Activity;

    .line 2713
    move-object/from16 v9, p0

    move-object/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p4

    invoke-direct {v9, v12}, Landroidx/window/extensions/embedding/SplitController;->isActivityFromSplit(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 2716
    const/4 v0, 0x0

    return-object v0

    .line 2719
    :cond_10
    nop

    .line 2720
    invoke-virtual/range {p0 .. p0}, Landroidx/window/extensions/embedding/SplitController;->getAllNonFinishingOverlayContainers()Ljava/util/List;

    move-result-object v13

    .line 2721
    .local v13, "overlayContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    const-string v0, "androidx.window.extensions.embedding.OverlayTag"

    invoke-virtual {v11, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Ljava/lang/String;

    .line 2722
    .local v14, "overlayTag":Ljava/lang/String;
    nop

    .line 2723
    const-string v0, "androidx.window.extensions.embedding.shouldAssociateWithLaunchingActivity"

    const/4 v1, 0x1

    invoke-virtual {v11, v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v15

    .line 2727
    .local v15, "associateLaunchingActivity":Z
    new-instance v0, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;

    iget-object v2, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    iget-object v3, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 2730
    invoke-virtual {v3, v12}, Landroidx/window/extensions/embedding/SplitPresenter;->getTaskProperties(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v3

    .line 2729
    invoke-virtual {v2, v3}, Landroidx/window/extensions/embedding/SplitPresenter;->createParentContainerInfoFromTaskProperties(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;)Landroidx/window/extensions/embedding/ParentContainerInfo;

    move-result-object v2

    invoke-direct {v0, v2, v14, v11}, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;-><init>(Landroidx/window/extensions/embedding/ParentContainerInfo;Ljava/lang/String;Landroid/os/Bundle;)V

    move-object v8, v0

    .line 2733
    .local v8, "params":Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;
    iget-object v0, v9, Landroidx/window/extensions/embedding/SplitController;->mActivityStackAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    const-string v2, "SplitController"

    if-eqz v0, :cond_4c

    .line 2734
    iget-object v0, v9, Landroidx/window/extensions/embedding/SplitController;->mActivityStackAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    invoke-interface {v0, v8}, Landroidx/window/extensions/core/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/window/extensions/embedding/ActivityStackAttributes;

    move-object v7, v0

    .local v0, "attrs":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    goto :goto_5b

    .line 2736
    .end local v0    # "attrs":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    :cond_4c
    new-instance v0, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;

    invoke-direct {v0}, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;-><init>()V

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/ActivityStackAttributes$Builder;->build()Landroidx/window/extensions/embedding/ActivityStackAttributes;

    move-result-object v0

    .line 2737
    .restart local v0    # "attrs":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    const-string v3, "ActivityStackAttributesCalculator isn\'t set. Fallback to set overlay container as expected."

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v7, v0

    .line 2741
    .end local v0    # "attrs":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    .local v7, "attrs":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    :goto_5b
    invoke-virtual {v9, v12}, Landroidx/window/extensions/embedding/SplitController;->getTaskId(Landroid/app/Activity;)I

    move-result v6

    .line 2742
    .local v6, "taskId":I
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_199

    .line 2743
    invoke-interface {v13}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_69
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_199

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2744
    .local v3, "overlayContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    nop

    .line 2745
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v4

    invoke-virtual {v4, v1, v1}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer(ZZ)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v4

    .line 2744
    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 2747
    .local v4, "isTopNonFinishingOverlay":Z
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskId()I

    move-result v5

    const-string v1, "The overlay container with tag:"

    move-object/from16 v17, v0

    const/4 v0, 0x0

    if-eq v6, v5, :cond_d4

    .line 2750
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getOverlayTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d0

    .line 2751
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2752
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getOverlayTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " is dismissed because there\'s an existing overlay container with the same tag but different task ID:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2754
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskId()I

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, ". The new associated activity is "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2751
    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2756
    iget-object v1, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1, v10, v3, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    move-object/from16 v0, v17

    const/4 v1, 0x1

    goto :goto_69

    .line 2750
    :cond_d0
    move-object/from16 v0, v17

    const/4 v1, 0x1

    goto :goto_69

    .line 2761
    :cond_d4
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getOverlayTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v14, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_ee

    .line 2764
    if-eqz v4, :cond_e9

    .line 2765
    iget-object v1, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1, v10, v3, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    move-object/from16 v0, v17

    const/4 v1, 0x1

    goto :goto_69

    .line 2764
    :cond_e9
    move-object/from16 v0, v17

    const/4 v1, 0x1

    goto/16 :goto_69

    .line 2772
    :cond_ee
    if-nez v4, :cond_11e

    .line 2775
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "The invisible overlay container with tag:"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2776
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getOverlayTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " is dismissed because there\'s a launching overlay container with the same tag. The new associated activity is "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2775
    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2779
    iget-object v1, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1, v10, v3, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 2781
    move-object/from16 v0, v17

    const/4 v1, 0x1

    goto/16 :goto_69

    .line 2784
    :cond_11e
    if-nez v15, :cond_158

    .line 2785
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlayWithActivityAssociation()Z

    move-result v5

    if-eqz v5, :cond_14e

    .line 2787
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 2788
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getOverlayTag()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v5, " is dismissed because there\'s an existing overlay container with the same tag but different associated launching activity. The overlay container doesn\'t associate with any activity."

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2787
    invoke-static {v2, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2792
    iget-object v1, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1, v10, v3, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 2794
    move-object/from16 v0, v17

    const/4 v1, 0x1

    goto/16 :goto_69

    .line 2800
    :cond_14e
    iget-object v0, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 2801
    invoke-static/range {p3 .. p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/content/Intent;)Landroid/util/Size;

    move-result-object v1

    .line 2800
    invoke-virtual {v0, v10, v3, v7, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->applyActivityStackAttributes(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/ActivityStackAttributes;Landroid/util/Size;)V

    .line 2802
    return-object v3

    .line 2805
    :cond_158
    invoke-virtual/range {p4 .. p4}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v5

    .line 2806
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getAssociatedActivityToken()Landroid/os/IBinder;

    move-result-object v0

    if-eq v5, v0, :cond_18f

    .line 2807
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 2808
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getOverlayTag()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " is dismissed because there\'s an existing overlay container with the same tag but different associated launching activity. The new associated activity is "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2807
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2813
    iget-object v0, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    const/4 v1, 0x0

    invoke-virtual {v0, v10, v3, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 2815
    move-object/from16 v0, v17

    const/4 v1, 0x1

    goto/16 :goto_69

    .line 2820
    :cond_18f
    iget-object v0, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 2821
    invoke-static/range {p3 .. p3}, Landroidx/window/extensions/embedding/SplitPresenter;->getMinDimensions(Landroid/content/Intent;)Landroid/util/Size;

    move-result-object v1

    .line 2820
    invoke-virtual {v0, v10, v3, v7, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->applyActivityStackAttributes(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/ActivityStackAttributes;Landroid/util/Size;)V

    .line 2822
    return-object v3

    .line 2827
    .end local v3    # "overlayContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v4    # "isTopNonFinishingOverlay":Z
    :cond_199
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move v3, v6

    move-object v4, v7

    move-object/from16 v5, p4

    move/from16 v16, v6

    .end local v6    # "taskId":I
    .local v16, "taskId":I
    move-object v6, v14

    move-object/from16 v17, v7

    .end local v7    # "attrs":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    .local v17, "attrs":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    move-object/from16 v7, p2

    move-object/from16 v18, v8

    .end local v8    # "params":Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;
    .local v18, "params":Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;
    move v8, v15

    invoke-virtual/range {v0 .. v8}, Landroidx/window/extensions/embedding/SplitController;->createEmptyContainer(Landroid/window/WindowContainerTransaction;Landroid/content/Intent;ILandroidx/window/extensions/embedding/ActivityStackAttributes;Landroid/app/Activity;Ljava/lang/String;Landroid/os/Bundle;Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    return-object v0
.end method

.method dismissPlaceholderIfNecessary(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitContainer;)Z
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;

    .line 2290
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitContainer;->isPlaceholderContainer()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 2291
    return v1

    .line 2294
    :cond_8
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitContainer;->getSplitRule()Landroidx/window/extensions/embedding/SplitRule;

    move-result-object v0

    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitContainer;->isStickyPlaceholderRule(Landroidx/window/extensions/embedding/SplitRule;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 2296
    return v1

    .line 2298
    :cond_13
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitContainer;->getCurrentSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v0

    .line 2299
    .local v0, "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 2300
    return v1

    .line 2302
    :cond_1e
    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowPlaceholderWhenExpanded(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 2303
    return v1

    .line 2306
    :cond_25
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v2

    .line 2307
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 2308
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    invoke-virtual {v2, p1, v3, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 2310
    const/4 v1, 0x1

    return v1
.end method

.method findActivityBelow(Landroid/app/Activity;)Landroid/app/Activity;
    .registers 7
    .param p1, "activity"    # Landroid/app/Activity;

    .line 1409
    const/4 v0, 0x0

    .line 1410
    .local v0, "activityBelow":Landroid/app/Activity;
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    .line 1414
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v1, :cond_20

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->hasCrossProcessActivities()Z

    move-result v2

    if-nez v2, :cond_20

    .line 1415
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->collectNonFinishingActivities()Ljava/util/List;

    move-result-object v2

    .line 1416
    .local v2, "containerActivities":Ljava/util/List;, "Ljava/util/List<Landroid/app/Activity;>;"
    invoke-interface {v2, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 1417
    .local v3, "index":I
    if-lez v3, :cond_20

    .line 1418
    add-int/lit8 v4, v3, -0x1

    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v0, v4

    check-cast v0, Landroid/app/Activity;

    .line 1421
    .end local v2    # "containerActivities":Ljava/util/List;, "Ljava/util/List<Landroid/app/Activity;>;"
    .end local v3    # "index":I
    :cond_20
    if-nez v0, :cond_34

    .line 1422
    invoke-static {}, Landroid/app/ActivityClient;->getInstance()Landroid/app/ActivityClient;

    move-result-object v2

    .line 1423
    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v3

    .line 1422
    invoke-virtual {v2, v3}, Landroid/app/ActivityClient;->getActivityTokenBelow(Landroid/os/IBinder;)Landroid/os/IBinder;

    move-result-object v2

    .line 1424
    .local v2, "belowToken":Landroid/os/IBinder;
    if-eqz v2, :cond_34

    .line 1425
    invoke-virtual {p0, v2}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v0

    .line 1428
    .end local v2    # "belowToken":Landroid/os/IBinder;
    :cond_34
    return-object v0
.end method

.method public finishActivityStacks(Ljava/util/Set;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/os/IBinder;",
            ">;)V"
        }
    .end annotation

    .line 494
    .local p1, "activityStackTokens":Ljava/util/Set;, "Ljava/util/Set<Landroid/os/IBinder;>;"
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 495
    return-void

    .line 497
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 499
    nop

    .line 500
    :try_start_b
    invoke-interface {p1}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda4;-><init>(Landroidx/window/extensions/embedding/SplitController;)V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda5;

    invoke-direct {v2}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda5;-><init>()V

    .line 504
    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    .line 506
    .local v1, "pendingFinishingContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 507
    monitor-exit v0

    return-void

    .line 510
    :cond_2d
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v2

    .line 511
    .local v2, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 512
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v3

    .line 514
    .local v3, "wct":Landroid/window/WindowContainerTransaction;
    new-instance v4, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda6;

    invoke-direct {v4, p0, v1, v3}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda6;-><init>(Landroidx/window/extensions/embedding/SplitController;Ljava/util/List;Landroid/window/WindowContainerTransaction;)V

    invoke-direct {p0, v4}, Landroidx/window/extensions/embedding/SplitController;->forAllTaskContainers(Landroidx/window/extensions/core/util/function/Consumer;)V

    .line 535
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 536
    .end local v1    # "pendingFinishingContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    .end local v2    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v3    # "wct":Landroid/window/WindowContainerTransaction;
    monitor-exit v0

    .line 537
    return-void

    .line 536
    :catchall_49
    move-exception v1

    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_b .. :try_end_4b} :catchall_49

    throw v1
.end method

.method getActiveSplitForContainers(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;
    .registers 8
    .param p1, "firstContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p2, "secondContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2142
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 2143
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitContainers()Ljava/util/List;

    move-result-object v0

    .line 2144
    .local v0, "splitContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_e
    if-ltz v1, :cond_2a

    .line 2145
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/SplitContainer;

    .line 2146
    .local v2, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    .line 2147
    .local v3, "primary":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v4

    .line 2148
    .local v4, "secondary":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-ne p1, v4, :cond_22

    if-eq p2, v3, :cond_26

    :cond_22
    if-ne p1, v3, :cond_27

    if-ne p2, v4, :cond_27

    .line 2150
    :cond_26
    return-object v2

    .line 2144
    .end local v2    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    .end local v3    # "primary":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v4    # "secondary":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_27
    add-int/lit8 v1, v1, -0x1

    goto :goto_e

    .line 2153
    .end local v1    # "i":I
    :cond_2a
    const/4 v1, 0x0

    return-object v1
.end method

.method getActivity(Landroid/os/IBinder;)Landroid/app/Activity;
    .registers 3
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 2552
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/ActivityThread;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v0

    return-object v0
.end method

.method getActivityClientRecord(Landroid/app/Activity;)Landroid/app/ActivityThread$ActivityClientRecord;
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;

    .line 2558
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    .line 2559
    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ActivityThread;->getActivityClient(Landroid/os/IBinder;)Landroid/app/ActivityThread$ActivityClientRecord;

    move-result-object v0

    .line 2558
    return-object v0
.end method

.method public getActivityStackToken(Ljava/lang/String;)Landroidx/window/extensions/embedding/ActivityStack$Token;
    .registers 5
    .param p1, "tag"    # Ljava/lang/String;

    .line 637
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingOverlayPresentationFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 638
    return-object v1

    .line 640
    :cond_8
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 641
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 642
    :try_start_e
    new-instance v2, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda11;

    invoke-direct {v2, p1}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda11;-><init>(Ljava/lang/String;)V

    .line 643
    invoke-virtual {p0, v2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroidx/window/extensions/core/util/function/Predicate;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    .line 644
    .local v2, "taskFragmentContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v2, :cond_1b

    .line 645
    monitor-exit v0

    return-object v1

    .line 647
    :cond_1b
    nop

    .line 648
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    .line 647
    invoke-static {v1}, Landroidx/window/extensions/embedding/ActivityStack$Token;->createFromBinder(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/ActivityStack$Token;

    move-result-object v1

    monitor-exit v0

    return-object v1

    .line 649
    .end local v2    # "taskFragmentContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :catchall_26
    move-exception v1

    monitor-exit v0
    :try_end_28
    .catchall {:try_start_e .. :try_end_28} :catchall_26

    throw v1
.end method

.method getActivityStartMonitor()Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;
    .registers 2

    .line 2564
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStartMonitor:Landroidx/window/extensions/embedding/SplitController$ActivityStartMonitor;

    return-object v0
.end method

.method getActivityWindowInfoListener()Ljava/util/function/BiConsumer;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/function/BiConsumer<",
            "Landroid/os/IBinder;",
            "Landroid/window/ActivityWindowInfo;",
            ">;"
        }
    .end annotation

    .line 3147
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityWindowInfoListener:Ljava/util/function/BiConsumer;

    return-object v0
.end method

.method getAllNonFinishingOverlayContainers()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;"
        }
    .end annotation

    .line 2663
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2664
    .local v0, "overlayContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_32

    .line 2665
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskContainer;

    .line 2666
    .local v2, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    nop

    .line 2667
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskFragmentContainers()Ljava/util/List;

    move-result-object v3

    .line 2668
    invoke-interface {v3}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v4, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda12;

    invoke-direct {v4}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda12;-><init>()V

    .line 2669
    invoke-interface {v3, v4}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v3

    .line 2670
    invoke-interface {v3}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v3

    .line 2671
    .local v3, "overlayContainersPerTask":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-interface {v0, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 2664
    .end local v2    # "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    .end local v3    # "overlayContainersPerTask":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 2673
    .end local v1    # "i":I
    :cond_32
    return-object v0
.end method

.method getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 3
    .param p1, "fragmentToken"    # Landroid/os/IBinder;

    .line 2495
    new-instance v0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda8;

    invoke-direct {v0, p1}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda8;-><init>(Landroid/os/IBinder;)V

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroidx/window/extensions/core/util/function/Predicate;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    return-object v0
.end method

.method getContainer(Landroidx/window/extensions/core/util/function/Predicate;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Predicate<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;)",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;"
        }
    .end annotation

    .line 2501
    .local p1, "predicate":Landroidx/window/extensions/core/util/function/Predicate;, "Landroidx/window/extensions/core/util/function/Predicate<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_1c

    .line 2502
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskContainer;

    .line 2503
    invoke-virtual {v1, p1}, Landroidx/window/extensions/embedding/TaskContainer;->getContainer(Landroidx/window/extensions/core/util/function/Predicate;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    .line 2504
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v1, :cond_19

    .line 2505
    return-object v1

    .line 2501
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_19
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 2508
    .end local v0    # "i":I
    :cond_1c
    const/4 v0, 0x0

    return-object v0
.end method

.method getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 3
    .param p1, "activity"    # Landroid/app/Activity;

    .line 1821
    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    return-object v0
.end method

.method getContainerWithActivity(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 4
    .param p1, "activityToken"    # Landroid/os/IBinder;

    .line 1827
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_1c

    .line 1828
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskContainer;

    .line 1829
    invoke-virtual {v1, p1}, Landroidx/window/extensions/embedding/TaskContainer;->getContainerWithActivity(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    .line 1830
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v1, :cond_19

    .line 1831
    return-object v1

    .line 1827
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_19
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 1834
    .end local v0    # "i":I
    :cond_1c
    const/4 v0, 0x0

    return-object v0
.end method

.method public getEmbeddedActivityWindowInfo(Landroid/app/Activity;)Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;

    .line 3153
    invoke-static {}, Lcom/android/window/flags/Flags;->activityWindowInfoFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 3154
    return-object v1

    .line 3156
    :cond_8
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3157
    :try_start_b
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getActivityWindowInfo(Landroid/app/Activity;)Landroid/window/ActivityWindowInfo;

    move-result-object v2

    .line 3158
    .local v2, "activityWindowInfo":Landroid/window/ActivityWindowInfo;
    if-eqz v2, :cond_16

    .line 3159
    invoke-static {p1, v2}, Landroidx/window/extensions/embedding/SplitController;->translateActivityWindowInfo(Landroid/app/Activity;Landroid/window/ActivityWindowInfo;)Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;

    move-result-object v1

    goto :goto_17

    .line 3160
    :cond_16
    nop

    :goto_17
    monitor-exit v0

    .line 3158
    return-object v1

    .line 3161
    .end local v2    # "activityWindowInfo":Landroid/window/ActivityWindowInfo;
    :catchall_19
    move-exception v1

    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_19

    throw v1
.end method

.method getHandler()Landroid/os/Handler;
    .registers 2

    .line 2539
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method getOverlayContainerRestoreParams(Landroid/os/IBinder;Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;
    .registers 7
    .param p1, "associatedActivityToken"    # Landroid/os/IBinder;
    .param p2, "overlayToken"    # Landroid/os/IBinder;

    .line 1022
    invoke-static {}, Lcom/android/window/flags/Flags;->fixPipRestoreToOverlay()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1023
    return-object v1

    .line 1026
    :cond_8
    if-eqz p1, :cond_2c

    if-nez p2, :cond_d

    goto :goto_2c

    .line 1030
    :cond_d
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mOverlayRestoreParams:Landroid/util/ArrayMap;

    .line 1031
    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;

    .line 1032
    .local v0, "params":Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;
    if-nez v0, :cond_18

    .line 1033
    return-object v1

    .line 1036
    :cond_18
    iget-object v2, v0, Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;->mOverlayToken:Landroid/os/IBinder;

    if-eq v2, p2, :cond_1d

    .line 1038
    return-object v1

    .line 1041
    :cond_1d
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v2

    .line 1042
    .local v2, "associatedActivity":Landroid/app/Activity;
    if-eqz v2, :cond_2b

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-eqz v3, :cond_2a

    goto :goto_2b

    .line 1046
    :cond_2a
    return-object v0

    .line 1043
    :cond_2b
    :goto_2b
    return-object v1

    .line 1027
    .end local v0    # "params":Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;
    .end local v2    # "associatedActivity":Landroid/app/Activity;
    :cond_2c
    :goto_2c
    return-object v1
.end method

.method public getParentContainerInfo(Landroidx/window/extensions/embedding/ActivityStack$Token;)Landroidx/window/extensions/embedding/ParentContainerInfo;
    .registers 6
    .param p1, "activityStackToken"    # Landroidx/window/extensions/embedding/ActivityStack$Token;

    .line 619
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingOverlayPresentationFlag()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 620
    return-object v1

    .line 622
    :cond_8
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 623
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 624
    :try_start_e
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/ActivityStack$Token;->getRawToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    .line 625
    .local v2, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v2, :cond_1a

    .line 626
    monitor-exit v0

    return-object v1

    .line 628
    :cond_1a
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    .line 629
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskProperties()Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v1

    .line 630
    .local v1, "properties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v3, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->createParentContainerInfoFromTaskProperties(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;)Landroidx/window/extensions/embedding/ParentContainerInfo;

    move-result-object v3

    monitor-exit v0

    return-object v3

    .line 631
    .end local v1    # "properties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .end local v2    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :catchall_2a
    move-exception v1

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_e .. :try_end_2c} :catchall_2a

    throw v1
.end method

.method getPlaceholderOptions(Landroid/app/Activity;Z)Landroid/os/Bundle;
    .registers 5
    .param p1, "primaryActivity"    # Landroid/app/Activity;
    .param p2, "isOnCreated"    # Z

    .line 2272
    if-nez p2, :cond_15

    invoke-virtual {p1}, Landroid/app/Activity;->isResumed()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_15

    .line 2278
    :cond_9
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v0

    .line 2279
    .local v0, "options":Landroid/app/ActivityOptions;
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->setAvoidMoveToFront()V

    .line 2280
    invoke-virtual {v0}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    return-object v1

    .line 2274
    .end local v0    # "options":Landroid/app/ActivityOptions;
    :cond_15
    :goto_15
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v0

    .line 2275
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 2276
    const/4 v0, 0x0

    return-object v0
.end method

.method getSplitAttributesCalculator()Landroidx/window/extensions/core/util/function/Function;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroidx/window/extensions/core/util/function/Function<",
            "Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            ">;"
        }
    .end annotation

    .line 409
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    return-object v0
.end method

.method getSplitContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/SplitContainer;
    .registers 7
    .param p1, "token"    # Landroid/os/IBinder;

    .line 2515
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_35

    .line 2516
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitContainers()Ljava/util/List;

    move-result-object v1

    .line 2517
    .local v1, "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_32

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/window/extensions/embedding/SplitContainer;

    .line 2518
    .local v3, "container":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/SplitContainer;->getToken()Landroid/os/IBinder;

    move-result-object v4

    invoke-interface {v4, p1}, Landroid/os/IBinder;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_31

    .line 2519
    return-object v3

    .line 2521
    .end local v3    # "container":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_31
    goto :goto_1a

    .line 2515
    .end local v1    # "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    :cond_32
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 2523
    .end local v0    # "i":I
    :cond_35
    const/4 v0, 0x0

    return-object v0
.end method

.method getSplitRules()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/EmbeddingRule;",
            ">;"
        }
    .end annotation

    .line 424
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitRules:Ljava/util/List;

    return-object v0
.end method

.method getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;
    .registers 3
    .param p1, "taskId"    # I

    .line 2529
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/window/extensions/embedding/TaskContainer;

    return-object v0
.end method

.method getTaskFragmentTokenFromActivityClientRecord(Landroid/app/Activity;)Landroid/os/IBinder;
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;

    .line 2575
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getActivityClientRecord(Landroid/app/Activity;)Landroid/app/ActivityThread$ActivityClientRecord;

    move-result-object v0

    .line 2576
    .local v0, "record":Landroid/app/ActivityThread$ActivityClientRecord;
    if-eqz v0, :cond_9

    iget-object v1, v0, Landroid/app/ActivityThread$ActivityClientRecord;->mTaskFragmentToken:Landroid/os/IBinder;

    goto :goto_a

    :cond_9
    const/4 v1, 0x0

    :goto_a
    return-object v1
.end method

.method getTaskId(Landroid/app/Activity;)I
    .registers 4
    .param p1, "activity"    # Landroid/app/Activity;

    .line 2546
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 2547
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskId()I

    move-result v1

    goto :goto_f

    :cond_b
    invoke-virtual {p1}, Landroid/app/Activity;->getTaskId()I

    move-result v1

    :goto_f
    return v1
.end method

.method public invalidateTopVisibleSplitAttributes()V
    .registers 5

    .line 541
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 542
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 543
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v1

    .line 544
    .local v1, "wct":Landroid/window/WindowContainerTransaction;
    new-instance v2, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v1}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda2;-><init>(Landroidx/window/extensions/embedding/SplitController;Landroid/window/WindowContainerTransaction;)V

    invoke-direct {p0, v2}, Landroidx/window/extensions/embedding/SplitController;->forAllTaskContainers(Landroidx/window/extensions/core/util/function/Consumer;)V

    .line 549
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v2

    .line 550
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 551
    .end local v1    # "wct":Landroid/window/WindowContainerTransaction;
    monitor-exit v0

    .line 552
    return-void

    .line 551
    :catchall_21
    move-exception v1

    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_21

    throw v1
.end method

.method public isActivityEmbedded(Landroid/app/Activity;)Z
    .registers 5
    .param p1, "activity"    # Landroid/app/Activity;

    .line 3101
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3102
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3103
    :try_start_6
    invoke-static {}, Lcom/android/window/flags/Flags;->activityWindowInfoFlag()Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 3104
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getActivityWindowInfo(Landroid/app/Activity;)Landroid/window/ActivityWindowInfo;

    move-result-object v1

    .line 3105
    .local v1, "activityWindowInfo":Landroid/window/ActivityWindowInfo;
    if-eqz v1, :cond_1a

    invoke-virtual {v1}, Landroid/window/ActivityWindowInfo;->isEmbedded()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 v2, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v2, 0x0

    :goto_1b
    monitor-exit v0

    return v2

    .line 3107
    .end local v1    # "activityWindowInfo":Landroid/window/ActivityWindowInfo;
    :cond_1d
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {p1}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->isActivityEmbedded(Landroid/os/IBinder;)Z

    move-result v1

    monitor-exit v0

    return v1

    .line 3108
    :catchall_29
    move-exception v1

    monitor-exit v0
    :try_end_2b
    .catchall {:try_start_6 .. :try_end_2b} :catchall_29

    throw v1
.end method

.method launchPlaceholderIfNecessary(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Z)Z
    .registers 22
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "isOnCreated"    # Z

    .line 2176
    move-object/from16 v9, p0

    move-object/from16 v10, p2

    invoke-virtual/range {p2 .. p2}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    .line 2177
    return v1

    .line 2180
    :cond_c
    invoke-direct {v9, v10}, Landroidx/window/extensions/embedding/SplitController;->isAssociatedWithOverlay(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 2182
    return v1

    .line 2185
    :cond_13
    invoke-virtual {v9, v10}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v11

    .line 2186
    .local v11, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v11, :cond_20

    invoke-direct {v9, v11}, Landroidx/window/extensions/embedding/SplitController;->allowLaunchPlaceholder(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v0

    if-nez v0, :cond_20

    .line 2188
    return v1

    .line 2192
    :cond_20
    invoke-direct {v9, v10}, Landroidx/window/extensions/embedding/SplitController;->getPlaceholderRule(Landroid/app/Activity;)Landroidx/window/extensions/embedding/SplitPlaceholderRule;

    move-result-object v12

    .line 2194
    .local v12, "placeholderRule":Landroidx/window/extensions/embedding/SplitPlaceholderRule;
    if-nez v12, :cond_27

    .line 2195
    return v1

    .line 2198
    :cond_27
    if-eqz v11, :cond_34

    invoke-virtual {v11}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->isPlaceholderRuleSuppressed()Z

    move-result v0

    if-eqz v0, :cond_34

    .line 2199
    return v1

    .line 2202
    :cond_34
    iget-object v0, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v0, v10}, Landroidx/window/extensions/embedding/SplitPresenter;->getTaskProperties(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v13

    .line 2203
    .local v13, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    nop

    .line 2204
    invoke-virtual {v12}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->getPlaceholderIntent()Landroid/content/Intent;

    move-result-object v0

    .line 2203
    invoke-static {v10, v0}, Landroidx/window/extensions/embedding/SplitPresenter;->getActivityIntentMinDimensionsPair(Landroid/app/Activity;Landroid/content/Intent;)Landroid/util/Pair;

    move-result-object v14

    .line 2205
    .local v14, "minDimensionsPair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Size;Landroid/util/Size;>;"
    iget-object v0, v9, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 2206
    invoke-virtual {v12}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v2

    .line 2205
    invoke-virtual {v0, v13, v12, v2, v14}, Landroidx/window/extensions/embedding/SplitPresenter;->computeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v15

    .line 2207
    .local v15, "splitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    invoke-static {v15}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v0

    if-nez v0, :cond_54

    .line 2208
    return v1

    .line 2212
    :cond_54
    move/from16 v8, p3

    invoke-virtual {v9, v10, v8}, Landroidx/window/extensions/embedding/SplitController;->getPlaceholderOptions(Landroid/app/Activity;Z)Landroid/os/Bundle;

    move-result-object v16

    .line 2213
    .local v16, "options":Landroid/os/Bundle;
    invoke-virtual {v12}, Landroidx/window/extensions/embedding/SplitPlaceholderRule;->getPlaceholderIntent()Landroid/content/Intent;

    move-result-object v3

    const/4 v7, 0x0

    const/16 v17, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v4, v16

    move-object v5, v12

    move-object v6, v15

    move/from16 v8, v17

    invoke-direct/range {v0 .. v8}, Landroidx/window/extensions/embedding/SplitController;->startActivityToSide(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Landroid/os/Bundle;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Landroidx/window/extensions/core/util/function/Consumer;Z)V

    .line 2216
    const/4 v0, 0x1

    return v0
.end method

.method onActivityCreated(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V
    .registers 4
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "launchedActivity"    # Landroid/app/Activity;

    .line 1124
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroidx/window/extensions/embedding/SplitController;->resolveActivityToContainer(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Z)Z

    .line 1125
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitController;->updateCallbackIfNecessary()V

    .line 1126
    return-void
.end method

.method onActivityDestroyed(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activity"    # Landroid/app/Activity;

    .line 1527
    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_7

    .line 1530
    return-void

    .line 1534
    :cond_7
    invoke-virtual {p2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    .line 1535
    .local v0, "activityToken":Landroid/os/IBinder;
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_13
    if-ltz v1, :cond_23

    .line 1536
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/TaskContainer;

    invoke-virtual {v2, p1, v0}, Landroidx/window/extensions/embedding/TaskContainer;->onActivityDestroyed(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;)V

    .line 1535
    add-int/lit8 v1, v1, -0x1

    goto :goto_13

    .line 1539
    .end local v1    # "i":I
    :cond_23
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mOverlayRestoreParams:Landroid/util/ArrayMap;

    invoke-virtual {p2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1542
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitController;->updateCallbackIfNecessary()V

    .line 1543
    return-void
.end method

.method onActivityReparentedToTask(Landroid/window/WindowContainerTransaction;ILandroid/content/Intent;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/os/IBinder;)V
    .registers 12
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskId"    # I
    .param p3, "activityIntent"    # Landroid/content/Intent;
    .param p4, "activityToken"    # Landroid/os/IBinder;
    .param p5, "candidateAssociatedActToken"    # Landroid/os/IBinder;
    .param p6, "lastOverlayToken"    # Landroid/os/IBinder;

    .line 956
    invoke-virtual {p0, p5, p6}, Landroidx/window/extensions/embedding/SplitController;->getOverlayContainerRestoreParams(Landroid/os/IBinder;Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;

    move-result-object v0

    .line 958
    .local v0, "params":Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;
    if-eqz v0, :cond_1c

    .line 959
    invoke-virtual {p0, p5}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v1

    .line 960
    .local v1, "associatedActivity":Landroid/app/Activity;
    iget-object v2, v0, Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;->mOptions:Landroid/os/Bundle;

    iget-object v3, v0, Landroidx/window/extensions/embedding/TaskFragmentContainer$OverlayContainerRestoreParams;->mIntent:Landroid/content/Intent;

    invoke-virtual {p0, p1, v2, v3, v1}, Landroidx/window/extensions/embedding/SplitController;->createOrUpdateOverlayTaskFragmentIfNeeded(Landroid/window/WindowContainerTransaction;Landroid/os/Bundle;Landroid/content/Intent;Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    .line 962
    .local v2, "targetContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v2, :cond_1c

    .line 963
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {p1, v3, p4}, Landroid/window/WindowContainerTransaction;->reparentActivityToTaskFragment(Landroid/os/IBinder;Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 965
    return-void

    .line 971
    .end local v1    # "associatedActivity":Landroid/app/Activity;
    .end local v2    # "targetContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_1c
    invoke-virtual {p0, p4}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v1

    .line 972
    .local v1, "activity":Landroid/app/Activity;
    if-eqz v1, :cond_2d

    .line 977
    const/4 v2, 0x1

    invoke-virtual {p0, p1, v1, v2}, Landroidx/window/extensions/embedding/SplitController;->resolveActivityToContainer(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Z)Z

    move-result v2

    if-nez v2, :cond_2c

    .line 980
    invoke-virtual {p0, p1, v1}, Landroidx/window/extensions/embedding/SplitController;->placeActivityInTopContainer(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V

    .line 982
    :cond_2c
    return-void

    .line 985
    :cond_2d
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v2

    .line 986
    .local v2, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    if-eqz v2, :cond_50

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->isInPictureInPicture()Z

    move-result v3

    if-eqz v3, :cond_3a

    goto :goto_50

    .line 994
    :cond_3a
    const/4 v3, 0x0

    invoke-virtual {p0, p1, p2, p3, v3}, Landroidx/window/extensions/embedding/SplitController;->resolveStartActivityIntent(Landroid/window/WindowContainerTransaction;ILandroid/content/Intent;Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    .line 996
    .local v3, "targetContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v3, :cond_45

    .line 1001
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    .line 1003
    :cond_45
    if-nez v3, :cond_48

    .line 1004
    return-void

    .line 1006
    :cond_48
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v4

    invoke-virtual {p1, v4, p4}, Landroid/window/WindowContainerTransaction;->reparentActivityToTaskFragment(Landroid/os/IBinder;Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 1010
    return-void

    .line 988
    .end local v3    # "targetContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_50
    :goto_50
    return-void
.end method

.method onActivityWindowInfoChanged(Landroid/os/IBinder;Landroid/window/ActivityWindowInfo;)V
    .registers 9
    .param p1, "activityToken"    # Landroid/os/IBinder;
    .param p2, "activityWindowInfo"    # Landroid/window/ActivityWindowInfo;

    .line 3167
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3168
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mEmbeddedActivityWindowInfoCallback:Landroid/util/Pair;

    if-nez v1, :cond_9

    .line 3169
    monitor-exit v0

    return-void

    .line 3171
    :cond_9
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mEmbeddedActivityWindowInfoCallback:Landroid/util/Pair;

    iget-object v1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/util/concurrent/Executor;

    .line 3172
    .local v1, "executor":Ljava/util/concurrent/Executor;
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mEmbeddedActivityWindowInfoCallback:Landroid/util/Pair;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Landroidx/window/extensions/core/util/function/Consumer;

    .line 3175
    .local v2, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;>;"
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getActivity(Landroid/os/IBinder;)Landroid/app/Activity;

    move-result-object v3

    .line 3176
    .local v3, "activity":Landroid/app/Activity;
    if-nez v3, :cond_1d

    .line 3177
    monitor-exit v0

    return-void

    .line 3179
    :cond_1d
    invoke-static {v3, p2}, Landroidx/window/extensions/embedding/SplitController;->translateActivityWindowInfo(Landroid/app/Activity;Landroid/window/ActivityWindowInfo;)Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;

    move-result-object v4

    .line 3182
    .local v4, "info":Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;
    new-instance v5, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda7;

    invoke-direct {v5, v2, v4}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda7;-><init>(Landroidx/window/extensions/core/util/function/Consumer;Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;)V

    invoke-interface {v1, v5}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 3183
    .end local v1    # "executor":Ljava/util/concurrent/Executor;
    .end local v2    # "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;>;"
    .end local v3    # "activity":Landroid/app/Activity;
    .end local v4    # "info":Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;
    monitor-exit v0

    .line 3184
    return-void

    .line 3183
    :catchall_2b
    move-exception v1

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_2b

    throw v1
.end method

.method public onFinishDragging(ILandroidx/window/extensions/core/util/function/Consumer;)V
    .registers 13
    .param p1, "taskId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroid/window/WindowContainerTransaction;",
            ">;)V"
        }
    .end annotation

    .line 3300
    .local p2, "action":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroid/window/WindowContainerTransaction;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3301
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 3302
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 3303
    .local v1, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    const/16 v2, 0x3f9

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 3304
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v2

    .line 3305
    .local v2, "wct":Landroid/window/WindowContainerTransaction;
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mTaskContainers:Landroid/util/SparseArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/window/extensions/embedding/TaskContainer;

    .line 3306
    .local v3, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    const/4 v4, 0x0

    if-eqz v3, :cond_4a

    .line 3307
    iget-object v5, p0, Landroidx/window/extensions/embedding/SplitController;->mDividerPresenters:Landroid/util/SparseArray;

    .line 3308
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskId()I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/window/extensions/embedding/DividerPresenter;

    .line 3309
    .local v5, "dividerPresenter":Landroidx/window/extensions/embedding/DividerPresenter;
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 3310
    .local v6, "containersToFinish":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-virtual {v3, v5, v6}, Landroidx/window/extensions/embedding/TaskContainer;->updateTopSplitContainerForDivider(Landroidx/window/extensions/embedding/DividerPresenter;Ljava/util/List;)V

    .line 3312
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_35
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_47

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 3313
    .local v8, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    iget-object v9, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v9, v2, v8, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 3314
    .end local v8    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_35

    .line 3315
    :cond_47
    invoke-direct {p0, v2, v3}, Landroidx/window/extensions/embedding/SplitController;->updateContainersInTask(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    .line 3317
    .end local v5    # "dividerPresenter":Landroidx/window/extensions/embedding/DividerPresenter;
    .end local v6    # "containersToFinish":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    :cond_4a
    invoke-interface {p2, v2}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3318
    invoke-virtual {v1, v4}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 3319
    .end local v1    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v2    # "wct":Landroid/window/WindowContainerTransaction;
    .end local v3    # "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    monitor-exit v0

    .line 3320
    return-void

    .line 3319
    :catchall_52
    move-exception v1

    monitor-exit v0
    :try_end_54
    .catchall {:try_start_3 .. :try_end_54} :catchall_52

    throw v1
.end method

.method public onStartDragging(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroid/window/WindowContainerTransaction;",
            ">;)V"
        }
    .end annotation

    .line 3287
    .local p1, "action":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroid/window/WindowContainerTransaction;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3288
    :try_start_3
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 3289
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 3290
    .local v1, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v2

    .line 3291
    .local v2, "wct":Landroid/window/WindowContainerTransaction;
    invoke-interface {p1, v2}, Landroidx/window/extensions/core/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 3292
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 3293
    .end local v1    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v2    # "wct":Landroid/window/WindowContainerTransaction;
    monitor-exit v0

    .line 3294
    return-void

    .line 3293
    :catchall_16
    move-exception v1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw v1
.end method

.method onTaskFragmentAppearEmptyTimeout(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1564
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v0

    .line 1565
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 1566
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 1567
    return-void
.end method

.method onTaskFragmentAppearEmptyTimeout(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 4
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1551
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v0

    .line 1552
    .local v0, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Landroidx/window/extensions/embedding/SplitController;->onTaskFragmentAppearEmptyTimeout(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 1554
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 1555
    return-void
.end method

.method onTaskFragmentAppeared(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskFragmentInfo"    # Landroid/window/TaskFragmentInfo;

    .line 740
    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 741
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v0, :cond_b

    .line 742
    return-void

    .line 745
    :cond_b
    invoke-virtual {v0, p1, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setInfo(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V

    .line 746
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v1

    if-eqz v1, :cond_25

    .line 747
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 748
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 749
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    goto :goto_28

    .line 752
    :cond_25
    invoke-virtual {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->updateContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 754
    :goto_28
    return-void
.end method

.method onTaskFragmentError(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/window/TaskFragmentInfo;ILjava/lang/Throwable;)V
    .registers 9
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "errorCallbackToken"    # Landroid/os/IBinder;
    .param p3, "taskFragmentInfo"    # Landroid/window/TaskFragmentInfo;
    .param p4, "opType"    # I
    .param p5, "exception"    # Ljava/lang/Throwable;

    .line 1071
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onTaskFragmentError="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p5}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "SplitController"

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1072
    packed-switch p4, :pswitch_data_6c

    .line 1096
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTaskFragmentError: taskFragmentInfo = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", opType = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_6b

    .line 1076
    :pswitch_40
    if-eqz p3, :cond_4b

    .line 1077
    invoke-virtual {p3}, Landroid/window/TaskFragmentInfo;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_4c

    .line 1079
    .end local v0    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_4b
    const/4 v0, 0x0

    .line 1081
    .restart local v0    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :goto_4c
    if-nez v0, :cond_4f

    .line 1082
    goto :goto_6b

    .line 1086
    :cond_4f
    invoke-virtual {v0, p1, p3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setInfo(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V

    .line 1087
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->clearPendingAppearedActivities()V

    .line 1088
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6b

    .line 1089
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v1

    .line 1090
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 1091
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v0, v2}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 1099
    .end local v0    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_6b
    :goto_6b
    return-void

    :pswitch_data_6c
    .packed-switch 0x2
        :pswitch_40
        :pswitch_40
    .end packed-switch
.end method

.method onTaskFragmentInfoChanged(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V
    .registers 9
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskFragmentInfo"    # Landroid/window/TaskFragmentInfo;

    .line 770
    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 771
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v0, :cond_b

    .line 772
    return-void

    .line 775
    :cond_b
    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitController;->isInPictureInPicture(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v1

    .line 776
    .local v1, "wasInPip":Z
    invoke-virtual {v0, p1, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setInfo(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V

    .line 777
    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitController;->isInPictureInPicture(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v2

    .line 780
    .local v2, "isInPip":Z
    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->hasRunningActivity()Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_76

    .line 781
    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->isTaskFragmentClearedForPip()Z

    move-result v3

    const/4 v5, 0x2

    if-eqz v3, :cond_36

    .line 785
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v3

    .line 786
    invoke-virtual {v3, v5}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 787
    invoke-direct {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->cleanupForEnterPip(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 788
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v3, p1, v0, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    goto :goto_98

    .line 789
    :cond_36
    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->isTaskClearedForReuse()Z

    move-result v3

    if-eqz v3, :cond_4b

    .line 792
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v3

    .line 793
    invoke-virtual {v3, v5}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 794
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v3, p1, v0, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    goto :goto_98

    .line 795
    :cond_4b
    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->isClearedForReorderActivityToFront()Z

    move-result v3

    if-eqz v3, :cond_60

    .line 798
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v3

    .line 799
    invoke-virtual {v3, v5}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 800
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v3, p1, v0, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    goto :goto_98

    .line 801
    :cond_60
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isWaitingActivityAppear()Z

    move-result v3

    if-nez v3, :cond_98

    .line 804
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TransactionManager;->getCurrentTransactionRecord()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v3

    .line 805
    invoke-virtual {v3, v5}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->setOriginType(I)V

    .line 806
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    const/4 v4, 0x1

    invoke-virtual {v3, p1, v0, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->cleanupContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    goto :goto_98

    .line 808
    :cond_76
    if-eqz v1, :cond_7b

    if-eqz v2, :cond_7b

    .line 810
    return-void

    .line 811
    :cond_7b
    if-eqz v2, :cond_93

    .line 814
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastRequestedBounds(Landroid/graphics/Rect;)V

    .line 815
    invoke-virtual {v0, v4}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastRequestedWindowingMode(I)V

    .line 816
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->clearLastAdjacentTaskFragment()V

    .line 817
    invoke-virtual {v0, v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastCompanionTaskFragment(Landroid/os/IBinder;)V

    .line 818
    sget-object v3, Landroid/window/TaskFragmentAnimationParams;->DEFAULT:Landroid/window/TaskFragmentAnimationParams;

    invoke-virtual {v0, v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->setLastRequestAnimationParams(Landroid/window/TaskFragmentAnimationParams;)V

    .line 819
    invoke-direct {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->cleanupForEnterPip(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    goto :goto_98

    .line 820
    :cond_93
    if-eqz v1, :cond_98

    .line 824
    invoke-virtual {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->updateContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 826
    :cond_98
    :goto_98
    return-void
.end method

.method onTaskFragmentParentInfoChanged(Landroid/window/WindowContainerTransaction;ILandroid/window/TaskFragmentParentInfo;)V
    .registers 7
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskId"    # I
    .param p3, "parentInfo"    # Landroid/window/TaskFragmentParentInfo;

    .line 866
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 867
    .local v0, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    if-eqz v0, :cond_31

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_31

    .line 872
    :cond_d
    invoke-virtual {p3}, Landroid/window/TaskFragmentParentInfo;->isVisible()Z

    move-result v1

    if-nez v1, :cond_1d

    .line 875
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 876
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->setInvisible()V

    .line 878
    :cond_1c
    return-void

    .line 882
    :cond_1d
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskContainer;->shouldUpdateContainer(Landroid/window/TaskFragmentParentInfo;)Z

    move-result v1

    .line 883
    .local v1, "shouldUpdateContainer":Z
    invoke-virtual {v0, p3}, Landroidx/window/extensions/embedding/TaskContainer;->updateTaskFragmentParentInfo(Landroid/window/TaskFragmentParentInfo;)V

    .line 888
    invoke-virtual {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->updateDivider(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    .line 892
    invoke-direct {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->dismissAlwaysOnTopOverlayIfNeeded(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)Z

    .line 894
    if-nez v1, :cond_2d

    .line 895
    return-void

    .line 897
    :cond_2d
    invoke-direct {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->updateContainersInTask(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    .line 898
    return-void

    .line 868
    .end local v1    # "shouldUpdateContainer":Z
    :cond_31
    :goto_31
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onTaskFragmentParentInfoChanged on empty Task id="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "SplitController"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 869
    return-void
.end method

.method onTaskFragmentVanished(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskFragmentInfo"    # Landroid/window/TaskFragmentInfo;

    .line 839
    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 840
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_14

    .line 842
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->removeContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 844
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskId()I

    move-result v1

    invoke-virtual {p0, p1, v1}, Landroidx/window/extensions/embedding/SplitController;->updateContainersInTaskIfVisible(Landroid/window/WindowContainerTransaction;I)V

    .line 846
    :cond_14
    invoke-virtual {p2}, Landroid/window/TaskFragmentInfo;->getFragmentToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-direct {p0, v1}, Landroidx/window/extensions/embedding/SplitController;->cleanupTaskFragment(Landroid/os/IBinder;)V

    .line 847
    return-void
.end method

.method public onTransactionReady(Landroid/window/TaskFragmentTransaction;)V
    .registers 20
    .param p1, "transaction"    # Landroid/window/TaskFragmentTransaction;

    .line 658
    move-object/from16 v8, p0

    iget-object v9, v8, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v9

    .line 659
    :try_start_5
    iget-object v0, v8, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    .line 660
    invoke-virtual/range {p1 .. p1}, Landroid/window/TaskFragmentTransaction;->getTransactionToken()Landroid/os/IBinder;

    move-result-object v1

    .line 659
    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v0

    .line 661
    .local v0, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v1

    move-object v10, v1

    .line 662
    .local v10, "wct":Landroid/window/WindowContainerTransaction;
    invoke-virtual/range {p1 .. p1}, Landroid/window/TaskFragmentTransaction;->getChanges()Ljava/util/List;

    move-result-object v1

    move-object v11, v1

    .line 663
    .local v11, "changes":Ljava/util/List;, "Ljava/util/List<Landroid/window/TaskFragmentTransaction$Change;>;"
    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1d
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e3

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/window/TaskFragmentTransaction$Change;

    move-object v13, v1

    .line 664
    .local v13, "change":Landroid/window/TaskFragmentTransaction$Change;
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getTaskId()I

    move-result v1

    move v14, v1

    .line 665
    .local v14, "taskId":I
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getTaskFragmentInfo()Landroid/window/TaskFragmentInfo;

    move-result-object v1

    move-object v15, v1

    .line 666
    .local v15, "info":Landroid/window/TaskFragmentInfo;
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getType()I

    move-result v1

    packed-switch v1, :pswitch_data_f0

    .line 714
    new-instance v1, Ljava/lang/IllegalArgumentException;

    goto/16 :goto_c8

    .line 699
    :pswitch_3f
    invoke-static {}, Lcom/android/window/flags/Flags;->fixPipRestoreToOverlay()Z

    move-result v1

    if-eqz v1, :cond_52

    .line 700
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getOtherActivityToken()Landroid/os/IBinder;

    move-result-object v1

    .line 701
    .local v1, "candidateAssociatedActToken":Landroid/os/IBinder;
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v2

    move-object/from16 v16, v1

    move-object/from16 v17, v2

    .local v2, "lastOverlayToken":Landroid/os/IBinder;
    goto :goto_58

    .line 703
    .end local v1    # "candidateAssociatedActToken":Landroid/os/IBinder;
    .end local v2    # "lastOverlayToken":Landroid/os/IBinder;
    :cond_52
    const/4 v1, 0x0

    move-object v2, v1

    .restart local v2    # "lastOverlayToken":Landroid/os/IBinder;
    move-object/from16 v16, v1

    move-object/from16 v17, v2

    .line 705
    .end local v2    # "lastOverlayToken":Landroid/os/IBinder;
    .local v16, "candidateAssociatedActToken":Landroid/os/IBinder;
    .local v17, "lastOverlayToken":Landroid/os/IBinder;
    :goto_58
    nop

    .line 708
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getActivityIntent()Landroid/content/Intent;

    move-result-object v4

    .line 709
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getActivityToken()Landroid/os/IBinder;

    move-result-object v5

    .line 705
    move-object/from16 v1, p0

    move-object v2, v10

    move v3, v14

    move-object/from16 v6, v16

    move-object/from16 v7, v17

    invoke-virtual/range {v1 .. v7}, Landroidx/window/extensions/embedding/SplitController;->onActivityReparentedToTask(Landroid/window/WindowContainerTransaction;ILandroid/content/Intent;Landroid/os/IBinder;Landroid/os/IBinder;Landroid/os/IBinder;)V

    .line 712
    goto :goto_c6

    .line 684
    .end local v16    # "candidateAssociatedActToken":Landroid/os/IBinder;
    .end local v17    # "lastOverlayToken":Landroid/os/IBinder;
    :pswitch_6d
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getErrorBundle()Landroid/os/Bundle;

    move-result-object v1

    move-object v7, v1

    .line 685
    .local v7, "errorBundle":Landroid/os/Bundle;
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getErrorCallbackToken()Landroid/os/IBinder;

    move-result-object v3

    .line 686
    .local v3, "errorToken":Landroid/os/IBinder;
    const-string v1, "task_fragment_info"

    const-class v2, Landroid/window/TaskFragmentInfo;

    invoke-virtual {v7, v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/window/TaskFragmentInfo;

    move-object v4, v1

    .line 688
    .local v4, "errorTaskFragmentInfo":Landroid/window/TaskFragmentInfo;
    const-string v1, "operation_type"

    invoke-virtual {v7, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    .line 689
    .local v5, "opType":I
    const-string v1, "fragment_throwable"

    const-class v2, Ljava/lang/Throwable;

    invoke-virtual {v7, v1, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;Ljava/lang/Class;)Ljava/io/Serializable;

    move-result-object v1

    move-object v6, v1

    check-cast v6, Ljava/lang/Throwable;

    .line 691
    .local v6, "exception":Ljava/lang/Throwable;
    if-eqz v4, :cond_99

    .line 692
    iget-object v1, v8, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->updateTaskFragmentInfo(Landroid/window/TaskFragmentInfo;)V

    .line 694
    :cond_99
    move-object/from16 v1, p0

    move-object v2, v10

    move-object/from16 v16, v4

    .end local v4    # "errorTaskFragmentInfo":Landroid/window/TaskFragmentInfo;
    .local v16, "errorTaskFragmentInfo":Landroid/window/TaskFragmentInfo;
    invoke-virtual/range {v1 .. v6}, Landroidx/window/extensions/embedding/SplitController;->onTaskFragmentError(Landroid/window/WindowContainerTransaction;Landroid/os/IBinder;Landroid/window/TaskFragmentInfo;ILjava/lang/Throwable;)V

    .line 696
    goto :goto_c6

    .line 680
    .end local v3    # "errorToken":Landroid/os/IBinder;
    .end local v5    # "opType":I
    .end local v6    # "exception":Ljava/lang/Throwable;
    .end local v7    # "errorBundle":Landroid/os/Bundle;
    .end local v16    # "errorTaskFragmentInfo":Landroid/window/TaskFragmentInfo;
    :pswitch_a2
    nop

    .line 681
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getTaskFragmentParentInfo()Landroid/window/TaskFragmentParentInfo;

    move-result-object v1

    .line 680
    invoke-virtual {v8, v10, v14, v1}, Landroidx/window/extensions/embedding/SplitController;->onTaskFragmentParentInfoChanged(Landroid/window/WindowContainerTransaction;ILandroid/window/TaskFragmentParentInfo;)V

    .line 682
    goto :goto_c6

    .line 676
    :pswitch_ab
    iget-object v1, v8, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1, v15}, Landroidx/window/extensions/embedding/SplitPresenter;->removeTaskFragmentInfo(Landroid/window/TaskFragmentInfo;)V

    .line 677
    invoke-virtual {v8, v10, v15}, Landroidx/window/extensions/embedding/SplitController;->onTaskFragmentVanished(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V

    .line 678
    goto :goto_c6

    .line 672
    :pswitch_b4
    iget-object v1, v8, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1, v15}, Landroidx/window/extensions/embedding/SplitPresenter;->updateTaskFragmentInfo(Landroid/window/TaskFragmentInfo;)V

    .line 673
    invoke-virtual {v8, v10, v15}, Landroidx/window/extensions/embedding/SplitController;->onTaskFragmentInfoChanged(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V

    .line 674
    goto :goto_c6

    .line 668
    :pswitch_bd
    iget-object v1, v8, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v1, v15}, Landroidx/window/extensions/embedding/SplitPresenter;->updateTaskFragmentInfo(Landroid/window/TaskFragmentInfo;)V

    .line 669
    invoke-virtual {v8, v10, v15}, Landroidx/window/extensions/embedding/SplitController;->onTaskFragmentAppeared(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentInfo;)V

    .line 670
    nop

    .line 717
    .end local v13    # "change":Landroid/window/TaskFragmentTransaction$Change;
    .end local v14    # "taskId":I
    .end local v15    # "info":Landroid/window/TaskFragmentInfo;
    :goto_c6
    goto/16 :goto_1d

    .line 714
    .restart local v13    # "change":Landroid/window/TaskFragmentTransaction$Change;
    .restart local v14    # "taskId":I
    .restart local v15    # "info":Landroid/window/TaskFragmentInfo;
    :goto_c8
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unknown TaskFragmentEvent="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 715
    invoke-virtual {v13}, Landroid/window/TaskFragmentTransaction$Change;->getType()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroidx/window/extensions/embedding/SplitController;
    .end local p1    # "transaction":Landroid/window/TaskFragmentTransaction;
    throw v1

    .line 721
    .end local v13    # "change":Landroid/window/TaskFragmentTransaction$Change;
    .end local v14    # "taskId":I
    .end local v15    # "info":Landroid/window/TaskFragmentInfo;
    .restart local p0    # "this":Landroidx/window/extensions/embedding/SplitController;
    .restart local p1    # "transaction":Landroid/window/TaskFragmentTransaction;
    :cond_e3
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 722
    invoke-virtual/range {p0 .. p0}, Landroidx/window/extensions/embedding/SplitController;->updateCallbackIfNecessary()V

    .line 723
    .end local v0    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v10    # "wct":Landroid/window/WindowContainerTransaction;
    .end local v11    # "changes":Ljava/util/List;, "Ljava/util/List<Landroid/window/TaskFragmentTransaction$Change;>;"
    monitor-exit v9

    .line 724
    return-void

    .line 723
    :catchall_ec
    move-exception v0

    monitor-exit v9
    :try_end_ee
    .catchall {:try_start_5 .. :try_end_ee} :catchall_ec

    throw v0

    nop

    :pswitch_data_f0
    .packed-switch 0x1
        :pswitch_bd
        :pswitch_b4
        :pswitch_ab
        :pswitch_a2
        :pswitch_6d
        :pswitch_3f
    .end packed-switch
.end method

.method public pinTopActivityStack(ILandroidx/window/extensions/embedding/SplitPinRule;)Z
    .registers 13
    .param p1, "taskId"    # I
    .param p2, "splitPinRule"    # Landroidx/window/extensions/embedding/SplitPinRule;

    .line 283
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 284
    :try_start_3
    const-string v1, "SplitController"

    const-string v2, "Request to pin top activity stack."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 285
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    .line 286
    .local v1, "task":Landroidx/window/extensions/embedding/TaskContainer;
    const/4 v2, 0x0

    if-nez v1, :cond_2b

    .line 287
    const-string v3, "SplitController"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot find the task for id: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 288
    monitor-exit v0

    return v2

    .line 291
    :cond_2b
    nop

    .line 292
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    .line 294
    .local v3, "topContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v3, :cond_a1

    invoke-virtual {v1, v3}, Landroidx/window/extensions/embedding/TaskContainer;->indexOf(Landroidx/window/extensions/embedding/TaskFragmentContainer;)I

    move-result v4

    if-gtz v4, :cond_39

    goto :goto_a1

    .line 299
    :cond_39
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitPinContainer()Landroidx/window/extensions/embedding/SplitPinContainer;

    move-result-object v4

    if-eqz v4, :cond_48

    .line 300
    const-string v4, "SplitController"

    const-string v5, "There is already a pinned ActivityStack."

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 301
    monitor-exit v0

    return v2

    .line 305
    :cond_48
    nop

    .line 306
    invoke-virtual {v1, v3}, Landroidx/window/extensions/embedding/TaskContainer;->getNonFinishingTaskFragmentContainerBelow(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v4

    .line 307
    .local v4, "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v4, :cond_58

    .line 308
    const-string v5, "SplitController"

    const-string v6, "Cannot find another ActivityStack to split"

    invoke-static {v5, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 309
    monitor-exit v0

    return v2

    .line 313
    :cond_58
    iget-object v5, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 314
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskProperties()Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v6

    .line 315
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/SplitPinRule;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v7

    .line 316
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v8

    .line 317
    invoke-virtual {v3}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v9

    .line 316
    invoke-static {v8, v9}, Landroidx/window/extensions/embedding/SplitPresenter;->getActivitiesMinDimensionsPair(Landroid/app/Activity;Landroid/app/Activity;)Landroid/util/Pair;

    move-result-object v8

    .line 313
    invoke-virtual {v5, v6, p2, v7, v8}, Landroidx/window/extensions/embedding/SplitPresenter;->computeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v5

    .line 318
    .local v5, "calculatedSplitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    invoke-static {v5}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v6

    if-nez v6, :cond_81

    .line 319
    const-string v6, "SplitController"

    const-string v7, "No space to split, abort pinning top ActivityStack."

    invoke-static {v6, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    monitor-exit v0

    return v2

    .line 324
    :cond_81
    new-instance v6, Landroidx/window/extensions/embedding/SplitPinContainer;

    invoke-direct {v6, v4, v3, p2, v5}, Landroidx/window/extensions/embedding/SplitPinContainer;-><init>(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitPinRule;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 326
    .local v6, "splitPinContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    invoke-virtual {v1, v6}, Landroidx/window/extensions/embedding/TaskContainer;->addSplitContainer(Landroidx/window/extensions/embedding/SplitContainer;)V

    .line 329
    iget-object v7, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v7}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v7

    .line 330
    .local v7, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    invoke-virtual {v7}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v8

    .line 331
    .local v8, "wct":Landroid/window/WindowContainerTransaction;
    iget-object v9, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v9, v6, v8}, Landroidx/window/extensions/embedding/SplitPresenter;->updateSplitContainer(Landroidx/window/extensions/embedding/SplitContainer;Landroid/window/WindowContainerTransaction;)V

    .line 332
    invoke-virtual {v7, v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 333
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitController;->updateCallbackIfNecessary()V

    .line 334
    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 295
    .end local v4    # "primaryContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v5    # "calculatedSplitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    .end local v6    # "splitPinContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    .end local v7    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v8    # "wct":Landroid/window/WindowContainerTransaction;
    :cond_a1
    :goto_a1
    const-string v4, "SplitController"

    const-string v5, "Cannot find an ActivityStack to pin or split"

    invoke-static {v4, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    monitor-exit v0

    return v2

    .line 335
    .end local v1    # "task":Landroidx/window/extensions/embedding/TaskContainer;
    .end local v3    # "topContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :catchall_aa
    move-exception v1

    monitor-exit v0
    :try_end_ac
    .catchall {:try_start_3 .. :try_end_ac} :catchall_aa

    throw v1
.end method

.method placeActivityInTopContainer(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V
    .registers 8
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activity"    # Landroid/app/Activity;

    .line 1279
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 1282
    return-void

    .line 1284
    :cond_7
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getTaskId(Landroid/app/Activity;)I

    move-result v0

    .line 1285
    .local v0, "taskId":I
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    .line 1286
    .local v1, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    if-nez v1, :cond_12

    .line 1287
    return-void

    .line 1290
    :cond_12
    nop

    .line 1291
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    .line 1292
    .local v2, "targetContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v2, :cond_1a

    .line 1293
    return-void

    .line 1295
    :cond_1a
    invoke-virtual {v2, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->addPendingAppearedActivity(Landroid/app/Activity;)V

    .line 1296
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskFragmentToken()Landroid/os/IBinder;

    move-result-object v3

    .line 1297
    invoke-virtual {p2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v4

    .line 1296
    invoke-virtual {p1, v3, v4}, Landroid/window/WindowContainerTransaction;->reparentActivityToTaskFragment(Landroid/os/IBinder;Landroid/os/IBinder;)Landroid/window/WindowContainerTransaction;

    .line 1298
    return-void
.end method

.method public registerActivityStackCallback(Ljava/util/concurrent/Executor;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/ActivityStack;",
            ">;>;)V"
        }
    .end annotation

    .line 473
    .local p2, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 474
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 476
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 477
    :try_start_9
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v1, p2, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 478
    invoke-direct {p0}, Landroidx/window/extensions/embedding/SplitController;->updateActivityStackCallbackIfNecessary()V

    .line 479
    monitor-exit v0

    .line 480
    return-void

    .line 479
    :catchall_13
    move-exception v1

    monitor-exit v0
    :try_end_15
    .catchall {:try_start_9 .. :try_end_15} :catchall_13

    throw v1
.end method

.method registerSplit(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 14
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "primaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p3, "primaryActivity"    # Landroid/app/Activity;
    .param p4, "secondaryContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p5, "splitRule"    # Landroidx/window/extensions/embedding/SplitRule;
    .param p6, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 1849
    new-instance v6, Landroidx/window/extensions/embedding/SplitContainer;

    move-object v0, v6

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move-object v5, p6

    invoke-direct/range {v0 .. v5}, Landroidx/window/extensions/embedding/SplitContainer;-><init>(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 1852
    .local v0, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    instance-of v1, p5, Landroidx/window/extensions/embedding/SplitPairRule;

    if-eqz v1, :cond_1b

    move-object v1, p5

    check-cast v1, Landroidx/window/extensions/embedding/SplitPairRule;

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitPairRule;->shouldClearTop()Z

    move-result v1

    if-eqz v1, :cond_1b

    .line 1853
    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->removeExistingSecondaryContainers(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 1855
    :cond_1b
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/window/extensions/embedding/TaskContainer;->addSplitContainer(Landroidx/window/extensions/embedding/SplitContainer;)V

    .line 1856
    return-void
.end method

.method removeContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 4
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1902
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroidx/window/extensions/embedding/SplitController;->removeContainers(Landroidx/window/extensions/embedding/TaskContainer;Ljava/util/List;)V

    .line 1903
    return-void
.end method

.method removeContainers(Landroidx/window/extensions/embedding/TaskContainer;Ljava/util/List;)V
    .registers 9
    .param p1, "taskContainer"    # Landroidx/window/extensions/embedding/TaskContainer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/embedding/TaskContainer;",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/TaskFragmentContainer;",
            ">;)V"
        }
    .end annotation

    .line 1911
    .local p2, "containers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-virtual {p1, p2}, Landroidx/window/extensions/embedding/TaskContainer;->removeTaskFragmentContainers(Ljava/util/List;)V

    .line 1916
    iget-object v0, p1, Landroidx/window/extensions/embedding/TaskContainer;->mFinishedContainer:Ljava/util/Set;

    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v1

    new-instance v2, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda9;

    invoke-direct {v2}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda9;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v1

    .line 1917
    invoke-interface {v1}, Ljava/util/stream/Stream;->toList()Ljava/util/List;

    move-result-object v1

    .line 1916
    invoke-interface {v0, v1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 1920
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1921
    .local v0, "containersToRemove":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitContainers()Ljava/util/List;

    move-result-object v1

    .line 1922
    .local v1, "splitContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/SplitContainer;>;"
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_26
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/window/extensions/embedding/SplitContainer;

    .line 1923
    .local v3, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    invoke-interface {v0, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_39

    .line 1925
    goto :goto_26

    .line 1927
    :cond_39
    invoke-interface {p2}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v4

    new-instance v5, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda10;

    invoke-direct {v5, v3}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda10;-><init>(Landroidx/window/extensions/embedding/SplitContainer;)V

    invoke-interface {v4, v5}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result v4

    if-eqz v4, :cond_4b

    .line 1930
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1932
    .end local v3    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    :cond_4b
    goto :goto_26

    .line 1933
    :cond_4c
    invoke-virtual {p1, v0}, Landroidx/window/extensions/embedding/TaskContainer;->removeSplitContainers(Ljava/util/List;)V

    .line 1936
    nop

    .line 1937
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskFragmentContainers()Ljava/util/List;

    move-result-object v2

    .line 1938
    .local v2, "taskFragmentContainers":Ljava/util/List;, "Ljava/util/List<Landroidx/window/extensions/embedding/TaskFragmentContainer;>;"
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_58
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_68

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1939
    .local v4, "containerToUpdate":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v4, p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->removeContainersToFinishOnExit(Ljava/util/List;)V

    .line 1940
    .end local v4    # "containerToUpdate":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    goto :goto_58

    .line 1941
    :cond_68
    return-void
.end method

.method resolveActivityToContainer(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Z)Z
    .registers 11
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "isOnReparent"    # Z

    .line 1142
    invoke-static {p2}, Landroidx/window/extensions/embedding/SplitController;->isInPictureInPicture(Landroid/app/Activity;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_74

    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_74

    .line 1148
    :cond_e
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 1149
    .local v0, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez p3, :cond_35

    if-nez v0, :cond_35

    .line 1150
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getTaskFragmentTokenFromActivityClientRecord(Landroid/app/Activity;)Landroid/os/IBinder;

    move-result-object v2

    if-eqz v2, :cond_35

    .line 1156
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Activity is in a TaskFragment that is not recorded by the organizer. r="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "SplitController"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1158
    return v1

    .line 1161
    :cond_35
    if-eqz v0, :cond_3e

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->shouldSkipActivityResolving()Z

    move-result v2

    if-eqz v2, :cond_3e

    .line 1162
    return v1

    .line 1165
    :cond_3e
    if-eqz v0, :cond_45

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v2

    goto :goto_46

    :cond_45
    const/4 v2, 0x0

    .line 1166
    .local v2, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    :goto_46
    if-nez p3, :cond_52

    if-eqz v2, :cond_52

    .line 1167
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer(Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    if-eq v3, v0, :cond_52

    .line 1171
    return v1

    .line 1176
    :cond_52
    invoke-virtual {p0, p1, p2, v0, p3}, Landroidx/window/extensions/embedding/SplitController;->resolveActivityToContainerByRule(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)Z

    move-result v3

    .line 1178
    .local v3, "handled":Z
    if-eqz v3, :cond_73

    if-eqz v2, :cond_73

    .line 1179
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitPinContainer()Landroidx/window/extensions/embedding/SplitPinContainer;

    move-result-object v4

    .line 1180
    .local v4, "splitPinContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    if-eqz v4, :cond_73

    .line 1181
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v5

    .line 1182
    .local v5, "resolvedContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v5, :cond_73

    invoke-virtual {v5}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getRunningActivityCount()I

    move-result v6

    if-gt v6, v1, :cond_73

    .line 1183
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/SplitPinContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Landroidx/window/extensions/embedding/SplitController;->updateContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 1187
    .end local v4    # "splitPinContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    .end local v5    # "resolvedContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_73
    return v3

    .line 1145
    .end local v0    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v2    # "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    .end local v3    # "handled":Z
    :cond_74
    :goto_74
    return v1
.end method

.method resolveActivityToContainerByRule(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)Z
    .registers 13
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "activity"    # Landroid/app/Activity;
    .param p3, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p4, "isOnReparent"    # Z

    .line 1209
    const/4 v0, 0x0

    invoke-virtual {p0, p2, v0}, Landroidx/window/extensions/embedding/SplitController;->shouldExpand(Landroid/app/Activity;Landroid/content/Intent;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_c

    .line 1210
    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->expandActivity(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;)V

    .line 1211
    return v1

    .line 1215
    :cond_c
    xor-int/lit8 v0, p4, 0x1

    invoke-virtual {p0, p1, p2, v0}, Landroidx/window/extensions/embedding/SplitController;->launchPlaceholderIfNecessary(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Z)Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1216
    return v1

    .line 1221
    :cond_15
    if-eqz p3, :cond_22

    .line 1222
    invoke-virtual {p2}, Landroid/app/Activity;->getActivityToken()Landroid/os/IBinder;

    move-result-object v0

    .line 1221
    invoke-virtual {p3, v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isActivityInRequestedTaskFragment(Landroid/os/IBinder;)Z

    move-result v0

    if-eqz v0, :cond_22

    .line 1223
    return v1

    .line 1227
    :cond_22
    invoke-direct {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->isNewActivityInSplitWithRuleMatched(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 1228
    return v1

    .line 1232
    :cond_29
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->findActivityBelow(Landroid/app/Activity;)Landroid/app/Activity;

    move-result-object v0

    .line 1233
    .local v0, "activityBelow":Landroid/app/Activity;
    const/4 v2, 0x0

    if-nez v0, :cond_31

    .line 1235
    return v2

    .line 1237
    :cond_31
    invoke-direct {p0, p1, v0, p2}, Landroidx/window/extensions/embedding/SplitController;->putActivitiesIntoSplitIfNecessary(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/app/Activity;)Z

    move-result v3

    if-eqz v3, :cond_38

    .line 1239
    return v1

    .line 1241
    :cond_38
    if-eqz p4, :cond_41

    invoke-direct {p0, p1, p2, v0}, Landroidx/window/extensions/embedding/SplitController;->putActivitiesIntoSplitIfNecessary(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/app/Activity;)Z

    move-result v3

    if-eqz v3, :cond_41

    .line 1243
    return v1

    .line 1248
    :cond_41
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    .line 1250
    .local v3, "activityBelowContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-direct {p0, v3}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v4

    .line 1251
    .local v4, "topSplit":Landroidx/window/extensions/embedding/SplitContainer;
    if-eqz v4, :cond_7e

    invoke-direct {p0, v4}, Landroidx/window/extensions/embedding/SplitController;->isTopMostSplit(Landroidx/window/extensions/embedding/SplitContainer;)Z

    move-result v5

    if-nez v5, :cond_52

    goto :goto_7e

    .line 1256
    :cond_52
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v5

    if-ne v5, v3, :cond_5d

    .line 1257
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v5

    goto :goto_61

    .line 1258
    :cond_5d
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v5

    :goto_61
    nop

    .line 1259
    .local v5, "otherTopContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v6

    .line 1260
    .local v6, "otherTopActivity":Landroid/app/Activity;
    if-eqz v6, :cond_7d

    if-ne v6, p2, :cond_6b

    goto :goto_7d

    .line 1264
    :cond_6b
    invoke-direct {p0, p1, v6, p2}, Landroidx/window/extensions/embedding/SplitController;->putActivitiesIntoSplitIfNecessary(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/app/Activity;)Z

    move-result v7

    if-eqz v7, :cond_72

    .line 1266
    return v1

    .line 1269
    :cond_72
    if-eqz p4, :cond_7b

    invoke-direct {p0, p1, p2, v6}, Landroidx/window/extensions/embedding/SplitController;->putActivitiesIntoSplitIfNecessary(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/app/Activity;)Z

    move-result v7

    if-eqz v7, :cond_7b

    goto :goto_7c

    :cond_7b
    move v1, v2

    :goto_7c
    return v1

    .line 1262
    :cond_7d
    :goto_7d
    return v2

    .line 1253
    .end local v5    # "otherTopContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v6    # "otherTopActivity":Landroid/app/Activity;
    :cond_7e
    :goto_7e
    return v2
.end method

.method resolveStartActivityIntent(Landroid/window/WindowContainerTransaction;ILandroid/content/Intent;Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 8
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskId"    # I
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "launchingActivity"    # Landroid/app/Activity;

    .line 1619
    if-eqz p4, :cond_17

    .line 1620
    invoke-virtual {p0, p4}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 1622
    .local v0, "taskFragmentContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    const/4 v1, 0x0

    if-eqz v0, :cond_10

    .line 1623
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->shouldSkipActivityResolving()Z

    move-result v2

    if-eqz v2, :cond_10

    .line 1624
    return-object v1

    .line 1626
    :cond_10
    invoke-direct {p0, p4}, Landroidx/window/extensions/embedding/SplitController;->isAssociatedWithOverlay(Landroid/app/Activity;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 1628
    return-object v1

    .line 1634
    .end local v0    # "taskFragmentContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_17
    invoke-virtual {p0, p1, p2, p3, p4}, Landroidx/window/extensions/embedding/SplitController;->resolveStartActivityIntentByRule(Landroid/window/WindowContainerTransaction;ILandroid/content/Intent;Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 1636
    .local v0, "launchingContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v0, :cond_35

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getRunningActivityCount()I

    move-result v1

    if-nez v1, :cond_35

    .line 1637
    nop

    .line 1638
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitPinContainer()Landroidx/window/extensions/embedding/SplitPinContainer;

    move-result-object v1

    .line 1639
    .local v1, "splitPinContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    if-eqz v1, :cond_35

    .line 1640
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/SplitPinContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    invoke-virtual {p0, p1, v2}, Landroidx/window/extensions/embedding/SplitController;->updateContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 1643
    .end local v1    # "splitPinContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    :cond_35
    return-object v0
.end method

.method resolveStartActivityIntentByRule(Landroid/window/WindowContainerTransaction;ILandroid/content/Intent;Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .registers 13
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskId"    # I
    .param p3, "intent"    # Landroid/content/Intent;
    .param p4, "launchingActivity"    # Landroid/app/Activity;

    .line 1662
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p3}, Landroidx/window/extensions/embedding/SplitController;->shouldExpand(Landroid/app/Activity;Landroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 1663
    invoke-direct {p0, p1, p3, p2, p4}, Landroidx/window/extensions/embedding/SplitController;->createEmptyExpandedContainer(Landroid/window/WindowContainerTransaction;Landroid/content/Intent;ILandroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    return-object v0

    .line 1667
    :cond_c
    if-eqz p4, :cond_16

    .line 1668
    const/4 v1, 0x1

    invoke-direct {p0, p1, p4, p3, v1}, Landroidx/window/extensions/embedding/SplitController;->getSecondaryContainerForSplitIfAny(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    .line 1670
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v1, :cond_16

    .line 1671
    return-object v1

    .line 1676
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_16
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    .line 1677
    .local v1, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    if-eqz v1, :cond_5d

    .line 1678
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    if-nez v2, :cond_23

    goto :goto_5d

    .line 1682
    :cond_23
    nop

    .line 1683
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingTaskFragmentContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    .line 1684
    .local v2, "topContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v3

    .line 1685
    .local v3, "topActivity":Landroid/app/Activity;
    const/4 v4, 0x0

    if-eqz v3, :cond_38

    if-eq v3, p4, :cond_38

    .line 1686
    invoke-direct {p0, p1, v3, p3, v4}, Landroidx/window/extensions/embedding/SplitController;->getSecondaryContainerForSplitIfAny(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v5

    .line 1688
    .local v5, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-eqz v5, :cond_38

    .line 1689
    return-object v5

    .line 1695
    .end local v5    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    :cond_38
    invoke-direct {p0, v2}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v5

    .line 1696
    .local v5, "topSplit":Landroidx/window/extensions/embedding/SplitContainer;
    if-nez v5, :cond_3f

    .line 1697
    return-object v0

    .line 1700
    :cond_3f
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    if-ne v6, v2, :cond_4a

    .line 1701
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    goto :goto_4e

    .line 1702
    :cond_4a
    invoke-virtual {v5}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v6

    :goto_4e
    nop

    .line 1703
    .local v6, "otherTopContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v6}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTopNonFinishingActivity()Landroid/app/Activity;

    move-result-object v7

    .line 1704
    .local v7, "otherTopActivity":Landroid/app/Activity;
    if-eqz v7, :cond_5c

    if-eq v7, p4, :cond_5c

    .line 1705
    invoke-direct {p0, p1, v7, p3, v4}, Landroidx/window/extensions/embedding/SplitController;->getSecondaryContainerForSplitIfAny(Landroid/window/WindowContainerTransaction;Landroid/app/Activity;Landroid/content/Intent;Z)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    return-object v0

    .line 1708
    :cond_5c
    return-object v0

    .line 1680
    .end local v2    # "topContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v3    # "topActivity":Landroid/app/Activity;
    .end local v5    # "topSplit":Landroidx/window/extensions/embedding/SplitContainer;
    .end local v6    # "otherTopContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v7    # "otherTopActivity":Landroid/app/Activity;
    :cond_5d
    :goto_5d
    return-object v0
.end method

.method public setActivityStackAttributesCalculator(Landroidx/window/extensions/core/util/function/Function;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Function<",
            "Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;",
            "Landroidx/window/extensions/embedding/ActivityStackAttributes;",
            ">;)V"
        }
    .end annotation

    .line 388
    .local p1, "calculator":Landroidx/window/extensions/core/util/function/Function;, "Landroidx/window/extensions/core/util/function/Function<Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;Landroidx/window/extensions/embedding/ActivityStackAttributes;>;"
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingOverlayPresentationFlag()Z

    move-result v0

    if-nez v0, :cond_7

    .line 389
    return-void

    .line 391
    :cond_7
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 392
    :try_start_a
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    .line 393
    monitor-exit v0

    .line 394
    return-void

    .line 393
    :catchall_e
    move-exception v1

    monitor-exit v0
    :try_end_10
    .catchall {:try_start_a .. :try_end_10} :catchall_e

    throw v1
.end method

.method public setEmbeddedActivityWindowInfoCallback(Ljava/util/concurrent/Executor;Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;",
            ">;)V"
        }
    .end annotation

    .line 3114
    .local p2, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Landroidx/window/extensions/embedding/EmbeddedActivityWindowInfo;>;"
    invoke-static {}, Lcom/android/window/flags/Flags;->activityWindowInfoFlag()Z

    move-result v0

    if-nez v0, :cond_7

    .line 3115
    return-void

    .line 3117
    :cond_7
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3118
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 3119
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3120
    :try_start_10
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mEmbeddedActivityWindowInfoCallback:Landroid/util/Pair;

    if-nez v1, :cond_1f

    .line 3121
    invoke-static {}, Landroid/app/servertransaction/ClientTransactionListenerController;->getInstance()Landroid/app/servertransaction/ClientTransactionListenerController;

    move-result-object v1

    .line 3122
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitController;->getActivityWindowInfoListener()Ljava/util/function/BiConsumer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/servertransaction/ClientTransactionListenerController;->registerActivityWindowInfoChangedListener(Ljava/util/function/BiConsumer;)V

    .line 3124
    :cond_1f
    new-instance v1, Landroid/util/Pair;

    invoke-direct {v1, p1, p2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mEmbeddedActivityWindowInfoCallback:Landroid/util/Pair;

    .line 3125
    monitor-exit v0

    .line 3126
    return-void

    .line 3125
    :catchall_28
    move-exception v1

    monitor-exit v0
    :try_end_2a
    .catchall {:try_start_10 .. :try_end_2a} :catchall_28

    throw v1
.end method

.method public setEmbeddingRules(Ljava/util/Set;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroidx/window/extensions/embedding/EmbeddingRule;",
            ">;)V"
        }
    .end annotation

    .line 274
    .local p1, "rules":Ljava/util/Set;, "Ljava/util/Set<Landroidx/window/extensions/embedding/EmbeddingRule;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 275
    :try_start_3
    const-string v1, "SplitController"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Setting embedding rules. Size: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 276
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitRules:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 277
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitRules:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 278
    monitor-exit v0

    .line 279
    return-void

    .line 278
    :catchall_2b
    move-exception v1

    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_2b

    throw v1
.end method

.method public setLaunchingActivityStack(Landroid/app/ActivityOptions;Landroid/os/IBinder;)Landroid/app/ActivityOptions;
    .registers 3
    .param p1, "options"    # Landroid/app/ActivityOptions;
    .param p2, "token"    # Landroid/os/IBinder;

    .line 416
    invoke-virtual {p1, p2}, Landroid/app/ActivityOptions;->setLaunchTaskFragmentToken(Landroid/os/IBinder;)Landroid/app/ActivityOptions;

    .line 417
    return-object p1
.end method

.method public setSplitAttributesCalculator(Landroidx/window/extensions/core/util/function/Function;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Function<",
            "Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;",
            "Landroidx/window/extensions/embedding/SplitAttributes;",
            ">;)V"
        }
    .end annotation

    .line 372
    .local p1, "calculator":Landroidx/window/extensions/core/util/function/Function;, "Landroidx/window/extensions/core/util/function/Function<Landroidx/window/extensions/embedding/SplitAttributesCalculatorParams;Landroidx/window/extensions/embedding/SplitAttributes;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 373
    :try_start_3
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    .line 374
    monitor-exit v0

    .line 375
    return-void

    .line 374
    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public setSplitInfoCallback(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitInfo;",
            ">;>;)V"
        }
    .end annotation

    .line 448
    .local p1, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;>;"
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 449
    :try_start_3
    iput-object p1, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitInfoCallback:Landroidx/window/extensions/core/util/function/Consumer;

    .line 450
    invoke-direct {p0}, Landroidx/window/extensions/embedding/SplitController;->updateSplitInfoCallbackIfNecessary()V

    .line 451
    monitor-exit v0

    .line 452
    return-void

    .line 451
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public setSplitInfoCallback(Ljava/util/function/Consumer;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/SplitInfo;",
            ">;>;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 437
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Landroidx/window/extensions/embedding/SplitController$$ExternalSyntheticLambda3;-><init>(Ljava/util/function/Consumer;)V

    .line 438
    .local v0, "oemConsumer":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/SplitInfo;>;>;"
    invoke-virtual {p0, v0}, Landroidx/window/extensions/embedding/SplitController;->setSplitInfoCallback(Landroidx/window/extensions/core/util/function/Consumer;)V

    .line 439
    return-void
.end method

.method shouldContainerBeExpanded(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 4
    .param p1, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2444
    const/4 v0, 0x0

    if-nez p1, :cond_4

    .line 2445
    return v0

    .line 2447
    :cond_4
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v1

    if-nez v1, :cond_b

    const/4 v0, 0x1

    :cond_b
    return v0
.end method

.method shouldExpand(Landroid/app/Activity;Landroid/content/Intent;)Z
    .registers 8
    .param p1, "activity"    # Landroid/app/Activity;
    .param p2, "intent"    # Landroid/content/Intent;

    .line 2586
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mSplitRules:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_35

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/window/extensions/embedding/EmbeddingRule;

    .line 2587
    .local v1, "rule":Landroidx/window/extensions/embedding/EmbeddingRule;
    instance-of v2, v1, Landroidx/window/extensions/embedding/ActivityRule;

    if-nez v2, :cond_17

    .line 2588
    goto :goto_6

    .line 2590
    :cond_17
    move-object v2, v1

    check-cast v2, Landroidx/window/extensions/embedding/ActivityRule;

    .line 2591
    .local v2, "activityRule":Landroidx/window/extensions/embedding/ActivityRule;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/ActivityRule;->shouldAlwaysExpand()Z

    move-result v3

    if-nez v3, :cond_21

    .line 2592
    goto :goto_6

    .line 2594
    :cond_21
    const/4 v3, 0x1

    if-eqz p1, :cond_2b

    invoke-virtual {v2, p1}, Landroidx/window/extensions/embedding/ActivityRule;->matchesActivity(Landroid/app/Activity;)Z

    move-result v4

    if-eqz v4, :cond_2b

    .line 2595
    return v3

    .line 2596
    :cond_2b
    if-eqz p2, :cond_34

    invoke-virtual {v2, p2}, Landroidx/window/extensions/embedding/ActivityRule;->matchesIntent(Landroid/content/Intent;)Z

    move-result v4

    if-eqz v4, :cond_34

    .line 2597
    return v3

    .line 2599
    .end local v1    # "rule":Landroidx/window/extensions/embedding/EmbeddingRule;
    .end local v2    # "activityRule":Landroidx/window/extensions/embedding/ActivityRule;
    :cond_34
    goto :goto_6

    .line 2600
    :cond_35
    const/4 v0, 0x0

    return v0
.end method

.method shouldRetainAssociatedActivity(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroid/app/Activity;)Z
    .registers 5
    .param p1, "finishingContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p2, "associatedActivity"    # Landroid/app/Activity;

    .line 2646
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getContainerWithActivity(Landroid/app/Activity;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    .line 2648
    .local v0, "associatedContainer":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v0, :cond_8

    .line 2649
    const/4 v1, 0x0

    return v1

    .line 2652
    :cond_8
    invoke-virtual {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->shouldRetainAssociatedContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v1

    return v1
.end method

.method shouldRetainAssociatedContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z
    .registers 7
    .param p1, "finishingContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .param p2, "associatedContainer"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2617
    invoke-virtual {p0, p2, p1}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainers(Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v0

    .line 2619
    .local v0, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    if-nez v0, :cond_8

    .line 2621
    const/4 v1, 0x0

    return v1

    .line 2625
    :cond_8
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitContainer;->getSplitRule()Landroidx/window/extensions/embedding/SplitRule;

    move-result-object v1

    .line 2626
    .local v1, "splitRule":Landroidx/window/extensions/embedding/SplitRule;
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v2

    if-ne p1, v2, :cond_17

    .line 2627
    invoke-static {v1}, Landroidx/window/extensions/embedding/SplitContainer;->getFinishSecondaryWithPrimaryBehavior(Landroidx/window/extensions/embedding/SplitRule;)I

    move-result v2

    .local v2, "finishBehavior":I
    goto :goto_1b

    .line 2629
    .end local v2    # "finishBehavior":I
    :cond_17
    invoke-static {v1}, Landroidx/window/extensions/embedding/SplitContainer;->getFinishPrimaryWithSecondaryBehavior(Landroidx/window/extensions/embedding/SplitRule;)I

    move-result v2

    .line 2633
    .restart local v2    # "finishBehavior":I
    :goto_1b
    invoke-static {v0}, Landroidx/window/extensions/embedding/SplitPresenter;->shouldShowSplit(Landroidx/window/extensions/embedding/SplitContainer;)Z

    move-result v3

    if-eqz v3, :cond_28

    .line 2634
    invoke-static {v2}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishAssociatedContainerWhenAdjacent(I)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    return v3

    .line 2636
    :cond_28
    invoke-static {v2}, Landroidx/window/extensions/embedding/SplitContainer;->shouldFinishAssociatedContainerWhenStacked(I)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    return v3
.end method

.method public unpinTopActivityStack(I)V
    .registers 10
    .param p1, "taskId"    # I

    .line 340
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 341
    :try_start_3
    const-string v1, "SplitController"

    const-string v2, "Request to unpin top activity stack."

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 342
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v1

    .line 343
    .local v1, "task":Landroidx/window/extensions/embedding/TaskContainer;
    if-nez v1, :cond_2a

    .line 344
    const-string v2, "SplitController"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot find the task to unpin, id: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    monitor-exit v0

    return-void

    .line 348
    :cond_2a
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->getSplitPinContainer()Landroidx/window/extensions/embedding/SplitPinContainer;

    move-result-object v2

    .line 349
    .local v2, "splitPinContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    if-nez v2, :cond_39

    .line 350
    const-string v3, "SplitController"

    const-string v4, "No ActivityStack is pinned."

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 351
    monitor-exit v0

    return-void

    .line 355
    :cond_39
    nop

    .line 356
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/SplitPinContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v3

    .line 357
    .local v3, "containerToUnpin":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskContainer;->removeSplitPinContainer()V

    .line 360
    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v4

    .line 361
    .local v4, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    invoke-virtual {v4}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v5

    .line 362
    .local v5, "wct":Landroid/window/WindowContainerTransaction;
    iget-object v6, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    const/4 v7, 0x0

    invoke-virtual {v6, v5, v3, v7}, Landroidx/window/extensions/embedding/SplitPresenter;->setTaskFragmentPinned(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Z)V

    .line 363
    invoke-virtual {p0, v5, v3}, Landroidx/window/extensions/embedding/SplitController;->updateContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 364
    invoke-virtual {v4, v7}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 365
    invoke-virtual {p0}, Landroidx/window/extensions/embedding/SplitController;->updateCallbackIfNecessary()V

    .line 366
    .end local v1    # "task":Landroidx/window/extensions/embedding/TaskContainer;
    .end local v2    # "splitPinContainer":Landroidx/window/extensions/embedding/SplitPinContainer;
    .end local v3    # "containerToUnpin":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v4    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v5    # "wct":Landroid/window/WindowContainerTransaction;
    monitor-exit v0

    .line 367
    return-void

    .line 366
    :catchall_5c
    move-exception v1

    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_3 .. :try_end_5e} :catchall_5c

    throw v1
.end method

.method public unregisterActivityStackCallback(Landroidx/window/extensions/core/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/window/extensions/core/util/function/Consumer<",
            "Ljava/util/List<",
            "Landroidx/window/extensions/embedding/ActivityStack;",
            ">;>;)V"
        }
    .end annotation

    .line 485
    .local p1, "callback":Landroidx/window/extensions/core/util/function/Consumer;, "Landroidx/window/extensions/core/util/function/Consumer<Ljava/util/List<Landroidx/window/extensions/embedding/ActivityStack;>;>;"
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 487
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 488
    :try_start_6
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    monitor-exit v0

    .line 490
    return-void

    .line 489
    :catchall_d
    move-exception v1

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_6 .. :try_end_f} :catchall_d

    throw v1
.end method

.method public updateActivityStackAttributes(Landroidx/window/extensions/embedding/ActivityStack$Token;Landroidx/window/extensions/embedding/ActivityStackAttributes;)V
    .registers 9
    .param p1, "activityStackToken"    # Landroidx/window/extensions/embedding/ActivityStack$Token;
    .param p2, "attributes"    # Landroidx/window/extensions/embedding/ActivityStackAttributes;

    .line 590
    invoke-static {}, Lcom/android/window/flags/Flags;->activityEmbeddingOverlayPresentationFlag()Z

    move-result v0

    if-nez v0, :cond_7

    .line 591
    return-void

    .line 593
    :cond_7
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 594
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 596
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 597
    :try_start_10
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/ActivityStack$Token;->getRawToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroidx/window/extensions/embedding/SplitController;->getContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v1

    .line 598
    .local v1, "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    if-nez v1, :cond_34

    .line 599
    const-string v2, "SplitController"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot find TaskFragmentContainer for token:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 600
    monitor-exit v0

    return-void

    .line 602
    :cond_34
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v2

    if-nez v2, :cond_43

    .line 603
    const-string v2, "SplitController"

    const-string v3, "Updating non-overlay container has not supported yet!"

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 604
    monitor-exit v0

    return-void

    .line 607
    :cond_43
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v2

    .line 608
    .local v2, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v3

    .line 609
    .local v3, "wct":Landroid/window/WindowContainerTransaction;
    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 610
    invoke-virtual {v1}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getMinDimensions()Landroid/util/Size;

    move-result-object v5

    .line 609
    invoke-virtual {v4, v3, v1, p2, v5}, Landroidx/window/extensions/embedding/SplitPresenter;->applyActivityStackAttributes(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/ActivityStackAttributes;Landroid/util/Size;)V

    .line 611
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    .line 612
    .end local v1    # "container":Landroidx/window/extensions/embedding/TaskFragmentContainer;
    .end local v2    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v3    # "wct":Landroid/window/WindowContainerTransaction;
    monitor-exit v0

    .line 613
    return-void

    .line 612
    :catchall_5c
    move-exception v1

    monitor-exit v0
    :try_end_5e
    .catchall {:try_start_10 .. :try_end_5e} :catchall_5c

    throw v1
.end method

.method updateCallbackIfNecessary()V
    .registers 1

    .line 2337
    invoke-direct {p0}, Landroidx/window/extensions/embedding/SplitController;->updateSplitInfoCallbackIfNecessary()V

    .line 2338
    invoke-direct {p0}, Landroidx/window/extensions/embedding/SplitController;->updateActivityStackCallbackIfNecessary()V

    .line 2339
    return-void
.end method

.method updateContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 1981
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->isVisible()Z

    move-result v0

    if-nez v0, :cond_b

    .line 1984
    return-void

    .line 1987
    :cond_b
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isOverlay()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 1988
    invoke-virtual {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->updateOverlayContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 1989
    return-void

    .line 1992
    :cond_15
    invoke-direct {p0, p1, p2}, Landroidx/window/extensions/embedding/SplitController;->launchPlaceholderIfNecessary(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 1995
    return-void

    .line 1997
    :cond_1c
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->shouldContainerBeExpanded(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 1998
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getInfo()Landroid/window/TaskFragmentInfo;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 1999
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v0, p1, p2}, Landroidx/window/extensions/embedding/SplitPresenter;->expandTaskFragment(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V

    .line 2002
    :cond_2d
    return-void

    .line 2004
    :cond_2e
    invoke-direct {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getActiveSplitForContainer(Landroidx/window/extensions/embedding/TaskFragmentContainer;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v0

    .line 2005
    .local v0, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    if-nez v0, :cond_35

    .line 2006
    return-void

    .line 2009
    :cond_35
    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroidx/window/extensions/embedding/SplitController;->updateSplitContainerIfNeeded(Landroidx/window/extensions/embedding/SplitContainer;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitAttributes;)Z

    .line 2010
    return-void
.end method

.method updateContainersInTaskIfVisible(Landroid/window/WindowContainerTransaction;I)V
    .registers 5
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskId"    # I

    .line 902
    invoke-virtual {p0, p2}, Landroidx/window/extensions/embedding/SplitController;->getTaskContainer(I)Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 903
    .local v0, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    if-nez v0, :cond_7

    .line 904
    return-void

    .line 907
    :cond_7
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_11

    .line 908
    invoke-direct {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->updateContainersInTask(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V

    goto :goto_1a

    .line 909
    :cond_11
    invoke-static {}, Lcom/android/window/flags/Flags;->fixNoContainerUpdateWithoutResize()Z

    move-result v1

    if-eqz v1, :cond_1a

    .line 911
    const/4 v1, 0x1

    iput-boolean v1, v0, Landroidx/window/extensions/embedding/TaskContainer;->mTaskFragmentContainersNeedsUpdate:Z

    .line 913
    :cond_1a
    :goto_1a
    return-void
.end method

.method updateDivider(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)V
    .registers 6
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "taskContainer"    # Landroidx/window/extensions/embedding/TaskContainer;

    .line 3279
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mDividerPresenters:Landroid/util/SparseArray;

    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskId()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/window/extensions/embedding/DividerPresenter;

    .line 3280
    .local v0, "dividerPresenter":Landroidx/window/extensions/embedding/DividerPresenter;
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskFragmentParentInfo()Landroid/window/TaskFragmentParentInfo;

    move-result-object v1

    .line 3281
    .local v1, "parentInfo":Landroid/window/TaskFragmentParentInfo;
    nop

    .line 3282
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskContainer;->getTopNonFinishingSplitContainer()Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v2

    .line 3281
    invoke-virtual {v0, p1, v1, v2}, Landroidx/window/extensions/embedding/DividerPresenter;->updateDivider(Landroid/window/WindowContainerTransaction;Landroid/window/TaskFragmentParentInfo;Landroidx/window/extensions/embedding/SplitContainer;)V

    .line 3283
    return-void
.end method

.method updateOverlayContainer(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;)V
    .registers 8
    .param p1, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p2, "container"    # Landroidx/window/extensions/embedding/TaskFragmentContainer;

    .line 2020
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 2022
    .local v0, "taskContainer":Landroidx/window/extensions/embedding/TaskContainer;
    invoke-direct {p0, p1, v0}, Landroidx/window/extensions/embedding/SplitController;->dismissAlwaysOnTopOverlayIfNeeded(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskContainer;)Z

    move-result v1

    if-eqz v1, :cond_b

    .line 2023
    return-void

    .line 2026
    :cond_b
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    if-nez v1, :cond_17

    .line 2027
    const-string v1, "SplitController"

    const-string v2, "ActivityStackAttributesCalculator is not set. Thus the overlay container can not be updated."

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2029
    return-void

    .line 2032
    :cond_17
    iget-object v1, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    if-eqz v1, :cond_43

    .line 2033
    new-instance v1, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;

    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 2036
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskProperties()Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v3

    .line 2035
    invoke-virtual {v2, v3}, Landroidx/window/extensions/embedding/SplitPresenter;->createParentContainerInfoFromTaskProperties(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;)Landroidx/window/extensions/embedding/ParentContainerInfo;

    move-result-object v2

    .line 2037
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getOverlayTag()Ljava/lang/String;

    move-result-object v3

    .line 2038
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getLaunchOptions()Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v1, v2, v3, v4}, Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;-><init>(Landroidx/window/extensions/embedding/ParentContainerInfo;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 2039
    .local v1, "params":Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mActivityStackAttributesCalculator:Landroidx/window/extensions/core/util/function/Function;

    .line 2040
    invoke-interface {v2, v1}, Landroidx/window/extensions/core/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/window/extensions/embedding/ActivityStackAttributes;

    .line 2041
    .local v2, "attributes":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    iget-object v3, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    .line 2042
    invoke-virtual {p2}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->getMinDimensions()Landroid/util/Size;

    move-result-object v4

    .line 2041
    invoke-virtual {v3, p1, p2, v2, v4}, Landroidx/window/extensions/embedding/SplitPresenter;->applyActivityStackAttributes(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/TaskFragmentContainer;Landroidx/window/extensions/embedding/ActivityStackAttributes;Landroid/util/Size;)V

    .line 2044
    .end local v1    # "params":Landroidx/window/extensions/embedding/ActivityStackAttributesCalculatorParams;
    .end local v2    # "attributes":Landroidx/window/extensions/embedding/ActivityStackAttributes;
    :cond_43
    return-void
.end method

.method public updateSplitAttributes(Landroid/os/IBinder;Landroidx/window/extensions/embedding/SplitAttributes;)V
    .registers 8
    .param p1, "splitInfoToken"    # Landroid/os/IBinder;
    .param p2, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 564
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 565
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 566
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 567
    :try_start_9
    invoke-virtual {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->getSplitContainer(Landroid/os/IBinder;)Landroidx/window/extensions/embedding/SplitContainer;

    move-result-object v1

    .line 568
    .local v1, "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    if-nez v1, :cond_29

    .line 569
    const-string v2, "SplitController"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Cannot find SplitContainer for token:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 570
    monitor-exit v0

    return-void

    .line 574
    :cond_29
    invoke-virtual {v1, p2}, Landroidx/window/extensions/embedding/SplitContainer;->updateDefaultSplitAttributes(Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 576
    iget-object v2, p0, Landroidx/window/extensions/embedding/SplitController;->mTransactionManager:Landroidx/window/extensions/embedding/TransactionManager;

    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TransactionManager;->startNewTransaction()Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;

    move-result-object v2

    .line 577
    .local v2, "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->getTransaction()Landroid/window/WindowContainerTransaction;

    move-result-object v3

    .line 578
    .local v3, "wct":Landroid/window/WindowContainerTransaction;
    invoke-virtual {p0, v1, v3, p2}, Landroidx/window/extensions/embedding/SplitController;->updateSplitContainerIfNeeded(Landroidx/window/extensions/embedding/SplitContainer;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitAttributes;)Z

    move-result v4

    if-eqz v4, :cond_41

    .line 579
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->apply(Z)V

    goto :goto_44

    .line 582
    :cond_41
    invoke-virtual {v2}, Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;->abort()V

    .line 584
    .end local v1    # "splitContainer":Landroidx/window/extensions/embedding/SplitContainer;
    .end local v2    # "transactionRecord":Landroidx/window/extensions/embedding/TransactionManager$TransactionRecord;
    .end local v3    # "wct":Landroid/window/WindowContainerTransaction;
    :goto_44
    monitor-exit v0

    .line 585
    return-void

    .line 584
    :catchall_46
    move-exception v1

    monitor-exit v0
    :try_end_48
    .catchall {:try_start_9 .. :try_end_48} :catchall_46

    throw v1
.end method

.method updateSplitContainerIfNeeded(Landroidx/window/extensions/embedding/SplitContainer;Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitAttributes;)Z
    .registers 9
    .param p1, "splitContainer"    # Landroidx/window/extensions/embedding/SplitContainer;
    .param p2, "wct"    # Landroid/window/WindowContainerTransaction;
    .param p3, "splitAttributes"    # Landroidx/window/extensions/embedding/SplitAttributes;

    .line 2085
    invoke-direct {p0, p1}, Landroidx/window/extensions/embedding/SplitController;->isTopMostSplit(Landroidx/window/extensions/embedding/SplitContainer;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 2087
    return v1

    .line 2089
    :cond_8
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitContainer;->getPrimaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v0

    if-nez v0, :cond_4b

    .line 2090
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitContainer;->getSecondaryContainer()Landroidx/window/extensions/embedding/TaskFragmentContainer;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskFragmentContainer;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_4b

    .line 2094
    :cond_1d
    if-nez p3, :cond_3a

    .line 2095
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitContainer;->getTaskContainer()Landroidx/window/extensions/embedding/TaskContainer;

    move-result-object v0

    .line 2096
    invoke-virtual {v0}, Landroidx/window/extensions/embedding/TaskContainer;->getTaskProperties()Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;

    move-result-object v0

    .line 2097
    .local v0, "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitContainer;->getSplitRule()Landroidx/window/extensions/embedding/SplitRule;

    move-result-object v1

    .line 2098
    .local v1, "splitRule":Landroidx/window/extensions/embedding/SplitRule;
    nop

    .line 2099
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitContainer;->getDefaultSplitAttributes()Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object v2

    .line 2100
    .local v2, "defaultSplitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    invoke-virtual {p1}, Landroidx/window/extensions/embedding/SplitContainer;->getMinDimensionsPair()Landroid/util/Pair;

    move-result-object v3

    .line 2101
    .local v3, "minDimensionsPair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Size;Landroid/util/Size;>;"
    iget-object v4, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v4, v0, v1, v2, v3}, Landroidx/window/extensions/embedding/SplitPresenter;->computeSplitAttributes(Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;Landroidx/window/extensions/embedding/SplitRule;Landroidx/window/extensions/embedding/SplitAttributes;Landroid/util/Pair;)Landroidx/window/extensions/embedding/SplitAttributes;

    move-result-object p3

    .line 2104
    .end local v0    # "taskProperties":Landroidx/window/extensions/embedding/TaskContainer$TaskProperties;
    .end local v1    # "splitRule":Landroidx/window/extensions/embedding/SplitRule;
    .end local v2    # "defaultSplitAttributes":Landroidx/window/extensions/embedding/SplitAttributes;
    .end local v3    # "minDimensionsPair":Landroid/util/Pair;, "Landroid/util/Pair<Landroid/util/Size;Landroid/util/Size;>;"
    :cond_3a
    invoke-virtual {p1, p3}, Landroidx/window/extensions/embedding/SplitContainer;->updateCurrentSplitAttributes(Landroidx/window/extensions/embedding/SplitAttributes;)V

    .line 2105
    invoke-virtual {p0, p2, p1}, Landroidx/window/extensions/embedding/SplitController;->dismissPlaceholderIfNecessary(Landroid/window/WindowContainerTransaction;Landroidx/window/extensions/embedding/SplitContainer;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_45

    .line 2107
    return v1

    .line 2109
    :cond_45
    iget-object v0, p0, Landroidx/window/extensions/embedding/SplitController;->mPresenter:Landroidx/window/extensions/embedding/SplitPresenter;

    invoke-virtual {v0, p1, p2}, Landroidx/window/extensions/embedding/SplitPresenter;->updateSplitContainer(Landroidx/window/extensions/embedding/SplitContainer;Landroid/window/WindowContainerTransaction;)V

    .line 2110
    return v1

    .line 2092
    :cond_4b
    :goto_4b
    return v1
.end method
