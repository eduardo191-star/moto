.class Ljava/lang/Daemons$FinalizerWatchdogDaemon;
.super Ljava/lang/Daemons$Daemon;
.source "Daemons.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ljava/lang/Daemons;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FinalizerWatchdogDaemon"
.end annotation


# static fields
.field static final blacklist FINALIZER_DAEMON:I = 0x1

.field private static final greylist INSTANCE:Ljava/lang/Daemons$FinalizerWatchdogDaemon;
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation
.end field

.field static final blacklist RQ_DAEMON:I = 0x2

.field private static final blacklist TOLERATED_REFERENCE_QUEUE_TIMEOUTS:I = 0x5

.field private static final blacklist VH_ACTION:Ljava/lang/invoke/VarHandle;

.field private static final blacklist observedReferenceQueueTimeouts:Ljava/util/concurrent/atomic/AtomicInteger;


# instance fields
.field private blacklist activeWatchees:I

.field private blacklist finalizerTimeoutNs:J


# direct methods
.method static bridge synthetic blacklist -$$Nest$mmonitoringNeeded(Ljava/lang/Daemons$FinalizerWatchdogDaemon;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->monitoringNeeded(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$mmonitoringNotNeeded(Ljava/lang/Daemons$FinalizerWatchdogDaemon;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->monitoringNotNeeded(I)V

    return-void
.end method

.method static bridge synthetic blacklist -$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerWatchdogDaemon;
    .registers 1

    .line 0
    sget-object v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->INSTANCE:Ljava/lang/Daemons$FinalizerWatchdogDaemon;

    return-object v0
.end method

.method static constructor blacklist <clinit>()V
    .registers 4

    .line 430
    new-instance v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;

    invoke-direct {v0}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;-><init>()V

    sput-object v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->INSTANCE:Ljava/lang/Daemons$FinalizerWatchdogDaemon;

    .line 434
    :try_start_7
    const-class v0, Ljdk/internal/ref/CleanerImpl$PhantomCleanableRef;

    .line 436
    invoke-static {}, Ljava/lang/invoke/MethodHandles;->lookup()Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v1

    .line 435
    invoke-static {v0, v1}, Ljava/lang/invoke/MethodHandles;->privateLookupIn(Ljava/lang/Class;Ljava/lang/invoke/MethodHandles$Lookup;)Ljava/lang/invoke/MethodHandles$Lookup;

    move-result-object v0

    const-class v1, Ljdk/internal/ref/CleanerImpl$PhantomCleanableRef;

    const-string v2, "action"

    const-class v3, Ljava/lang/Runnable;

    .line 437
    invoke-virtual {v0, v1, v2, v3}, Ljava/lang/invoke/MethodHandles$Lookup;->findVarHandle(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/invoke/VarHandle;

    move-result-object v0

    sput-object v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->VH_ACTION:Ljava/lang/invoke/VarHandle;
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldException; {:try_start_7 .. :try_end_1d} :catch_27
    .catch Ljava/lang/IllegalAccessException; {:try_start_7 .. :try_end_1d} :catch_27

    .line 441
    nop

    .line 451
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    sput-object v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->observedReferenceQueueTimeouts:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void

    .line 439
    :catch_27
    move-exception v0

    .line 440
    .local v0, "e":Ljava/lang/ReflectiveOperationException;
    new-instance v1, Ljava/lang/AssertionError;

    const-string v2, "PhantomCleanableRef should have action field"

    invoke-direct {v1, v2, v0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method constructor greylist-max-o <init>()V
    .registers 3

    .line 454
    const-string v0, "FinalizerWatchdogDaemon"

    invoke-direct {p0, v0}, Ljava/lang/Daemons$Daemon;-><init>(Ljava/lang/String;)V

    .line 446
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->finalizerTimeoutNs:J

    .line 455
    return-void
.end method

.method private static blacklist finalizerTimeoutException(Ljava/lang/Object;)Ljava/util/concurrent/TimeoutException;
    .registers 6
    .param p0, "object"    # Ljava/lang/Object;

    .line 657
    if-nez p0, :cond_a

    .line 658
    new-instance v0, Ljava/util/concurrent/TimeoutException;

    const-string v1, "Unknown finalizer timed out"

    invoke-direct {v0, v1}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    return-object v0

    .line 660
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 662
    .local v0, "messageBuilder":Ljava/lang/StringBuilder;
    instance-of v1, p0, Ljava/lang/ref/Cleaner$Cleanable;

    if-eqz v1, :cond_26

    .line 663
    sget-object v1, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->VH_ACTION:Ljava/lang/invoke/VarHandle;

    invoke-polymorphic {v1, p0}, Ljava/lang/invoke/VarHandle;->get([Ljava/lang/Object;)Ljava/lang/Object;, (Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_36

    .line 665
    :cond_26
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".finalize()"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 668
    :goto_36
    const-string v1, " timed out after "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 669
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v1

    invoke-virtual {v1}, Ldalvik/system/VMRuntime;->getFinalizerTimeoutMs()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 670
    const-string v1, " seconds"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 671
    new-instance v1, Ljava/util/concurrent/TimeoutException;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    .line 673
    .local v1, "syntheticException":Ljava/util/concurrent/TimeoutException;
    invoke-static {}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerDaemon;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Daemons$Daemon;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/TimeoutException;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 674
    return-object v1
.end method

.method private static blacklist finalizingObjectAsString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2
    .param p0, "obj"    # Ljava/lang/Object;

    .line 678
    if-nez p0, :cond_5

    .line 679
    const-string v0, "unknown"

    return-object v0

    .line 681
    :cond_5
    instance-of v0, p0, Ljava/lang/ref/Cleaner$Cleanable;

    if-eqz v0, :cond_15

    .line 682
    sget-object v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->VH_ACTION:Ljava/lang/invoke/VarHandle;

    invoke-polymorphic {v0, p0}, Ljava/lang/invoke/VarHandle;->get([Ljava/lang/Object;)Ljava/lang/Object;, (Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 684
    :cond_15
    invoke-static {p0}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private declared-synchronized blacklist isActive(I)Z
    .registers 3
    .param p1, "whichDaemon"    # I

    monitor-enter p0

    .line 515
    :try_start_1
    iget v0, p0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->activeWatchees:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_b

    and-int/2addr v0, p1

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    monitor-exit p0

    return v0

    .end local p0    # "this":Ljava/lang/Daemons$FinalizerWatchdogDaemon;
    .end local p1    # "whichDaemon":I
    :catchall_b
    move-exception p1

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p1
.end method

.method private declared-synchronized blacklist monitoringNeeded(I)V
    .registers 4
    .param p1, "whichDaemon"    # I

    monitor-enter p0

    .line 506
    :try_start_1
    iget v0, p0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->activeWatchees:I

    .line 507
    .local v0, "oldWatchees":I
    iget v1, p0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->activeWatchees:I

    or-int/2addr v1, p1

    iput v1, p0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->activeWatchees:I

    .line 509
    if-nez v0, :cond_10

    .line 510
    invoke-virtual {p0}, Ljava/lang/Object;->notify()V
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_e

    goto :goto_10

    .line 505
    .end local v0    # "oldWatchees":I
    .end local p0    # "this":Ljava/lang/Daemons$FinalizerWatchdogDaemon;
    .end local p1    # "whichDaemon":I
    :catchall_e
    move-exception p1

    goto :goto_12

    .line 512
    .restart local v0    # "oldWatchees":I
    .restart local p1    # "whichDaemon":I
    :cond_10
    :goto_10
    monitor-exit p0

    return-void

    .line 505
    .end local v0    # "oldWatchees":I
    .end local p1    # "whichDaemon":I
    :goto_12
    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_e

    throw p1
.end method

.method private declared-synchronized blacklist monitoringNotNeeded(I)V
    .registers 4
    .param p1, "whichDaemon"    # I

    monitor-enter p0

    .line 499
    :try_start_1
    iget v0, p0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->activeWatchees:I

    not-int v1, p1

    and-int/2addr v0, v1

    iput v0, p0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->activeWatchees:I
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 500
    monitor-exit p0

    return-void

    .line 498
    .end local p0    # "this":Ljava/lang/Daemons$FinalizerWatchdogDaemon;
    .end local p1    # "whichDaemon":I
    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method private static blacklist refQueueTimeoutException(Ljava/lang/String;)Ljava/util/concurrent/TimeoutException;
    .registers 3
    .param p0, "target"    # Ljava/lang/String;

    .line 689
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ReferenceQueueDaemon timed out while targeting "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 690
    .local v0, "message":Ljava/lang/String;
    new-instance v1, Ljava/util/concurrent/TimeoutException;

    invoke-direct {v1, v0}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    return-object v1
.end method

.method private static blacklist safeToString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 3
    .param p0, "obj"    # Ljava/lang/Object;

    .line 555
    invoke-static {p0}, Llibcore/util/NativeAllocationRegistry;->isCleanerThunk(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 557
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 559
    :cond_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 560
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 559
    return-object v0
.end method

.method private blacklist sleepForNanos(J)Z
    .registers 15
    .param p1, "durationNanos"    # J

    .line 525
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    .line 527
    .local v0, "startNanos":J
    :goto_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    sub-long/2addr v2, v0

    .line 528
    .local v2, "elapsedNanos":J
    sub-long v4, p1, v2

    .line 529
    .local v4, "sleepNanos":J
    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-gtz v6, :cond_13

    .line 530
    const/4 v6, 0x1

    return v6

    .line 534
    :cond_13
    const-wide/32 v6, 0xf4240

    add-long v8, v4, v6

    const-wide/16 v10, 0x1

    sub-long/2addr v8, v10

    div-long/2addr v8, v6

    .line 536
    .local v8, "sleepMillis":J
    const/4 v6, 0x0

    :try_start_1d
    invoke-static {v8, v9}, Ljava/lang/Thread;->sleep(J)V
    :try_end_20
    .catch Ljava/lang/InterruptedException; {:try_start_1d .. :try_end_20} :catch_29
    .catch Ljava/lang/OutOfMemoryError; {:try_start_1d .. :try_end_20} :catch_21

    .line 545
    :goto_20
    goto :goto_33

    .line 541
    :catch_21
    move-exception v7

    .line 542
    .local v7, "ignored":Ljava/lang/OutOfMemoryError;
    invoke-virtual {p0}, Ljava/lang/Daemons$Daemon;->isRunning()Z

    move-result v10

    if-nez v10, :cond_33

    .line 543
    return v6

    .line 537
    .end local v7    # "ignored":Ljava/lang/OutOfMemoryError;
    :catch_29
    move-exception v7

    .line 538
    .local v7, "e":Ljava/lang/InterruptedException;
    invoke-virtual {p0}, Ljava/lang/Daemons$Daemon;->isRunning()Z

    move-result v10

    if-nez v10, :cond_31

    .line 539
    return v6

    .line 538
    :cond_31
    nop

    .end local v7    # "e":Ljava/lang/InterruptedException;
    goto :goto_20

    .line 546
    .end local v2    # "elapsedNanos":J
    .end local v4    # "sleepNanos":J
    .end local v8    # "sleepMillis":J
    :cond_33
    :goto_33
    goto :goto_4
.end method

.method private declared-synchronized greylist-max-o sleepUntilNeeded()Z
    .registers 3

    monitor-enter p0

    .line 481
    nop

    :goto_2
    :try_start_2
    iget v0, p0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->activeWatchees:I
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_b

    if-nez v0, :cond_13

    .line 483
    const/4 v0, 0x0

    :try_start_7
    invoke-virtual {p0}, Ljava/lang/Object;->wait()V
    :try_end_a
    .catch Ljava/lang/InterruptedException; {:try_start_7 .. :try_end_a} :catch_10
    .catch Ljava/lang/OutOfMemoryError; {:try_start_7 .. :try_end_a} :catch_d
    .catchall {:try_start_7 .. :try_end_a} :catchall_b

    .line 489
    goto :goto_2

    .line 480
    .end local p0    # "this":Ljava/lang/Daemons$FinalizerWatchdogDaemon;
    :catchall_b
    move-exception v0

    goto :goto_16

    .line 487
    :catch_d
    move-exception v1

    .line 488
    .local v1, "e":Ljava/lang/OutOfMemoryError;
    monitor-exit p0

    return v0

    .line 484
    .end local v1    # "e":Ljava/lang/OutOfMemoryError;
    .restart local p0    # "this":Ljava/lang/Daemons$FinalizerWatchdogDaemon;
    :catch_10
    move-exception v1

    .line 486
    .local v1, "e":Ljava/lang/InterruptedException;
    monitor-exit p0

    return v0

    .line 491
    .end local v1    # "e":Ljava/lang/InterruptedException;
    :cond_13
    monitor-exit p0

    const/4 v0, 0x1

    return v0

    .line 480
    .end local p0    # "this":Ljava/lang/Daemons$FinalizerWatchdogDaemon;
    :goto_16
    :try_start_16
    monitor-exit p0
    :try_end_17
    .catchall {:try_start_16 .. :try_end_17} :catchall_b

    throw v0
.end method

.method private static blacklist timedOut(Ljava/util/concurrent/TimeoutException;)V
    .registers 3
    .param p0, "exception"    # Ljava/util/concurrent/TimeoutException;

    .line 696
    :try_start_0
    invoke-static {}, Landroid/system/Os;->getpid()I

    move-result v0

    sget v1, Landroid/system/OsConstants;->SIGQUIT:I

    invoke-static {v0, v1}, Landroid/system/Os;->kill(II)V

    .line 698
    const-wide/16 v0, 0x1388

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_11
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_e} :catch_f

    .line 703
    :goto_e
    goto :goto_19

    .line 701
    :catch_f
    move-exception v0

    goto :goto_19

    .line 699
    :catch_11
    move-exception v0

    nop

    .line 700
    .local v0, "e":Ljava/lang/Exception;
    const-string v1, "failed to send SIGQUIT"

    invoke-static {v1, v0}, Ljava/lang/System;->logE(Ljava/lang/String;Ljava/lang/Throwable;)V

    .end local v0    # "e":Ljava/lang/Exception;
    goto :goto_e

    .line 716
    :goto_19
    invoke-static {}, Ljava/lang/Thread;->getUncaughtExceptionPreHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    if-nez v0, :cond_30

    .line 717
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    if-nez v0, :cond_30

    .line 719
    invoke-virtual {p0}, Ljava/util/concurrent/TimeoutException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Ljava/lang/System;->logE(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 720
    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/System;->exit(I)V

    .line 726
    :cond_30
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->dispatchUncaughtException(Ljava/lang/Throwable;)V

    .line 727
    return-void
.end method

.method private blacklist waitForProgress()Ljava/util/concurrent/TimeoutException;
    .registers 19

    .line 571
    move-object/from16 v0, p0

    iget-wide v1, v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->finalizerTimeoutNs:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-nez v1, :cond_1e

    .line 572
    nop

    .line 573
    invoke-static {}, Ldalvik/system/VMRuntime;->getRuntime()Ldalvik/system/VMRuntime;

    move-result-object v1

    invoke-virtual {v1}, Ldalvik/system/VMRuntime;->getFinalizerTimeoutMs()J

    move-result-wide v1

    const-wide/32 v3, 0xf4240

    mul-long/2addr v1, v3

    iput-wide v1, v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->finalizerTimeoutNs:J

    .line 575
    iget-wide v1, v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->finalizerTimeoutNs:J

    invoke-static {v1, v2}, Ljava/lang/Daemons;->-$$Nest$sfputMAX_FINALIZE_NANOS(J)V

    .line 580
    :cond_1e
    invoke-static {}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerDaemon;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$fgetprogressCounter(Ljava/lang/Daemons$FinalizerDaemon;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v1

    .line 581
    .local v1, "finalizerStartCount":I
    const/4 v2, 0x1

    invoke-direct {v0, v2}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->isActive(I)Z

    move-result v3

    .line 582
    .local v3, "monitorFinalizer":Z
    invoke-static {}, Ljava/lang/Daemons$ReferenceQueueDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$ReferenceQueueDaemon;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Daemons$ReferenceQueueDaemon;->-$$Nest$fgetprogressCounter(Ljava/lang/Daemons$ReferenceQueueDaemon;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v4

    .line 583
    .local v4, "refQueueStartCount":I
    const/4 v5, 0x2

    invoke-direct {v0, v5}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->isActive(I)Z

    move-result v6

    .line 585
    .local v6, "monitorRefQueue":Z
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 586
    .local v7, "startMillis":J
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v9

    .line 593
    .local v9, "startNanos":J
    const/4 v11, 0x5

    .line 594
    .local v11, "NUM_WAKEUPS":I
    const/4 v12, 0x1

    .local v12, "i":I
    :goto_4a
    const/4 v14, 0x5

    if-gt v12, v14, :cond_a5

    .line 595
    const/4 v15, 0x0

    iget-wide v13, v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->finalizerTimeoutNs:J

    const-wide/16 v16, 0x5

    div-long v13, v13, v16

    invoke-direct {v0, v13, v14}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->sleepForNanos(J)Z

    move-result v13

    if-nez v13, :cond_5b

    .line 597
    return-object v15

    .line 599
    :cond_5b
    if-eqz v3, :cond_74

    invoke-direct {v0, v2}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->isActive(I)Z

    move-result v13

    if-eqz v13, :cond_74

    invoke-static {}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerDaemon;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$fgetprogressCounter(Ljava/lang/Daemons$FinalizerDaemon;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v13

    .line 600
    invoke-virtual {v13}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v13

    if-ne v13, v1, :cond_74

    .line 602
    move/from16 v16, v3

    goto :goto_a0

    .line 604
    :cond_74
    if-eqz v6, :cond_8d

    invoke-direct {v0, v5}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->isActive(I)Z

    move-result v13

    if-eqz v13, :cond_8d

    invoke-static {}, Ljava/lang/Daemons$ReferenceQueueDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$ReferenceQueueDaemon;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Daemons$ReferenceQueueDaemon;->-$$Nest$fgetprogressCounter(Ljava/lang/Daemons$ReferenceQueueDaemon;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v13

    .line 605
    invoke-virtual {v13}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v13

    if-ne v13, v4, :cond_8d

    .line 607
    move/from16 v16, v3

    goto :goto_a0

    .line 611
    :cond_8d
    const/4 v13, 0x5

    if-ge v12, v13, :cond_9e

    .line 612
    iget-wide v13, v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->finalizerTimeoutNs:J

    div-long v13, v13, v16

    rsub-int/lit8 v2, v12, 0x5

    move/from16 v16, v3

    .end local v3    # "monitorFinalizer":Z
    .local v16, "monitorFinalizer":Z
    int-to-long v2, v2

    mul-long/2addr v13, v2

    invoke-direct {v0, v13, v14}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->sleepForNanos(J)Z

    .line 613
    return-object v15

    .line 611
    .end local v16    # "monitorFinalizer":Z
    .restart local v3    # "monitorFinalizer":Z
    :cond_9e
    move/from16 v16, v3

    .line 594
    .end local v3    # "monitorFinalizer":Z
    .restart local v16    # "monitorFinalizer":Z
    :goto_a0
    add-int/lit8 v12, v12, 0x1

    move/from16 v3, v16

    goto :goto_4a

    .end local v16    # "monitorFinalizer":Z
    .restart local v3    # "monitorFinalizer":Z
    :cond_a5
    move/from16 v16, v3

    const/4 v15, 0x0

    .line 618
    .end local v3    # "monitorFinalizer":Z
    .end local v12    # "i":I
    .restart local v16    # "monitorFinalizer":Z
    if-eqz v16, :cond_13b

    invoke-direct {v0, v2}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->isActive(I)Z

    move-result v2

    if-eqz v2, :cond_13b

    invoke-static {}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerDaemon;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$fgetprogressCounter(Ljava/lang/Daemons$FinalizerDaemon;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v2

    .line 619
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    if-ne v2, v1, :cond_13b

    .line 620
    invoke-static {}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerDaemon;

    move-result-object v2

    iget v2, v2, Ljava/lang/Daemons$FinalizerDaemon;->exceptionLoggingState:I

    sget v3, Ljava/lang/Daemons$FinalizerDaemon;->LOGGING:I

    if-ne v2, v3, :cond_d0

    .line 622
    invoke-static {}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerDaemon;

    move-result-object v2

    sget v3, Ljava/lang/Daemons$FinalizerDaemon;->TIMED_OUT:I

    iput v3, v2, Ljava/lang/Daemons$FinalizerDaemon;->exceptionLoggingState:I

    .line 628
    :cond_d0
    invoke-static {}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerDaemon;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$fgetfinalizingObject(Ljava/lang/Daemons$FinalizerDaemon;)Ljava/lang/Object;

    move-result-object v2

    .line 629
    .local v2, "finalizing":Ljava/lang/Object;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Was finalizing "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->finalizingObjectAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", now finalizing "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$FinalizerDaemon;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Daemons$FinalizerDaemon;->-$$Nest$fgetfinalizingObject(Ljava/lang/Daemons$FinalizerDaemon;)Ljava/lang/Object;

    move-result-object v5

    .line 631
    invoke-static {v5}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->finalizingObjectAsString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 629
    invoke-static {v3}, Ljava/lang/System;->logE(Ljava/lang/String;)V

    .line 633
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Total elapsed millis: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 634
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    sub-long/2addr v12, v7

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 633
    invoke-static {v3}, Ljava/lang/System;->logE(Ljava/lang/String;)V

    .line 635
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Total elapsed nanos: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v12

    sub-long/2addr v12, v9

    invoke-virtual {v3, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/System;->logE(Ljava/lang/String;)V

    .line 636
    invoke-static {v2}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->finalizerTimeoutException(Ljava/lang/Object;)Ljava/util/concurrent/TimeoutException;

    move-result-object v3

    return-object v3

    .line 638
    .end local v2    # "finalizing":Ljava/lang/Object;
    :cond_13b
    if-eqz v6, :cond_191

    invoke-direct {v0, v5}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->isActive(I)Z

    move-result v2

    if-eqz v2, :cond_191

    invoke-static {}, Ljava/lang/Daemons$ReferenceQueueDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$ReferenceQueueDaemon;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Daemons$ReferenceQueueDaemon;->-$$Nest$fgetprogressCounter(Ljava/lang/Daemons$ReferenceQueueDaemon;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v2

    .line 639
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    if-ne v2, v4, :cond_191

    .line 644
    invoke-static {}, Ljava/lang/Daemons$ReferenceQueueDaemon;->-$$Nest$sfgetINSTANCE()Ljava/lang/Daemons$ReferenceQueueDaemon;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Daemons$ReferenceQueueDaemon;->currentlyProcessing()Ljava/lang/Object;

    move-result-object v2

    .line 645
    .local v2, "current":Ljava/lang/Object;
    if-nez v2, :cond_15e

    const-string v3, "unknown"

    goto :goto_162

    :cond_15e
    invoke-static {v2}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->safeToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 646
    .local v3, "currentTarget":Ljava/lang/String;
    :goto_162
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "ReferenceQueueDaemon timed out while targeting "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ". Total nanos: "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 647
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v12

    sub-long/2addr v12, v9

    invoke-virtual {v5, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 646
    invoke-static {v5}, Ljava/lang/System;->logE(Ljava/lang/String;)V

    .line 648
    sget-object v5, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->observedReferenceQueueTimeouts:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v5

    const/4 v13, 0x5

    if-le v5, v13, :cond_191

    .line 650
    invoke-static {v3}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->refQueueTimeoutException(Ljava/lang/String;)Ljava/util/concurrent/TimeoutException;

    move-result-object v5

    return-object v5

    .line 653
    .end local v2    # "current":Ljava/lang/Object;
    .end local v3    # "currentTarget":Ljava/lang/String;
    :cond_191
    return-object v15
.end method


# virtual methods
.method blacklist resetTimeouts()V
    .registers 3

    .line 458
    sget-object v0, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->observedReferenceQueueTimeouts:Ljava/util/concurrent/atomic/AtomicInteger;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicInteger;->lazySet(I)V

    .line 459
    return-void
.end method

.method public greylist-max-o runInternal()V
    .registers 3

    .line 462
    nop

    :goto_1
    invoke-virtual {p0}, Ljava/lang/Daemons$Daemon;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 463
    invoke-direct {p0}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->sleepUntilNeeded()Z

    move-result v0

    if-nez v0, :cond_e

    .line 465
    goto :goto_1

    .line 467
    :cond_e
    invoke-direct {p0}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->waitForProgress()Ljava/util/concurrent/TimeoutException;

    move-result-object v0

    .line 468
    .local v0, "exception":Ljava/util/concurrent/TimeoutException;
    if-eqz v0, :cond_1e

    invoke-static {}, Ldalvik/system/VMDebug;->isDebuggerConnected()Z

    move-result v1

    if-nez v1, :cond_1e

    .line 469
    invoke-static {v0}, Ljava/lang/Daemons$FinalizerWatchdogDaemon;->timedOut(Ljava/util/concurrent/TimeoutException;)V

    .line 470
    goto :goto_1f

    .line 472
    .end local v0    # "exception":Ljava/util/concurrent/TimeoutException;
    :cond_1e
    goto :goto_1

    .line 473
    :cond_1f
    :goto_1f
    return-void
.end method
