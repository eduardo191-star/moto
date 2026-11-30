.class public abstract Landroidx/window/util/BaseDataProducer;
.super Ljava/lang/Object;
.source "BaseDataProducer.java"

# interfaces
.implements Landroidx/window/util/DataProducer;
.implements Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Landroidx/window/util/DataProducer<",
        "TT;>;",
        "Landroidx/window/util/AcceptOnceConsumer$AcceptOnceProducerCallback<",
        "TT;>;"
    }
.end annotation


# instance fields
.field private final mCallbacks:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/function/Consumer<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private final mCallbacksToRemove:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/util/function/Consumer<",
            "TT;>;>;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 35
    .local p0, "this":Landroidx/window/util/BaseDataProducer;, "Landroidx/window/util/BaseDataProducer<TT;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 38
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/window/util/BaseDataProducer;->mLock:Ljava/lang/Object;

    .line 39
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Landroidx/window/util/BaseDataProducer;->mCallbacks:Ljava/util/Set;

    .line 41
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroidx/window/util/BaseDataProducer;->mCallbacksToRemove:Ljava/util/Set;

    return-void
.end method

.method private removeFinishedCallbacksLocked()V
    .registers 4

    .line 113
    .local p0, "this":Landroidx/window/util/BaseDataProducer;, "Landroidx/window/util/BaseDataProducer<TT;>;"
    iget-object v0, p0, Landroidx/window/util/BaseDataProducer;->mCallbacksToRemove:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/function/Consumer;

    .line 114
    .local v1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<TT;>;"
    iget-object v2, p0, Landroidx/window/util/BaseDataProducer;->mCallbacks:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 115
    .end local v1    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<TT;>;"
    goto :goto_6

    .line 116
    :cond_18
    iget-object v0, p0, Landroidx/window/util/BaseDataProducer;->mCallbacksToRemove:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 117
    return-void
.end method


# virtual methods
.method public final addDataChangedCallback(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "TT;>;)V"
        }
    .end annotation

    .line 52
    .local p0, "this":Landroidx/window/util/BaseDataProducer;, "Landroidx/window/util/BaseDataProducer<TT;>;"
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<TT;>;"
    iget-object v0, p0, Landroidx/window/util/BaseDataProducer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 53
    :try_start_3
    iget-object v1, p0, Landroidx/window/util/BaseDataProducer;->mCallbacks:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 54
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_14

    .line 55
    invoke-virtual {p0}, Landroidx/window/util/BaseDataProducer;->getCurrentData()Ljava/util/Optional;

    move-result-object v0

    .line 56
    .local v0, "currentData":Ljava/util/Optional;, "Ljava/util/Optional<TT;>;"
    invoke-virtual {v0, p1}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    .line 57
    invoke-virtual {p0}, Landroidx/window/util/BaseDataProducer;->onListenersChanged()V

    .line 58
    return-void

    .line 54
    .end local v0    # "currentData":Ljava/util/Optional;, "Ljava/util/Optional<TT;>;"
    :catchall_14
    move-exception v1

    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw v1
.end method

.method public abstract getCurrentData()Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Optional<",
            "TT;>;"
        }
    .end annotation
.end method

.method public final hasListeners()Z
    .registers 3

    .line 80
    .local p0, "this":Landroidx/window/util/BaseDataProducer;, "Landroidx/window/util/BaseDataProducer<TT;>;"
    iget-object v0, p0, Landroidx/window/util/BaseDataProducer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 81
    :try_start_3
    iget-object v1, p0, Landroidx/window/util/BaseDataProducer;->mCallbacks:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    const/4 v1, 0x1

    goto :goto_e

    :cond_d
    const/4 v1, 0x0

    :goto_e
    monitor-exit v0

    return v1

    .line 82
    :catchall_10
    move-exception v1

    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_10

    throw v1
.end method

.method protected notifyDataChanged(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    .line 99
    .local p0, "this":Landroidx/window/util/BaseDataProducer;, "Landroidx/window/util/BaseDataProducer<TT;>;"
    .local p1, "value":Ljava/lang/Object;, "TT;"
    iget-object v0, p0, Landroidx/window/util/BaseDataProducer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 100
    :try_start_3
    iget-object v1, p0, Landroidx/window/util/BaseDataProducer;->mCallbacks:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_19

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/function/Consumer;

    .line 101
    .local v2, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<TT;>;"
    invoke-interface {v2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 102
    .end local v2    # "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<TT;>;"
    goto :goto_9

    .line 103
    :cond_19
    invoke-direct {p0}, Landroidx/window/util/BaseDataProducer;->removeFinishedCallbacksLocked()V

    .line 104
    monitor-exit v0

    .line 105
    return-void

    .line 104
    :catchall_1e
    move-exception v1

    monitor-exit v0
    :try_end_20
    .catchall {:try_start_3 .. :try_end_20} :catchall_1e

    throw v1
.end method

.method public onConsumerReadyToBeRemoved(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "TT;>;)V"
        }
    .end annotation

    .line 121
    .local p0, "this":Landroidx/window/util/BaseDataProducer;, "Landroidx/window/util/BaseDataProducer<TT;>;"
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<TT;>;"
    iget-object v0, p0, Landroidx/window/util/BaseDataProducer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 122
    :try_start_3
    iget-object v1, p0, Landroidx/window/util/BaseDataProducer;->mCallbacksToRemove:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 123
    monitor-exit v0

    .line 124
    return-void

    .line 123
    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method protected onListenersChanged()V
    .registers 1

    .line 85
    .local p0, "this":Landroidx/window/util/BaseDataProducer;, "Landroidx/window/util/BaseDataProducer<TT;>;"
    return-void
.end method

.method public final removeDataChangedCallback(Ljava/util/function/Consumer;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "TT;>;)V"
        }
    .end annotation

    .line 68
    .local p0, "this":Landroidx/window/util/BaseDataProducer;, "Landroidx/window/util/BaseDataProducer<TT;>;"
    .local p1, "callback":Ljava/util/function/Consumer;, "Ljava/util/function/Consumer<TT;>;"
    iget-object v0, p0, Landroidx/window/util/BaseDataProducer;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 69
    :try_start_3
    iget-object v1, p0, Landroidx/window/util/BaseDataProducer;->mCallbacks:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 70
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_d

    .line 71
    invoke-virtual {p0}, Landroidx/window/util/BaseDataProducer;->onListenersChanged()V

    .line 72
    return-void

    .line 70
    :catchall_d
    move-exception v1

    :try_start_e
    monitor-exit v0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw v1
.end method
