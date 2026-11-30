.class final Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$SynchronizedHelper;
.super Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;
.source "AbstractResolvableFuture.java"


# direct methods
.method constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 1144
    invoke-direct {p0, v0}, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$AtomicHelper;-><init>(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$1;)V

    return-void
.end method


# virtual methods
.method casListeners(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;)Z
    .registers 4

    .line 1170
    monitor-enter p1

    .line 1171
    :try_start_1
    iget-object p0, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->listeners:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    if-ne p0, p2, :cond_c

    .line 1172
    iput-object p3, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->listeners:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Listener;

    const/4 p0, 0x1

    .line 1173
    monitor-exit p1

    return p0

    :catchall_a
    move-exception p0

    goto :goto_f

    :cond_c
    const/4 p0, 0x0

    .line 1175
    monitor-exit p1

    return p0

    .line 1176
    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_a

    throw p0
.end method

.method casValue(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 4

    .line 1181
    monitor-enter p1

    .line 1182
    :try_start_1
    iget-object p0, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    if-ne p0, p2, :cond_c

    .line 1183
    iput-object p3, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->value:Ljava/lang/Object;

    const/4 p0, 0x1

    .line 1184
    monitor-exit p1

    return p0

    :catchall_a
    move-exception p0

    goto :goto_f

    :cond_c
    const/4 p0, 0x0

    .line 1186
    monitor-exit p1

    return p0

    .line 1187
    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_a

    throw p0
.end method

.method casWaiters(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)Z
    .registers 4

    .line 1159
    monitor-enter p1

    .line 1160
    :try_start_1
    iget-object p0, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->waiters:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    if-ne p0, p2, :cond_c

    .line 1161
    iput-object p3, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture;->waiters:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    const/4 p0, 0x1

    .line 1162
    monitor-exit p1

    return p0

    :catchall_a
    move-exception p0

    goto :goto_f

    :cond_c
    const/4 p0, 0x0

    .line 1164
    monitor-exit p1

    return p0

    .line 1165
    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_a

    throw p0
.end method

.method putNext(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;)V
    .registers 3

    .line 1154
    iput-object p2, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->next:Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;

    return-void
.end method

.method putThread(Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;Ljava/lang/Thread;)V
    .registers 3

    .line 1149
    iput-object p2, p1, Lcom/android/x/ranging/androidx/concurrent/futures/AbstractResolvableFuture$Waiter;->thread:Ljava/lang/Thread;

    return-void
.end method
