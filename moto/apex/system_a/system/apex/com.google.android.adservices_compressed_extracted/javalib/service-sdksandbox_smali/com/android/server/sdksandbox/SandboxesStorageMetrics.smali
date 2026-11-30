.class public Lcom/android/server/sdksandbox/SandboxesStorageMetrics;
.super Ljava/lang/Object;
.source "SandboxesStorageMetrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/sdksandbox/SandboxesStorageMetrics$SandboxMetrics;,
        Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;
    }
.end annotation


# instance fields
.field public final mLock:Ljava/lang/Object;

.field public final mMetrics:Landroid/util/SparseArray;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mLock:Ljava/lang/Object;

    .line 36
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mMetrics:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public consumeStorageStatsEvents()Ljava/util/List;
    .registers 12

    .line 73
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 74
    iget-object v1, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 75
    :try_start_8
    iget-object v2, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mMetrics:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_10
    if-ge v4, v2, :cond_51

    .line 77
    iget-object v5, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mMetrics:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/List;

    .line 79
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$SandboxMetrics;

    .line 80
    new-instance v7, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;

    iget v8, v6, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$SandboxMetrics;->mSharedKb:I

    iget-object v9, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mMetrics:Landroid/util/SparseArray;

    .line 82
    invoke-virtual {v9, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v9

    const/4 v10, 0x1

    invoke-direct {v7, v10, v8, v9}, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;-><init>(ZII)V

    .line 80
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 83
    new-instance v7, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;

    iget v6, v6, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$SandboxMetrics;->mPrivateKb:I

    iget-object v8, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mMetrics:Landroid/util/SparseArray;

    .line 87
    invoke-virtual {v8, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v8

    invoke-direct {v7, v3, v6, v8}, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$StorageStatsEvent;-><init>(ZII)V

    .line 83
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1e

    :catchall_4c
    move-exception p0

    goto :goto_58

    :cond_4e
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 90
    :cond_51
    iget-object p0, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mMetrics:Landroid/util/SparseArray;

    invoke-virtual {p0}, Landroid/util/SparseArray;->clear()V

    .line 91
    monitor-exit v1

    return-object v0

    .line 92
    :goto_58
    monitor-exit v1
    :try_end_59
    .catchall {:try_start_8 .. :try_end_59} :catchall_4c

    throw p0
.end method

.method public log(III)V
    .registers 6

    .line 42
    iget-object v0, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 43
    :try_start_3
    iget-object v1, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mMetrics:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-nez v1, :cond_1a

    .line 45
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 46
    iget-object p0, p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics;->mMetrics:Landroid/util/SparseArray;

    invoke-virtual {p0, p1, v1}, Landroid/util/SparseArray;->append(ILjava/lang/Object;)V

    goto :goto_1a

    :catchall_18
    move-exception p0

    goto :goto_2f

    .line 48
    :cond_1a
    :goto_1a
    new-instance p0, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$SandboxMetrics;

    invoke-direct {p0, p2, p3}, Lcom/android/server/sdksandbox/SandboxesStorageMetrics$SandboxMetrics;-><init>(II)V

    invoke-interface {v1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 49
    monitor-exit v0
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_18

    .line 55
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    const/4 p1, 0x5

    if-le p0, p1, :cond_2e

    const/4 p0, 0x0

    .line 56
    invoke-interface {v1, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_2e
    return-void

    .line 49
    :goto_2f
    :try_start_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_18

    throw p0
.end method
