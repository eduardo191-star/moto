.class abstract Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;
.super Ljava/lang/Object;
.source "AggregateFutureState.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$1;)V
    .registers 2

    .line 151
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState$AtomicHelper;-><init>()V

    return-void
.end method


# virtual methods
.method abstract compareAndSetSeenExceptions(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;Ljava/util/Set;Ljava/util/Set;)V
.end method

.method abstract decrementAndGetRemainingCount(Lcom/android/x/ranging/com/google/common/util/concurrent/AggregateFutureState;)I
.end method
