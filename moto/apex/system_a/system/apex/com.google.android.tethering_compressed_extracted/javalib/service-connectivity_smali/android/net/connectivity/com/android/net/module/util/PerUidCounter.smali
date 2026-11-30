.class public Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;
.super Ljava/lang/Object;
.source "PerUidCounter.java"


# instance fields
.field private final mMaxCountPerUid:I

.field final mUidToCount:Landroid/util/SparseIntArray;


# direct methods
.method public constructor <init>(I)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->mUidToCount:Landroid/util/SparseIntArray;

    if-lez p1, :cond_f

    .line 47
    iput p1, p0, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->mMaxCountPerUid:I

    return-void

    .line 45
    :cond_f
    const-string p0, "Maximum counter value must be positive"

    invoke-static {p0}, Lcom/android/server/thread/ThreadNetworkShellCommand$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public declared-synchronized decrementCountOrThrow(I)V
    .registers 6

    const-string v0, "BUG: too small count "

    monitor-enter p0

    .line 80
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->mUidToCount:Landroid/util/SparseIntArray;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_16

    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_1d

    .line 86
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->mUidToCount:Landroid/util/SparseIntArray;

    if-nez v1, :cond_18

    .line 84
    :try_start_12
    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->delete(I)V

    goto :goto_1b

    :catchall_16
    move-exception p1

    goto :goto_37

    .line 86
    :cond_18
    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_1b
    .catchall {:try_start_12 .. :try_end_1b} :catchall_16

    .line 88
    :goto_1b
    monitor-exit p0

    return-void

    .line 82
    :cond_1d
    :try_start_1d
    new-instance v2, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " for UID "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2

    .line 88
    :goto_37
    monitor-exit p0
    :try_end_38
    .catchall {:try_start_1d .. :try_end_38} :catchall_16

    throw p1
.end method

.method public declared-synchronized get(I)I
    .registers 4

    monitor-enter p0

    .line 94
    :try_start_1
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->mUidToCount:Landroid/util/SparseIntArray;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return p1

    :catchall_a
    move-exception p1

    :try_start_b
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_b .. :try_end_c} :catchall_a

    throw p1
.end method

.method public declared-synchronized incrementCountOrThrow(I)V
    .registers 7

    const-string v0, "Uid "

    monitor-enter p0

    .line 61
    :try_start_3
    iget-object v1, p0, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->mUidToCount:Landroid/util/SparseIntArray;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v1

    int-to-long v1, v1

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    .line 62
    iget v3, p0, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->mMaxCountPerUid:I

    int-to-long v3, v3

    cmp-long v3, v1, v3

    if-gtz v3, :cond_1f

    .line 67
    iget-object v0, p0, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->mUidToCount:Landroid/util/SparseIntArray;

    long-to-int v1, v1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->put(II)V
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_1d

    .line 68
    monitor-exit p0

    return-void

    :catchall_1d
    move-exception p1

    goto :goto_36

    .line 63
    :cond_1f
    :try_start_1f
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " exceeded its allowed limit"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 68
    :goto_36
    monitor-exit p0
    :try_end_37
    .catchall {:try_start_1f .. :try_end_37} :catchall_1d

    throw p1
.end method
