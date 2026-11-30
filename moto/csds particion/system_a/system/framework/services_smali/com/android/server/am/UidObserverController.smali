.class public Lcom/android/server/am/UidObserverController;
.super Ljava/lang/Object;
.source "UidObserverController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/am/UidObserverController$ChangeRecord;,
        Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    }
.end annotation


# static fields
.field private static final SLOW_UID_OBSERVER_THRESHOLD_MS:I = 0x14

.field private static final VALIDATE_UID_STATES:Z = true


# instance fields
.field private mActiveUidChanges:[Lcom/android/server/am/UidObserverController$ChangeRecord;

.field private final mAvailUidChanges:Ljava/util/ArrayList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/UidObserverController$ChangeRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mDispatchRunnable:Ljava/lang/Runnable;

.field private final mHandler:Landroid/os/Handler;

.field private final mLock:Ljava/lang/Object;

.field private final mPendingUidChanges:Ljava/util/ArrayList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/UidObserverController$ChangeRecord;",
            ">;"
        }
    .end annotation
.end field

.field private mUidChangeDispatchCount:I
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation
.end field

.field final mUidObservers:Landroid/os/RemoteCallbackList;
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/RemoteCallbackList<",
            "Landroid/app/IUidObserver;",
            ">;"
        }
    .end annotation
.end field

.field private final mValidateUids:Lcom/android/server/am/ActiveUids;


# direct methods
.method constructor <init>(Landroid/os/Handler;)V
    .registers 5
    .param p1, "handler"    # Landroid/os/Handler;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/UidObserverController;->mLock:Ljava/lang/Object;

    .line 60
    new-instance v0, Landroid/os/RemoteCallbackList;

    invoke-direct {v0}, Landroid/os/RemoteCallbackList;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/UidObserverController;->mPendingUidChanges:Ljava/util/ArrayList;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/am/UidObserverController;->mAvailUidChanges:Ljava/util/ArrayList;

    .line 68
    const/4 v0, 0x5

    new-array v0, v0, [Lcom/android/server/am/UidObserverController$ChangeRecord;

    iput-object v0, p0, Lcom/android/server/am/UidObserverController;->mActiveUidChanges:[Lcom/android/server/am/UidObserverController$ChangeRecord;

    .line 74
    new-instance v0, Lcom/android/server/am/UidObserverController$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/am/UidObserverController$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/am/UidObserverController;)V

    iput-object v0, p0, Lcom/android/server/am/UidObserverController;->mDispatchRunnable:Ljava/lang/Runnable;

    .line 83
    iput-object p1, p0, Lcom/android/server/am/UidObserverController;->mHandler:Landroid/os/Handler;

    .line 84
    new-instance v0, Lcom/android/server/am/ActiveUids;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/android/server/am/ActiveUids;-><init>(Lcom/android/server/am/ActivityManagerService;Z)V

    iput-object v0, p0, Lcom/android/server/am/UidObserverController;->mValidateUids:Lcom/android/server/am/ActiveUids;

    .line 85
    return-void
.end method

.method private dispatchUidsChangedForObserver(Landroid/app/IUidObserver;Lcom/android/server/am/UidObserverController$UidObserverRegistration;I)V
    .registers 25
    .param p1, "observer"    # Landroid/app/IUidObserver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "reg"    # Lcom/android/server/am/UidObserverController$UidObserverRegistration;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "changesSize"    # I

    .line 320
    move-object/from16 v7, p1

    move-object/from16 v8, p2

    const-string v0, ": "

    if-nez v7, :cond_9

    .line 321
    return-void

    .line 324
    :cond_9
    const/4 v1, 0x0

    move v9, v1

    .local v9, "j":I
    :goto_b
    move/from16 v10, p3

    if-ge v9, v10, :cond_23b

    .line 325
    move-object/from16 v11, p0

    :try_start_11
    iget-object v1, v11, Lcom/android/server/am/UidObserverController;->mActiveUidChanges:[Lcom/android/server/am/UidObserverController$ChangeRecord;

    aget-object v1, v1, v9

    move-object v12, v1

    .line 326
    .local v12, "item":Lcom/android/server/am/UidObserverController$ChangeRecord;
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    move-wide v13, v1

    .line 327
    .local v13, "start":J
    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->change:I

    move v15, v1

    .line 329
    .local v15, "change":I
    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v8, v1}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->isWatchingUid(I)Z

    move-result v1

    if-nez v1, :cond_2a

    .line 330
    move-object/from16 v20, v0

    goto/16 :goto_235

    .line 333
    :cond_2a
    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-static {v1}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v1

    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmUid(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v2

    invoke-static {v2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v2

    if-eq v1, v2, :cond_47

    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmCanInteractAcrossUsers(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)Z

    move-result v1

    if-nez v1, :cond_47

    .line 335
    move-object/from16 v20, v0

    goto/16 :goto_235

    .line 431
    .end local v9    # "j":I
    .end local v12    # "item":Lcom/android/server/am/UidObserverController$ChangeRecord;
    .end local v13    # "start":J
    .end local v15    # "change":I
    :catch_44
    move-exception v0

    goto/16 :goto_23e

    .line 337
    .restart local v9    # "j":I
    .restart local v12    # "item":Lcom/android/server/am/UidObserverController$ChangeRecord;
    .restart local v13    # "start":J
    .restart local v15    # "change":I
    :cond_47
    const/high16 v1, -0x80000000

    const/4 v6, 0x1

    if-ne v15, v1, :cond_57

    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v1

    and-int/2addr v1, v6

    if-nez v1, :cond_57

    .line 341
    move-object/from16 v20, v0

    goto/16 :goto_235

    .line 343
    :cond_57
    const/16 v4, 0x40

    if-ne v15, v4, :cond_66

    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v1
    :try_end_5f
    .catch Landroid/os/RemoteException; {:try_start_11 .. :try_end_5f} :catch_44

    and-int/2addr v1, v4

    if-nez v1, :cond_66

    .line 347
    move-object/from16 v20, v0

    goto/16 :goto_235

    .line 349
    :cond_66
    and-int/lit8 v1, v15, 0x2

    const-string v2, "UID active uid="

    if-eqz v1, :cond_98

    .line 350
    :try_start_6c
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v1

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_c3

    .line 351
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v1, :cond_90

    .line 352
    sget-object v1, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UID idle uid="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 354
    :cond_90
    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    iget-boolean v3, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->ephemeral:Z

    invoke-interface {v7, v1, v3}, Landroid/app/IUidObserver;->onUidIdle(IZ)V

    goto :goto_c3

    .line 356
    :cond_98
    and-int/lit8 v1, v15, 0x4

    if-eqz v1, :cond_c3

    .line 357
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v1

    and-int/lit8 v1, v1, 0x8

    if-eqz v1, :cond_c3

    .line 358
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v1, :cond_be

    .line 359
    sget-object v1, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 361
    :cond_be
    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-interface {v7, v1}, Landroid/app/IUidObserver;->onUidActive(I)V

    .line 364
    :cond_c3
    :goto_c3
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v1

    and-int/lit8 v1, v1, 0x10

    const/4 v3, 0x0

    if-eqz v1, :cond_115

    .line 365
    and-int/lit8 v1, v15, 0x8

    if-eqz v1, :cond_f2

    .line 366
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v1, :cond_ec

    .line 367
    sget-object v1, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "UID cached uid="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 369
    :cond_ec
    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-interface {v7, v1, v6}, Landroid/app/IUidObserver;->onUidCachedChanged(IZ)V

    goto :goto_115

    .line 370
    :cond_f2
    and-int/lit8 v1, v15, 0x10

    if-eqz v1, :cond_115

    .line 371
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v1, :cond_110

    .line 372
    sget-object v1, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 374
    :cond_110
    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-interface {v7, v1, v3}, Landroid/app/IUidObserver;->onUidCachedChanged(IZ)V

    .line 377
    :cond_115
    :goto_115
    and-int/lit8 v1, v15, 0x1

    const/16 v5, 0x14

    if-eqz v1, :cond_15f

    .line 378
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v1

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_146

    .line 379
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v1, :cond_13f

    .line 380
    sget-object v1, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UID gone uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    :cond_13f
    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    iget-boolean v2, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->ephemeral:Z

    invoke-interface {v7, v1, v2}, Landroid/app/IUidObserver;->onUidGone(IZ)V

    .line 384
    :cond_146
    iget-object v1, v8, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    if-eqz v1, :cond_158

    .line 385
    iget-object v1, v8, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    iget v2, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v1, v2}, Landroid/util/SparseIntArray;->delete(I)V

    move-object/from16 v20, v0

    move v0, v5

    move/from16 v18, v6

    goto/16 :goto_221

    .line 384
    :cond_158
    move-object/from16 v20, v0

    move v0, v5

    move/from16 v18, v6

    goto/16 :goto_221

    .line 388
    :cond_15f
    const/4 v1, 0x0

    .line 389
    .local v1, "doReport":Z
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v2

    and-int/2addr v2, v6

    if-eqz v2, :cond_19c

    .line 390
    const/4 v1, 0x1

    .line 391
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmCutpoint(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v2

    if-ltz v2, :cond_19c

    .line 392
    iget-object v2, v8, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    iget v3, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Landroid/util/SparseIntArray;->get(II)I

    move-result v2

    .line 394
    .local v2, "lastState":I
    if-eq v2, v4, :cond_194

    .line 395
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmCutpoint(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v3

    if-gt v2, v3, :cond_181

    move v3, v6

    goto :goto_182

    :cond_181
    const/4 v3, 0x0

    .line 396
    .local v3, "lastAboveCut":Z
    :goto_182
    iget v4, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->procState:I

    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmCutpoint(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v6

    if-gt v4, v6, :cond_18c

    const/4 v4, 0x1

    goto :goto_18d

    :cond_18c
    const/4 v4, 0x0

    .line 397
    .local v4, "newAboveCut":Z
    :goto_18d
    if-eq v3, v4, :cond_191

    const/4 v6, 0x1

    goto :goto_192

    :cond_191
    const/4 v6, 0x0

    :goto_192
    move v1, v6

    .line 398
    .end local v3    # "lastAboveCut":Z
    .end local v4    # "newAboveCut":Z
    goto :goto_19c

    .line 399
    :cond_194
    iget v3, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->procState:I

    if-eq v3, v5, :cond_19a

    const/4 v3, 0x1

    goto :goto_19b

    :cond_19a
    const/4 v3, 0x0

    :goto_19b
    move v1, v3

    .line 403
    .end local v2    # "lastState":I
    :cond_19c
    :goto_19c
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v2

    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_1af

    .line 404
    and-int/lit8 v2, v15, 0x20

    if-eqz v2, :cond_1aa

    const/4 v3, 0x1

    goto :goto_1ab

    :cond_1aa
    const/4 v3, 0x0

    :goto_1ab
    or-int/2addr v1, v3

    move/from16 v16, v1

    goto :goto_1b1

    .line 403
    :cond_1af
    move/from16 v16, v1

    .line 406
    .end local v1    # "doReport":Z
    .local v16, "doReport":Z
    :goto_1b1
    if-eqz v16, :cond_207

    .line 407
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v1, :cond_1df

    .line 408
    sget-object v1, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UID CHANGED uid="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->procState:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->capability:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 411
    :cond_1df
    iget-object v1, v8, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    if-eqz v1, :cond_1ec

    .line 412
    iget-object v1, v8, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mLastProcStates:Landroid/util/SparseIntArray;

    iget v2, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    iget v3, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->procState:I

    invoke-virtual {v1, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 414
    :cond_1ec
    iget v2, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    iget v3, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->procState:I

    iget-wide v5, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->procStateSeq:J

    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->capability:I

    move/from16 v19, v1

    move-object/from16 v1, p1

    move-object/from16 v20, v0

    const/16 v0, 0x14

    const/16 v17, 0x40

    move-wide v4, v5

    const/16 v18, 0x1

    move/from16 v6, v19

    invoke-interface/range {v1 .. v6}, Landroid/app/IUidObserver;->onUidStateChanged(IIJI)V

    goto :goto_20e

    .line 406
    :cond_207
    move-object/from16 v20, v0

    move v0, v5

    const/16 v17, 0x40

    const/16 v18, 0x1

    .line 418
    :goto_20e
    invoke-static/range {p2 .. p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmWhich(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)I

    move-result v1

    and-int/lit8 v1, v1, 0x40

    if-eqz v1, :cond_221

    and-int/lit8 v1, v15, 0x40

    if-eqz v1, :cond_221

    .line 420
    iget v1, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    iget v2, v12, Lcom/android/server/am/UidObserverController$ChangeRecord;->procAdj:I

    invoke-interface {v7, v1, v2}, Landroid/app/IUidObserver;->onUidProcAdjChanged(II)V

    .line 423
    .end local v16    # "doReport":Z
    :cond_221
    :goto_221
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, v13

    long-to-int v1, v1

    .line 424
    .local v1, "duration":I
    iget v2, v8, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mMaxDispatchTime:I

    if-ge v2, v1, :cond_22d

    .line 425
    iput v1, v8, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mMaxDispatchTime:I

    .line 427
    :cond_22d
    if-lt v1, v0, :cond_235

    .line 428
    iget v0, v8, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mSlowDispatchCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, v8, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mSlowDispatchCount:I
    :try_end_235
    .catch Landroid/os/RemoteException; {:try_start_6c .. :try_end_235} :catch_44

    .line 324
    .end local v1    # "duration":I
    .end local v12    # "item":Lcom/android/server/am/UidObserverController$ChangeRecord;
    .end local v13    # "start":J
    .end local v15    # "change":I
    :cond_235
    :goto_235
    add-int/lit8 v9, v9, 0x1

    move-object/from16 v0, v20

    goto/16 :goto_b

    :cond_23b
    move-object/from16 v11, p0

    .line 432
    .end local v9    # "j":I
    nop

    .line 433
    :goto_23e
    return-void
.end method

.method private getOrCreateChangeRecordLocked()Lcom/android/server/am/UidObserverController$ChangeRecord;
    .registers 6
    .annotation build Lcom/android/internal/annotations/GuardedBy;
        value = {
            "mLock"
        }
    .end annotation

    .line 242
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mAvailUidChanges:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 243
    .local v0, "size":I
    if-lez v0, :cond_2d

    .line 244
    iget-object v1, p0, Lcom/android/server/am/UidObserverController;->mAvailUidChanges:Ljava/util/ArrayList;

    add-int/lit8 v2, v0, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/am/UidObserverController$ChangeRecord;

    .line 245
    .local v1, "changeRecord":Lcom/android/server/am/UidObserverController$ChangeRecord;
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v2, :cond_4c

    .line 246
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Retrieving available item: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4c

    .line 249
    .end local v1    # "changeRecord":Lcom/android/server/am/UidObserverController$ChangeRecord;
    :cond_2d
    new-instance v1, Lcom/android/server/am/UidObserverController$ChangeRecord;

    invoke-direct {v1}, Lcom/android/server/am/UidObserverController$ChangeRecord;-><init>()V

    .line 250
    .restart local v1    # "changeRecord":Lcom/android/server/am/UidObserverController$ChangeRecord;
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v2, :cond_4c

    .line 251
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Allocating new item: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 254
    :cond_4c
    :goto_4c
    return-object v1
.end method

.method static mergeWithPendingChange(II)I
    .registers 4
    .param p0, "currentChange"    # I
    .param p1, "pendingChange"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 212
    and-int/lit8 v0, p0, 0x6

    if-nez v0, :cond_7

    .line 213
    and-int/lit8 v0, p1, 0x6

    or-int/2addr p0, v0

    .line 217
    :cond_7
    and-int/lit8 v0, p0, 0x18

    if-nez v0, :cond_e

    .line 218
    and-int/lit8 v0, p1, 0x18

    or-int/2addr p0, v0

    .line 224
    :cond_e
    and-int/lit8 v0, p0, 0x1

    if-eqz v0, :cond_14

    .line 225
    and-int/lit8 p0, p0, -0xd

    .line 227
    :cond_14
    and-int/lit8 v0, p1, 0x20

    if-eqz v0, :cond_1a

    .line 228
    or-int/lit8 p0, p0, 0x20

    .line 230
    :cond_1a
    const/high16 v0, -0x80000000

    and-int v1, p1, v0

    if-eqz v1, :cond_21

    .line 231
    or-int/2addr p0, v0

    .line 233
    :cond_21
    and-int/lit8 v0, p1, 0x40

    if-eqz v0, :cond_27

    .line 234
    or-int/lit8 p0, p0, 0x40

    .line 236
    :cond_27
    return p0
.end method


# virtual methods
.method final addUidToObserver(Landroid/os/IBinder;I)V
    .registers 6
    .param p1, "observerToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uid"    # I

    .line 109
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x50

    const/4 v2, 0x0

    invoke-static {v0, v1, p2, v2, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 111
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/am/UidObserverController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 112
    return-void
.end method

.method public final addUidToObserverImpl(Landroid/os/IBinder;I)V
    .registers 7
    .param p1, "observerToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uid"    # I

    .line 122
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 123
    .local v0, "i":I
    :goto_6
    add-int/lit8 v1, v0, -0x1

    .end local v0    # "i":I
    .local v1, "i":I
    if-lez v0, :cond_2b

    .line 124
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, v1}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;

    .line 125
    .local v0, "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    invoke-virtual {v0}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->getToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {v2, p1}, Landroid/os/IBinder;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 126
    invoke-virtual {v0, p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->addUid(I)V

    .line 127
    goto :goto_2b

    .line 130
    :cond_20
    if-nez v1, :cond_29

    .line 131
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    const-string v3, "Unable to find UidObserver by token"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 133
    .end local v0    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    :cond_29
    move v0, v1

    goto :goto_6

    .line 134
    :cond_2b
    :goto_2b
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 135
    return-void
.end method

.method dispatchUidsChanged()V
    .registers 11
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 260
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 261
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/UidObserverController;->mPendingUidChanges:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 262
    .local v1, "numUidChanges":I
    iget-object v2, p0, Lcom/android/server/am/UidObserverController;->mActiveUidChanges:[Lcom/android/server/am/UidObserverController$ChangeRecord;

    array-length v2, v2

    if-ge v2, v1, :cond_16

    .line 263
    new-array v2, v1, [Lcom/android/server/am/UidObserverController$ChangeRecord;

    iput-object v2, p0, Lcom/android/server/am/UidObserverController;->mActiveUidChanges:[Lcom/android/server/am/UidObserverController$ChangeRecord;

    goto :goto_16

    .line 276
    .end local v1    # "numUidChanges":I
    :catchall_13
    move-exception v1

    goto/16 :goto_102

    .line 265
    .restart local v1    # "numUidChanges":I
    :cond_16
    :goto_16
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_17
    const/4 v3, 0x0

    if-ge v2, v1, :cond_36

    .line 266
    iget-object v4, p0, Lcom/android/server/am/UidObserverController;->mPendingUidChanges:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/am/UidObserverController$ChangeRecord;

    .line 267
    .local v4, "changeRecord":Lcom/android/server/am/UidObserverController$ChangeRecord;
    iget-object v5, p0, Lcom/android/server/am/UidObserverController;->mActiveUidChanges:[Lcom/android/server/am/UidObserverController$ChangeRecord;

    invoke-direct {p0}, Lcom/android/server/am/UidObserverController;->getOrCreateChangeRecordLocked()Lcom/android/server/am/UidObserverController$ChangeRecord;

    move-result-object v6

    aput-object v6, v5, v2

    .line 268
    iget-object v5, p0, Lcom/android/server/am/UidObserverController;->mActiveUidChanges:[Lcom/android/server/am/UidObserverController$ChangeRecord;

    aget-object v5, v5, v2

    invoke-virtual {v4, v5}, Lcom/android/server/am/UidObserverController$ChangeRecord;->copyTo(Lcom/android/server/am/UidObserverController$ChangeRecord;)V

    .line 269
    iput-boolean v3, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->isPending:Z

    .line 265
    .end local v4    # "changeRecord":Lcom/android/server/am/UidObserverController$ChangeRecord;
    add-int/lit8 v2, v2, 0x1

    goto :goto_17

    :cond_36
    nop

    .line 271
    .end local v2    # "i":I
    iget-object v2, p0, Lcom/android/server/am/UidObserverController;->mPendingUidChanges:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 272
    sget-boolean v2, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v2, :cond_5b

    .line 273
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "*** Delivering "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " uid changes"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 275
    :cond_5b
    iget v2, p0, Lcom/android/server/am/UidObserverController;->mUidChangeDispatchCount:I

    add-int/2addr v2, v1

    iput v2, p0, Lcom/android/server/am/UidObserverController;->mUidChangeDispatchCount:I

    .line 276
    monitor-exit v0
    :try_end_61
    .catchall {:try_start_3 .. :try_end_61} :catchall_13

    .line 278
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 279
    .local v0, "i":I
    :goto_67
    add-int/lit8 v2, v0, -0x1

    .end local v0    # "i":I
    .restart local v2    # "i":I
    if-lez v0, :cond_80

    .line 280
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, v2}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v0

    check-cast v0, Landroid/app/IUidObserver;

    iget-object v4, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    .line 281
    invoke-virtual {v4, v2}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/am/UidObserverController$UidObserverRegistration;

    .line 280
    invoke-direct {p0, v0, v4, v1}, Lcom/android/server/am/UidObserverController;->dispatchUidsChangedForObserver(Landroid/app/IUidObserver;Lcom/android/server/am/UidObserverController$UidObserverRegistration;I)V

    move v0, v2

    goto :goto_67

    .line 283
    :cond_80
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 285
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v0

    if-lez v0, :cond_e6

    .line 286
    const/4 v0, 0x0

    .local v0, "j":I
    :goto_8e
    if-ge v0, v1, :cond_e6

    .line 287
    iget-object v4, p0, Lcom/android/server/am/UidObserverController;->mActiveUidChanges:[Lcom/android/server/am/UidObserverController$ChangeRecord;

    aget-object v4, v4, v0

    .line 288
    .local v4, "item":Lcom/android/server/am/UidObserverController$ChangeRecord;
    iget v5, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->change:I

    const/4 v6, 0x1

    and-int/2addr v5, v6

    if-eqz v5, :cond_a2

    .line 289
    iget-object v5, p0, Lcom/android/server/am/UidObserverController;->mValidateUids:Lcom/android/server/am/ActiveUids;

    iget v6, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v5, v6}, Lcom/android/server/am/ActiveUids;->remove(I)V

    goto :goto_e3

    .line 291
    :cond_a2
    iget-object v5, p0, Lcom/android/server/am/UidObserverController;->mValidateUids:Lcom/android/server/am/ActiveUids;

    iget v7, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v5, v7}, Lcom/android/server/am/ActiveUids;->get(I)Lcom/android/server/am/UidRecord;

    move-result-object v5

    .line 292
    .local v5, "validateUid":Lcom/android/server/am/UidRecord;
    if-nez v5, :cond_bc

    .line 293
    new-instance v7, Lcom/android/server/am/UidRecord;

    iget v8, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    const/4 v9, 0x0

    invoke-direct {v7, v8, v9}, Lcom/android/server/am/UidRecord;-><init>(ILcom/android/server/am/ActivityManagerService;)V

    move-object v5, v7

    .line 294
    iget-object v7, p0, Lcom/android/server/am/UidObserverController;->mValidateUids:Lcom/android/server/am/ActiveUids;

    iget v8, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    invoke-virtual {v7, v8, v5}, Lcom/android/server/am/ActiveUids;->put(ILcom/android/server/am/UidRecord;)V

    .line 296
    :cond_bc
    iget v7, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->change:I

    and-int/lit8 v7, v7, 0x2

    if-eqz v7, :cond_c6

    .line 297
    invoke-virtual {v5, v6}, Lcom/android/server/am/UidRecord;->setIdle(Z)V

    goto :goto_cf

    .line 298
    :cond_c6
    iget v6, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->change:I

    and-int/lit8 v6, v6, 0x4

    if-eqz v6, :cond_cf

    .line 299
    invoke-virtual {v5, v3}, Lcom/android/server/am/UidRecord;->setIdle(Z)V

    .line 301
    :cond_cf
    :goto_cf
    iget v6, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->procState:I

    invoke-virtual {v5, v6}, Lcom/android/server/am/UidRecord;->setSetProcState(I)V

    .line 302
    iget v6, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->procState:I

    invoke-virtual {v5, v6}, Lcom/android/server/am/UidRecord;->setCurProcState(I)V

    .line 303
    iget v6, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->capability:I

    invoke-virtual {v5, v6}, Lcom/android/server/am/UidRecord;->setSetCapability(I)V

    .line 304
    iget v6, v4, Lcom/android/server/am/UidObserverController$ChangeRecord;->capability:I

    invoke-virtual {v5, v6}, Lcom/android/server/am/UidRecord;->setCurCapability(I)V

    .line 286
    .end local v4    # "item":Lcom/android/server/am/UidObserverController$ChangeRecord;
    .end local v5    # "validateUid":Lcom/android/server/am/UidRecord;
    :goto_e3
    add-int/lit8 v0, v0, 0x1

    goto :goto_8e

    .line 309
    .end local v0    # "j":I
    :cond_e6
    iget-object v4, p0, Lcom/android/server/am/UidObserverController;->mLock:Ljava/lang/Object;

    monitor-enter v4

    .line 310
    const/4 v0, 0x0

    .restart local v0    # "j":I
    :goto_ea
    if-ge v0, v1, :cond_fd

    .line 311
    :try_start_ec
    iget-object v5, p0, Lcom/android/server/am/UidObserverController;->mActiveUidChanges:[Lcom/android/server/am/UidObserverController$ChangeRecord;

    aget-object v5, v5, v0

    .line 312
    .local v5, "changeRecord":Lcom/android/server/am/UidObserverController$ChangeRecord;
    iput-boolean v3, v5, Lcom/android/server/am/UidObserverController$ChangeRecord;->isPending:Z

    .line 313
    iget-object v6, p0, Lcom/android/server/am/UidObserverController;->mAvailUidChanges:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 310
    nop

    .end local v5    # "changeRecord":Lcom/android/server/am/UidObserverController$ChangeRecord;
    add-int/lit8 v0, v0, 0x1

    goto :goto_ea

    .line 315
    .end local v0    # "j":I
    :catchall_fb
    move-exception v0

    goto :goto_100

    .line 310
    .restart local v0    # "j":I
    :cond_fd
    nop

    .line 315
    .end local v0    # "j":I
    monitor-exit v4

    .line 316
    return-void

    .line 315
    :goto_100
    monitor-exit v4
    :try_end_101
    .catchall {:try_start_ec .. :try_end_101} :catchall_fb

    throw v0

    .line 276
    .end local v1    # "numUidChanges":I
    .end local v2    # "i":I
    :goto_102
    :try_start_102
    monitor-exit v0
    :try_end_103
    .catchall {:try_start_102 .. :try_end_103} :catchall_13

    throw v1
.end method

.method dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 9
    .param p1, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "dumpPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 440
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 441
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    .line 442
    .local v1, "count":I
    const/4 v2, 0x0

    .line 443
    .local v2, "printed":Z
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_b
    if-ge v3, v1, :cond_3a

    .line 444
    iget-object v4, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    .line 445
    invoke-virtual {v4, v3}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCookie(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/am/UidObserverController$UidObserverRegistration;

    .line 446
    .local v4, "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    if-eqz p2, :cond_21

    invoke-static {v4}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmPkg(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_37

    :cond_21
    goto :goto_24

    .line 473
    .end local v1    # "count":I
    .end local v2    # "printed":Z
    .end local v3    # "i":I
    .end local v4    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    :catchall_22
    move-exception v1

    goto :goto_94

    .line 447
    .restart local v1    # "count":I
    .restart local v2    # "printed":Z
    .restart local v3    # "i":I
    .restart local v4    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    :goto_24
    if-nez v2, :cond_2c

    .line 448
    const-string v5, "  mUidObservers:"

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 449
    const/4 v2, 0x1

    .line 451
    :cond_2c
    iget-object v5, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v5, v3}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Landroid/app/IUidObserver;

    invoke-virtual {v4, p1, v5}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->dump(Ljava/io/PrintWriter;Landroid/app/IUidObserver;)V

    .line 443
    .end local v4    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    :cond_37
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_3a
    nop

    .line 455
    .end local v3    # "i":I
    if-nez p2, :cond_92

    .line 456
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 457
    const-string v3, "  mUidChangeDispatchCount="

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 458
    iget v3, p0, Lcom/android/server/am/UidObserverController;->mUidChangeDispatchCount:I

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->print(I)V

    .line 459
    invoke-virtual {p1}, Ljava/io/PrintWriter;->println()V

    .line 460
    const-string v3, "  Slow UID dispatches:"

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 461
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_53
    if-ge v3, v1, :cond_92

    .line 462
    iget-object v4, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    .line 463
    invoke-virtual {v4, v3}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCookie(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/am/UidObserverController$UidObserverRegistration;

    .line 464
    .restart local v4    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    const-string v5, "    "

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 465
    iget-object v5, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v5, v3}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackItem(I)Landroid/os/IInterface;

    move-result-object v5

    check-cast v5, Landroid/app/IUidObserver;

    invoke-interface {v5}, Landroid/app/IUidObserver;->getClass()Ljava/lang/Class;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Class;->getTypeName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 466
    const-string v5, ": "

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 467
    iget v5, v4, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mSlowDispatchCount:I

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->print(I)V

    .line 468
    const-string v5, " / Max "

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 469
    iget v5, v4, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->mMaxDispatchTime:I

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->print(I)V

    .line 470
    const-string/jumbo v5, "ms"

    invoke-virtual {p1, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 461
    .end local v4    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    add-int/lit8 v3, v3, 0x1

    goto :goto_53

    .line 473
    .end local v1    # "count":I
    .end local v2    # "printed":Z
    .end local v3    # "i":I
    :cond_92
    monitor-exit v0

    .line 474
    return-void

    .line 473
    :goto_94
    monitor-exit v0
    :try_end_95
    .catchall {:try_start_3 .. :try_end_95} :catchall_22

    throw v1
.end method

.method dumpDebug(Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;)V
    .registers 9
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "dumpPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 477
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 478
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v1

    .line 479
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_a
    if-ge v2, v1, :cond_2e

    .line 480
    iget-object v3, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    .line 481
    invoke-virtual {v3, v2}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCookie(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/am/UidObserverController$UidObserverRegistration;

    .line 482
    .local v3, "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    if-eqz p2, :cond_20

    invoke-static {v3}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->-$$Nest$fgetmPkg(Lcom/android/server/am/UidObserverController$UidObserverRegistration;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2b

    :cond_20
    goto :goto_23

    .line 486
    .end local v1    # "count":I
    .end local v2    # "i":I
    .end local v3    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    :catchall_21
    move-exception v1

    goto :goto_31

    .line 483
    .restart local v1    # "count":I
    .restart local v2    # "i":I
    .restart local v3    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    :goto_23
    const-wide v4, 0x20b00000017L

    invoke-virtual {v3, p1, v4, v5}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->dumpDebug(Landroid/util/proto/ProtoOutputStream;J)V

    .line 479
    .end local v3    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    :cond_2b
    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :cond_2e
    nop

    .line 486
    .end local v1    # "count":I
    .end local v2    # "i":I
    monitor-exit v0

    .line 487
    return-void

    .line 486
    :goto_31
    monitor-exit v0
    :try_end_32
    .catchall {:try_start_3 .. :try_end_32} :catchall_21

    throw v1
.end method

.method dumpValidateUids(Ljava/io/PrintWriter;Ljava/lang/String;ILjava/lang/String;Z)Z
    .registers 12
    .param p1, "pw"    # Ljava/io/PrintWriter;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "dumpPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "dumpAppId"    # I
    .param p4, "header"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "needSep"    # Z

    .line 491
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mValidateUids:Lcom/android/server/am/ActiveUids;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-object v4, p4

    move v5, p5

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/am/ActiveUids;->dump(Ljava/io/PrintWriter;Ljava/lang/String;ILjava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method dumpValidateUidsProto(Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;IJ)V
    .registers 12
    .param p1, "proto"    # Landroid/util/proto/ProtoOutputStream;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "dumpPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p3, "dumpAppId"    # I
    .param p4, "fieldId"    # J

    .line 496
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mValidateUids:Lcom/android/server/am/ActiveUids;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move-wide v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/android/server/am/ActiveUids;->dumpProto(Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;IJ)V

    .line 497
    return-void
.end method

.method enqueueUidChange(Lcom/android/server/am/UidObserverController$ChangeRecord;IIIIJIZ)I
    .registers 13
    .param p1, "currentRecord"    # Lcom/android/server/am/UidObserverController$ChangeRecord;
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param
    .param p2, "uid"    # I
    .param p3, "change"    # I
    .param p4, "procState"    # I
    .param p5, "procAdj"    # I
    .param p6, "procStateSeq"    # J
    .param p8, "capability"    # I
    .param p9, "ephemeral"    # Z

    .line 168
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 169
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/UidObserverController;->mPendingUidChanges:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-nez v1, :cond_20

    .line 170
    sget-boolean v1, Lcom/android/server/am/ActivityManagerDebugConfig;->DEBUG_UID_OBSERVERS:Z

    if-eqz v1, :cond_19

    .line 171
    sget-object v1, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    const-string v2, "*** Enqueueing dispatch uid changed!"

    invoke-static {v1, v2}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19

    .line 194
    :catchall_17
    move-exception v1

    goto :goto_4e

    .line 173
    :cond_19
    :goto_19
    iget-object v1, p0, Lcom/android/server/am/UidObserverController;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Lcom/android/server/am/UidObserverController;->mDispatchRunnable:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 176
    :cond_20
    if-eqz p1, :cond_24

    .line 177
    move-object v1, p1

    goto :goto_28

    :cond_24
    invoke-direct {p0}, Lcom/android/server/am/UidObserverController;->getOrCreateChangeRecordLocked()Lcom/android/server/am/UidObserverController$ChangeRecord;

    move-result-object v1

    .line 178
    .local v1, "changeRecord":Lcom/android/server/am/UidObserverController$ChangeRecord;
    :goto_28
    iget-boolean v2, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->isPending:Z

    if-nez v2, :cond_35

    .line 179
    const/4 v2, 0x1

    iput-boolean v2, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->isPending:Z

    .line 180
    iget-object v2, p0, Lcom/android/server/am/UidObserverController;->mPendingUidChanges:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3c

    .line 182
    :cond_35
    iget v2, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->change:I

    invoke-static {p3, v2}, Lcom/android/server/am/UidObserverController;->mergeWithPendingChange(II)I

    move-result v2

    move p3, v2

    .line 185
    :goto_3c
    iput p2, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->uid:I

    .line 186
    iput p3, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->change:I

    .line 187
    iput p4, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->procState:I

    .line 188
    iput p5, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->procAdj:I

    .line 189
    iput-wide p6, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->procStateSeq:J

    .line 190
    iput p8, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->capability:I

    .line 191
    iput-boolean p9, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->ephemeral:Z

    .line 193
    iget v2, v1, Lcom/android/server/am/UidObserverController$ChangeRecord;->change:I

    monitor-exit v0

    return v2

    .line 194
    .end local v1    # "changeRecord":Lcom/android/server/am/UidObserverController$ChangeRecord;
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_17

    throw v1
.end method

.method getDispatchRunnableForTest()Ljava/lang/Runnable;
    .registers 2

    .line 206
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mDispatchRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method getPendingUidChangesForTest()Ljava/util/ArrayList;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/android/server/am/UidObserverController$ChangeRecord;",
            ">;"
        }
    .end annotation

    .line 198
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mPendingUidChanges:Ljava/util/ArrayList;

    return-object v0
.end method

.method getValidateUidRecord(I)Lcom/android/server/am/UidRecord;
    .registers 3
    .param p1, "uid"    # I

    .line 436
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mValidateUids:Lcom/android/server/am/ActiveUids;

    invoke-virtual {v0, p1}, Lcom/android/server/am/ActiveUids;->get(I)Lcom/android/server/am/UidRecord;

    move-result-object v0

    return-object v0
.end method

.method getValidateUidsForTest()Lcom/android/server/am/ActiveUids;
    .registers 2

    .line 202
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mValidateUids:Lcom/android/server/am/ActiveUids;

    return-object v0
.end method

.method register(Landroid/app/IUidObserver;IILjava/lang/String;I[I)Landroid/os/IBinder;
    .registers 22
    .param p1, "observer"    # Landroid/app/IUidObserver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "which"    # I
    .param p3, "cutpoint"    # I
    .param p4, "callingPackage"    # Ljava/lang/String;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p5, "callingUid"    # I
    .param p6, "uids"    # [I
        .annotation build Landroid/annotation/Nullable;
        .end annotation
    .end param

    .line 89
    move-object v1, p0

    new-instance v0, Landroid/os/Binder;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UidObserver-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v3, p4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "-"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Binder;-><init>(Ljava/lang/String;)V

    move-object v2, v0

    .line 92
    .local v2, "token":Landroid/os/IBinder;
    iget-object v12, v1, Lcom/android/server/am/UidObserverController;->mLock:Ljava/lang/Object;

    monitor-enter v12

    .line 93
    :try_start_2d
    iget-object v0, v1, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    new-instance v13, Lcom/android/server/am/UidObserverController$UidObserverRegistration;

    const-string v4, "android.permission.INTERACT_ACROSS_USERS_FULL"
    :try_end_33
    .catchall {:try_start_2d .. :try_end_33} :catchall_5c

    .line 95
    move/from16 v14, p5

    :try_start_35
    invoke-static {v4, v14}, Landroid/app/ActivityManager;->checkUidPermission(Ljava/lang/String;I)I

    move-result v4

    if-nez v4, :cond_3e

    const/4 v4, 0x1

    :goto_3c
    move v9, v4

    goto :goto_40

    :cond_3e
    const/4 v4, 0x0

    goto :goto_3c

    :goto_40
    move-object v4, v13

    move/from16 v5, p5

    move-object/from16 v6, p4

    move/from16 v7, p2

    move/from16 v8, p3

    move-object/from16 v10, p6

    move-object v11, v2

    invoke-direct/range {v4 .. v11}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;-><init>(ILjava/lang/String;IIZ[ILandroid/os/IBinder;)V
    :try_end_4f
    .catchall {:try_start_35 .. :try_end_4f} :catchall_58

    .line 93
    move-object/from16 v4, p1

    :try_start_51
    invoke-virtual {v0, v4, v13}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;Ljava/lang/Object;)Z

    .line 97
    monitor-exit v12

    .line 99
    return-object v2

    .line 97
    :catchall_56
    move-exception v0

    goto :goto_61

    :catchall_58
    move-exception v0

    move-object/from16 v4, p1

    goto :goto_61

    :catchall_5c
    move-exception v0

    move-object/from16 v4, p1

    move/from16 v14, p5

    :goto_61
    monitor-exit v12
    :try_end_62
    .catchall {:try_start_51 .. :try_end_62} :catchall_56

    throw v0
.end method

.method final removeUidFromObserver(Landroid/os/IBinder;I)V
    .registers 6
    .param p1, "observerToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uid"    # I

    .line 138
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mHandler:Landroid/os/Handler;

    const/16 v1, 0x51

    const/4 v2, 0x0

    invoke-static {v0, v1, p2, v2, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 140
    .local v0, "msg":Landroid/os/Message;
    iget-object v1, p0, Lcom/android/server/am/UidObserverController;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 141
    return-void
.end method

.method public final removeUidFromObserverImpl(Landroid/os/IBinder;I)V
    .registers 7
    .param p1, "observerToken"    # Landroid/os/IBinder;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "uid"    # I

    .line 151
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 152
    .local v0, "i":I
    :goto_6
    add-int/lit8 v1, v0, -0x1

    .end local v0    # "i":I
    .local v1, "i":I
    if-lez v0, :cond_2b

    .line 153
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, v1}, Landroid/os/RemoteCallbackList;->getBroadcastCookie(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/am/UidObserverController$UidObserverRegistration;

    .line 154
    .local v0, "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    invoke-virtual {v0}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->getToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-interface {v2, p1}, Landroid/os/IBinder;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_20

    .line 155
    invoke-virtual {v0, p2}, Lcom/android/server/am/UidObserverController$UidObserverRegistration;->removeUid(I)V

    .line 156
    goto :goto_2b

    .line 159
    :cond_20
    if-nez v1, :cond_29

    .line 160
    sget-object v2, Lcom/android/server/am/ActivityManagerService;->TAG_UID_OBSERVERS:Ljava/lang/String;

    const-string v3, "Unable to find UidObserver by token"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    .end local v0    # "reg":Lcom/android/server/am/UidObserverController$UidObserverRegistration;
    :cond_29
    move v0, v1

    goto :goto_6

    .line 163
    :cond_2b
    :goto_2b
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 164
    return-void
.end method

.method unregister(Landroid/app/IUidObserver;)V
    .registers 4
    .param p1, "observer"    # Landroid/app/IUidObserver;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 103
    iget-object v0, p0, Lcom/android/server/am/UidObserverController;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 104
    :try_start_3
    iget-object v1, p0, Lcom/android/server/am/UidObserverController;->mUidObservers:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    .line 105
    monitor-exit v0

    .line 106
    return-void

    .line 105
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method
