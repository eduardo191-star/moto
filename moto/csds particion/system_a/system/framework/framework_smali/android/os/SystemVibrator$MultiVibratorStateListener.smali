.class public Landroid/os/SystemVibrator$MultiVibratorStateListener;
.super Ljava/lang/Object;
.source "SystemVibrator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/os/SystemVibrator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MultiVibratorStateListener"
.end annotation


# instance fields
.field private final blacklist mDelegate:Landroid/os/Vibrator$OnVibratorStateChangedListener;

.field private final blacklist mExecutor:Ljava/util/concurrent/Executor;

.field private blacklist mInitializedMask:I

.field private final blacklist mLock:Ljava/lang/Object;

.field private blacklist mVibratingMask:I

.field private final blacklist mVibratorListeners:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/os/SystemVibrator$SingleVibratorStateListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic blacklist $r8$lambda$K2An7Yb63Nm4Tfp2PtkYXTEgdnY(Landroid/os/SystemVibrator$MultiVibratorStateListener;IZ)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/os/SystemVibrator$MultiVibratorStateListener;->lambda$onVibrating$0(IZ)V

    return-void
.end method

.method public constructor blacklist <init>(Ljava/util/concurrent/Executor;Landroid/os/Vibrator$OnVibratorStateChangedListener;)V
    .registers 4
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "listener"    # Landroid/os/Vibrator$OnVibratorStateChangedListener;

    .line 299
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 285
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mLock:Ljava/lang/Object;

    .line 289
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratorListeners:Landroid/util/SparseArray;

    .line 300
    iput-object p1, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mExecutor:Ljava/util/concurrent/Executor;

    .line 301
    iput-object p2, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mDelegate:Landroid/os/Vibrator$OnVibratorStateChangedListener;

    .line 302
    return-void
.end method

.method private synthetic blacklist lambda$onVibrating$0(IZ)V
    .registers 14
    .param p1, "vibratorIdx"    # I
    .param p2, "vibrating"    # Z

    .line 353
    iget-object v0, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 355
    :try_start_3
    iget-object v1, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratorListeners:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/4 v2, 0x1

    shl-int v1, v2, v1

    sub-int/2addr v1, v2

    .line 358
    .local v1, "allInitializedMask":I
    iget v3, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratingMask:I

    const/4 v4, 0x0

    if-eqz v3, :cond_14

    move v3, v2

    goto :goto_15

    :cond_14
    move v3, v4

    .line 359
    .local v3, "previousIsAnyVibrating":Z
    :goto_15
    iget v5, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mInitializedMask:I

    if-ne v5, v1, :cond_1b

    move v5, v2

    goto :goto_1c

    :cond_1b
    move v5, v4

    .line 362
    .local v5, "previousAreAllInitialized":Z
    :goto_1c
    shl-int v6, v2, p1

    .line 363
    .local v6, "vibratorMask":I
    iget v7, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mInitializedMask:I

    or-int/2addr v7, v6

    iput v7, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mInitializedMask:I

    .line 366
    iget v7, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratingMask:I

    and-int/2addr v7, v6

    if-eqz v7, :cond_2a

    move v7, v2

    goto :goto_2b

    :cond_2a
    move v7, v4

    .line 367
    .local v7, "previousVibrating":Z
    :goto_2b
    if-eq v7, p2, :cond_32

    .line 368
    iget v8, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratingMask:I

    xor-int/2addr v8, v6

    iput v8, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratingMask:I

    .line 372
    :cond_32
    iget v8, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratingMask:I

    if-eqz v8, :cond_38

    move v8, v2

    goto :goto_39

    :cond_38
    move v8, v4

    .line 373
    .local v8, "isAnyVibrating":Z
    :goto_39
    iget v9, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mInitializedMask:I

    if-ne v9, v1, :cond_3f

    move v9, v2

    goto :goto_40

    :cond_3f
    move v9, v4

    .line 378
    .local v9, "areAllInitialized":Z
    :goto_40
    if-eq v3, v8, :cond_44

    move v10, v2

    goto :goto_45

    :cond_44
    move v10, v4

    .line 379
    .local v10, "isStateChanging":Z
    :goto_45
    if-eqz v9, :cond_4c

    if-eqz v5, :cond_4b

    if-eqz v10, :cond_4c

    :cond_4b
    goto :goto_4d

    :cond_4c
    move v2, v4

    :goto_4d
    move v1, v2

    .line 381
    .end local v3    # "previousIsAnyVibrating":Z
    .end local v5    # "previousAreAllInitialized":Z
    .end local v6    # "vibratorMask":I
    .end local v7    # "previousVibrating":Z
    .end local v9    # "areAllInitialized":Z
    .end local v10    # "isStateChanging":Z
    .local v1, "shouldNotifyStateChange":Z
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_57

    .line 383
    if-eqz v1, :cond_56

    .line 384
    iget-object v0, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mDelegate:Landroid/os/Vibrator$OnVibratorStateChangedListener;

    invoke-interface {v0, v8}, Landroid/os/Vibrator$OnVibratorStateChangedListener;->onVibratorStateChanged(Z)V

    .line 386
    :cond_56
    return-void

    .line 381
    .end local v1    # "shouldNotifyStateChange":Z
    .end local v8    # "isAnyVibrating":Z
    :catchall_57
    move-exception v1

    :try_start_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_57

    throw v1
.end method


# virtual methods
.method public blacklist hasRegisteredListeners()Z
    .registers 3

    .line 306
    iget-object v0, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 307
    :try_start_3
    iget-object v1, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratorListeners:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-lez v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    monitor-exit v0

    return v1

    .line 308
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method public blacklist onVibrating(IZ)V
    .registers 5
    .param p1, "vibratorIdx"    # I
    .param p2, "vibrating"    # Z

    .line 350
    iget-object v0, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v1, Landroid/os/SystemVibrator$MultiVibratorStateListener$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Landroid/os/SystemVibrator$MultiVibratorStateListener$$ExternalSyntheticLambda0;-><init>(Landroid/os/SystemVibrator$MultiVibratorStateListener;IZ)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 387
    return-void
.end method

.method public blacklist register(Landroid/os/VibratorManager;)V
    .registers 11
    .param p1, "vibratorManager"    # Landroid/os/VibratorManager;

    .line 313
    invoke-virtual {p1}, Landroid/os/VibratorManager;->getVibratorIds()[I

    move-result-object v0

    .line 314
    .local v0, "vibratorIds":[I
    iget-object v1, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 315
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_8
    :try_start_8
    array-length v3, v0

    if-ge v2, v3, :cond_33

    .line 316
    aget v3, v0, v2

    .line 317
    .local v3, "vibratorId":I
    new-instance v4, Landroid/os/SystemVibrator$SingleVibratorStateListener;

    invoke-direct {v4, p0, v2}, Landroid/os/SystemVibrator$SingleVibratorStateListener;-><init>(Landroid/os/SystemVibrator$MultiVibratorStateListener;I)V
    :try_end_12
    .catchall {:try_start_8 .. :try_end_12} :catchall_35

    .line 319
    .local v4, "listener":Landroid/os/SystemVibrator$SingleVibratorStateListener;
    :try_start_12
    invoke-virtual {p1, v3}, Landroid/os/VibratorManager;->getVibrator(I)Landroid/os/Vibrator;

    move-result-object v5

    iget-object v6, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mExecutor:Ljava/util/concurrent/Executor;

    invoke-virtual {v5, v6, v4}, Landroid/os/Vibrator;->addVibratorStateListener(Ljava/util/concurrent/Executor;Landroid/os/Vibrator$OnVibratorStateChangedListener;)V

    .line 321
    iget-object v5, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratorListeners:Landroid/util/SparseArray;

    invoke-virtual {v5, v3, v4}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V
    :try_end_20
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_20} :catch_24
    .catchall {:try_start_12 .. :try_end_20} :catchall_35

    .line 331
    nop

    .line 315
    .end local v3    # "vibratorId":I
    .end local v4    # "listener":Landroid/os/SystemVibrator$SingleVibratorStateListener;
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 322
    .restart local v3    # "vibratorId":I
    .restart local v4    # "listener":Landroid/os/SystemVibrator$SingleVibratorStateListener;
    :catch_24
    move-exception v5

    .line 324
    .local v5, "e":Ljava/lang/RuntimeException;
    :try_start_25
    invoke-virtual {p0, p1}, Landroid/os/SystemVibrator$MultiVibratorStateListener;->unregister(Landroid/os/VibratorManager;)V
    :try_end_28
    .catch Ljava/lang/RuntimeException; {:try_start_25 .. :try_end_28} :catch_29
    .catchall {:try_start_25 .. :try_end_28} :catchall_35

    .line 329
    goto :goto_31

    .line 325
    :catch_29
    move-exception v6

    .line 326
    .local v6, "e1":Ljava/lang/RuntimeException;
    :try_start_2a
    const-string v7, "Vibrator"

    const-string v8, "Failed to unregister listener while recovering from a failed register call"

    invoke-static {v7, v8, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 330
    .end local v6    # "e1":Ljava/lang/RuntimeException;
    :goto_31
    nop

    .end local v0    # "vibratorIds":[I
    .end local p0    # "this":Landroid/os/SystemVibrator$MultiVibratorStateListener;
    .end local p1    # "vibratorManager":Landroid/os/VibratorManager;
    throw v5

    .line 333
    .end local v2    # "i":I
    .end local v3    # "vibratorId":I
    .end local v4    # "listener":Landroid/os/SystemVibrator$SingleVibratorStateListener;
    .end local v5    # "e":Ljava/lang/RuntimeException;
    .restart local v0    # "vibratorIds":[I
    .restart local p0    # "this":Landroid/os/SystemVibrator$MultiVibratorStateListener;
    .restart local p1    # "vibratorManager":Landroid/os/VibratorManager;
    :cond_33
    monitor-exit v1

    .line 334
    return-void

    .line 333
    :catchall_35
    move-exception v2

    monitor-exit v1
    :try_end_37
    .catchall {:try_start_2a .. :try_end_37} :catchall_35

    throw v2
.end method

.method public blacklist unregister(Landroid/os/VibratorManager;)V
    .registers 7
    .param p1, "vibratorManager"    # Landroid/os/VibratorManager;

    .line 338
    iget-object v0, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 339
    :try_start_3
    iget-object v1, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratorListeners:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    .local v1, "i":I
    :goto_9
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_28

    .line 340
    iget-object v2, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratorListeners:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 341
    .local v2, "vibratorId":I
    iget-object v3, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratorListeners:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/SystemVibrator$SingleVibratorStateListener;

    .line 342
    .local v3, "listener":Landroid/os/SystemVibrator$SingleVibratorStateListener;
    invoke-virtual {p1, v2}, Landroid/os/VibratorManager;->getVibrator(I)Landroid/os/Vibrator;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/os/Vibrator;->removeVibratorStateListener(Landroid/os/Vibrator$OnVibratorStateChangedListener;)V

    .line 343
    iget-object v4, p0, Landroid/os/SystemVibrator$MultiVibratorStateListener;->mVibratorListeners:Landroid/util/SparseArray;

    invoke-virtual {v4, v1}, Landroid/util/SparseArray;->removeAt(I)V

    .line 344
    .end local v2    # "vibratorId":I
    .end local v3    # "listener":Landroid/os/SystemVibrator$SingleVibratorStateListener;
    goto :goto_9

    .line 345
    .end local v1    # "i":I
    :cond_28
    monitor-exit v0

    .line 346
    return-void

    .line 345
    :catchall_2a
    move-exception v1

    monitor-exit v0
    :try_end_2c
    .catchall {:try_start_3 .. :try_end_2c} :catchall_2a

    throw v1
.end method
