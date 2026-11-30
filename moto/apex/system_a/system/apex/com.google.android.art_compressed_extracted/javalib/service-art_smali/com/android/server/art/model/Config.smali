.class public Lcom/android/server/art/model/Config;
.super Ljava/lang/Object;
.source "Config.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/art/model/Config$Callback;
    }
.end annotation


# instance fields
.field private mAdjustCompilerFilterCallback:Lcom/android/server/art/model/Config$Callback;

.field private mBatchDexoptStartCallback:Lcom/android/server/art/model/Config$Callback;

.field private mDexoptDoneCallbacks:Ljava/util/LinkedHashMap;

.field private mScheduleBackgroundDexoptJobCallback:Lcom/android/server/art/model/Config$Callback;


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 45
    iput-object v0, p0, Lcom/android/server/art/model/Config;->mBatchDexoptStartCallback:Lcom/android/server/art/model/Config$Callback;

    .line 53
    iput-object v0, p0, Lcom/android/server/art/model/Config;->mScheduleBackgroundDexoptJobCallback:Lcom/android/server/art/model/Config$Callback;

    .line 61
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, p0, Lcom/android/server/art/model/Config;->mDexoptDoneCallbacks:Ljava/util/LinkedHashMap;

    .line 70
    iput-object v0, p0, Lcom/android/server/art/model/Config;->mAdjustCompilerFilterCallback:Lcom/android/server/art/model/Config$Callback;

    return-void
.end method


# virtual methods
.method public declared-synchronized addDexoptDoneCallback(ZLjava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;)V
    .registers 5

    monitor-enter p0

    .line 105
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/model/Config;->mDexoptDoneCallbacks:Ljava/util/LinkedHashMap;

    .line 106
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-static {p3, p2, p1}, Lcom/android/server/art/model/Config$Callback;->create(Ljava/lang/Object;Ljava/util/concurrent/Executor;Ljava/lang/Object;)Lcom/android/server/art/model/Config$Callback;

    move-result-object p1

    .line 105
    invoke-virtual {v0, p3, p1}, Ljava/util/LinkedHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_1b

    if-nez p1, :cond_13

    .line 110
    monitor-exit p0

    return-void

    .line 108
    :cond_13
    :try_start_13
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "callback already added"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_1b
    move-exception p1

    .line 110
    monitor-exit p0
    :try_end_1d
    .catchall {:try_start_13 .. :try_end_1d} :catchall_1b

    throw p1
.end method

.method public declared-synchronized clearAdjustCompilerFilterCallback()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 127
    :try_start_2
    iput-object v0, p0, Lcom/android/server/art/model/Config;->mAdjustCompilerFilterCallback:Lcom/android/server/art/model/Config$Callback;
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 128
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public declared-synchronized clearBatchDexoptStartCallback()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 80
    :try_start_2
    iput-object v0, p0, Lcom/android/server/art/model/Config;->mBatchDexoptStartCallback:Lcom/android/server/art/model/Config$Callback;
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 81
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public declared-synchronized clearScheduleBackgroundDexoptJobCallback()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    .line 94
    :try_start_2
    iput-object v0, p0, Lcom/android/server/art/model/Config;->mScheduleBackgroundDexoptJobCallback:Lcom/android/server/art/model/Config$Callback;
    :try_end_4
    .catchall {:try_start_2 .. :try_end_4} :catchall_6

    .line 95
    monitor-exit p0

    return-void

    :catchall_6
    move-exception v0

    :try_start_7
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_7 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public declared-synchronized getAdjustCompilerFilterCallback()Lcom/android/server/art/model/Config$Callback;
    .registers 2

    monitor-enter p0

    .line 133
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/model/Config;->mAdjustCompilerFilterCallback:Lcom/android/server/art/model/Config$Callback;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public declared-synchronized getBatchDexoptStartCallback()Lcom/android/server/art/model/Config$Callback;
    .registers 2

    monitor-enter p0

    .line 85
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/model/Config;->mBatchDexoptStartCallback:Lcom/android/server/art/model/Config$Callback;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public declared-synchronized getDexoptDoneCallbacks()Ljava/util/List;
    .registers 3

    monitor-enter p0

    .line 118
    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/server/art/model/Config;->mDexoptDoneCallbacks:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_e

    monitor-exit p0

    return-object v0

    :catchall_e
    move-exception v0

    :try_start_f
    monitor-exit p0
    :try_end_10
    .catchall {:try_start_f .. :try_end_10} :catchall_e

    throw v0
.end method

.method public declared-synchronized getScheduleBackgroundDexoptJobCallback()Lcom/android/server/art/model/Config$Callback;
    .registers 2

    monitor-enter p0

    .line 100
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/model/Config;->mScheduleBackgroundDexoptJobCallback:Lcom/android/server/art/model/Config$Callback;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_5

    monitor-exit p0

    return-object v0

    :catchall_5
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_7
    .catchall {:try_start_6 .. :try_end_7} :catchall_5

    throw v0
.end method

.method public declared-synchronized removeDexoptDoneCallback(Lcom/android/server/art/ArtManagerLocal$DexoptDoneCallback;)V
    .registers 3

    monitor-enter p0

    .line 113
    :try_start_1
    iget-object v0, p0, Lcom/android/server/art/model/Config;->mDexoptDoneCallbacks:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_1 .. :try_end_6} :catchall_8

    .line 114
    monitor-exit p0

    return-void

    :catchall_8
    move-exception p1

    :try_start_9
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_9 .. :try_end_a} :catchall_8

    throw p1
.end method

.method public declared-synchronized setAdjustCompilerFilterCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$AdjustCompilerFilterCallback;)V
    .registers 3

    monitor-enter p0

    .line 123
    :try_start_1
    invoke-static {p2, p1}, Lcom/android/server/art/model/Config$Callback;->create(Ljava/lang/Object;Ljava/util/concurrent/Executor;)Lcom/android/server/art/model/Config$Callback;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/model/Config;->mAdjustCompilerFilterCallback:Lcom/android/server/art/model/Config$Callback;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 124
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method public declared-synchronized setBatchDexoptStartCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$BatchDexoptStartCallback;)V
    .registers 3

    monitor-enter p0

    .line 76
    :try_start_1
    invoke-static {p2, p1}, Lcom/android/server/art/model/Config$Callback;->create(Ljava/lang/Object;Ljava/util/concurrent/Executor;)Lcom/android/server/art/model/Config$Callback;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/model/Config;->mBatchDexoptStartCallback:Lcom/android/server/art/model/Config$Callback;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 77
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method

.method public declared-synchronized setScheduleBackgroundDexoptJobCallback(Ljava/util/concurrent/Executor;Lcom/android/server/art/ArtManagerLocal$ScheduleBackgroundDexoptJobCallback;)V
    .registers 3

    monitor-enter p0

    .line 90
    :try_start_1
    invoke-static {p2, p1}, Lcom/android/server/art/model/Config$Callback;->create(Ljava/lang/Object;Ljava/util/concurrent/Executor;)Lcom/android/server/art/model/Config$Callback;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/art/model/Config;->mScheduleBackgroundDexoptJobCallback:Lcom/android/server/art/model/Config$Callback;
    :try_end_7
    .catchall {:try_start_1 .. :try_end_7} :catchall_9

    .line 91
    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    :try_start_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    throw p1
.end method
