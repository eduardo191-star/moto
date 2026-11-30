.class final Lcom/android/server/appop/AttributedOp;
.super Ljava/lang/Object;
.source "AttributedOp.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/appop/AttributedOp$OpEventProxyInfoPool;,
        Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;,
        Lcom/android/server/appop/AttributedOp$InProgressStartOpEventPool;
    }
.end annotation


# instance fields
.field private mAccessEvents:Landroid/util/LongSparseArray;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Landroid/app/AppOpsManager$NoteOpEvent;",
            ">;"
        }
    .end annotation
.end field

.field private final mAppOpsService:Lcom/android/server/appop/AppOpsService;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field mInProgressEvents:Landroid/util/ArrayMap;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;",
            ">;"
        }
    .end annotation
.end field

.field mPausedInProgressEvents:Landroid/util/ArrayMap;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Landroid/os/IBinder;",
            "Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;",
            ">;"
        }
    .end annotation
.end field

.field private mRejectEvents:Landroid/util/LongSparseArray;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LongSparseArray<",
            "Landroid/app/AppOpsManager$NoteOpEvent;",
            ">;"
        }
    .end annotation
.end field

.field public final parent:Lcom/android/server/appop/AppOpsService$Op;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field public final persistentDeviceId:Ljava/lang/String;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field public final tag:Ljava/lang/String;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/android/server/appop/AppOpsService;Ljava/lang/String;Ljava/lang/String;Lcom/android/server/appop/AppOpsService$Op;)V
    .registers 5
    .param p1, "appOpsService"    # Lcom/android/server/appop/AppOpsService;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "tag"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "persistentDeviceId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p4, "parent"    # Lcom/android/server/appop/AppOpsService$Op;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    .line 90
    iput-object p2, p0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    .line 91
    iput-object p3, p0, Lcom/android/server/appop/AttributedOp;->persistentDeviceId:Ljava/lang/String;

    .line 92
    iput-object p4, p0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    .line 93
    return-void
.end method

.method private add(Landroid/util/LongSparseArray;Landroid/util/LongSparseArray;)Landroid/util/LongSparseArray;
    .registers 13
    .param p1    # Landroid/util/LongSparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/util/LongSparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/LongSparseArray<",
            "Landroid/app/AppOpsManager$NoteOpEvent;",
            ">;",
            "Landroid/util/LongSparseArray<",
            "Landroid/app/AppOpsManager$NoteOpEvent;",
            ">;)",
            "Landroid/util/LongSparseArray<",
            "Landroid/app/AppOpsManager$NoteOpEvent;",
            ">;"
        }
    .end annotation

    .line 555
    .local p1, "a":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Landroid/app/AppOpsManager$NoteOpEvent;>;"
    .local p2, "b":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Landroid/app/AppOpsManager$NoteOpEvent;>;"
    if-nez p1, :cond_3

    .line 556
    return-object p2

    .line 559
    :cond_3
    if-nez p2, :cond_6

    .line 560
    return-object p1

    .line 563
    :cond_6
    invoke-virtual {p2}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    .line 564
    .local v0, "numEventsToAdd":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_b
    if-ge v1, v0, :cond_31

    .line 565
    invoke-virtual {p2, v1}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v2

    .line 566
    .local v2, "keyOfEventToAdd":J
    invoke-virtual {p2, v1}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/AppOpsManager$NoteOpEvent;

    .line 567
    .local v4, "bEvent":Landroid/app/AppOpsManager$NoteOpEvent;
    invoke-virtual {p1, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/AppOpsManager$NoteOpEvent;

    .line 569
    .local v5, "aEvent":Landroid/app/AppOpsManager$NoteOpEvent;
    if-eqz v5, :cond_2b

    invoke-virtual {v4}, Landroid/app/AppOpsManager$NoteOpEvent;->getNoteTime()J

    move-result-wide v6

    invoke-virtual {v5}, Landroid/app/AppOpsManager$NoteOpEvent;->getNoteTime()J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-lez v6, :cond_2e

    .line 570
    :cond_2b
    invoke-virtual {p1, v2, v3, v4}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 564
    .end local v2    # "keyOfEventToAdd":J
    .end local v4    # "bEvent":Landroid/app/AppOpsManager$NoteOpEvent;
    .end local v5    # "aEvent":Landroid/app/AppOpsManager$NoteOpEvent;
    :cond_2e
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_31
    nop

    .line 574
    .end local v1    # "i":I
    return-object p1
.end method

.method private deepClone(Landroid/util/LongSparseArray;)Landroid/util/LongSparseArray;
    .registers 9
    .param p1    # Landroid/util/LongSparseArray;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/LongSparseArray<",
            "Landroid/app/AppOpsManager$NoteOpEvent;",
            ">;)",
            "Landroid/util/LongSparseArray<",
            "Landroid/app/AppOpsManager$NoteOpEvent;",
            ">;"
        }
    .end annotation

    .line 638
    .local p1, "original":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Landroid/app/AppOpsManager$NoteOpEvent;>;"
    if-nez p1, :cond_3

    .line 639
    return-object p1

    .line 642
    :cond_3
    invoke-virtual {p1}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    .line 643
    .local v0, "size":I
    new-instance v1, Landroid/util/LongSparseArray;

    invoke-direct {v1, v0}, Landroid/util/LongSparseArray;-><init>(I)V

    .line 644
    .local v1, "clone":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Landroid/app/AppOpsManager$NoteOpEvent;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_d
    if-ge v2, v0, :cond_24

    .line 645
    invoke-virtual {p1, v2}, Landroid/util/LongSparseArray;->keyAt(I)J

    move-result-wide v3

    new-instance v5, Landroid/app/AppOpsManager$NoteOpEvent;

    invoke-virtual {p1, v2}, Landroid/util/LongSparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/app/AppOpsManager$NoteOpEvent;

    invoke-direct {v5, v6}, Landroid/app/AppOpsManager$NoteOpEvent;-><init>(Landroid/app/AppOpsManager$NoteOpEvent;)V

    invoke-virtual {v1, v3, v4, v5}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 644
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_24
    nop

    .line 648
    .end local v2    # "i":I
    return-object v1
.end method

.method private finishOrPause(Landroid/os/IBinder;ZZ)V
    .registers 33
    .param p1, "clientId"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "triggeredByUidStateChange"    # Z
    .param p3, "isPausing"    # Z

    .line 304
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p3

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v3

    if-eqz v3, :cond_13

    iget-object v3, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v3, v1}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v3

    goto :goto_14

    :cond_13
    const/4 v3, -0x1

    .line 305
    .local v3, "indexOfToken":I
    :goto_14
    if-gez v3, :cond_1a

    .line 306
    invoke-direct {v0, v1, v2}, Lcom/android/server/appop/AttributedOp;->finishPossiblyPaused(Landroid/os/IBinder;Z)V

    .line 307
    return-void

    .line 310
    :cond_1a
    iget-object v4, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v4, v3}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 311
    .local v4, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    const/4 v5, 0x1

    if-nez v2, :cond_2a

    .line 312
    iget v6, v4, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    sub-int/2addr v6, v5

    iput v6, v4, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    .line 315
    :cond_2a
    iget v6, v4, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    if-eqz v6, :cond_30

    if-eqz v2, :cond_fd

    .line 316
    :cond_30
    if-nez v2, :cond_3a

    .line 317
    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->finish()V

    .line 318
    iget-object v6, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v6, v3}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 321
    :cond_3a
    iget-object v6, v0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    if-nez v6, :cond_45

    .line 322
    new-instance v6, Landroid/util/LongSparseArray;

    invoke-direct {v6, v5}, Landroid/util/LongSparseArray;-><init>(I)V

    iput-object v6, v0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    .line 325
    :cond_45
    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getProxy()Landroid/app/AppOpsManager$OpEventProxyInfo;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_57

    .line 326
    new-instance v5, Landroid/app/AppOpsManager$OpEventProxyInfo;

    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getProxy()Landroid/app/AppOpsManager$OpEventProxyInfo;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/app/AppOpsManager$OpEventProxyInfo;-><init>(Landroid/app/AppOpsManager$OpEventProxyInfo;)V

    move-object v13, v5

    goto :goto_58

    :cond_57
    move-object v13, v6

    .line 329
    .local v13, "proxyCopy":Landroid/app/AppOpsManager$OpEventProxyInfo;
    :goto_58
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getStartElapsedTime()J

    move-result-wide v9

    sub-long v14, v7, v9

    .line 330
    .local v14, "accessDurationMillis":J
    new-instance v5, Landroid/app/AppOpsManager$NoteOpEvent;

    .line 331
    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getStartTime()J

    move-result-wide v9

    move-object v8, v5

    move-wide v11, v14

    invoke-direct/range {v8 .. v13}, Landroid/app/AppOpsManager$NoteOpEvent;-><init>(JJLandroid/app/AppOpsManager$OpEventProxyInfo;)V

    .line 333
    .local v5, "finishedEvent":Landroid/app/AppOpsManager$NoteOpEvent;
    iget-object v7, v0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getUidState()I

    move-result v8

    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getFlags()I

    move-result v9

    invoke-static {v8, v9}, Landroid/app/AppOpsManager;->makeKey(II)J

    move-result-wide v8

    invoke-virtual {v7, v8, v9, v5}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 336
    iget-object v7, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v7, v7, Lcom/android/server/appop/AppOpsService;->mHistoricalRegistry:Lcom/android/server/appop/HistoricalRegistry;

    iget-object v8, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v8, v8, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v9, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v9, v9, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v10, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v10, v10, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v11, v0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    .line 337
    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getUidState()I

    move-result v21

    .line 338
    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getFlags()I

    move-result v22

    invoke-virtual {v5}, Landroid/app/AppOpsManager$NoteOpEvent;->getNoteTime()J

    move-result-wide v23

    invoke-virtual {v5}, Landroid/app/AppOpsManager$NoteOpEvent;->getDuration()J

    move-result-wide v25

    .line 339
    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionFlags()I

    move-result v27

    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionChainId()I

    move-result v28

    .line 336
    move-object/from16 v16, v7

    move/from16 v17, v8

    move/from16 v18, v9

    move-object/from16 v19, v10

    move-object/from16 v20, v11

    invoke-virtual/range {v16 .. v28}, Lcom/android/server/appop/HistoricalRegistry;->increaseOpAccessDuration(IILjava/lang/String;Ljava/lang/String;IIJJII)V

    .line 341
    if-nez v2, :cond_fd

    .line 342
    iget-object v7, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v7, v7, Lcom/android/server/appop/AppOpsService;->mInProgressStartOpEventPool:Lcom/android/server/appop/AttributedOp$InProgressStartOpEventPool;

    invoke-virtual {v7, v4}, Landroid/util/Pools$SimplePool;->release(Ljava/lang/Object;)Z

    .line 343
    iget-object v7, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v7}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_fd

    .line 344
    iput-object v6, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    .line 347
    if-nez p2, :cond_fd

    iget-object v6, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    invoke-virtual {v6}, Lcom/android/server/appop/AppOpsService$Op;->isRunning()Z

    move-result v6

    if-nez v6, :cond_fd

    .line 348
    iget-object v6, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v7, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v7, v7, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v8, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v8, v8, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v9, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v9, v9, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v10, v0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    .line 349
    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getVirtualDeviceId()I

    move-result v21

    .line 350
    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionFlags()I

    move-result v23

    invoke-virtual {v4}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionChainId()I

    move-result v24

    .line 348
    const/16 v22, 0x0

    move-object/from16 v16, v6

    move/from16 v17, v7

    move/from16 v18, v8

    move-object/from16 v19, v9

    move-object/from16 v20, v10

    invoke-virtual/range {v16 .. v24}, Lcom/android/server/appop/AppOpsService;->scheduleOpActiveChangedIfNeededLocked(IILjava/lang/String;Ljava/lang/String;IZII)V

    .line 355
    .end local v5    # "finishedEvent":Landroid/app/AppOpsManager$NoteOpEvent;
    .end local v13    # "proxyCopy":Landroid/app/AppOpsManager$OpEventProxyInfo;
    .end local v14    # "accessDurationMillis":J
    :cond_fd
    return-void
.end method

.method private finishPossiblyPaused(Landroid/os/IBinder;Z)V
    .registers 6
    .param p1, "clientId"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "isPausing"    # Z

    .line 360
    invoke-virtual {p0}, Lcom/android/server/appop/AttributedOp;->isPaused()Z

    move-result v0

    const-string v1, "AppOps"

    if-nez v0, :cond_e

    .line 361
    const-string v0, "No ops running or paused"

    invoke-static {v1, v0}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 362
    return-void

    .line 365
    :cond_e
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1}, Landroid/util/ArrayMap;->indexOfKey(Ljava/lang/Object;)I

    move-result v0

    .line 366
    .local v0, "indexOfToken":I
    if-gez v0, :cond_1c

    .line 367
    const-string v2, "No op running or paused for the client"

    invoke-static {v1, v2}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    return-void

    .line 369
    :cond_1c
    if-eqz p2, :cond_1f

    .line 371
    return-void

    .line 375
    :cond_1f
    iget-object v1, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v1, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 376
    .local v1, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    iget v2, v1, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    add-int/lit8 v2, v2, -0x1

    iput v2, v1, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    .line 377
    iget v2, v1, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    if-nez v2, :cond_48

    .line 378
    iget-object v2, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->removeAt(I)Ljava/lang/Object;

    .line 379
    iget-object v2, p0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v2, v2, Lcom/android/server/appop/AppOpsService;->mInProgressStartOpEventPool:Lcom/android/server/appop/AttributedOp$InProgressStartOpEventPool;

    invoke-virtual {v2, v1}, Landroid/util/Pools$SimplePool;->release(Ljava/lang/Object;)Z

    .line 380
    iget-object v2, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_48

    .line 381
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    .line 384
    :cond_48
    return-void
.end method

.method private finished(Landroid/os/IBinder;Z)V
    .registers 4
    .param p1, "clientId"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "triggeredByUidStateChange"    # Z

    .line 286
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/appop/AttributedOp;->finishOrPause(Landroid/os/IBinder;ZZ)V

    .line 287
    return-void
.end method

.method private startedOrPaused(Landroid/os/IBinder;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIZZ)V
    .registers 35
    .param p1, "clientId"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "virtualDeviceId"    # I
    .param p3, "proxyUid"    # I
    .param p4, "proxyPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "proxyAttributionTag"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "proxyDeviceId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "uidState"    # I
    .param p8, "flags"    # I
    .param p9, "attributionFlags"    # I
    .param p10, "attributionChainId"    # I
    .param p11, "triggeredByUidStateChange"    # Z
    .param p12, "isStarted"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 224
    move-object/from16 v0, p0

    move-object/from16 v15, p1

    move/from16 v14, p7

    if-nez p11, :cond_2c

    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    invoke-virtual {v1}, Lcom/android/server/appop/AppOpsService$Op;->isRunning()Z

    move-result v1

    if-nez v1, :cond_2c

    if-eqz p12, :cond_2c

    .line 225
    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v3, v1, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v4, v1, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v5, v1, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v6, v0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    const/4 v8, 0x1

    move/from16 v7, p2

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-virtual/range {v2 .. v10}, Lcom/android/server/appop/AppOpsService;->scheduleOpActiveChangedIfNeededLocked(IILjava/lang/String;Ljava/lang/String;IZII)V

    .line 230
    :cond_2c
    const/4 v13, 0x1

    if-eqz p12, :cond_3b

    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    if-nez v1, :cond_3b

    .line 231
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1, v13}, Landroid/util/ArrayMap;-><init>(I)V

    iput-object v1, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    goto :goto_48

    .line 232
    :cond_3b
    if-nez p12, :cond_48

    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    if-nez v1, :cond_48

    .line 233
    new-instance v1, Landroid/util/ArrayMap;

    invoke-direct {v1, v13}, Landroid/util/ArrayMap;-><init>(I)V

    iput-object v1, v0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    .line 235
    :cond_48
    :goto_48
    if-eqz p12, :cond_4d

    .line 236
    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    goto :goto_4f

    :cond_4d
    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    :goto_4f
    move-object v12, v1

    .line 238
    .local v12, "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    .line 239
    .local v18, "startTime":J
    invoke-virtual {v12, v15}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object/from16 v20, v1

    check-cast v20, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 240
    .local v20, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    if-nez v20, :cond_9a

    .line 241
    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v1, v1, Lcom/android/server/appop/AppOpsService;->mInProgressStartOpEventPool:Lcom/android/server/appop/AttributedOp$InProgressStartOpEventPool;

    .line 242
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    iget-object v7, v0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    new-instance v2, Lcom/android/server/appop/AttributedOp$$ExternalSyntheticLambda0;

    invoke-direct {v2}, Lcom/android/server/appop/AttributedOp$$ExternalSyntheticLambda0;-><init>()V

    .line 243
    invoke-static {v2, v0, v15}, Lcom/android/internal/util/function/pooled/PooledLambda;->obtainRunnable(Ljava/util/function/BiConsumer;Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/internal/util/function/pooled/PooledRunnable;

    move-result-object v9

    .line 241
    move-wide/from16 v2, v18

    move-object/from16 v6, p1

    move/from16 v8, p2

    move/from16 v10, p3

    move-object/from16 v11, p4

    move-object v0, v12

    .end local v12    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .local v0, "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    move-object/from16 v12, p5

    move/from16 v21, v13

    move-object/from16 v13, p6

    move/from16 v14, p7

    move/from16 v15, p8

    move/from16 v16, p9

    move/from16 v17, p10

    invoke-virtual/range {v1 .. v17}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEventPool;->acquire(JJLandroid/os/IBinder;Ljava/lang/String;ILjava/lang/Runnable;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIII)Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    move-result-object v1

    .line 246
    .end local v20    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .local v1, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    move-object/from16 v12, p1

    invoke-virtual {v0, v12, v1}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v13, p7

    move-object v14, v0

    move-object v15, v1

    move-object/from16 v0, p0

    goto :goto_b2

    .line 248
    .end local v0    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .end local v1    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .restart local v12    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v20    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    :cond_9a
    move-object v0, v12

    move/from16 v21, v13

    move-object v12, v15

    .end local v12    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v0    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    invoke-virtual/range {v20 .. v20}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getUidState()I

    move-result v1

    move/from16 v13, p7

    if-eq v13, v1, :cond_ad

    .line 249
    move-object v14, v0

    move-object/from16 v0, p0

    .end local v0    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .local v14, "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    invoke-virtual {v0, v13}, Lcom/android/server/appop/AttributedOp;->onUidStateChanged(I)V

    goto :goto_b0

    .line 248
    .end local v14    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v0    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    :cond_ad
    move-object v14, v0

    move-object/from16 v0, p0

    .line 253
    .end local v0    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v14    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    :goto_b0
    move-object/from16 v15, v20

    .end local v20    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .local v15, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    :goto_b2
    iget v1, v15, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v15, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    .line 255
    if-eqz p12, :cond_d9

    .line 256
    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v1, v1, Lcom/android/server/appop/AppOpsService;->mHistoricalRegistry:Lcom/android/server/appop/HistoricalRegistry;

    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v2, v2, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v3, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v3, v3, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v4, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v4, v4, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v5, v0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    move/from16 v6, p7

    move/from16 v7, p8

    move-wide/from16 v8, v18

    move/from16 v10, p9

    move/from16 v11, p10

    invoke-virtual/range {v1 .. v11}, Lcom/android/server/appop/HistoricalRegistry;->incrementOpAccessedCount(IILjava/lang/String;Ljava/lang/String;IIJII)V

    .line 260
    :cond_d9
    return-void
.end method


# virtual methods
.method public accessed(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .registers 21
    .param p1, "proxyUid"    # I
    .param p2, "proxyPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "proxyAttributionTag"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p4, "proxyDeviceId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "uidState"    # I
    .param p6, "flags"    # I

    .line 108
    move-object v11, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 109
    .local v12, "accessTime":J
    const-wide/16 v3, -0x1

    move-object v0, p0

    move-wide v1, v12

    move v5, p1

    move-object/from16 v6, p2

    move-object/from16 v7, p3

    move-object/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/appop/AttributedOp;->accessed(JJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 112
    iget-object v0, v11, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v0, v0, Lcom/android/server/appop/AppOpsService;->mHistoricalRegistry:Lcom/android/server/appop/HistoricalRegistry;

    iget-object v1, v11, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v1, v1, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v2, v11, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v2, v2, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v3, v11, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v3, v3, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v4, v11, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    const/4 v9, 0x0

    const/4 v10, -0x1

    move/from16 v5, p5

    move/from16 v6, p6

    move-wide v7, v12

    invoke-virtual/range {v0 .. v10}, Lcom/android/server/appop/HistoricalRegistry;->incrementOpAccessedCount(IILjava/lang/String;Ljava/lang/String;IIJII)V

    .line 115
    return-void
.end method

.method public accessed(JJILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .registers 27
    .param p1, "noteTime"    # J
    .param p3, "duration"    # J
    .param p5, "proxyUid"    # I
    .param p6, "proxyPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "proxyAttributionTag"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p8, "proxyDeviceId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p9, "uidState"    # I
    .param p10, "flags"    # I

    .line 134
    move-object/from16 v0, p0

    move/from16 v1, p5

    invoke-static/range {p9 .. p10}, Landroid/app/AppOpsManager;->makeKey(II)J

    move-result-wide v2

    .line 136
    .local v2, "key":J
    iget-object v4, v0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    if-nez v4, :cond_14

    .line 137
    new-instance v4, Landroid/util/LongSparseArray;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Landroid/util/LongSparseArray;-><init>(I)V

    iput-object v4, v0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    .line 140
    :cond_14
    const/4 v4, 0x0

    .line 141
    .local v4, "proxyInfo":Landroid/app/AppOpsManager$OpEventProxyInfo;
    const/4 v5, -0x1

    if-eq v1, v5, :cond_27

    .line 142
    iget-object v5, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v5, v5, Lcom/android/server/appop/AppOpsService;->mOpEventProxyInfoPool:Lcom/android/server/appop/AttributedOp$OpEventProxyInfoPool;

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    invoke-virtual {v5, v1, v6, v7, v8}, Lcom/android/server/appop/AttributedOp$OpEventProxyInfoPool;->acquire(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/app/AppOpsManager$OpEventProxyInfo;

    move-result-object v4

    goto :goto_2d

    .line 141
    :cond_27
    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move-object/from16 v8, p8

    .line 146
    :goto_2d
    iget-object v5, v0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v5, v2, v3}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/AppOpsManager$NoteOpEvent;

    .line 147
    .local v5, "existingEvent":Landroid/app/AppOpsManager$NoteOpEvent;
    if-eqz v5, :cond_45

    .line 148
    iget-object v9, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v15, v9, Lcom/android/server/appop/AppOpsService;->mOpEventProxyInfoPool:Lcom/android/server/appop/AttributedOp$OpEventProxyInfoPool;

    move-object v9, v5

    move-wide/from16 v10, p1

    move-wide/from16 v12, p3

    move-object v14, v4

    invoke-virtual/range {v9 .. v15}, Landroid/app/AppOpsManager$NoteOpEvent;->reinit(JJLandroid/app/AppOpsManager$OpEventProxyInfo;Landroid/util/Pools$Pool;)V

    goto :goto_56

    .line 151
    :cond_45
    iget-object v15, v0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    new-instance v14, Landroid/app/AppOpsManager$NoteOpEvent;

    move-object v9, v14

    move-wide/from16 v10, p1

    move-wide/from16 v12, p3

    move-object v0, v14

    move-object v14, v4

    invoke-direct/range {v9 .. v14}, Landroid/app/AppOpsManager$NoteOpEvent;-><init>(JJLandroid/app/AppOpsManager$OpEventProxyInfo;)V

    invoke-virtual {v15, v2, v3, v0}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 153
    :goto_56
    return-void
.end method

.method public add(Lcom/android/server/appop/AttributedOp;)V
    .registers 7
    .param p1, "opToAdd"    # Lcom/android/server/appop/AttributedOp;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 587
    invoke-virtual {p1}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p1}, Lcom/android/server/appop/AttributedOp;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_57

    .line 589
    :cond_c
    invoke-virtual {p1}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 590
    iget-object v0, p1, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    goto :goto_17

    :cond_15
    iget-object v0, p1, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    .line 591
    .local v0, "ignoredEvents":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    :goto_17
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Ignoring "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " app-ops, running: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 592
    invoke-virtual {p1}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 591
    const-string v2, "AppOps"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 594
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .line 595
    .local v1, "numInProgressEvents":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_42
    if-ge v2, v1, :cond_57

    .line 596
    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 598
    .local v3, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    invoke-virtual {v3}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->finish()V

    .line 599
    iget-object v4, p0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v4, v4, Lcom/android/server/appop/AppOpsService;->mInProgressStartOpEventPool:Lcom/android/server/appop/AttributedOp$InProgressStartOpEventPool;

    invoke-virtual {v4, v3}, Landroid/util/Pools$SimplePool;->release(Ljava/lang/Object;)Z

    .line 595
    .end local v3    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    add-int/lit8 v2, v2, 0x1

    goto :goto_42

    .line 603
    .end local v0    # "ignoredEvents":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .end local v1    # "numInProgressEvents":I
    .end local v2    # "i":I
    :cond_57
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    iget-object v1, p1, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    invoke-direct {p0, v0, v1}, Lcom/android/server/appop/AttributedOp;->add(Landroid/util/LongSparseArray;Landroid/util/LongSparseArray;)Landroid/util/LongSparseArray;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    .line 604
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    iget-object v1, p1, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    invoke-direct {p0, v0, v1}, Lcom/android/server/appop/AttributedOp;->add(Landroid/util/LongSparseArray;Landroid/util/LongSparseArray;)Landroid/util/LongSparseArray;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    .line 605
    return-void
.end method

.method createAttributedOpEntryLocked()Landroid/app/AppOpsManager$AttributedOpEntry;
    .registers 19
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 652
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    invoke-direct {v0, v1}, Lcom/android/server/appop/AttributedOp;->deepClone(Landroid/util/LongSparseArray;)Landroid/util/LongSparseArray;

    move-result-object v1

    .line 655
    .local v1, "accessEvents":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Landroid/app/AppOpsManager$NoteOpEvent;>;"
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_5d

    .line 656
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 657
    .local v2, "now":J
    iget-object v4, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v4}, Landroid/util/ArrayMap;->size()I

    move-result v4

    .line 659
    .local v4, "numInProgressEvents":I
    if-nez v1, :cond_20

    .line 660
    new-instance v5, Landroid/util/LongSparseArray;

    invoke-direct {v5, v4}, Landroid/util/LongSparseArray;-><init>(I)V

    move-object v1, v5

    .line 663
    :cond_20
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_21
    if-ge v5, v4, :cond_5b

    .line 664
    iget-object v6, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v6, v5}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 666
    .local v6, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    invoke-virtual {v6}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getUidState()I

    move-result v7

    invoke-virtual {v6}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getFlags()I

    move-result v8

    invoke-static {v7, v8}, Landroid/app/AppOpsManager;->makeKey(II)J

    move-result-wide v7

    new-instance v15, Landroid/app/AppOpsManager$NoteOpEvent;

    .line 667
    invoke-virtual {v6}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getStartTime()J

    move-result-wide v10

    .line 668
    invoke-virtual {v6}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getStartElapsedTime()J

    move-result-wide v12

    sub-long v12, v2, v12

    move-wide/from16 v16, v2

    .end local v2    # "now":J
    .local v16, "now":J
    const-wide/16 v2, 0x0

    invoke-static {v12, v13, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v12

    .line 669
    invoke-virtual {v6}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getProxy()Landroid/app/AppOpsManager$OpEventProxyInfo;

    move-result-object v14

    move-object v9, v15

    invoke-direct/range {v9 .. v14}, Landroid/app/AppOpsManager$NoteOpEvent;-><init>(JJLandroid/app/AppOpsManager$OpEventProxyInfo;)V

    .line 666
    invoke-virtual {v1, v7, v8, v15}, Landroid/util/LongSparseArray;->append(JLjava/lang/Object;)V

    .line 663
    .end local v6    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    add-int/lit8 v5, v5, 0x1

    move-wide/from16 v2, v16

    goto :goto_21

    .end local v16    # "now":J
    .restart local v2    # "now":J
    :cond_5b
    move-wide/from16 v16, v2

    .line 673
    .end local v2    # "now":J
    .end local v4    # "numInProgressEvents":I
    .end local v5    # "i":I
    :cond_5d
    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    invoke-direct {v0, v2}, Lcom/android/server/appop/AttributedOp;->deepClone(Landroid/util/LongSparseArray;)Landroid/util/LongSparseArray;

    move-result-object v2

    .line 675
    .local v2, "rejectEvents":Landroid/util/LongSparseArray;, "Landroid/util/LongSparseArray<Landroid/app/AppOpsManager$NoteOpEvent;>;"
    new-instance v3, Landroid/app/AppOpsManager$AttributedOpEntry;

    iget-object v4, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v4, v4, Lcom/android/server/appop/AppOpsService$Op;->op:I

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v5

    invoke-direct {v3, v4, v5, v1, v2}, Landroid/app/AppOpsManager$AttributedOpEntry;-><init>(IZLandroid/util/LongSparseArray;Landroid/util/LongSparseArray;)V

    return-object v3
.end method

.method public createPaused(Landroid/os/IBinder;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIII)V
    .registers 24
    .param p1, "clientId"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "virtualDeviceId"    # I
    .param p3, "proxyUid"    # I
    .param p4, "proxyPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "proxyAttributionTag"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "proxyDeviceId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "uidState"    # I
    .param p8, "flags"    # I
    .param p9, "attributionFlags"    # I
    .param p10, "attributionChainId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 394
    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v12}, Lcom/android/server/appop/AttributedOp;->startedOrPaused(Landroid/os/IBinder;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIZZ)V

    .line 397
    return-void
.end method

.method public doForAllInProgressStartOpEvents(Ljava/util/function/Consumer;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;",
            ">;)V"
        }
    .end annotation

    .line 263
    .local p1, "action":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    invoke-virtual {p0}, Lcom/android/server/appop/AttributedOp;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 264
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    goto :goto_b

    :cond_9
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    .line 265
    .local v0, "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    :goto_b
    if-nez v0, :cond_e

    .line 266
    return-void

    .line 269
    :cond_e
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v1

    .line 270
    .local v1, "numStartedOps":I
    new-instance v2, Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 271
    .local v2, "keys":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Landroid/os/IBinder;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_1c
    if-ge v3, v1, :cond_2e

    .line 272
    invoke-virtual {v2, v3}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    invoke-interface {p1, v4}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 271
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_2e
    nop

    .line 274
    .end local v3    # "i":I
    return-void
.end method

.method public finished(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "clientId"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 282
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/appop/AttributedOp;->finished(Landroid/os/IBinder;Z)V

    .line 283
    return-void
.end method

.method hasAnyTime()Z
    .registers 2

    .line 629
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mAccessEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    if-gtz v0, :cond_19

    :cond_c
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    nop

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    .line 630
    invoke-virtual {v0}, Landroid/util/LongSparseArray;->size()I

    move-result v0

    if-lez v0, :cond_1b

    :cond_19
    const/4 v0, 0x1

    goto :goto_1c

    :cond_1b
    const/4 v0, 0x0

    .line 629
    :goto_1c
    return v0
.end method

.method public hasInProgressEvent(Ljava/util/function/Predicate;)Z
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Predicate<",
            "Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;",
            ">;)Z"
        }
    .end annotation

    .line 617
    .local p1, "predicate":Ljava/util/function/Predicate;, "Ljava/util/function/Predicate<Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    invoke-virtual {p0}, Lcom/android/server/appop/AttributedOp;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    goto :goto_b

    :cond_9
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    .line 618
    .local v0, "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    :goto_b
    const/4 v1, 0x0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_15

    :cond_14
    goto :goto_2f

    .line 621
    :cond_15
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_16
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v3

    if-ge v2, v3, :cond_2d

    .line 622
    invoke-virtual {v0, v2}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    invoke-interface {p1, v3}, Ljava/util/function/Predicate;->test(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2a

    .line 623
    const/4 v1, 0x1

    return v1

    .line 621
    :cond_2a
    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_2d
    nop

    .line 626
    .end local v2    # "i":I
    return v1

    .line 619
    :goto_2f
    return v1
.end method

.method public isPaused()Z
    .registers 2

    .line 612
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public isRunning()Z
    .registers 2

    .line 608
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method onClientDeath(Landroid/os/IBinder;)V
    .registers 6
    .param p1, "clientId"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 468
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    monitor-enter v0

    .line 469
    :try_start_3
    invoke-virtual {p0}, Lcom/android/server/appop/AttributedOp;->isPaused()Z

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual {p0}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v1

    if-nez v1, :cond_13

    .line 470
    monitor-exit v0

    return-void

    .line 481
    :catchall_11
    move-exception v1

    goto :goto_2f

    .line 473
    :cond_13
    invoke-virtual {p0}, Lcom/android/server/appop/AttributedOp;->isPaused()Z

    move-result v1

    if-eqz v1, :cond_1c

    .line 474
    iget-object v1, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    goto :goto_1e

    :cond_1c
    iget-object v1, p0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    :goto_1e
    nop

    .line 475
    .local v1, "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    invoke-virtual {v1, p1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 476
    .local v2, "deadEvent":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    if-eqz v2, :cond_2a

    .line 477
    const/4 v3, 0x1

    iput v3, v2, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    .line 480
    :cond_2a
    invoke-virtual {p0, p1}, Lcom/android/server/appop/AttributedOp;->finished(Landroid/os/IBinder;)V

    .line 481
    .end local v1    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .end local v2    # "deadEvent":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    monitor-exit v0

    .line 482
    return-void

    .line 481
    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_3 .. :try_end_30} :catchall_11

    throw v1
.end method

.method public onUidStateChanged(I)V
    .registers 33
    .param p1, "newState"    # I

    .line 490
    move-object/from16 v14, p0

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appop/AttributedOp;->isPaused()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v0

    if-nez v0, :cond_f

    .line 491
    return-void

    .line 494
    :cond_f
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v15

    .line 496
    .local v15, "isRunning":Z
    if-eqz v15, :cond_18

    iget-object v0, v14, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    goto :goto_1a

    :cond_18
    iget-object v0, v14, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    .line 498
    .local v0, "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    :goto_1a
    invoke-virtual {v0}, Landroid/util/ArrayMap;->size()I

    move-result v13

    .line 499
    .local v13, "numInProgressEvents":I
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Landroid/util/ArrayMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v12, v1

    .line 500
    .local v12, "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    const/4 v1, 0x0

    move-object v11, v0

    move v10, v1

    .end local v0    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .local v10, "i":I
    .local v11, "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    :goto_2b
    if-ge v10, v13, :cond_152

    .line 501
    invoke-interface {v12, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v9, v0

    check-cast v9, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 503
    .local v9, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    if-eqz v9, :cond_141

    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getUidState()I

    move-result v0

    move/from16 v8, p1

    if-eq v0, v8, :cond_141

    .line 504
    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionFlags()I

    move-result v25

    .line 505
    .local v25, "eventAttributionFlags":I
    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionChainId()I

    move-result v26

    .line 509
    .local v26, "eventAttributionChainId":I
    :try_start_4a
    iget v0, v9, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    .line 510
    .local v0, "numPreviousUnfinishedStarts":I
    const/4 v1, 0x1

    iput v1, v9, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    .line 511
    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getProxy()Landroid/app/AppOpsManager$OpEventProxyInfo;

    move-result-object v2

    move-object/from16 v16, v2

    .line 513
    .local v16, "proxy":Landroid/app/AppOpsManager$OpEventProxyInfo;
    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getClientId()Landroid/os/IBinder;

    move-result-object v2

    invoke-direct {v14, v2, v1}, Lcom/android/server/appop/AttributedOp;->finished(Landroid/os/IBinder;Z)V
    :try_end_5c
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_5c} :catch_10f

    .line 517
    if-eqz v16, :cond_b9

    .line 518
    :try_start_5e
    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getClientId()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getVirtualDeviceId()I

    move-result v3

    .line 519
    invoke-virtual/range {v16 .. v16}, Landroid/app/AppOpsManager$OpEventProxyInfo;->getUid()I

    move-result v4

    invoke-virtual/range {v16 .. v16}, Landroid/app/AppOpsManager$OpEventProxyInfo;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual/range {v16 .. v16}, Landroid/app/AppOpsManager$OpEventProxyInfo;->getAttributionTag()Ljava/lang/String;

    move-result-object v6

    .line 520
    invoke-virtual/range {v16 .. v16}, Landroid/app/AppOpsManager$OpEventProxyInfo;->getDeviceId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getFlags()I

    move-result v17

    .line 521
    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionFlags()I

    move-result v18

    invoke-virtual {v9}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionChainId()I

    move-result v19
    :try_end_82
    .catch Landroid/os/RemoteException; {:try_start_5e .. :try_end_82} :catch_a8

    .line 518
    const/16 v20, 0x1

    move-object/from16 v1, p0

    move/from16 v8, p1

    move-object/from16 v27, v9

    .end local v9    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .local v27, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    move/from16 v9, v17

    move/from16 v28, v10

    .end local v10    # "i":I
    .local v28, "i":I
    move/from16 v10, v18

    move-object/from16 v17, v11

    .end local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .local v17, "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    move/from16 v11, v19

    move-object/from16 v29, v12

    .end local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .local v29, "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    move/from16 v12, v20

    move/from16 v30, v13

    .end local v13    # "numInProgressEvents":I
    .local v30, "numInProgressEvents":I
    move v13, v15

    :try_start_9b
    invoke-direct/range {v1 .. v13}, Lcom/android/server/appop/AttributedOp;->startedOrPaused(Landroid/os/IBinder;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIZZ)V
    :try_end_9e
    .catch Landroid/os/RemoteException; {:try_start_9b .. :try_end_9e} :catch_9f

    goto :goto_e4

    .line 535
    .end local v0    # "numPreviousUnfinishedStarts":I
    .end local v16    # "proxy":Landroid/app/AppOpsManager$OpEventProxyInfo;
    :catch_9f
    move-exception v0

    move-object/from16 v11, v17

    move/from16 v2, v28

    move-object/from16 v1, v29

    goto/16 :goto_118

    .end local v17    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .end local v27    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .end local v28    # "i":I
    .end local v29    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v30    # "numInProgressEvents":I
    .restart local v9    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .restart local v10    # "i":I
    .restart local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v13    # "numInProgressEvents":I
    :catch_a8
    move-exception v0

    move-object/from16 v27, v9

    move/from16 v28, v10

    move-object/from16 v17, v11

    move-object/from16 v29, v12

    move/from16 v30, v13

    move/from16 v2, v28

    move-object/from16 v1, v29

    .end local v9    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .end local v10    # "i":I
    .end local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .end local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v13    # "numInProgressEvents":I
    .restart local v17    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v27    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .restart local v28    # "i":I
    .restart local v29    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v30    # "numInProgressEvents":I
    goto/16 :goto_118

    .line 524
    .end local v17    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .end local v27    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .end local v28    # "i":I
    .end local v29    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v30    # "numInProgressEvents":I
    .restart local v0    # "numPreviousUnfinishedStarts":I
    .restart local v9    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .restart local v10    # "i":I
    .restart local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v13    # "numInProgressEvents":I
    .restart local v16    # "proxy":Landroid/app/AppOpsManager$OpEventProxyInfo;
    :cond_b9
    move-object/from16 v27, v9

    move/from16 v28, v10

    move-object/from16 v17, v11

    move-object/from16 v29, v12

    move/from16 v30, v13

    .end local v9    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .end local v10    # "i":I
    .end local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .end local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v13    # "numInProgressEvents":I
    .restart local v17    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v27    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .restart local v28    # "i":I
    .restart local v29    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v30    # "numInProgressEvents":I
    :try_start_c3
    invoke-virtual/range {v27 .. v27}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getClientId()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual/range {v27 .. v27}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getVirtualDeviceId()I

    move-result v3

    .line 526
    invoke-virtual/range {v27 .. v27}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getFlags()I

    move-result v9

    invoke-virtual/range {v27 .. v27}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionFlags()I

    move-result v10

    .line 527
    invoke-virtual/range {v27 .. v27}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionChainId()I

    move-result v11

    .line 524
    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v12, 0x1

    move-object/from16 v1, p0

    move/from16 v8, p1

    move v13, v15

    invoke-direct/range {v1 .. v13}, Lcom/android/server/appop/AttributedOp;->startedOrPaused(Landroid/os/IBinder;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIZZ)V
    :try_end_e4
    .catch Landroid/os/RemoteException; {:try_start_c3 .. :try_end_e4} :catch_107

    .line 530
    :goto_e4
    if-eqz v15, :cond_e9

    :try_start_e6
    iget-object v1, v14, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;
    :try_end_e8
    .catch Landroid/os/RemoteException; {:try_start_e6 .. :try_end_e8} :catch_9f

    goto :goto_eb

    :cond_e9
    :try_start_e9
    iget-object v1, v14, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;
    :try_end_eb
    .catch Landroid/os/RemoteException; {:try_start_e9 .. :try_end_eb} :catch_107

    :goto_eb
    move-object v11, v1

    .line 531
    .end local v17    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    move/from16 v2, v28

    move-object/from16 v1, v29

    .end local v28    # "i":I
    .end local v29    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .local v1, "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .local v2, "i":I
    :try_start_f0
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 532
    .local v3, "newEvent":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    if-eqz v3, :cond_106

    .line 533
    iget v4, v3, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I

    add-int/lit8 v5, v0, -0x1

    add-int/2addr v4, v5

    iput v4, v3, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->mNumUnfinishedStarts:I
    :try_end_103
    .catch Landroid/os/RemoteException; {:try_start_f0 .. :try_end_103} :catch_104

    goto :goto_106

    .line 535
    .end local v0    # "numPreviousUnfinishedStarts":I
    .end local v3    # "newEvent":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .end local v16    # "proxy":Landroid/app/AppOpsManager$OpEventProxyInfo;
    :catch_104
    move-exception v0

    goto :goto_118

    .line 543
    :cond_106
    :goto_106
    goto :goto_14b

    .line 535
    .end local v1    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v2    # "i":I
    .end local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v17    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v28    # "i":I
    .restart local v29    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    :catch_107
    move-exception v0

    move/from16 v2, v28

    move-object/from16 v1, v29

    move-object/from16 v11, v17

    .end local v28    # "i":I
    .end local v29    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v1    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v2    # "i":I
    goto :goto_118

    .end local v1    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v2    # "i":I
    .end local v17    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .end local v27    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .end local v30    # "numInProgressEvents":I
    .restart local v9    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .restart local v10    # "i":I
    .restart local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v13    # "numInProgressEvents":I
    :catch_10f
    move-exception v0

    move-object/from16 v27, v9

    move v2, v10

    move-object/from16 v17, v11

    move-object v1, v12

    move/from16 v30, v13

    .end local v9    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .end local v10    # "i":I
    .end local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v13    # "numInProgressEvents":I
    .restart local v1    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v2    # "i":I
    .restart local v27    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .restart local v30    # "numInProgressEvents":I
    :goto_118
    nop

    .line 540
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v3, v14, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v4, v14, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v4, v4, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v5, v14, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v5, v5, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v6, v14, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v6, v6, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v7, v14, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    .line 541
    invoke-virtual/range {v27 .. v27}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getVirtualDeviceId()I

    move-result v21

    .line 540
    const/16 v22, 0x0

    move-object/from16 v16, v3

    move/from16 v17, v4

    move/from16 v18, v5

    move-object/from16 v19, v6

    move-object/from16 v20, v7

    move/from16 v23, v25

    move/from16 v24, v26

    invoke-virtual/range {v16 .. v24}, Lcom/android/server/appop/AppOpsService;->scheduleOpActiveChangedIfNeededLocked(IILjava/lang/String;Ljava/lang/String;IZII)V

    goto :goto_14b

    .line 503
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v1    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v2    # "i":I
    .end local v25    # "eventAttributionFlags":I
    .end local v26    # "eventAttributionChainId":I
    .end local v27    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .end local v30    # "numInProgressEvents":I
    .restart local v9    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .restart local v10    # "i":I
    .restart local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v13    # "numInProgressEvents":I
    :cond_141
    move-object/from16 v27, v9

    move v2, v10

    move-object/from16 v17, v11

    move-object v1, v12

    move/from16 v30, v13

    .line 500
    .end local v9    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .end local v10    # "i":I
    .end local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .end local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v13    # "numInProgressEvents":I
    .restart local v1    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v2    # "i":I
    .restart local v17    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v30    # "numInProgressEvents":I
    move-object/from16 v11, v17

    .end local v17    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    .restart local v11    # "events":Landroid/util/ArrayMap;, "Landroid/util/ArrayMap<Landroid/os/IBinder;Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;>;"
    :goto_14b
    add-int/lit8 v10, v2, 0x1

    move-object v12, v1

    move/from16 v13, v30

    .end local v2    # "i":I
    .restart local v10    # "i":I
    goto/16 :goto_2b

    .end local v1    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .end local v30    # "numInProgressEvents":I
    .restart local v12    # "binders":Ljava/util/List;, "Ljava/util/List<Landroid/os/IBinder;>;"
    .restart local v13    # "numInProgressEvents":I
    :cond_152
    nop

    .line 546
    .end local v10    # "i":I
    return-void
.end method

.method public pause()V
    .registers 15

    .line 403
    invoke-virtual {p0}, Lcom/android/server/appop/AttributedOp;->isRunning()Z

    move-result v0

    if-nez v0, :cond_7

    .line 404
    return-void

    .line 407
    :cond_7
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    const/4 v1, 0x1

    if-nez v0, :cond_13

    .line 408
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0, v1}, Landroid/util/ArrayMap;-><init>(I)V

    iput-object v0, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    .line 411
    :cond_13
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_14
    iget-object v2, p0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v0, v2, :cond_58

    .line 412
    iget-object v2, p0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v2, v0}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 413
    .local v2, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    iget-object v3, p0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getClientId()Landroid/os/IBinder;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 414
    invoke-virtual {v2}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getClientId()Landroid/os/IBinder;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {p0, v3, v4, v1}, Lcom/android/server/appop/AttributedOp;->finishOrPause(Landroid/os/IBinder;ZZ)V

    .line 416
    iget-object v5, p0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v3, p0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v6, v3, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v3, p0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v7, v3, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v3, p0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v8, v3, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v9, p0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    .line 417
    invoke-virtual {v2}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getVirtualDeviceId()I

    move-result v10

    .line 418
    invoke-virtual {v2}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionFlags()I

    move-result v12

    invoke-virtual {v2}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionChainId()I

    move-result v13

    .line 416
    const/4 v11, 0x0

    invoke-virtual/range {v5 .. v13}, Lcom/android/server/appop/AppOpsService;->scheduleOpActiveChangedIfNeededLocked(IILjava/lang/String;Ljava/lang/String;IZII)V

    .line 411
    .end local v2    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    add-int/lit8 v0, v0, 0x1

    goto :goto_14

    :cond_58
    nop

    .line 420
    .end local v0    # "i":I
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    .line 421
    return-void
.end method

.method public rejected(II)V
    .registers 11
    .param p1, "uidState"    # I
    .param p2, "flags"    # I

    .line 162
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1, p1, p2}, Lcom/android/server/appop/AttributedOp;->rejected(JII)V

    .line 164
    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v1, v0, Lcom/android/server/appop/AppOpsService;->mHistoricalRegistry:Lcom/android/server/appop/HistoricalRegistry;

    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v2, v0, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v3, v0, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v0, p0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v4, v0, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v5, p0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    move v6, p1

    move v7, p2

    invoke-virtual/range {v1 .. v7}, Lcom/android/server/appop/HistoricalRegistry;->incrementOpRejected(IILjava/lang/String;Ljava/lang/String;II)V

    .line 166
    return-void
.end method

.method public rejected(JII)V
    .registers 16
    .param p1, "noteTime"    # J
    .param p3, "uidState"    # I
    .param p4, "flags"    # I

    .line 178
    invoke-static {p3, p4}, Landroid/app/AppOpsManager;->makeKey(II)J

    move-result-wide v0

    .line 180
    .local v0, "key":J
    iget-object v2, p0, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    if-nez v2, :cond_10

    .line 181
    new-instance v2, Landroid/util/LongSparseArray;

    const/4 v3, 0x1

    invoke-direct {v2, v3}, Landroid/util/LongSparseArray;-><init>(I)V

    iput-object v2, p0, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    .line 185
    :cond_10
    iget-object v2, p0, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    invoke-virtual {v2, v0, v1}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AppOpsManager$NoteOpEvent;

    .line 186
    .local v2, "existingEvent":Landroid/app/AppOpsManager$NoteOpEvent;
    if-eqz v2, :cond_27

    .line 187
    iget-object v3, p0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v9, v3, Lcom/android/server/appop/AppOpsService;->mOpEventProxyInfoPool:Lcom/android/server/appop/AttributedOp$OpEventProxyInfoPool;

    const-wide/16 v6, -0x1

    const/4 v8, 0x0

    move-object v3, v2

    move-wide v4, p1

    invoke-virtual/range {v3 .. v9}, Landroid/app/AppOpsManager$NoteOpEvent;->reinit(JJLandroid/app/AppOpsManager$OpEventProxyInfo;Landroid/util/Pools$Pool;)V

    goto :goto_36

    .line 189
    :cond_27
    iget-object v3, p0, Lcom/android/server/appop/AttributedOp;->mRejectEvents:Landroid/util/LongSparseArray;

    new-instance v10, Landroid/app/AppOpsManager$NoteOpEvent;

    const-wide/16 v7, -0x1

    const/4 v9, 0x0

    move-object v4, v10

    move-wide v5, p1

    invoke-direct/range {v4 .. v9}, Landroid/app/AppOpsManager$NoteOpEvent;-><init>(JJLandroid/app/AppOpsManager$OpEventProxyInfo;)V

    invoke-virtual {v3, v0, v1, v10}, Landroid/util/LongSparseArray;->put(JLjava/lang/Object;)V

    .line 191
    :goto_36
    return-void
.end method

.method public resume()V
    .registers 39

    .line 428
    move-object/from16 v0, p0

    invoke-virtual/range {p0 .. p0}, Lcom/android/server/appop/AttributedOp;->isPaused()Z

    move-result v1

    if-nez v1, :cond_9

    .line 429
    return-void

    .line 432
    :cond_9
    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    if-nez v1, :cond_1a

    .line 433
    new-instance v1, Landroid/util/ArrayMap;

    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    invoke-direct {v1, v2}, Landroid/util/ArrayMap;-><init>(I)V

    iput-object v1, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    .line 435
    :cond_1a
    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v1

    nop

    if-nez v1, :cond_2d

    iget-object v1, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    .line 436
    invoke-virtual {v1}, Landroid/util/ArrayMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2d

    const/4 v1, 0x1

    goto :goto_2e

    :cond_2d
    const/4 v1, 0x0

    :goto_2e
    nop

    .line 438
    .local v1, "shouldSendActive":Z
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    .line 439
    .local v13, "startTime":J
    const/4 v2, 0x0

    move v15, v2

    .local v15, "i":I
    :goto_35
    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v2}, Landroid/util/ArrayMap;->size()I

    move-result v2

    if-ge v15, v2, :cond_e5

    .line 440
    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v2, v15}, Landroid/util/ArrayMap;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;

    .line 441
    .local v12, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->mInProgressEvents:Landroid/util/ArrayMap;

    invoke-virtual {v12}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getClientId()Landroid/os/IBinder;

    move-result-object v3

    invoke-virtual {v2, v3, v12}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 442
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    invoke-virtual {v12, v2, v3}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->setStartElapsedTime(J)V

    .line 443
    invoke-virtual {v12, v13, v14}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->setStartTime(J)V

    .line 444
    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v2, v2, Lcom/android/server/appop/AppOpsService;->mHistoricalRegistry:Lcom/android/server/appop/HistoricalRegistry;

    iget-object v3, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v3, v3, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v4, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v4, v4, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v5, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v5, v5, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v6, v0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    .line 445
    invoke-virtual {v12}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getUidState()I

    move-result v7

    invoke-virtual {v12}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getFlags()I

    move-result v8

    .line 446
    invoke-virtual {v12}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionFlags()I

    move-result v11

    invoke-virtual {v12}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionChainId()I

    move-result v16

    .line 444
    move-wide v9, v13

    move-object/from16 v17, v12

    .end local v12    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    .local v17, "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    move/from16 v12, v16

    invoke-virtual/range {v2 .. v12}, Lcom/android/server/appop/HistoricalRegistry;->incrementOpAccessedCount(IILjava/lang/String;Ljava/lang/String;IIJII)V

    .line 447
    if-eqz v1, :cond_b0

    .line 448
    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v3, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v3, v3, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v4, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v4, v4, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v5, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v5, v5, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v6, v0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    .line 449
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getVirtualDeviceId()I

    move-result v23

    .line 450
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionFlags()I

    move-result v25

    invoke-virtual/range {v17 .. v17}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionChainId()I

    move-result v26

    .line 448
    const/16 v24, 0x1

    move-object/from16 v18, v2

    move/from16 v19, v3

    move/from16 v20, v4

    move-object/from16 v21, v5

    move-object/from16 v22, v6

    invoke-virtual/range {v18 .. v26}, Lcom/android/server/appop/AppOpsService;->scheduleOpActiveChangedIfNeededLocked(IILjava/lang/String;Ljava/lang/String;IZII)V

    .line 454
    :cond_b0
    iget-object v2, v0, Lcom/android/server/appop/AttributedOp;->mAppOpsService:Lcom/android/server/appop/AppOpsService;

    iget-object v3, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v3, v3, Lcom/android/server/appop/AppOpsService$Op;->op:I

    iget-object v4, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget v4, v4, Lcom/android/server/appop/AppOpsService$Op;->uid:I

    iget-object v5, v0, Lcom/android/server/appop/AttributedOp;->parent:Lcom/android/server/appop/AppOpsService$Op;

    iget-object v5, v5, Lcom/android/server/appop/AppOpsService$Op;->packageName:Ljava/lang/String;

    iget-object v6, v0, Lcom/android/server/appop/AttributedOp;->tag:Ljava/lang/String;

    .line 455
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getVirtualDeviceId()I

    move-result v32

    invoke-virtual/range {v17 .. v17}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getFlags()I

    move-result v33

    .line 456
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionFlags()I

    move-result v36

    .line 457
    invoke-virtual/range {v17 .. v17}, Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;->getAttributionChainId()I

    move-result v37

    .line 454
    const/16 v34, 0x0

    const/16 v35, 0x2

    move-object/from16 v27, v2

    move/from16 v28, v3

    move/from16 v29, v4

    move-object/from16 v30, v5

    move-object/from16 v31, v6

    invoke-virtual/range {v27 .. v37}, Lcom/android/server/appop/AppOpsService;->scheduleOpStartedIfNeededLocked(IILjava/lang/String;Ljava/lang/String;IIIIII)V

    .line 439
    .end local v17    # "event":Lcom/android/server/appop/AttributedOp$InProgressStartOpEvent;
    add-int/lit8 v15, v15, 0x1

    goto/16 :goto_35

    :cond_e5
    nop

    .line 459
    .end local v15    # "i":I
    const/4 v2, 0x0

    iput-object v2, v0, Lcom/android/server/appop/AttributedOp;->mPausedInProgressEvents:Landroid/util/ArrayMap;

    .line 460
    return-void
.end method

.method public started(Landroid/os/IBinder;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIII)V
    .registers 24
    .param p1, "clientId"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "virtualDeviceId"    # I
    .param p3, "proxyUid"    # I
    .param p4, "proxyPackageName"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p5, "proxyAttributionTag"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p6, "proxyDeviceId"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p7, "uidState"    # I
    .param p8, "flags"    # I
    .param p9, "attributionFlags"    # I
    .param p10, "attributionChainId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 212
    const/4 v11, 0x0

    const/4 v12, 0x1

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p5

    move-object/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    invoke-direct/range {v0 .. v12}, Lcom/android/server/appop/AttributedOp;->startedOrPaused(Landroid/os/IBinder;IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIIZZ)V

    .line 215
    return-void
.end method
