.class final Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
.super Ljava/lang/Object;
.source "AbstractFuture.java"


# static fields
.field static final TOMBSTONE:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;


# instance fields
.field volatile next:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

.field volatile thread:Ljava/lang/Thread;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 203
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;-><init>(Z)V

    sput-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;->TOMBSTONE:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    return-void
.end method

.method constructor <init>()V
    .registers 3

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 216
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$200()Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;->putThread(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Ljava/lang/Thread;)V

    return-void
.end method

.method constructor <init>(Z)V
    .registers 2

    .line 212
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method setNext(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)V
    .registers 3

    .line 222
    # getter for: Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->ATOMIC_HELPER:Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;->access$200()Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;

    move-result-object v0

    invoke-virtual {v0, p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;->putNext(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)V

    return-void
.end method

.method unpark()V
    .registers 3

    .line 229
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;->thread:Ljava/lang/Thread;

    if-eqz v0, :cond_a

    const/4 v1, 0x0

    .line 231
    iput-object v1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;->thread:Ljava/lang/Thread;

    .line 232
    invoke-static {v0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    :cond_a
    return-void
.end method
