.class public Lcom/android/server/ranging/oob/OobController$OobConnection;
.super Ljava/lang/Object;
.source "OobController.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private mClosedException:Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

.field private final mDisconnectTimeoutAlarmTag:Ljava/lang/String;

.field private final mDisconnectTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

.field private final mHandle:Landroid/ranging/oob/OobHandle;

.field private final mPendingDataSends:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field private final mPendingReceivers:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field private final mReceivedData:Ljava/util/concurrent/ConcurrentLinkedQueue;

.field private final mStateMachine:Lcom/android/server/ranging/common/StateMachine;

.field final synthetic this$0:Lcom/android/server/ranging/oob/OobController;


# direct methods
.method public static synthetic $r8$lambda$KmLuWcwDcyjH6WogL9sQAkUax7w(Lcom/android/server/ranging/oob/OobController$OobConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->lambda$new$2()V

    return-void
.end method

.method public static synthetic $r8$lambda$OLT0Ps9GGnVObtbwrIzjdZoXP6M(Lcom/android/server/ranging/oob/OobController$OobConnection;Landroid/util/Pair;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->lambda$close$0(Landroid/util/Pair;)V

    return-void
.end method

.method public static synthetic $r8$lambda$aeaRYPQnSCP_eWLVHeUKxzJ1yxg(Lcom/android/server/ranging/oob/OobController$OobConnection;Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->lambda$close$1(Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclose(Lcom/android/server/ranging/oob/OobController$OobConnection;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->close(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleDisconnect(Lcom/android/server/ranging/oob/OobController$OobConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->handleDisconnect()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleReceiveData(Lcom/android/server/ranging/oob/OobController$OobConnection;[B)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/oob/OobController$OobConnection;->handleReceiveData([B)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleReconnect(Lcom/android/server/ranging/oob/OobController$OobConnection;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->handleReconnect()V

    return-void
.end method

.method constructor <init>(Lcom/android/server/ranging/oob/OobController;Landroid/ranging/oob/OobHandle;)V
    .registers 4

    .line 95
    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->this$0:Lcom/android/server/ranging/oob/OobController;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    new-instance p1, Lcom/android/server/ranging/common/StateMachine;

    sget-object v0, Lcom/android/server/ranging/oob/OobController$State;->CONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    invoke-direct {p1, v0}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;)V

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    const/4 p1, 0x0

    .line 93
    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mClosedException:Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    .line 225
    new-instance p1, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/ranging/oob/OobController$OobConnection;)V

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mDisconnectTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    .line 96
    iput-object p2, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mHandle:Landroid/ranging/oob/OobHandle;

    .line 97
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "RangingOobConnection"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, "DisconnectTimeout"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mDisconnectTimeoutAlarmTag:Ljava/lang/String;

    .line 98
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Queues;->newConcurrentLinkedQueue()Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingDataSends:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 99
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Queues;->newConcurrentLinkedQueue()Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingReceivers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 100
    invoke-static {}, Lcom/android/x/ranging/com/google/common/collect/Queues;->newConcurrentLinkedQueue()Ljava/util/concurrent/ConcurrentLinkedQueue;

    move-result-object p1

    iput-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mReceivedData:Ljava/util/concurrent/ConcurrentLinkedQueue;

    return-void
.end method

.method private close(I)V
    .registers 5

    .line 133
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    monitor-enter v0

    .line 134
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/oob/OobController$State;->CLOSED:Lcom/android/server/ranging/oob/OobController$State;

    if-ne v1, v2, :cond_11

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    goto :goto_4d

    .line 135
    :cond_11
    iget-object v1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 136
    new-instance v1, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    invoke-direct {v1, p1}, Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;-><init>(I)V

    iput-object v1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mClosedException:Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    .line 137
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_f

    .line 139
    iget-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingDataSends:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-instance v0, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/ranging/oob/OobController$OobConnection;)V

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->forEach(Ljava/util/function/Consumer;)V

    .line 140
    iget-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingDataSends:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 142
    iget-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingReceivers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    new-instance v0, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/ranging/oob/OobController$OobConnection$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/ranging/oob/OobController$OobConnection;)V

    invoke-virtual {p1, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->forEach(Ljava/util/function/Consumer;)V

    .line 143
    iget-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingReceivers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 145
    iget-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mReceivedData:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    .line 146
    iget-object p1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->this$0:Lcom/android/server/ranging/oob/OobController;

    invoke-static {p1}, Lcom/android/server/ranging/oob/OobController;->-$$Nest$fgetmConnections(Lcom/android/server/ranging/oob/OobController;)Ljava/util/concurrent/ConcurrentMap;

    move-result-object p1

    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mHandle:Landroid/ranging/oob/OobHandle;

    invoke-interface {p1, p0}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 137
    :goto_4d
    :try_start_4d
    monitor-exit v0
    :try_end_4e
    .catchall {:try_start_4d .. :try_end_4e} :catchall_f

    throw p0
.end method

.method private handleDisconnect()V
    .registers 10

    .line 175
    iget-object v1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    monitor-enter v1

    .line 176
    :try_start_3
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v2, Lcom/android/server/ranging/oob/OobController$State;->CONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    if-eq v0, v2, :cond_12

    monitor-exit v1

    return-void

    :catchall_f
    move-exception v0

    move-object p0, v0

    goto :goto_3b

    .line 177
    :cond_12
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/oob/OobController$State;->DISCONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    invoke-virtual {v0, v2}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 178
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->this$0:Lcom/android/server/ranging/oob/OobController;

    invoke-static {v0}, Lcom/android/server/ranging/oob/OobController;->-$$Nest$fgetmAlarmManager(Lcom/android/server/ranging/oob/OobController;)Landroid/app/AlarmManager;

    move-result-object v2

    .line 179
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/16 v5, 0x1388

    add-long v4, v3, v5

    iget-object v6, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mDisconnectTimeoutAlarmTag:Ljava/lang/String;

    iget-object v7, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mDisconnectTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->this$0:Lcom/android/server/ranging/oob/OobController;

    invoke-static {p0}, Lcom/android/server/ranging/oob/OobController;->-$$Nest$fgetmInjector(Lcom/android/server/ranging/oob/OobController;)Lcom/android/server/ranging/RangingInjector;

    move-result-object p0

    .line 181
    invoke-virtual {p0}, Lcom/android/server/ranging/RangingInjector;->getAlarmHandler()Landroid/os/Handler;

    move-result-object v8

    const/4 v3, 0x2

    .line 178
    invoke-virtual/range {v2 .. v8}, Landroid/app/AlarmManager;->setExact(IJLjava/lang/String;Landroid/app/AlarmManager$OnAlarmListener;Landroid/os/Handler;)V

    .line 182
    monitor-exit v1

    return-void

    :goto_3b
    monitor-exit v1
    :try_end_3c
    .catchall {:try_start_3 .. :try_end_3c} :catchall_f

    throw p0
.end method

.method private handleReceiveData([B)V
    .registers 3

    .line 167
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingReceivers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 168
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mReceivedData:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    return-void

    .line 170
    :cond_e
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingReceivers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    invoke-virtual {p0, p1}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->set(Ljava/lang/Object;)Z

    return-void
.end method

.method private handleReconnect()V
    .registers 4

    .line 186
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    monitor-enter v0

    .line 187
    :try_start_3
    iget-object v1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/oob/OobController$State;->DISCONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    if-eq v1, v2, :cond_11

    monitor-exit v0

    return-void

    :catchall_f
    move-exception p0

    goto :goto_4b

    .line 188
    :cond_11
    iget-object v1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v2, Lcom/android/server/ranging/oob/OobController$State;->CONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    invoke-virtual {v1, v2}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V

    .line 189
    iget-object v1, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->this$0:Lcom/android/server/ranging/oob/OobController;

    invoke-static {v1}, Lcom/android/server/ranging/oob/OobController;->-$$Nest$fgetmAlarmManager(Lcom/android/server/ranging/oob/OobController;)Landroid/app/AlarmManager;

    move-result-object v1

    iget-object v2, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mDisconnectTimeoutListener:Landroid/app/AlarmManager$OnAlarmListener;

    invoke-virtual {v1, v2}, Landroid/app/AlarmManager;->cancel(Landroid/app/AlarmManager$OnAlarmListener;)V

    .line 190
    monitor-exit v0
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_f

    .line 192
    :goto_24
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/oob/OobController$State;->CONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    if-ne v0, v1, :cond_4a

    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingDataSends:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4a

    .line 193
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingDataSends:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/util/Pair;

    .line 194
    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, [B

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    invoke-direct {p0, v1, v0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->setDataSendFuture([BLcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;)V

    goto :goto_24

    :cond_4a
    return-void

    .line 190
    :goto_4b
    :try_start_4b
    monitor-exit v0
    :try_end_4c
    .catchall {:try_start_4b .. :try_end_4c} :catchall_f

    throw p0
.end method

.method private synthetic lambda$close$0(Landroid/util/Pair;)V
    .registers 2

    .line 139
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mClosedException:Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    invoke-virtual {p1, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method

.method private synthetic lambda$close$1(Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;)V
    .registers 2

    .line 142
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mClosedException:Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    invoke-virtual {p1, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method

.method private synthetic lambda$new$2()V
    .registers 3

    .line 226
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/oob/OobController$State;->DISCONNECTED:Lcom/android/server/ranging/oob/OobController$State;

    if-eq v0, v1, :cond_b

    return-void

    .line 228
    :cond_b
    invoke-static {}, Lcom/android/server/ranging/oob/OobController;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Oob connection in disconnected state for longer than timeout of 5000 ms. Closing..."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x2

    .line 230
    invoke-direct {p0, v0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->close(I)V

    return-void
.end method

.method private setDataSendFuture([BLcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;)V
    .registers 5

    .line 199
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->this$0:Lcom/android/server/ranging/oob/OobController;

    invoke-static {v0}, Lcom/android/server/ranging/oob/OobController;->-$$Nest$fgetmOobDataSender(Lcom/android/server/ranging/oob/OobController;)Landroid/ranging/oob/IOobSendDataListener;

    move-result-object v0

    if-nez v0, :cond_13

    .line 200
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Attempted to send oob message with no data sender registered"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->setException(Ljava/lang/Throwable;)Z

    return-void

    .line 204
    :cond_13
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/oob/OobController$State;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    if-eqz v0, :cond_38

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2e

    const/4 p1, 0x2

    if-eq v0, p1, :cond_28

    return-void

    .line 206
    :cond_28
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mClosedException:Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    invoke-virtual {p2, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->setException(Ljava/lang/Throwable;)Z

    return-void

    .line 219
    :cond_2e
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingDataSends:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-static {p1, p2}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    return-void

    .line 211
    :cond_38
    :try_start_38
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->this$0:Lcom/android/server/ranging/oob/OobController;

    invoke-static {v0}, Lcom/android/server/ranging/oob/OobController;->-$$Nest$fgetmOobDataSender(Lcom/android/server/ranging/oob/OobController;)Landroid/ranging/oob/IOobSendDataListener;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mHandle:Landroid/ranging/oob/OobHandle;

    invoke-interface {v0, p0, p1}, Landroid/ranging/oob/IOobSendDataListener;->sendOobData(Landroid/ranging/oob/OobHandle;[B)V

    .line 212
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->immediateVoidFuture()Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->setFuture(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Z
    :try_end_4a
    .catch Landroid/os/RemoteException; {:try_start_38 .. :try_end_4a} :catch_4b

    return-void

    :catch_4b
    move-exception p0

    .line 214
    invoke-virtual {p2, p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->setException(Ljava/lang/Throwable;)Z

    return-void
.end method


# virtual methods
.method public close()V
    .registers 2

    const/4 v0, 0x0

    .line 129
    invoke-direct {p0, v0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->close(I)V

    return-void
.end method

.method public getHandle()Landroid/ranging/oob/OobHandle;
    .registers 1

    .line 104
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mHandle:Landroid/ranging/oob/OobHandle;

    return-object p0
.end method

.method public receiveData()Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 3

    .line 114
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/oob/OobController$State;->CLOSED:Lcom/android/server/ranging/oob/OobController$State;

    if-ne v0, v1, :cond_15

    .line 115
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mClosedException:Lcom/android/server/ranging/oob/OobController$ConnectionClosedException;

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->immediateFailedFuture(Ljava/lang/Throwable;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->from(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0

    .line 118
    :cond_15
    iget-object v0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mReceivedData:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 119
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->create()Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    move-result-object v0

    .line 120
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mPendingReceivers:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->offer(Ljava/lang/Object;)Z

    .line 121
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->from(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0

    .line 123
    :cond_2b
    iget-object p0, p0, Lcom/android/server/ranging/oob/OobController$OobConnection;->mReceivedData:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [B

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/Futures;->immediateFuture(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->from(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method

.method public sendData([B)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;
    .registers 3

    .line 108
    invoke-static {}, Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;->create()Lcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;

    move-result-object v0

    .line 109
    invoke-direct {p0, p1, v0}, Lcom/android/server/ranging/oob/OobController$OobConnection;->setDataSendFuture([BLcom/android/x/ranging/com/google/common/util/concurrent/SettableFuture;)V

    .line 110
    invoke-static {v0}, Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;->from(Lcom/android/x/ranging/com/google/common/util/concurrent/ListenableFuture;)Lcom/android/x/ranging/com/google/common/util/concurrent/FluentFuture;

    move-result-object p0

    return-object p0
.end method
