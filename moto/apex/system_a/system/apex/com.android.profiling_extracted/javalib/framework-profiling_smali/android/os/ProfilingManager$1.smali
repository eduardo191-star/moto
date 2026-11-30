.class Landroid/os/ProfilingManager$1;
.super Landroid/os/IProfilingResultCallback$Stub;
.source "ProfilingManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroid/os/ProfilingManager;->getOrCreateIProfilingServiceLocked(Z)Landroid/os/IProfilingService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic blacklist this$0:Landroid/os/ProfilingManager;


# direct methods
.method constructor blacklist <init>(Landroid/os/ProfilingManager;)V
    .registers 2
    .param p1, "this$0"    # Landroid/os/ProfilingManager;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 378
    iput-object p1, p0, Landroid/os/ProfilingManager$1;->this$0:Landroid/os/ProfilingManager;

    invoke-direct {p0}, Landroid/os/IProfilingResultCallback$Stub;-><init>()V

    return-void
.end method

.method static synthetic blacklist lambda$sendResult$0(Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;ZILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 9
    .param p0, "wrapper"    # Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;
    .param p1, "overrideStatusToError"    # Z
    .param p2, "status"    # I
    .param p3, "resultFile"    # Ljava/lang/String;
    .param p4, "tag"    # Ljava/lang/String;
    .param p5, "error"    # Ljava/lang/String;

    .line 429
    iget-object v0, p0, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;->mListener:Ljava/util/function/Consumer;

    new-instance v1, Landroid/os/ProfilingResult;

    .line 430
    if-eqz p1, :cond_9

    .line 431
    const/16 v2, 0x8

    goto :goto_a

    :cond_9
    move v2, p2

    :goto_a
    invoke-direct {v1, v2, p3, p4, p5}, Landroid/os/ProfilingResult;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 429
    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private blacklist tryToCleanupGeneratedFile(Landroid/os/ParcelFileDescriptor;Ljava/io/File;)V
    .registers 4
    .param p1, "fileDescriptor"    # Landroid/os/ParcelFileDescriptor;
    .param p2, "file"    # Ljava/io/File;

    .line 522
    if-eqz p1, :cond_7

    .line 524
    :try_start_2
    invoke-virtual {p1}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_5} :catch_6

    .line 528
    goto :goto_7

    .line 525
    :catch_6
    move-exception v0

    .line 531
    :cond_7
    :goto_7
    if-eqz p2, :cond_e

    .line 533
    :try_start_9
    invoke-virtual {p2}, Ljava/io/File;->delete()Z
    :try_end_c
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_c} :catch_d

    .line 537
    goto :goto_e

    .line 534
    :catch_d
    move-exception v0

    .line 539
    :cond_e
    :goto_e
    return-void
.end method


# virtual methods
.method public blacklist deleteFile(Ljava/lang/String;)V
    .registers 3
    .param p1, "filePathAndName"    # Ljava/lang/String;

    .line 547
    const/4 v0, 0x0

    :try_start_1
    new-array v0, v0, [Ljava/lang/String;

    invoke-static {p1, v0}, Ljava/nio/file/Path;->of(Ljava/lang/String;[Ljava/lang/String;)Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_a} :catch_b

    .line 550
    goto :goto_c

    .line 548
    :catch_b
    move-exception v0

    .line 551
    :goto_c
    return-void
.end method

.method public blacklist generateFile(Ljava/lang/String;Ljava/lang/String;JJ)V
    .registers 22
    .param p1, "filePathAbsolute"    # Ljava/lang/String;
    .param p2, "fileName"    # Ljava/lang/String;
    .param p3, "keyMostSigBits"    # J
    .param p5, "keyLeastSigBits"    # J

    .line 457
    move-object v1, p0

    move-object/from16 v2, p1

    iget-object v0, v1, Landroid/os/ProfilingManager$1;->this$0:Landroid/os/ProfilingManager;

    invoke-static {v0}, Landroid/os/ProfilingManager;->-$$Nest$fgetmLock(Landroid/os/ProfilingManager;)Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3

    .line 461
    :try_start_a
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v4, v0

    .line 462
    .local v4, "profilingDir":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_19

    .line 463
    invoke-virtual {v4}, Ljava/io/File;->mkdir()Z

    .line 467
    :cond_19
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_24} :catch_6c
    .catchall {:try_start_a .. :try_end_24} :catchall_68

    move-object/from16 v6, p2

    :try_start_26
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v5, v0

    .line 469
    .local v5, "profilingFile":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->createNewFile()Z

    .line 470
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v0
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_39} :catch_66
    .catchall {:try_start_26 .. :try_end_39} :catchall_71

    if-nez v0, :cond_3d

    .line 473
    :try_start_3b
    monitor-exit v3
    :try_end_3c
    .catchall {:try_start_3b .. :try_end_3c} :catchall_71

    return-void

    .line 478
    :cond_3d
    const/high16 v0, 0x30000000

    :try_start_3f
    invoke-static {v5, v0}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    move-object v13, v0

    .line 481
    .local v13, "pfd":Landroid/os/ParcelFileDescriptor;
    iget-object v0, v1, Landroid/os/ProfilingManager$1;->this$0:Landroid/os/ProfilingManager;

    .line 482
    const/4 v7, 0x0

    invoke-virtual {v0, v7}, Landroid/os/ProfilingManager;->getOrCreateIProfilingServiceLocked(Z)Landroid/os/IProfilingService;

    move-result-object v0

    move-object v14, v0

    .line 484
    .local v14, "service":Landroid/os/IProfilingService;
    if-nez v14, :cond_53

    .line 489
    invoke-direct {p0, v13, v5}, Landroid/os/ProfilingManager$1;->tryToCleanupGeneratedFile(Landroid/os/ParcelFileDescriptor;Ljava/io/File;)V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_3f .. :try_end_51} :catch_66
    .catchall {:try_start_3f .. :try_end_51} :catchall_71

    .line 490
    :try_start_51
    monitor-exit v3
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_71

    return-void

    .line 495
    :cond_53
    move-object v7, v14

    move-object v8, v13

    move-wide/from16 v9, p3

    move-wide/from16 v11, p5

    :try_start_59
    invoke-interface/range {v7 .. v12}, Landroid/os/IProfilingService;->receiveFileDescriptor(Landroid/os/ParcelFileDescriptor;JJ)V
    :try_end_5c
    .catch Landroid/os/RemoteException; {:try_start_59 .. :try_end_5c} :catch_5d
    .catch Ljava/lang/Exception; {:try_start_59 .. :try_end_5c} :catch_66
    .catchall {:try_start_59 .. :try_end_5c} :catchall_71

    .line 505
    goto :goto_63

    .line 497
    :catch_5d
    move-exception v0

    move-object v7, v0

    move-object v0, v7

    .line 504
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_60
    invoke-direct {p0, v13, v5}, Landroid/os/ProfilingManager$1;->tryToCleanupGeneratedFile(Landroid/os/ParcelFileDescriptor;Ljava/io/File;)V
    :try_end_63
    .catch Ljava/lang/Exception; {:try_start_60 .. :try_end_63} :catch_66
    .catchall {:try_start_60 .. :try_end_63} :catchall_71

    .line 510
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v4    # "profilingDir":Ljava/io/File;
    .end local v5    # "profilingFile":Ljava/io/File;
    .end local v13    # "pfd":Landroid/os/ParcelFileDescriptor;
    .end local v14    # "service":Landroid/os/IProfilingService;
    :goto_63
    nop

    .line 511
    :try_start_64
    monitor-exit v3

    .line 512
    return-void

    .line 506
    :catch_66
    move-exception v0

    goto :goto_6f

    .line 511
    :catchall_68
    move-exception v0

    move-object/from16 v6, p2

    goto :goto_72

    .line 506
    :catch_6c
    move-exception v0

    move-object/from16 v6, p2

    .line 509
    .local v0, "e":Ljava/lang/Exception;
    :goto_6f
    monitor-exit v3

    return-void

    .line 511
    .end local v0    # "e":Ljava/lang/Exception;
    :catchall_71
    move-exception v0

    :goto_72
    monitor-exit v3
    :try_end_73
    .catchall {:try_start_64 .. :try_end_73} :catchall_71

    throw v0
.end method

.method public blacklist sendResult(Ljava/lang/String;JJILjava/lang/String;Ljava/lang/String;)V
    .registers 28
    .param p1, "resultFile"    # Ljava/lang/String;
    .param p2, "keyMostSigBits"    # J
    .param p4, "keyLeastSigBits"    # J
    .param p6, "status"    # I
    .param p7, "tag"    # Ljava/lang/String;
    .param p8, "error"    # Ljava/lang/String;

    .line 388
    move-object/from16 v1, p0

    iget-object v0, v1, Landroid/os/ProfilingManager$1;->this$0:Landroid/os/ProfilingManager;

    invoke-static {v0}, Landroid/os/ProfilingManager;->-$$Nest$fgetmLock(Landroid/os/ProfilingManager;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    .line 389
    :try_start_9
    iget-object v0, v1, Landroid/os/ProfilingManager$1;->this$0:Landroid/os/ProfilingManager;

    iget-object v0, v0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 393
    iget-object v0, v1, Landroid/os/ProfilingManager$1;->this$0:Landroid/os/ProfilingManager;

    const/4 v3, 0x0

    iput-object v3, v0, Landroid/os/ProfilingManager;->mProfilingService:Landroid/os/IProfilingService;

    .line 394
    monitor-exit v2

    return-void

    .line 399
    :cond_1a
    if-nez p1, :cond_20

    if-nez p6, :cond_20

    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    :goto_21
    move v6, v0

    .line 402
    .local v6, "overrideStatusToError":Z
    new-instance v0, Ljava/util/UUID;
    :try_end_24
    .catchall {:try_start_9 .. :try_end_24} :catchall_87

    move-wide/from16 v11, p2

    move-wide/from16 v13, p4

    :try_start_28
    invoke-direct {v0, v11, v12, v13, v14}, Ljava/util/UUID;-><init>(JJ)V

    .line 403
    .local v0, "key":Ljava/util/UUID;
    const/4 v3, -0x1

    .line 404
    .local v3, "removeListenerPos":I
    const/4 v4, 0x0

    move v15, v4

    .local v15, "i":I
    :goto_2e
    iget-object v4, v1, Landroid/os/ProfilingManager$1;->this$0:Landroid/os/ProfilingManager;

    iget-object v4, v4, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, -0x1

    if-ge v15, v4, :cond_7a

    .line 405
    iget-object v4, v1, Landroid/os/ProfilingManager$1;->this$0:Landroid/os/ProfilingManager;

    iget-object v4, v4, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v4, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;

    move-object v10, v4

    .line 406
    .local v10, "wrapper":Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;
    iget-object v4, v10, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;->mKey:Ljava/util/UUID;

    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    .line 410
    if-ne v3, v5, :cond_57

    .line 411
    move v3, v15

    goto :goto_57

    .line 419
    :cond_50
    iget-object v4, v10, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;->mKey:Ljava/util/UUID;

    if-eqz v4, :cond_57

    .line 423
    move-object/from16 v16, v0

    goto :goto_75

    .line 429
    :cond_57
    :goto_57
    iget-object v9, v10, Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;->mExecutor:Ljava/util/concurrent/Executor;

    new-instance v8, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;

    move-object v4, v8

    move-object v5, v10

    move/from16 v7, p6

    move-object/from16 v16, v0

    move-object v0, v8

    .end local v0    # "key":Ljava/util/UUID;
    .local v16, "key":Ljava/util/UUID;
    move-object/from16 v8, p1

    move/from16 v17, v3

    move-object v3, v9

    .end local v3    # "removeListenerPos":I
    .local v17, "removeListenerPos":I
    move-object/from16 v9, p7

    move-object/from16 v18, v10

    .end local v10    # "wrapper":Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;
    .local v18, "wrapper":Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;
    move-object/from16 v10, p8

    invoke-direct/range {v4 .. v10}, Landroid/os/ProfilingManager$1$$ExternalSyntheticLambda0;-><init>(Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;ZILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {v3, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    move/from16 v3, v17

    .line 404
    .end local v17    # "removeListenerPos":I
    .end local v18    # "wrapper":Landroid/os/ProfilingManager$ProfilingRequestCallbackWrapper;
    .restart local v3    # "removeListenerPos":I
    :goto_75
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, v16

    goto :goto_2e

    .end local v16    # "key":Ljava/util/UUID;
    .restart local v0    # "key":Ljava/util/UUID;
    :cond_7a
    move-object/from16 v16, v0

    .line 437
    .end local v0    # "key":Ljava/util/UUID;
    .end local v15    # "i":I
    .restart local v16    # "key":Ljava/util/UUID;
    if-eq v3, v5, :cond_85

    .line 438
    iget-object v0, v1, Landroid/os/ProfilingManager$1;->this$0:Landroid/os/ProfilingManager;

    iget-object v0, v0, Landroid/os/ProfilingManager;->mCallbacks:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 440
    .end local v3    # "removeListenerPos":I
    .end local v6    # "overrideStatusToError":Z
    .end local v16    # "key":Ljava/util/UUID;
    :cond_85
    monitor-exit v2

    .line 441
    return-void

    .line 440
    :catchall_87
    move-exception v0

    move-wide/from16 v11, p2

    move-wide/from16 v13, p4

    :goto_8c
    monitor-exit v2
    :try_end_8d
    .catchall {:try_start_28 .. :try_end_8d} :catchall_8e

    throw v0

    :catchall_8e
    move-exception v0

    goto :goto_8c
.end method
