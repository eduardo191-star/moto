.class abstract Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;
.super Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$TrustedFuture;
.source "AggregateFutureState.java"


# static fields
.field private static final ATOMIC_HELPER:Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;

.field private static final log:Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;


# instance fields
.field private volatile remaining:I

.field private volatile seenExceptions:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    .line 53
    new-instance v0, Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;

    const-class v1, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;

    invoke-direct {v0, v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->log:Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;

    const/4 v0, 0x0

    .line 59
    :try_start_a
    new-instance v1, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$SafeAtomicHelper;

    const-class v2, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;

    const-class v3, Ljava/util/Set;

    const-string v4, "seenExceptions"

    .line 61
    invoke-static {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    move-result-object v2

    const-class v3, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;

    const-string v4, "remaining"

    .line 62
    invoke-static {v3, v4}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->newUpdater(Ljava/lang/Class;Ljava/lang/String;)Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$SafeAtomicHelper;-><init>(Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;)V
    :try_end_21
    .catchall {:try_start_a .. :try_end_21} :catchall_22

    goto :goto_2a

    :catchall_22
    move-exception v1

    .line 69
    new-instance v2, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$SynchronizedAtomicHelper;

    invoke-direct {v2, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$SynchronizedAtomicHelper;-><init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$1;)V

    move-object v0, v1

    move-object v1, v2

    .line 71
    :goto_2a
    sput-object v1, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->ATOMIC_HELPER:Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;

    if-eqz v0, :cond_3b

    .line 75
    sget-object v1, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->log:Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;

    invoke-virtual {v1}, Lcom/android/x/ranging/com/google/common/util/concurrent/LazyLogger;->get()Ljava/util/logging/Logger;

    move-result-object v1

    sget-object v2, Ljava/util/logging/Level;->SEVERE:Ljava/util/logging/Level;

    const-string v3, "SafeAtomicHelper is broken!"

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/logging/Logger;->log(Ljava/util/logging/Level;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3b
    return-void
.end method

.method constructor <init>(I)V
    .registers 3

    .line 79
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$TrustedFuture;-><init>()V

    const/4 v0, 0x0

    .line 47
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->seenExceptions:Ljava/util/Set;

    .line 80
    iput p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->remaining:I

    return-void
.end method

.method static synthetic access$200(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;)Ljava/util/Set;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->seenExceptions:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$202(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;Ljava/util/Set;)Ljava/util/Set;
    .registers 2

    .line 43
    iput-object p1, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->seenExceptions:Ljava/util/Set;

    return-object p1
.end method

.method static synthetic access$306(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;)I
    .registers 2

    .line 43
    iget v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->remaining:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->remaining:I

    return v0
.end method


# virtual methods
.method abstract addInitialException(Ljava/util/Set;)V
.end method

.method final clearSeenExceptions()V
    .registers 2

    const/4 v0, 0x0

    .line 148
    iput-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->seenExceptions:Ljava/util/Set;

    return-void
.end method

.method final decrementRemainingAndGet()I
    .registers 2

    .line 144
    sget-object v0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->ATOMIC_HELPER:Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;

    invoke-virtual {v0, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;->decrementAndGetRemainingCount(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;)I

    move-result p0

    return p0
.end method

.method final getOrInitSeenExceptions()Ljava/util/Set;
    .registers 4

    .line 100
    iget-object v0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->seenExceptions:Ljava/util/Set;

    if-nez v0, :cond_19

    .line 117
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Sets;->newConcurrentHashSet()Ljava/util/Set;

    move-result-object v0

    .line 123
    invoke-virtual {p0, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->addInitialException(Ljava/util/Set;)V

    .line 125
    sget-object v1, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->ATOMIC_HELPER:Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;

    const/4 v2, 0x0

    invoke-virtual {v1, p0, v2, v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;->compareAndSetSeenExceptions(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;Ljava/util/Set;Ljava/util/Set;)V

    .line 135
    iget-object p0, p0, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;->seenExceptions:Ljava/util/Set;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast p0, Ljava/util/Set;

    return-object p0

    :cond_19
    return-object v0
.end method
