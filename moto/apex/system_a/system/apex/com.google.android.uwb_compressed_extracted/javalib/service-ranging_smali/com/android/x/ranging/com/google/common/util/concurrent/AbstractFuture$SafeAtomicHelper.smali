.class final Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;
.source "AbstractFuture.java"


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

    .line 1465
    invoke-direct {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$1;)V

    .line 1466
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->waiterThreadUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 1467
    iput-object p2, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->waiterNextUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 1468
    iput-object p3, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->waitersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 1469
    iput-object p4, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->listenersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 1470
    iput-object p5, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->valueUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    return-void
.end method


# virtual methods
.method casListeners(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Z
    .registers 4

    .line 1491
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->listenersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method casValue(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4

    .line 1508
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->valueUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method casWaiters(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Z
    .registers 4

    .line 1486
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->waitersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method gasListeners(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
    .registers 3

    .line 1497
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->listenersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;

    return-object p0
.end method

.method gasWaiters(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
    .registers 3

    .line 1503
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->waitersUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;

    return-object p0
.end method

.method putNext(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)V
    .registers 3

    .line 1480
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->waiterNextUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method putThread(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Ljava/lang/Thread;)V
    .registers 3

    .line 1475
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$SafeAtomicHelper;->waiterThreadUpdater:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {p0, p1, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->lazySet(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method
