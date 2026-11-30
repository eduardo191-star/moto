.class public final Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public mLastKeyUsed:Ljava/lang/Integer;

.field public mLock:Ljava/lang/Object;

.field public mPauseScheduler:Z

.field public mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;


# virtual methods
.method public final addTask(ILjava/lang/Runnable;)V
    .registers 7

    .line 1
    const-string v0, "Unable to schedule task for uid: "

    .line 2
    .line 3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mLock:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_5
    iget-boolean v2, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mPauseScheduler:Z

    .line 7
    .line 8
    if-eqz v2, :cond_1e

    .line 9
    .line 10
    const-string p0, "HealthConnectScheduler"

    .line 11
    .line 12
    new-instance p2, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    invoke-static {p0, p1}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    monitor-exit v1

    .line 28
    return-void

    .line 29
    :catchall_1c
    move-exception p0

    .line 30
    goto :goto_3d

    .line 31
    :cond_1e
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 32
    .line 33
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    new-instance v3, Ljava/util/concurrent/LinkedBlockingQueue;

    .line 38
    .line 39
    invoke-direct {v3}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v0, v2, v3}, Ljava/util/concurrent/ConcurrentSkipListMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    iget-object p0, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 46
    .line 47
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentSkipListMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    check-cast p0, Ljava/util/Queue;

    .line 56
    .line 57
    invoke-interface {p0, p2}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    monitor-exit v1

    .line 61
    return-void

    .line 62
    :goto_3d
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_5 .. :try_end_3e} :catchall_1c

    .line 63
    throw p0
.end method

.method public final getNextTask()Ljava/lang/Runnable;
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_3
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mLastKeyUsed:Ljava/lang/Integer;

    .line 5
    .line 6
    if-nez v1, :cond_15

    .line 7
    .line 8
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentSkipListMap;->firstKey()Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    check-cast v1, Ljava/lang/Integer;

    .line 15
    .line 16
    iput-object v1, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mLastKeyUsed:Ljava/lang/Integer;

    .line 17
    .line 18
    goto :goto_15

    .line 19
    :catchall_12
    move-exception p0

    .line 20
    goto/16 :goto_8d

    .line 21
    .line 22
    :cond_15
    :goto_15
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 23
    .line 24
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mLastKeyUsed:Ljava/lang/Integer;

    .line 25
    .line 26
    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentSkipListMap;->higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    :goto_1d
    if-eqz v1, :cond_41

    .line 31
    .line 32
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    check-cast v2, Ljava/util/Queue;

    .line 37
    .line 38
    invoke-interface {v2}, Ljava/util/Queue;->isEmpty()Z

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    if-eqz v2, :cond_41

    .line 43
    .line 44
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 45
    .line 46
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentSkipListMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 54
    .line 55
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    check-cast v1, Ljava/lang/Integer;

    .line 60
    .line 61
    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentSkipListMap;->higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    goto :goto_1d

    .line 66
    :cond_41
    if-nez v1, :cond_6d

    .line 67
    .line 68
    iget-object v1, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 69
    .line 70
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentSkipListMap;->firstEntry()Ljava/util/Map$Entry;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    :goto_49
    if-eqz v1, :cond_6d

    .line 75
    .line 76
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    check-cast v2, Ljava/util/Queue;

    .line 81
    .line 82
    invoke-interface {v2}, Ljava/util/Queue;->isEmpty()Z

    .line 83
    .line 84
    .line 85
    move-result v2

    .line 86
    if-eqz v2, :cond_6d

    .line 87
    .line 88
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 89
    .line 90
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    invoke-virtual {v2, v3}, Ljava/util/concurrent/ConcurrentSkipListMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    iget-object v2, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mTasks:Ljava/util/concurrent/ConcurrentSkipListMap;

    .line 98
    .line 99
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    check-cast v1, Ljava/lang/Integer;

    .line 104
    .line 105
    invoke-virtual {v2, v1}, Ljava/util/concurrent/ConcurrentSkipListMap;->higherEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    goto :goto_49

    .line 110
    :cond_6d
    if-eqz v1, :cond_85

    .line 111
    .line 112
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v2

    .line 116
    check-cast v2, Ljava/lang/Integer;

    .line 117
    .line 118
    iput-object v2, p0, Lcom/android/server/healthconnect/HealthConnectRoundRobinScheduler;->mLastKeyUsed:Ljava/lang/Integer;

    .line 119
    .line 120
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    check-cast p0, Ljava/util/Queue;

    .line 125
    .line 126
    invoke-interface {p0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    check-cast p0, Ljava/lang/Runnable;

    .line 131
    .line 132
    monitor-exit v0

    .line 133
    return-object p0

    .line 134
    :cond_85
    new-instance p0, Ljava/lang/InternalError;

    .line 135
    .line 136
    const-string v1, "Task scheduled but none found"

    .line 137
    .line 138
    invoke-direct {p0, v1}, Ljava/lang/InternalError;-><init>(Ljava/lang/String;)V

    .line 139
    .line 140
    .line 141
    throw p0

    .line 142
    :goto_8d
    monitor-exit v0
    :try_end_8e
    .catchall {:try_start_3 .. :try_end_8e} :catchall_12

    .line 143
    throw p0
.end method
