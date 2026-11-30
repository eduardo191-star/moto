.class Lcom/android/server/appop/AppOpsUidStateTrackerImpl;
.super Ljava/lang/Object;
.source "AppOpsUidStateTrackerImpl.java"

# interfaces
.implements Lcom/android/server/appop/AppOpsUidStateTracker;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/appop/AppOpsUidStateTrackerImpl$DelayableExecutor;,
        Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;
    }
.end annotation


# static fields
.field private static final LOG_TAG:Ljava/lang/String;


# instance fields
.field private mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

.field private mAppWidgetVisible:Landroid/util/SparseBooleanArray;

.field private mCapability:Landroid/util/SparseIntArray;

.field private final mClock:Lcom/android/internal/os/Clock;

.field private mConstants:Lcom/android/server/appop/AppOpsService$Constants;

.field private final mEventLog:Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;

.field private final mExecutor:Lcom/android/server/appop/AppOpsUidStateTrackerImpl$DelayableExecutor;

.field private mPendingAppWidgetVisible:Landroid/util/SparseBooleanArray;

.field private mPendingCapability:Landroid/util/SparseIntArray;

.field private mPendingCommitTime:Landroid/util/SparseLongArray;

.field private mPendingGone:Landroid/util/SparseBooleanArray;

.field private mPendingUidStates:Landroid/util/SparseIntArray;

.field private mUidStateChangedCallbacks:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private mUidStates:Landroid/util/SparseIntArray;


# direct methods
.method public static synthetic $r8$lambda$DDarXSJMLhcQjOvjQGC1suxs48A(Lcom/android/server/appop/AppOpsUidStateTrackerImpl;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->updateUidPendingStateIfNeeded(I)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 63
    const-class v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/app/ActivityManagerInternal;Landroid/os/Handler;Ljava/util/concurrent/Executor;Lcom/android/internal/os/Clock;Lcom/android/server/appop/AppOpsService$Constants;)V
    .registers 12
    .param p1, "activityManagerInternal"    # Landroid/app/ActivityManagerInternal;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "lockingExecutor"    # Ljava/util/concurrent/Executor;
    .param p4, "clock"    # Lcom/android/internal/os/Clock;
    .param p5, "constants"    # Lcom/android/server/appop/AppOpsService$Constants;

    .line 96
    new-instance v2, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$1;

    invoke-direct {v2, p2, p3}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$1;-><init>(Landroid/os/Handler;Ljava/util/concurrent/Executor;)V

    .line 106
    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v5

    .line 96
    move-object v0, p0

    move-object v1, p1

    move-object v3, p4

    move-object v4, p5

    invoke-direct/range {v0 .. v5}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;-><init>(Landroid/app/ActivityManagerInternal;Lcom/android/server/appop/AppOpsUidStateTrackerImpl$DelayableExecutor;Lcom/android/internal/os/Clock;Lcom/android/server/appop/AppOpsService$Constants;Ljava/lang/Thread;)V

    .line 107
    return-void
.end method

.method constructor <init>(Landroid/app/ActivityManagerInternal;Lcom/android/server/appop/AppOpsUidStateTrackerImpl$DelayableExecutor;Lcom/android/internal/os/Clock;Lcom/android/server/appop/AppOpsService$Constants;Ljava/lang/Thread;)V
    .registers 7
    .param p1, "activityManagerInternal"    # Landroid/app/ActivityManagerInternal;
    .param p2, "executor"    # Lcom/android/server/appop/AppOpsUidStateTrackerImpl$DelayableExecutor;
    .param p3, "clock"    # Lcom/android/internal/os/Clock;
    .param p4, "constants"    # Lcom/android/server/appop/AppOpsService$Constants;
    .param p5, "executorThread"    # Ljava/lang/Thread;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStates:Landroid/util/SparseIntArray;

    .line 71
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingUidStates:Landroid/util/SparseIntArray;

    .line 72
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mCapability:Landroid/util/SparseIntArray;

    .line 73
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCapability:Landroid/util/SparseIntArray;

    .line 74
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mAppWidgetVisible:Landroid/util/SparseBooleanArray;

    .line 75
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingAppWidgetVisible:Landroid/util/SparseBooleanArray;

    .line 76
    new-instance v0, Landroid/util/SparseLongArray;

    invoke-direct {v0}, Landroid/util/SparseLongArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCommitTime:Landroid/util/SparseLongArray;

    .line 77
    new-instance v0, Landroid/util/SparseBooleanArray;

    invoke-direct {v0}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingGone:Landroid/util/SparseBooleanArray;

    .line 79
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    .line 113
    iput-object p1, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    .line 114
    iput-object p2, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mExecutor:Lcom/android/server/appop/AppOpsUidStateTrackerImpl$DelayableExecutor;

    .line 115
    iput-object p3, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mClock:Lcom/android/internal/os/Clock;

    .line 116
    iput-object p4, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mConstants:Lcom/android/server/appop/AppOpsService$Constants;

    .line 118
    new-instance v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;

    invoke-direct {v0, p2, p5}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;-><init>(Lcom/android/server/appop/AppOpsUidStateTrackerImpl$DelayableExecutor;Ljava/lang/Thread;)V

    iput-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mEventLog:Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;

    .line 119
    return-void
.end method

.method private commitUidPendingState(I)V
    .registers 18
    .param p1, "uid"    # I

    .line 337
    move-object/from16 v0, p0

    move/from16 v7, p1

    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingUidStates:Landroid/util/SparseIntArray;

    iget-object v2, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStates:Landroid/util/SparseIntArray;

    .line 338
    const/16 v3, 0x2bc

    invoke-virtual {v2, v7, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    .line 337
    invoke-virtual {v1, v7, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v8

    .line 339
    .local v8, "pendingUidState":I
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCapability:Landroid/util/SparseIntArray;

    iget-object v2, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mCapability:Landroid/util/SparseIntArray;

    .line 340
    const/4 v9, 0x0

    invoke-virtual {v2, v7, v9}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    .line 339
    invoke-virtual {v1, v7, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v10

    .line 341
    .local v10, "pendingCapability":I
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingAppWidgetVisible:Landroid/util/SparseBooleanArray;

    iget-object v2, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mAppWidgetVisible:Landroid/util/SparseBooleanArray;

    .line 342
    invoke-virtual {v2, v7, v9}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v2

    .line 341
    invoke-virtual {v1, v7, v2}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v11

    .line 344
    .local v11, "pendingAppWidgetVisible":Z
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStates:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v7, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v12

    .line 345
    .local v12, "uidState":I
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v7, v9}, Landroid/util/SparseIntArray;->get(II)I

    move-result v13

    .line 346
    .local v13, "capability":I
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mAppWidgetVisible:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v7, v9}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v14

    .line 348
    .local v14, "appWidgetVisible":Z
    const/4 v1, 0x1

    const/16 v2, 0x1f4

    if-gt v12, v2, :cond_44

    move v3, v1

    goto :goto_45

    :cond_44
    move v3, v9

    :goto_45
    if-gt v8, v2, :cond_49

    move v2, v1

    goto :goto_4a

    :cond_49
    move v2, v9

    :goto_4a
    if-ne v3, v2, :cond_50

    if-ne v13, v10, :cond_50

    if-eq v14, v11, :cond_51

    :cond_50
    goto :goto_53

    :cond_51
    move v2, v9

    goto :goto_54

    :goto_53
    move v2, v1

    :goto_54
    move v15, v2

    .line 353
    .local v15, "foregroundChange":Z
    if-ne v12, v8, :cond_5b

    if-ne v13, v10, :cond_5b

    if-eq v14, v11, :cond_a2

    .line 357
    :cond_5b
    if-eqz v15, :cond_6d

    .line 359
    iget-object v2, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mEventLog:Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;

    if-eq v14, v11, :cond_63

    move v6, v1

    goto :goto_64

    :cond_63
    move v6, v9

    :goto_64
    move-object v1, v2

    move/from16 v2, p1

    move v3, v8

    move v4, v10

    move v5, v11

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;->logCommitUidState(IIIZZ)V

    .line 363
    :cond_6d
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_6e
    iget-object v2, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_a2

    .line 364
    iget-object v2, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;

    .line 365
    .local v2, "cb":Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;
    iget-object v3, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/Executor;

    .line 367
    .local v3, "executor":Ljava/util/concurrent/Executor;
    new-instance v4, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$$ExternalSyntheticLambda1;-><init>()V

    .line 368
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    .line 369
    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    .line 367
    invoke-static {v4, v2, v5, v6, v9}, Lcom/android/internal/util/function/pooled/PooledLambda;->obtainRunnable(Lcom/android/internal/util/function/QuadConsumer;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/internal/util/function/pooled/PooledRunnable;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 363
    .end local v2    # "cb":Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;
    .end local v3    # "executor":Ljava/util/concurrent/Executor;
    add-int/lit8 v1, v1, 0x1

    const/4 v9, 0x0

    goto :goto_6e

    .line 373
    .end local v1    # "i":I
    :cond_a2
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingGone:Landroid/util/SparseBooleanArray;

    const/4 v2, 0x0

    invoke-virtual {v1, v7, v2}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v1

    if-eqz v1, :cond_fe

    .line 374
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStates:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v7}, Landroid/util/SparseIntArray;->delete(I)V

    .line 375
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v7}, Landroid/util/SparseIntArray;->delete(I)V

    .line 376
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mAppWidgetVisible:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v7}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 377
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingGone:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v7}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 378
    invoke-static {}, Lcom/android/internal/hidden_from_bootclasspath/android/permission/flags/Flags;->finishRunningOpsForKilledPackages()Z

    move-result v1

    if-eqz v1, :cond_10d

    .line 379
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_c6
    iget-object v2, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v1, v2, :cond_fc

    .line 380
    iget-object v2, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v2, v1}, Landroid/util/ArrayMap;->keyAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;

    .line 381
    .restart local v2    # "cb":Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;
    iget-object v3, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/concurrent/Executor;

    .line 383
    .restart local v3    # "executor":Ljava/util/concurrent/Executor;
    new-instance v4, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$$ExternalSyntheticLambda1;-><init>()V

    .line 384
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    .line 385
    const v6, 0x7fffffff

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v15}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    .line 383
    invoke-static {v4, v2, v5, v6, v9}, Lcom/android/internal/util/function/pooled/PooledLambda;->obtainRunnable(Lcom/android/internal/util/function/QuadConsumer;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/internal/util/function/pooled/PooledRunnable;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 379
    .end local v2    # "cb":Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;
    .end local v3    # "executor":Ljava/util/concurrent/Executor;
    add-int/lit8 v1, v1, 0x1

    goto :goto_c6

    :cond_fc
    nop

    .end local v1    # "i":I
    goto :goto_10d

    .line 389
    :cond_fe
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStates:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v7, v8}, Landroid/util/SparseIntArray;->put(II)V

    .line 390
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v7, v10}, Landroid/util/SparseIntArray;->put(II)V

    .line 391
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mAppWidgetVisible:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v7, v11}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 394
    :cond_10d
    :goto_10d
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingUidStates:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v7}, Landroid/util/SparseIntArray;->delete(I)V

    .line 395
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v7}, Landroid/util/SparseIntArray;->delete(I)V

    .line 396
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingAppWidgetVisible:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, v7}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 397
    iget-object v1, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCommitTime:Landroid/util/SparseLongArray;

    invoke-virtual {v1, v7}, Landroid/util/SparseLongArray;->delete(I)V

    .line 398
    return-void
.end method

.method private evalModeInternal(IIII)I
    .registers 9
    .param p1, "uid"    # I
    .param p2, "code"    # I
    .param p3, "uidState"    # I
    .param p4, "uidCapability"    # I

    .line 146
    invoke-direct {p0, p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->getUidAppWidgetVisible(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    invoke-virtual {v0, p1}, Landroid/app/ActivityManagerInternal;->isPendingTopUid(I)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mActivityManagerInternal:Landroid/app/ActivityManagerInternal;

    .line 147
    invoke-virtual {v0, p1}, Landroid/app/ActivityManagerInternal;->isTempAllowlistedForFgsWhileInUse(I)Z

    move-result v0

    if-eqz v0, :cond_18

    goto :goto_2d

    .line 151
    :cond_18
    invoke-direct {p0, p2}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->getOpCapability(I)I

    move-result v0

    .line 152
    .local v0, "opCapability":I
    const/4 v2, 0x1

    if-eqz v0, :cond_25

    .line 153
    and-int v3, p4, v0

    if-nez v3, :cond_24

    .line 154
    return v2

    .line 156
    :cond_24
    return v1

    .line 160
    :cond_25
    invoke-static {p2}, Landroid/app/AppOpsManager;->resolveFirstUnrestrictedUidState(I)I

    move-result v3

    if-le p3, v3, :cond_2c

    .line 161
    return v2

    .line 164
    :cond_2c
    return v1

    .line 148
    .end local v0    # "opCapability":I
    :cond_2d
    :goto_2d
    return v1
.end method

.method private getOpCapability(I)I
    .registers 3
    .param p1, "opCode"    # I

    .line 168
    sparse-switch p1, :sswitch_data_e

    .line 182
    const/4 v0, 0x0

    return v0

    .line 180
    :sswitch_5
    const/16 v0, 0x40

    return v0

    .line 178
    :sswitch_8
    const/4 v0, 0x4

    return v0

    .line 175
    :sswitch_a
    const/4 v0, 0x2

    return v0

    .line 173
    :sswitch_c
    const/4 v0, 0x1

    return v0

    :sswitch_data_e
    .sparse-switch
        0x0 -> :sswitch_c
        0x1 -> :sswitch_c
        0x1a -> :sswitch_a
        0x1b -> :sswitch_8
        0x20 -> :sswitch_5
        0x29 -> :sswitch_c
        0x2a -> :sswitch_c
        0x79 -> :sswitch_8
    .end sparse-switch
.end method

.method private getUidAppWidgetVisible(I)Z
    .registers 4
    .param p1, "uid"    # I

    .line 405
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mAppWidgetVisible:Landroid/util/SparseBooleanArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v0

    return v0
.end method

.method private getUidCapability(I)I
    .registers 4
    .param p1, "uid"    # I

    .line 401
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mCapability:Landroid/util/SparseIntArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    return v0
.end method

.method private getUidStateLocked(I)I
    .registers 4
    .param p1, "uid"    # I

    .line 127
    invoke-direct {p0, p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->updateUidPendingStateIfNeeded(I)V

    .line 128
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStates:Landroid/util/SparseIntArray;

    const/16 v1, 0x2bc

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    return v0
.end method

.method private updateUidPendingStateIfNeeded(I)V
    .registers 2
    .param p1, "uid"    # I

    .line 322
    invoke-direct {p0, p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->updateUidPendingStateIfNeededLocked(I)V

    .line 323
    return-void
.end method

.method private updateUidPendingStateIfNeededLocked(I)V
    .registers 9
    .param p1, "uid"    # I

    .line 326
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCommitTime:Landroid/util/SparseLongArray;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, p1, v1, v2}, Landroid/util/SparseLongArray;->get(IJ)J

    move-result-wide v3

    .line 327
    .local v3, "pendingCommitTime":J
    cmp-long v0, v3, v1

    if-eqz v0, :cond_20

    .line 328
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mClock:Lcom/android/internal/os/Clock;

    invoke-virtual {v0}, Lcom/android/internal/os/Clock;->elapsedRealtime()J

    move-result-wide v0

    .line 329
    .local v0, "currentTime":J
    iget-object v2, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCommitTime:Landroid/util/SparseLongArray;

    invoke-virtual {v2, p1}, Landroid/util/SparseLongArray;->get(I)J

    move-result-wide v5

    cmp-long v2, v0, v5

    if-gez v2, :cond_1d

    .line 330
    return-void

    .line 332
    :cond_1d
    invoke-direct {p0, p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->commitUidPendingState(I)V

    .line 334
    .end local v0    # "currentTime":J
    :cond_20
    return-void
.end method


# virtual methods
.method public addUidStateChangedCallback(Ljava/util/concurrent/Executor;Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;)V
    .registers 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;

    .line 193
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    .line 197
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v0, p2, p1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    return-void

    .line 194
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Callback is already registered."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public dumpEvents(Ljava/io/PrintWriter;)V
    .registers 3
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 318
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mEventLog:Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;

    invoke-virtual {v0, p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;->dumpEvents(Ljava/io/PrintWriter;)V

    .line 319
    return-void
.end method

.method public dumpUidState(Ljava/io/PrintWriter;IJ)V
    .registers 16
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "uid"    # I
    .param p3, "nowElapsed"    # J

    .line 279
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStates:Landroid/util/SparseIntArray;

    const/16 v1, 0x2bc

    invoke-virtual {v0, p2, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 281
    .local v0, "state":I
    iget-object v1, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingUidStates:Landroid/util/SparseIntArray;

    invoke-virtual {v1, p2, v0}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    .line 282
    .local v1, "pendingState":I
    const-string v2, "    state="

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 283
    invoke-static {v0}, Landroid/app/AppOpsManager;->getUidStateName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 284
    if-eq v0, v1, :cond_28

    .line 285
    const-string v2, "    pendingState="

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 286
    invoke-static {v1}, Landroid/app/AppOpsManager;->getUidStateName(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 288
    :cond_28
    iget-object v2, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mCapability:Landroid/util/SparseIntArray;

    const/4 v3, 0x0

    invoke-virtual {v2, p2, v3}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    .line 290
    .local v2, "capability":I
    iget-object v4, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v4, p2, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v4

    .line 291
    .local v4, "pendingCapability":I
    const-string v5, "    capability="

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 292
    invoke-static {p1, v2}, Landroid/app/ActivityManager;->printCapabilitiesFull(Ljava/io/PrintWriter;I)V

    .line 293
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 294
    if-eq v2, v4, :cond_4d

    .line 295
    const-string v5, "    pendingCapability="

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 296
    invoke-static {p1, v4}, Landroid/app/ActivityManager;->printCapabilitiesFull(Ljava/io/PrintWriter;I)V

    .line 297
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 299
    :cond_4d
    iget-object v5, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mAppWidgetVisible:Landroid/util/SparseBooleanArray;

    invoke-virtual {v5, p2, v3}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v3

    .line 301
    .local v3, "appWidgetVisible":Z
    iget-object v5, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingAppWidgetVisible:Landroid/util/SparseBooleanArray;

    invoke-virtual {v5, p2, v3}, Landroid/util/SparseBooleanArray;->get(IZ)Z

    move-result v5

    .line 302
    .local v5, "pendingAppWidgetVisible":Z
    const-string v6, "    appWidgetVisible="

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 303
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Z)V

    .line 304
    if-eq v3, v5, :cond_6b

    .line 305
    const-string v6, "    pendingAppWidgetVisible="

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 306
    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Z)V

    .line 308
    :cond_6b
    iget-object v6, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCommitTime:Landroid/util/SparseLongArray;

    const-wide/16 v7, 0x0

    invoke-virtual {v6, p2, v7, v8}, Landroid/util/SparseLongArray;->get(IJ)J

    move-result-wide v9

    .line 309
    .local v9, "pendingStateCommitTime":J
    cmp-long v6, v9, v7

    if-eqz v6, :cond_82

    .line 310
    const-string v6, "    pendingStateCommitTime="

    invoke-virtual {p1, v6}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 311
    invoke-static {v9, v10, p3, p4, p1}, Landroid/util/TimeUtils;->formatDuration(JJLjava/io/PrintWriter;)V

    .line 312
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 314
    :cond_82
    return-void
.end method

.method public evalMode(III)I
    .registers 13
    .param p1, "uid"    # I
    .param p2, "code"    # I
    .param p3, "mode"    # I

    .line 133
    const/4 v0, 0x4

    if-eq p3, v0, :cond_4

    .line 134
    return p3

    .line 137
    :cond_4
    invoke-virtual {p0, p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->getUidState(I)I

    move-result v0

    .line 138
    .local v0, "uidState":I
    invoke-direct {p0, p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->getUidCapability(I)I

    move-result v7

    .line 139
    .local v7, "uidCapability":I
    invoke-direct {p0, p1, p2, v0, v7}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->evalModeInternal(IIII)I

    move-result v8

    .line 141
    .local v8, "result":I
    iget-object v1, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mEventLog:Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;

    move v2, p1

    move v3, v0

    move v4, v7

    move v5, p2

    move v6, v8

    invoke-virtual/range {v1 .. v6}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;->logEvalForegroundMode(IIIII)V

    .line 142
    return v8
.end method

.method public getUidState(I)I
    .registers 3
    .param p1, "uid"    # I

    .line 123
    invoke-direct {p0, p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->getUidStateLocked(I)I

    move-result v0

    return v0
.end method

.method public isUidInForeground(I)Z
    .registers 4
    .param p1, "uid"    # I

    .line 188
    const/4 v0, -0x1

    const/4 v1, 0x4

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->evalMode(III)I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method public removeUidStateChangedCallback(Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;)V
    .registers 4
    .param p1, "callback"    # Lcom/android/server/appop/AppOpsUidStateTracker$UidStateChangedCallback;

    .line 202
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 205
    iget-object v0, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStateChangedCallbacks:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    return-void

    .line 203
    :cond_e
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Callback is not registered."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public updateAppWidgetVisibility(Landroid/util/SparseArray;Z)V
    .registers 7
    .param p2, "visible"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 210
    .local p1, "uidPackageNames":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/String;>;"
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v0

    .line 211
    .local v0, "numUids":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_5
    if-ge v1, v0, :cond_16

    .line 212
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 213
    .local v2, "uid":I
    iget-object v3, p0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingAppWidgetVisible:Landroid/util/SparseBooleanArray;

    invoke-virtual {v3, v2, p2}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 215
    invoke-direct {p0, v2}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->commitUidPendingState(I)V

    .line 211
    .end local v2    # "uid":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_16
    nop

    .line 217
    .end local v1    # "i":I
    return-void
.end method

.method public updateUidProcState(III)V
    .registers 22
    .param p1, "uid"    # I
    .param p2, "procState"    # I
    .param p3, "capability"    # I

    .line 221
    move-object/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    invoke-static/range {p2 .. p2}, Lcom/android/server/appop/AppOpsUidStateTracker;->processStateToUidState(I)I

    move-result v4

    .line 223
    .local v4, "uidState":I
    iget-object v5, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mUidStates:Landroid/util/SparseIntArray;

    const/16 v6, 0x2bc

    invoke-virtual {v5, v1, v6}, Landroid/util/SparseIntArray;->get(II)I

    move-result v5

    .line 224
    .local v5, "prevUidState":I
    iget-object v7, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mCapability:Landroid/util/SparseIntArray;

    const/4 v8, 0x0

    invoke-virtual {v7, v1, v8}, Landroid/util/SparseIntArray;->get(II)I

    move-result v7

    .line 225
    .local v7, "prevCapability":I
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingUidStates:Landroid/util/SparseIntArray;

    invoke-virtual {v9, v1, v6}, Landroid/util/SparseIntArray;->get(II)I

    move-result v6

    .line 226
    .local v6, "pendingUidState":I
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v9, v1, v8}, Landroid/util/SparseIntArray;->get(II)I

    move-result v8

    .line 227
    .local v8, "pendingCapability":I
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCommitTime:Landroid/util/SparseLongArray;

    const-wide/16 v10, 0x0

    invoke-virtual {v9, v1, v10, v11}, Landroid/util/SparseLongArray;->get(IJ)J

    move-result-wide v12

    .line 228
    .local v12, "pendingStateCommitTime":J
    cmp-long v9, v12, v10

    if-nez v9, :cond_37

    if-ne v4, v5, :cond_3f

    if-ne v3, v7, :cond_3f

    :cond_37
    cmp-long v9, v12, v10

    if-eqz v9, :cond_b3

    if-ne v4, v6, :cond_3f

    if-eq v3, v8, :cond_b3

    .line 235
    :cond_3f
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mEventLog:Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;

    invoke-virtual {v9, v1, v2, v3}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$EventLog;->logUpdateUidProcState(III)V

    .line 236
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingUidStates:Landroid/util/SparseIntArray;

    invoke-virtual {v9, v1, v4}, Landroid/util/SparseIntArray;->put(II)V

    .line 237
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCapability:Landroid/util/SparseIntArray;

    invoke-virtual {v9, v1, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 239
    const/16 v9, 0x14

    if-ne v2, v9, :cond_5c

    .line 240
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingGone:Landroid/util/SparseBooleanArray;

    const/4 v10, 0x1

    invoke-virtual {v9, v1, v10}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 241
    invoke-direct/range {p0 .. p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->commitUidPendingState(I)V

    goto :goto_b3

    .line 242
    :cond_5c
    if-lt v4, v5, :cond_64

    const/16 v9, 0x1f4

    if-gt v4, v9, :cond_65

    if-le v5, v9, :cond_65

    :cond_64
    goto :goto_b0

    .line 249
    :cond_65
    if-ne v4, v5, :cond_6d

    if-eq v3, v7, :cond_6d

    .line 251
    invoke-direct/range {p0 .. p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->commitUidPendingState(I)V

    goto :goto_b3

    .line 252
    :cond_6d
    if-gt v4, v9, :cond_73

    .line 255
    invoke-direct/range {p0 .. p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->commitUidPendingState(I)V

    goto :goto_b3

    .line 256
    :cond_73
    cmp-long v9, v12, v10

    if-nez v9, :cond_b3

    .line 260
    const/16 v9, 0xc8

    if-gt v5, v9, :cond_80

    .line 261
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mConstants:Lcom/android/server/appop/AppOpsService$Constants;

    iget-wide v9, v9, Lcom/android/server/appop/AppOpsService$Constants;->TOP_STATE_SETTLE_TIME:J

    .local v9, "settleTime":J
    goto :goto_8d

    .line 262
    .end local v9    # "settleTime":J
    :cond_80
    const/16 v9, 0x190

    if-gt v5, v9, :cond_89

    .line 263
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mConstants:Lcom/android/server/appop/AppOpsService$Constants;

    iget-wide v9, v9, Lcom/android/server/appop/AppOpsService$Constants;->FG_SERVICE_STATE_SETTLE_TIME:J

    .restart local v9    # "settleTime":J
    goto :goto_8d

    .line 265
    .end local v9    # "settleTime":J
    :cond_89
    iget-object v9, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mConstants:Lcom/android/server/appop/AppOpsService$Constants;

    iget-wide v9, v9, Lcom/android/server/appop/AppOpsService$Constants;->BG_STATE_SETTLE_TIME:J

    .line 267
    .restart local v9    # "settleTime":J
    :goto_8d
    iget-object v11, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mClock:Lcom/android/internal/os/Clock;

    invoke-virtual {v11}, Lcom/android/internal/os/Clock;->elapsedRealtime()J

    move-result-wide v14

    add-long/2addr v14, v9

    .line 268
    .local v14, "commitTime":J
    iget-object v11, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mPendingCommitTime:Landroid/util/SparseLongArray;

    invoke-virtual {v11, v1, v14, v15}, Landroid/util/SparseLongArray;->put(IJ)V

    .line 270
    iget-object v11, v0, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->mExecutor:Lcom/android/server/appop/AppOpsUidStateTrackerImpl$DelayableExecutor;

    new-instance v1, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$$ExternalSyntheticLambda0;-><init>()V

    .line 272
    invoke-static/range {p1 .. p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 270
    invoke-static {v1, v0, v2}, Lcom/android/internal/util/function/pooled/PooledLambda;->obtainRunnable(Ljava/util/function/BiConsumer;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/internal/util/function/pooled/PooledRunnable;

    move-result-object v1

    const-wide/16 v16, 0x1

    add-long v2, v9, v16

    invoke-interface {v11, v1, v2, v3}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl$DelayableExecutor;->executeDelayed(Ljava/lang/Runnable;J)V

    goto :goto_b3

    .line 248
    .end local v9    # "settleTime":J
    .end local v14    # "commitTime":J
    :goto_b0
    invoke-direct/range {p0 .. p1}, Lcom/android/server/appop/AppOpsUidStateTrackerImpl;->commitUidPendingState(I)V

    .line 275
    :cond_b3
    :goto_b3
    return-void
.end method
