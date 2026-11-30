.class public Lcom/android/server/ranging/common/StateMachine;
.super Ljava/lang/Object;
.source "StateMachine.java"


# instance fields
.field private final mLock:Ljava/lang/Object;

.field private mState:Ljava/lang/Enum;


# direct methods
.method public constructor <init>(Ljava/lang/Enum;)V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    iput-object p0, p0, Lcom/android/server/ranging/common/StateMachine;->mLock:Ljava/lang/Object;

    .line 30
    iput-object p1, p0, Lcom/android/server/ranging/common/StateMachine;->mState:Ljava/lang/Enum;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Enum;Ljava/lang/Object;)V
    .registers 3

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p2, p0, Lcom/android/server/ranging/common/StateMachine;->mLock:Ljava/lang/Object;

    .line 35
    iput-object p1, p0, Lcom/android/server/ranging/common/StateMachine;->mState:Ljava/lang/Enum;

    return-void
.end method


# virtual methods
.method public getAndSet(Ljava/lang/Enum;)Ljava/lang/Enum;
    .registers 4

    .line 89
    iget-object v0, p0, Lcom/android/server/ranging/common/StateMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 90
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/common/StateMachine;->mState:Ljava/lang/Enum;

    .line 91
    iput-object p1, p0, Lcom/android/server/ranging/common/StateMachine;->mState:Ljava/lang/Enum;

    .line 92
    monitor-exit v0

    return-object v1

    :catchall_9
    move-exception p0

    .line 93
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_9

    throw p0
.end method

.method public declared-synchronized getState()Ljava/lang/Enum;
    .registers 3

    monitor-enter p0

    .line 40
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/common/StateMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_c

    .line 41
    :try_start_4
    iget-object v1, p0, Lcom/android/server/ranging/common/StateMachine;->mState:Ljava/lang/Enum;

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_4 .. :try_end_7} :catchall_9

    monitor-exit p0

    return-object v1

    :catchall_9
    move-exception v1

    .line 42
    :try_start_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_a .. :try_end_b} :catchall_9

    :try_start_b
    throw v1

    :catchall_c
    move-exception v0

    monitor-exit p0
    :try_end_e
    .catchall {:try_start_b .. :try_end_e} :catchall_c

    throw v0
.end method

.method public setState(Ljava/lang/Enum;)V
    .registers 3

    .line 47
    iget-object v0, p0, Lcom/android/server/ranging/common/StateMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 48
    :try_start_3
    iput-object p1, p0, Lcom/android/server/ranging/common/StateMachine;->mState:Ljava/lang/Enum;

    .line 49
    monitor-exit v0

    return-void

    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw p0
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    .line 98
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "StateMachine{ "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p0, p0, Lcom/android/server/ranging/common/StateMachine;->mState:Ljava/lang/Enum;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public transition(Ljava/lang/Enum;Ljava/lang/Enum;)Z
    .registers 5

    .line 74
    iget-object v0, p0, Lcom/android/server/ranging/common/StateMachine;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 75
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/common/StateMachine;->mState:Ljava/lang/Enum;

    if-eq v1, p1, :cond_c

    const/4 p0, 0x0

    .line 76
    monitor-exit v0

    return p0

    :catchall_a
    move-exception p0

    goto :goto_11

    .line 78
    :cond_c
    iput-object p2, p0, Lcom/android/server/ranging/common/StateMachine;->mState:Ljava/lang/Enum;

    const/4 p0, 0x1

    .line 79
    monitor-exit v0

    return p0

    .line 80
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_a

    throw p0
.end method
