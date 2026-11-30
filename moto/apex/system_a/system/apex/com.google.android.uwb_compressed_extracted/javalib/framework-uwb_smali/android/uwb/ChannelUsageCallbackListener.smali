.class public Landroid/uwb/ChannelUsageCallbackListener;
.super Landroid/uwb/IChannelUsageCallback$Stub;
.source "ChannelUsageCallbackListener.java"


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "Uwb.ChannelUsageListener"


# instance fields
.field private final blacklist mAdapter:Landroid/uwb/IUwbAdapter;

.field private final blacklist mCallbackMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;",
            "Ljava/util/concurrent/Executor;",
            ">;"
        }
    .end annotation
.end field

.field private final blacklist mChannelUsageMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private blacklist mIsRegistered:Z


# direct methods
.method public static synthetic blacklist $r8$lambda$54krIzIQT6WpLHdMmvuh46DhbaY(Landroid/uwb/ChannelUsageCallbackListener;Ljava/util/function/Consumer;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/uwb/ChannelUsageCallbackListener;->lambda$sendCurrentUsage$0(Ljava/util/function/Consumer;)V

    return-void
.end method

.method public constructor blacklist <init>(Landroid/uwb/IUwbAdapter;)V
    .registers 3
    .param p1, "adapter"    # Landroid/uwb/IUwbAdapter;

    .line 43
    invoke-direct {p0}, Landroid/uwb/IChannelUsageCallback$Stub;-><init>()V

    .line 38
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mIsRegistered:Z

    .line 39
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mChannelUsageMap:Ljava/util/Map;

    .line 40
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mCallbackMap:Ljava/util/Map;

    .line 44
    iput-object p1, p0, Landroid/uwb/ChannelUsageCallbackListener;->mAdapter:Landroid/uwb/IUwbAdapter;

    .line 45
    return-void
.end method

.method private synthetic blacklist lambda$sendCurrentUsage$0(Ljava/util/function/Consumer;)V
    .registers 4
    .param p1, "callback"    # Ljava/util/function/Consumer;

    .line 94
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mChannelUsageMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    .line 95
    invoke-interface {v0}, Ljava/util/Set;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/uwb/ChannelUsageCallbackListener$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Landroid/uwb/ChannelUsageCallbackListener$$ExternalSyntheticLambda1;-><init>()V

    .line 96
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->filter(Ljava/util/function/Predicate;)Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Landroid/uwb/ChannelUsageCallbackListener$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Landroid/uwb/ChannelUsageCallbackListener$$ExternalSyntheticLambda2;-><init>()V

    .line 97
    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->map(Ljava/util/function/Function;)Ljava/util/stream/Stream;

    move-result-object v0

    .line 98
    invoke-static {}, Ljava/util/stream/Collectors;->toUnmodifiableSet()Ljava/util/stream/Collector;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->collect(Ljava/util/stream/Collector;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    .line 94
    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method private blacklist sendCurrentUsage(Ljava/util/function/Consumer;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 89
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    monitor-enter p0

    .line 90
    :try_start_1
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/concurrent/Executor;

    .line 91
    .local v0, "executor":Ljava/util/concurrent/Executor;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1
    :try_end_d
    .catchall {:try_start_1 .. :try_end_d} :catchall_21

    .line 93
    .local v1, "identity":J
    :try_start_d
    new-instance v3, Landroid/uwb/ChannelUsageCallbackListener$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, p1}, Landroid/uwb/ChannelUsageCallbackListener$$ExternalSyntheticLambda0;-><init>(Landroid/uwb/ChannelUsageCallbackListener;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_1b

    .line 100
    :try_start_15
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 101
    nop

    .line 102
    .end local v0    # "executor":Ljava/util/concurrent/Executor;
    .end local v1    # "identity":J
    monitor-exit p0

    .line 103
    return-void

    .line 100
    .restart local v0    # "executor":Ljava/util/concurrent/Executor;
    .restart local v1    # "identity":J
    :catchall_1b
    move-exception v3

    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 101
    nop

    .end local p0    # "this":Landroid/uwb/ChannelUsageCallbackListener;
    .end local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    throw v3

    .line 102
    .end local v0    # "executor":Ljava/util/concurrent/Executor;
    .end local v1    # "identity":J
    .restart local p0    # "this":Landroid/uwb/ChannelUsageCallbackListener;
    .restart local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    :catchall_21
    move-exception v0

    monitor-exit p0
    :try_end_23
    .catchall {:try_start_15 .. :try_end_23} :catchall_21

    throw v0
.end method


# virtual methods
.method public blacklist onChannelUsageUpdated(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/uwb/ChannelUsage;",
            ">;)V"
        }
    .end annotation

    .line 107
    .local p1, "channelUsageList":Ljava/util/List;, "Ljava/util/List<Landroid/uwb/ChannelUsage;>;"
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_22

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/uwb/ChannelUsage;

    .line 108
    .local v1, "c":Landroid/uwb/ChannelUsage;
    iget-object v2, p0, Landroid/uwb/ChannelUsageCallbackListener;->mChannelUsageMap:Ljava/util/Map;

    iget v3, v1, Landroid/uwb/ChannelUsage;->mChannel:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-boolean v4, v1, Landroid/uwb/ChannelUsage;->mUsage:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 109
    .end local v1    # "c":Landroid/uwb/ChannelUsage;
    goto :goto_4

    .line 110
    :cond_22
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/function/Consumer;

    .line 111
    .local v1, "callback":Ljava/util/function/Consumer;
    invoke-direct {p0, v1}, Landroid/uwb/ChannelUsageCallbackListener;->sendCurrentUsage(Ljava/util/function/Consumer;)V

    .line 112
    .end local v1    # "callback":Ljava/util/function/Consumer;
    goto :goto_2c

    .line 113
    :cond_3c
    return-void
.end method

.method public blacklist register(Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    .registers 6
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/concurrent/Executor;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 49
    .local p2, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    monitor-enter p0

    .line 50
    :try_start_1
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 51
    monitor-exit p0

    return-void

    .line 53
    :cond_b
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    iget-boolean v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mIsRegistered:Z
    :try_end_12
    .catchall {:try_start_1 .. :try_end_12} :catchall_2f

    if-nez v0, :cond_2a

    .line 57
    :try_start_14
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p0}, Landroid/uwb/IUwbAdapter;->registerChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V

    .line 58
    const/4 v0, 0x1

    iput-boolean v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mIsRegistered:Z
    :try_end_1c
    .catch Landroid/os/RemoteException; {:try_start_14 .. :try_end_1c} :catch_1d
    .catchall {:try_start_14 .. :try_end_1c} :catchall_2f

    .line 62
    goto :goto_2d

    .line 59
    :catch_1d
    move-exception v0

    .line 60
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_1e
    const-string v1, "Uwb.ChannelUsageListener"

    const-string v2, "Failed to register adapter state callback"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    .end local p0    # "this":Landroid/uwb/ChannelUsageCallbackListener;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    throw v1

    .line 64
    .end local v0    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/uwb/ChannelUsageCallbackListener;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    :cond_2a
    invoke-direct {p0, p2}, Landroid/uwb/ChannelUsageCallbackListener;->sendCurrentUsage(Ljava/util/function/Consumer;)V

    .line 66
    :goto_2d
    monitor-exit p0

    .line 67
    return-void

    .line 66
    :catchall_2f
    move-exception v0

    monitor-exit p0
    :try_end_31
    .catchall {:try_start_1e .. :try_end_31} :catchall_2f

    throw v0
.end method

.method public blacklist unregister(Ljava/util/function/Consumer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;>;)V"
        }
    .end annotation

    .line 70
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    monitor-enter p0

    .line 71
    :try_start_1
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    .line 72
    monitor-exit p0

    return-void

    .line 74
    :cond_b
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mCallbackMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_32

    iget-boolean v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mIsRegistered:Z
    :try_end_1a
    .catchall {:try_start_1 .. :try_end_1a} :catchall_34

    if-eqz v0, :cond_32

    .line 78
    :try_start_1c
    iget-object v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mAdapter:Landroid/uwb/IUwbAdapter;

    invoke-interface {v0, p0}, Landroid/uwb/IUwbAdapter;->unregisterChannelUsageCallback(Landroid/uwb/IChannelUsageCallback;)V

    .line 79
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/uwb/ChannelUsageCallbackListener;->mIsRegistered:Z
    :try_end_24
    .catch Landroid/os/RemoteException; {:try_start_1c .. :try_end_24} :catch_25
    .catchall {:try_start_1c .. :try_end_24} :catchall_34

    .line 83
    goto :goto_32

    .line 80
    :catch_25
    move-exception v0

    .line 81
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_26
    const-string v1, "Uwb.ChannelUsageListener"

    const-string v2, "Failed to unregister adapter state callback"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    invoke-virtual {v0}, Landroid/os/RemoteException;->rethrowFromSystemServer()Ljava/lang/RuntimeException;

    move-result-object v1

    .end local p0    # "this":Landroid/uwb/ChannelUsageCallbackListener;
    .end local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    throw v1

    .line 85
    .end local v0    # "e":Landroid/os/RemoteException;
    .restart local p0    # "this":Landroid/uwb/ChannelUsageCallbackListener;
    .restart local p1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<Ljava/util/Set<Ljava/lang/Integer;>;>;"
    :cond_32
    :goto_32
    monitor-exit p0

    .line 86
    return-void

    .line 85
    :catchall_34
    move-exception v0

    monitor-exit p0
    :try_end_36
    .catchall {:try_start_26 .. :try_end_36} :catchall_34

    throw v0
.end method
