.class public abstract Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;
.super Ljava/lang/Object;
.source "AbstractResolvableFuture.java"

# interfaces
.implements Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;


# static fields
.field static final ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

.field static final GENERATE_CANCELLATION_CAUSES:Z

.field private static final NULL:Ljava/lang/Object;

.field private static final log:Ljava/util/logging/Logger;


# instance fields
.field volatile listeners:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

.field volatile value:Ljava/lang/Object;

.field volatile waiters:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    .line 63
    const-class v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    const-string v1, "guava.concurrent.generate_cancellation_cause"

    const-string v2, "false"

    .line 65
    invoke-static {v1, v2}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 64
    invoke-static {v1}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v1

    sput-boolean v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->GENERATE_CANCELLATION_CAUSES:Z

    .line 68
    const-class v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v1

    sput-object v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->log:Ljava/util/logging/Logger;

    .line 84
    :try_start_1c
    new-instance v2, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;

    const-class v1, Ljava/lang/Thread;

    const-string v3, "thread"

    .line 86
    invoke-static {v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v3

    const-string v1, "next"

    .line 87
    invoke-static {v0, v0, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v4

    const-class v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    const-string v5, "waiters"

    .line 88
    invoke-static {v1, v0, v5}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v5

    const-class v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    const-class v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    const-string v6, "listeners"

    .line 89
    invoke-static {v0, v1, v6}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v6

    const-class v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;

    const-class v1, Ljava/lang/Object;

    const-string v7, "value"

    .line 93
    invoke-static {v0, v1, v7}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v7

    invoke-direct/range {v2 .. v7}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;-><init>(Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;)V
    :try_end_4b
    .catchall {:try_start_1c .. :try_end_4b} :catchall_4d

    const/4 v0, 0x0

    goto :goto_53

    :catchall_4d
    move-exception v0

    .line 100
    new-instance v2, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SynchronizedHelper;

    invoke-direct {v2}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SynchronizedHelper;-><init>()V

    .line 103
    :goto_53
    sput-object v2, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    .line 108
    const-class v1, Ljava/util/concurrent/locks/LockSupport;

    if-eqz v0, :cond_62

    .line 113
    sget-object v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->log:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v3, "SafeAtomicHelper is broken!"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 216
    :cond_62
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->NULL:Ljava/lang/Object;

    return-void
.end method

.method protected constructor <init>()V
    .registers 1

    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private addDoneString(Ljava/lang/StringBuilder;)V
    .registers 5

    .line 1024
    const-string v0, "]"

    :try_start_2
    invoke-static {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->getUninterruptibly(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    move-result-object v1

    .line 1025
    const-string v2, "SUCCESS, result=["

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->userObjectToString(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_15
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_15} :catch_18
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_15} :catch_2c
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_15} :catch_16

    return-void

    :catch_16
    move-exception p0

    goto :goto_1a

    :catch_18
    move-exception p0

    goto :goto_32

    .line 1031
    :goto_1a
    const-string v0, "UNKNOWN, cause=["

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " thrown from get()]"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_41

    .line 1029
    :catch_2c
    const-string p0, "CANCELLED"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_41

    .line 1027
    :goto_32
    const-string v1, "FAILURE, cause=["

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/util/concurrent/ExecutionException;->getCause()Ljava/lang/Throwable;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_41
    return-void
.end method

.method private static cancellationExceptionWithCause(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/util/concurrent/CancellationException;
    .registers 3

    .line 1193
    new-instance v0, Ljava/util/concurrent/CancellationException;

    invoke-direct {v0, p0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 1194
    invoke-virtual {v0, p1}, Ljava/util/concurrent/CancellationException;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    return-object v0
.end method

.method static checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 1

    .line 1202
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object p0
.end method

.method private clearListeners(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;)Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;
    .registers 5

    .line 961
    :cond_0
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->listeners:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    .line 962
    sget-object v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    sget-object v2, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;->TOMBSTONE:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    invoke-virtual {v1, p0, v0, v2}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;->casListeners(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_c
    move-object p0, p1

    move-object p1, v0

    if-eqz p1, :cond_15

    .line 966
    iget-object v0, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;->next:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    .line 967
    iput-object p0, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;->next:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    goto :goto_c

    :cond_15
    return-object p0
.end method

.method static complete(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;)V
    .registers 3

    .line 872
    invoke-direct {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->releaseWaiters()V

    .line 878
    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->afterDone()V

    const/4 v0, 0x0

    .line 880
    invoke-direct {p0, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->clearListeners(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;)Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    move-result-object p0

    :goto_b
    if-eqz p0, :cond_18

    .line 884
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;->next:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    .line 885
    iget-object v1, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;->task:Ljava/lang/Runnable;

    .line 903
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;->executor:Ljava/util/concurrent/Executor;

    invoke-static {v1, p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->executeListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    move-object p0, v0

    goto :goto_b

    :cond_18
    return-void
.end method

.method private static executeListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 7

    .line 1054
    :try_start_0
    invoke-interface {p1, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    .line 1059
    sget-object v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->log:Ljava/util/logging/Logger;

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "RuntimeException while executing runnable "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, " with executor "

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, v2, p0, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

.method private getDoneValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 512
    instance-of p0, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    if-nez p0, :cond_19

    .line 516
    instance-of p0, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Failure;

    if-nez p0, :cond_f

    .line 518
    sget-object p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->NULL:Ljava/lang/Object;

    if-ne p1, p0, :cond_e

    const/4 p0, 0x0

    return-object p0

    :cond_e
    return-object p1

    .line 517
    :cond_f
    new-instance p0, Ljava/util/concurrent/ExecutionException;

    check-cast p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Failure;

    iget-object p1, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Failure;->exception:Ljava/lang/Throwable;

    invoke-direct {p0, p1}, Ljava/util/concurrent/ExecutionException;-><init>(Ljava/lang/Throwable;)V

    throw p0

    .line 513
    :cond_19
    check-cast p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    iget-object p0, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;->cause:Ljava/lang/Throwable;

    const-string p1, "Task was cancelled."

    invoke-static {p1, p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->cancellationExceptionWithCause(Ljava/lang/String;Ljava/lang/Throwable;)Ljava/util/concurrent/CancellationException;

    move-result-object p0

    throw p0
.end method

.method static getUninterruptibly(Ljava/util/concurrent/Future;)Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    .line 854
    :goto_1
    :try_start_1
    invoke-interface {p0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object p0
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_5} :catch_1a
    .catchall {:try_start_1 .. :try_end_5} :catchall_f

    if-eqz v0, :cond_e

    .line 861
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_e
    return-object p0

    :catchall_f
    move-exception p0

    if-eqz v0, :cond_19

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 863
    :cond_19
    throw p0

    :catch_1a
    const/4 v0, 0x1

    goto :goto_1
.end method

.method private releaseWaiters()V
    .registers 4

    .line 940
    :cond_0
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->waiters:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    .line 941
    sget-object v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    sget-object v2, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->TOMBSTONE:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    invoke-virtual {v1, p0, v0, v2}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;->casWaiters(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_c
    if-eqz v0, :cond_14

    .line 944
    invoke-virtual {v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->unpark()V

    .line 943
    iget-object v0, v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->next:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    goto :goto_c

    :cond_14
    return-void
.end method

.method private removeWaiter(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)V
    .registers 6

    const/4 v0, 0x0

    .line 170
    iput-object v0, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->thread:Ljava/lang/Thread;

    .line 174
    :goto_3
    iget-object p1, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->waiters:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    .line 175
    sget-object v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->TOMBSTONE:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    if-ne p1, v1, :cond_a

    goto :goto_29

    :cond_a
    move-object v1, v0

    :goto_b
    if-eqz p1, :cond_29

    .line 180
    iget-object v2, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->next:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    .line 181
    iget-object v3, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->thread:Ljava/lang/Thread;

    if-eqz v3, :cond_15

    move-object v1, p1

    goto :goto_27

    :cond_15
    if-eqz v1, :cond_1e

    .line 184
    iput-object v2, v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->next:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    .line 185
    iget-object p1, v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->thread:Ljava/lang/Thread;

    if-nez p1, :cond_27

    goto :goto_3

    .line 189
    :cond_1e
    sget-object v3, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    invoke-virtual {v3, p0, p1, v2}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;->casWaiters(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)Z

    move-result p1

    if-nez p1, :cond_27

    goto :goto_3

    :cond_27
    :goto_27
    move-object p1, v2

    goto :goto_b

    :cond_29
    :goto_29
    return-void
.end method

.method private userObjectToString(Ljava/lang/Object;)Ljava/lang/String;
    .registers 2

    if-ne p1, p0, :cond_5

    .line 1043
    const-string p0, "this future"

    return-object p0

    .line 1045
    :cond_5
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    .registers 6

    .line 652
    invoke-static {p1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 653
    invoke-static {p2}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 654
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->listeners:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    .line 655
    sget-object v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;->TOMBSTONE:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    if-eq v0, v1, :cond_22

    .line 656
    new-instance v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    invoke-direct {v1, p1, p2}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;-><init>(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 658
    :cond_11
    iput-object v0, v1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;->next:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    .line 659
    sget-object v2, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    invoke-virtual {v2, p0, v0, v1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;->casListeners(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;)Z

    move-result v0

    if-eqz v0, :cond_1c

    return-void

    .line 662
    :cond_1c
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->listeners:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    .line 663
    sget-object v2, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;->TOMBSTONE:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    if-ne v0, v2, :cond_11

    .line 667
    :cond_22
    invoke-static {p1, p2}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->executeListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method protected afterDone()V
    .registers 1

    .line 0
    return-void
.end method

.method public final cancel(Z)Z
    .registers 8

    .line 554
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_8

    move v3, v1

    goto :goto_9

    :cond_8
    move v3, v2

    :goto_9
    if-eqz v3, :cond_34

    .line 560
    sget-boolean v3, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->GENERATE_CANCELLATION_CAUSES:Z

    if-eqz v3, :cond_1c

    .line 561
    new-instance v3, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    new-instance v4, Ljava/util/concurrent/CancellationException;

    const-string v5, "Future.cancel() was called."

    invoke-direct {v4, v5}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, p1, v4}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;-><init>(ZLjava/lang/Throwable;)V

    goto :goto_23

    :cond_1c
    if-eqz p1, :cond_21

    .line 565
    sget-object v3, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;->CAUSELESS_INTERRUPTED:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    goto :goto_23

    .line 566
    :cond_21
    sget-object v3, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;->CAUSELESS_CANCELLED:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    .line 569
    :goto_23
    sget-object v4, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    invoke-virtual {v4, p0, v0, v3}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;->casValue(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    if-eqz p1, :cond_30

    .line 574
    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->interruptTask()V

    .line 576
    :cond_30
    invoke-static {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->complete(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;)V

    return v1

    :cond_34
    return v2
.end method

.method public final get()Ljava/lang/Object;
    .registers 6

    .line 469
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_59

    .line 472
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_e

    move v3, v2

    goto :goto_f

    :cond_e
    move v3, v1

    :goto_f
    if-eqz v3, :cond_16

    .line 474
    invoke-direct {p0, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->getDoneValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 476
    :cond_16
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->waiters:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    .line 477
    sget-object v3, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->TOMBSTONE:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    if-eq v0, v3, :cond_52

    .line 478
    new-instance v3, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    invoke-direct {v3}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;-><init>()V

    .line 480
    :cond_21
    invoke-virtual {v3, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->setNext(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)V

    .line 481
    sget-object v4, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    invoke-virtual {v4, p0, v0, v3}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;->casWaiters(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)Z

    move-result v0

    if-eqz v0, :cond_4c

    .line 484
    :cond_2c
    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->park(Ljava/lang/Object;)V

    .line 487
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v0

    if-nez v0, :cond_43

    .line 494
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    if-eqz v0, :cond_3b

    move v4, v2

    goto :goto_3c

    :cond_3b
    move v4, v1

    :goto_3c
    if-eqz v4, :cond_2c

    .line 496
    invoke-direct {p0, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->getDoneValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 488
    :cond_43
    invoke-direct {p0, v3}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->removeWaiter(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)V

    .line 489
    new-instance p0, Ljava/lang/InterruptedException;

    invoke-direct {p0}, Ljava/lang/InterruptedException;-><init>()V

    throw p0

    .line 500
    :cond_4c
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->waiters:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    .line 501
    sget-object v4, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->TOMBSTONE:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    if-ne v0, v4, :cond_21

    .line 505
    :cond_52
    iget-object v0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    invoke-direct {p0, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->getDoneValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 470
    :cond_59
    new-instance p0, Ljava/lang/InterruptedException;

    invoke-direct {p0}, Ljava/lang/InterruptedException;-><init>()V

    throw p0
.end method

.method public final get(JLjava/util/concurrent/TimeUnit;)Ljava/lang/Object;
    .registers 23

    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p3

    .line 358
    invoke-virtual {v3, v1, v2}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v4

    .line 360
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v6

    if-nez v6, :cond_166

    .line 363
    iget-object v6, v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    const/4 v8, 0x1

    if-eqz v6, :cond_17

    move v9, v8

    goto :goto_18

    :cond_17
    const/4 v9, 0x0

    :goto_18
    if-eqz v9, :cond_1f

    .line 365
    invoke-direct {v0, v6}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->getDoneValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_1f
    const-wide/16 v9, 0x0

    cmp-long v6, v4, v9

    if-lez v6, :cond_2b

    .line 368
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    add-long/2addr v11, v4

    goto :goto_2c

    :cond_2b
    move-wide v11, v9

    :goto_2c
    const-wide/16 v13, 0x3e8

    cmp-long v6, v4, v13

    if-ltz v6, :cond_83

    .line 371
    iget-object v6, v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->waiters:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    .line 372
    sget-object v15, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->TOMBSTONE:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    if-eq v6, v15, :cond_7c

    .line 373
    new-instance v15, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    invoke-direct {v15}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;-><init>()V

    .line 375
    :cond_3d
    invoke-virtual {v15, v6}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->setNext(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)V

    .line 376
    sget-object v7, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    invoke-virtual {v7, v0, v6, v15}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;->casWaiters(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)Z

    move-result v6

    if-eqz v6, :cond_76

    .line 378
    :cond_48
    invoke-static {v0, v4, v5}, Ljava/util/concurrent/locks/LockSupport;->parkNanos(Ljava/lang/Object;J)V

    .line 381
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v4

    if-nez v4, :cond_6d

    .line 388
    iget-object v4, v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    if-eqz v4, :cond_57

    move v5, v8

    goto :goto_58

    :cond_57
    const/4 v5, 0x0

    :goto_58
    if-eqz v5, :cond_5f

    .line 390
    invoke-direct {v0, v4}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->getDoneValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 394
    :cond_5f
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long v4, v11, v4

    cmp-long v6, v4, v13

    if-gez v6, :cond_48

    .line 398
    invoke-direct {v0, v15}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->removeWaiter(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)V

    goto :goto_83

    .line 382
    :cond_6d
    invoke-direct {v0, v15}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->removeWaiter(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)V

    .line 383
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0

    .line 403
    :cond_76
    iget-object v6, v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->waiters:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    .line 404
    sget-object v7, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->TOMBSTONE:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    if-ne v6, v7, :cond_3d

    .line 408
    :cond_7c
    iget-object v1, v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->getDoneValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :cond_83
    :goto_83
    cmp-long v6, v4, v9

    if-lez v6, :cond_a8

    .line 413
    iget-object v4, v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    if-eqz v4, :cond_8d

    move v5, v8

    goto :goto_8e

    :cond_8d
    const/4 v5, 0x0

    :goto_8e
    if-eqz v5, :cond_95

    .line 415
    invoke-direct {v0, v4}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->getDoneValue(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0

    .line 417
    :cond_95
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    move-result v4

    if-nez v4, :cond_a2

    .line 420
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    sub-long v4, v11, v4

    goto :goto_83

    .line 418
    :cond_a2
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0

    .line 423
    :cond_a8
    invoke-virtual {v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->toString()Ljava/lang/String;

    move-result-object v6

    .line 424
    invoke-virtual {v3}, Ljava/util/concurrent/TimeUnit;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    .line 425
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v15, "Waited "

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v12, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/util/concurrent/TimeUnit;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-long v11, v4, v13

    cmp-long v11, v11, v9

    if-gez v11, :cond_13a

    .line 430
    const-string v11, " (plus "

    invoke-virtual {v2, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    neg-long v4, v4

    .line 432
    sget-object v11, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v3, v4, v5, v11}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    move-result-wide v11

    .line 433
    invoke-virtual {v3, v11, v12}, Ljava/util/concurrent/TimeUnit;->toNanos(J)J

    move-result-wide v17

    sub-long v4, v4, v17

    cmp-long v3, v11, v9

    if-eqz v3, :cond_f9

    cmp-long v9, v4, v13

    if-lez v9, :cond_f6

    goto :goto_f9

    :cond_f6
    const/16 v16, 0x0

    goto :goto_fb

    :cond_f9
    :goto_f9
    move/from16 v16, v8

    :goto_fb
    if-lez v3, :cond_11e

    .line 437
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    if-eqz v16, :cond_11a

    .line 439
    const-string v3, ","

    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 441
    :cond_11a
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_11e
    if-eqz v16, :cond_134

    .line 444
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " nanoseconds "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 447
    :cond_134
    const-string v1, "delay)"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 452
    :cond_13a
    invoke-virtual {v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->isDone()Z

    move-result v0

    if-eqz v0, :cond_14c

    .line 453
    new-instance v0, Ljava/util/concurrent/TimeoutException;

    const-string v1, " but future completed as timeout expired"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 455
    :cond_14c
    new-instance v0, Ljava/util/concurrent/TimeoutException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " for "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/TimeoutException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 361
    :cond_166
    new-instance v0, Ljava/lang/InterruptedException;

    invoke-direct {v0}, Ljava/lang/InterruptedException;-><init>()V

    throw v0
.end method

.method protected interruptTask()V
    .registers 1

    .line 0
    return-void
.end method

.method public final isCancelled()Z
    .registers 1

    .line 535
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    .line 536
    instance-of p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Cancellation;

    return p0
.end method

.method public final isDone()Z
    .registers 1

    .line 529
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    if-eqz p0, :cond_6

    const/4 p0, 0x1

    goto :goto_7

    :cond_6
    const/4 p0, 0x0

    :goto_7
    return p0
.end method

.method protected pendingToString()Ljava/lang/String;
    .registers 4

    .line 1014
    instance-of v0, p0, Ljava/util/concurrent/ScheduledFuture;

    if-eqz v0, :cond_20

    .line 1015
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "remaining delay=["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    check-cast p0, Ljava/util/concurrent/ScheduledFuture;

    sget-object v1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 1016
    invoke-interface {p0, v1}, Ljava/util/concurrent/ScheduledFuture;->getDelay(Ljava/util/concurrent/TimeUnit;)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " ms]"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_20
    const/4 p0, 0x0

    return-object p0
.end method

.method protected set(Ljava/lang/Object;)Z
    .registers 4

    if-nez p1, :cond_4

    .line 684
    sget-object p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->NULL:Ljava/lang/Object;

    .line 685
    :cond_4
    sget-object v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1, p1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;->casValue(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_12

    .line 686
    invoke-static {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->complete(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;)V

    const/4 p0, 0x1

    return p0

    :cond_12
    const/4 p0, 0x0

    return p0
.end method

.method protected setException(Ljava/lang/Throwable;)Z
    .registers 4

    .line 709
    new-instance v0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Failure;

    invoke-static {p1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Throwable;

    invoke-direct {v0, p1}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 710
    sget-object p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;

    const/4 v1, 0x0

    invoke-virtual {p1, p0, v1, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;->casValue(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_19

    .line 711
    invoke-static {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->complete(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;)V

    const/4 p0, 0x1

    return p0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 6

    .line 976
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[status="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 977
    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->isCancelled()Z

    move-result v1

    const-string v2, "]"

    if-eqz v1, :cond_1f

    .line 978
    const-string p0, "CANCELLED"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_64

    .line 979
    :cond_1f
    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->isDone()Z

    move-result v1

    if-eqz v1, :cond_29

    .line 980
    invoke-direct {p0, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->addDoneString(Ljava/lang/StringBuilder;)V

    goto :goto_64

    .line 984
    :cond_29
    :try_start_29
    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->pendingToString()Ljava/lang/String;

    move-result-object v1
    :try_end_2d
    .catch Ljava/lang/RuntimeException; {:try_start_29 .. :try_end_2d} :catch_2e

    goto :goto_41

    :catch_2e
    move-exception v1

    .line 988
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Exception thrown from implementation: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_41
    if-eqz v1, :cond_55

    .line 992
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_55

    .line 993
    const-string p0, "PENDING, info=["

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_64

    .line 994
    :cond_55
    invoke-virtual {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->isDone()Z

    move-result v1

    if-eqz v1, :cond_5f

    .line 995
    invoke-direct {p0, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->addDoneString(Ljava/lang/StringBuilder;)V

    goto :goto_64

    .line 997
    :cond_5f
    const-string p0, "PENDING"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1000
    :goto_64
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
