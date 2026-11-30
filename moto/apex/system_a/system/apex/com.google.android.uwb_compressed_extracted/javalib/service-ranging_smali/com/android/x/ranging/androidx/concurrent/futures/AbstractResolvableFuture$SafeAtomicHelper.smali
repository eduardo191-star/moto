.class final Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;
.super Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;
.source "AbstractResolvableFuture.java"


# instance fields
.field final listenersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field final valueUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field final waiterNextUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field final waiterThreadUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

.field final waitersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;


# direct methods
.method constructor <init>(Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;)V
    .registers 7

    const/4 v0, 0x0

    .line 1103
    invoke-direct {p0, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;-><init>(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$1;)V

    .line 1104
    iput-object p1, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->waiterThreadUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 1105
    iput-object p2, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->waiterNextUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 1106
    iput-object p3, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->waitersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 1107
    iput-object p4, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->listenersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 1108
    iput-object p5, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->valueUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method


# virtual methods
.method casListeners(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;)Z
    .registers 4

    .line 1128
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->listenersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method casValue(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4

    .line 1133
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->valueUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method casWaiters(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)Z
    .registers 4

    .line 1123
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->waitersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method putNext(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)V
    .registers 3

    .line 1118
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->waiterNextUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method putThread(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Ljava/lang/Thread;)V
    .registers 3

    .line 1113
    iget-object p0, p0, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SafeAtomicHelper;->waiterThreadUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
