.class abstract Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;
.super Ljava/lang/Object;
.source "AbstractResolvableFuture.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1067
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$1;)V
    .registers 2

    .line 1067
    invoke-direct {p0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;-><init>()V

    return-void
.end method


# virtual methods
.method abstract casListeners(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;)Z
.end method

.method abstract casValue(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Ljava/lang/Object;Ljava/lang/Object;)Z
.end method

.method abstract casWaiters(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)Z
.end method

.method abstract putNext(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)V
.end method

.method abstract putThread(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Ljava/lang/Thread;)V
.end method
