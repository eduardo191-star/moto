.class public Lcom/android/server/nearby/common/CancellationFlag;
.super Ljava/lang/Object;
.source "CancellationFlag.java"


# instance fields
.field private final mIsCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final mListeners:Ljava/util/Set;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    .line 34
    invoke-direct {p0, v0}, Lcom/android/server/nearby/common/CancellationFlag;-><init>(Z)V

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 3

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/common/CancellationFlag;->mListeners:Ljava/util/Set;

    .line 31
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lcom/android/server/nearby/common/CancellationFlag;->mIsCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 38
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method


# virtual methods
.method public cancel()V
    .registers 3

    .line 43
    iget-object v0, p0, Lcom/android/server/nearby/common/CancellationFlag;->mIsCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_a

    goto :goto_1d

    .line 51
    :cond_a
    monitor-enter p0

    .line 52
    :try_start_b
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Lcom/android/server/nearby/common/CancellationFlag;->mListeners:Ljava/util/Set;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    .line 53
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_b .. :try_end_13} :catchall_27

    .line 54
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1e

    :goto_1d
    return-void

    :cond_1e
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Landroid/net/connectivity/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 55
    throw p0

    :catchall_27
    move-exception v0

    .line 53
    :try_start_28
    monitor-exit p0
    :try_end_29
    .catchall {:try_start_28 .. :try_end_29} :catchall_27

    throw v0
.end method

.method public declared-synchronized isCancelled()Z
    .registers 2

    monitor-enter p0

    .line 61
    :try_start_1
    iget-object v0, p0, Lcom/android/server/nearby/common/CancellationFlag;->mIsCancelled:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    monitor-exit p0

    return v0

    :catchall_9
    move-exception v0

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw v0
.end method
