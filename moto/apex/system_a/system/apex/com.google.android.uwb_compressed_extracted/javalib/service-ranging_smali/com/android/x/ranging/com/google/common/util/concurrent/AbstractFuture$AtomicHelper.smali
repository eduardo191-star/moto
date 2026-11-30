.class abstract Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;
.super Ljava/lang/Object;
.source "AbstractFuture.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1315
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$1;)V
    .registers 2

    .line 1315
    invoke-direct {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$AtomicHelper;-><init>()V

    return-void
.end method


# virtual methods
.method abstract casListeners(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Z
.end method

.method abstract casValue(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Ljava/lang/Object;Ljava/lang/Object;)Z
.end method

.method abstract casWaiters(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Z
.end method

.method abstract gasListeners(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Listener;
.end method

.method abstract gasWaiters(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;
.end method

.method abstract putNext(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;)V
.end method

.method abstract putThread(Lcom/android/x/ranging/com/google/common/util/concurrent/AbstractFuture$Waiter;Ljava/lang/Thread;)V
.end method
