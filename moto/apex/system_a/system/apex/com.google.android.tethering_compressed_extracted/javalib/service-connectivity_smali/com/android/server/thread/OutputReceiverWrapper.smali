.class final Lcom/android/server/thread/OutputReceiverWrapper;
.super Ljava/lang/Object;
.source "OutputReceiverWrapper.java"


# static fields
.field private static final sPendingReceivers:Ljava/util/Set;

.field private static final sPendingReceiversLock:Ljava/lang/Object;


# instance fields
.field private final mExpectOtDaemonDied:Z

.field private final mReceiver:Landroid/net/connectivity/android/net/thread/IOutputReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 36
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceiversLock:Ljava/lang/Object;

    .line 39
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/android/net/thread/IOutputReceiver;)V
    .registers 3

    const/4 v0, 0x0

    .line 42
    invoke-direct {p0, p1, v0}, Lcom/android/server/thread/OutputReceiverWrapper;-><init>(Landroid/net/connectivity/android/net/thread/IOutputReceiver;Z)V

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/android/net/thread/IOutputReceiver;Z)V
    .registers 3

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    iput-object p1, p0, Lcom/android/server/thread/OutputReceiverWrapper;->mReceiver:Landroid/net/connectivity/android/net/thread/IOutputReceiver;

    .line 54
    iput-boolean p2, p0, Lcom/android/server/thread/OutputReceiverWrapper;->mExpectOtDaemonDied:Z

    .line 56
    sget-object p1, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceiversLock:Ljava/lang/Object;

    monitor-enter p1

    .line 57
    :try_start_a
    sget-object p2, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    invoke-interface {p2, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 58
    monitor-exit p1

    return-void

    :catchall_11
    move-exception p0

    monitor-exit p1
    :try_end_13
    .catchall {:try_start_a .. :try_end_13} :catchall_11

    throw p0
.end method

.method public static onOtDaemonDied()V
    .registers 5

    .line 62
    sget-object v0, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceiversLock:Ljava/lang/Object;

    monitor-enter v0

    .line 63
    :try_start_3
    sget-object v1, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catch_9
    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_28

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/thread/OutputReceiverWrapper;
    :try_end_15
    .catchall {:try_start_3 .. :try_end_15} :catchall_1f

    .line 65
    :try_start_15
    iget-boolean v3, v2, Lcom/android/server/thread/OutputReceiverWrapper;->mExpectOtDaemonDied:Z
    :try_end_17
    .catch Landroid/os/RemoteException; {:try_start_15 .. :try_end_17} :catch_9
    .catchall {:try_start_15 .. :try_end_17} :catchall_1f

    .line 68
    iget-object v2, v2, Lcom/android/server/thread/OutputReceiverWrapper;->mReceiver:Landroid/net/connectivity/android/net/thread/IOutputReceiver;

    if-eqz v3, :cond_21

    .line 66
    :try_start_1b
    invoke-interface {v2}, Landroid/net/connectivity/android/net/thread/IOutputReceiver;->onComplete()V

    goto :goto_9

    :catchall_1f
    move-exception v1

    goto :goto_2f

    .line 68
    :cond_21
    const-string v3, "Thread daemon died"

    const/4 v4, 0x4

    invoke-interface {v2, v4, v3}, Landroid/net/connectivity/android/net/thread/IOutputReceiver;->onError(ILjava/lang/String;)V
    :try_end_27
    .catch Landroid/os/RemoteException; {:try_start_1b .. :try_end_27} :catch_9
    .catchall {:try_start_1b .. :try_end_27} :catchall_1f

    goto :goto_9

    .line 74
    :cond_28
    :try_start_28
    sget-object v1, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 75
    monitor-exit v0

    return-void

    :goto_2f
    monitor-exit v0
    :try_end_30
    .catchall {:try_start_28 .. :try_end_30} :catchall_1f

    throw v1
.end method


# virtual methods
.method public onComplete()V
    .registers 3

    .line 87
    sget-object v0, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceiversLock:Ljava/lang/Object;

    monitor-enter v0

    .line 88
    :try_start_3
    sget-object v1, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 89
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_f

    .line 92
    :try_start_9
    iget-object p0, p0, Lcom/android/server/thread/OutputReceiverWrapper;->mReceiver:Landroid/net/connectivity/android/net/thread/IOutputReceiver;

    invoke-interface {p0}, Landroid/net/connectivity/android/net/thread/IOutputReceiver;->onComplete()V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_e

    :catch_e
    return-void

    :catchall_f
    move-exception p0

    .line 89
    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public varargs onError(ILjava/lang/String;[Ljava/lang/Object;)V
    .registers 6

    .line 110
    sget-object v0, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceiversLock:Ljava/lang/Object;

    monitor-enter v0

    .line 111
    :try_start_3
    sget-object v1, Lcom/android/server/thread/OutputReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 112
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_13

    .line 115
    :try_start_9
    iget-object p0, p0, Lcom/android/server/thread/OutputReceiverWrapper;->mReceiver:Landroid/net/connectivity/android/net/thread/IOutputReceiver;

    invoke-static {p2, p3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/thread/IOutputReceiver;->onError(ILjava/lang/String;)V
    :try_end_12
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    return-void

    :catchall_13
    move-exception p0

    .line 112
    :try_start_14
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw p0
.end method

.method public onOutput(Ljava/lang/String;)V
    .registers 2

    .line 80
    :try_start_0
    iget-object p0, p0, Lcom/android/server/thread/OutputReceiverWrapper;->mReceiver:Landroid/net/connectivity/android/net/thread/IOutputReceiver;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/thread/IOutputReceiver;->onOutput(Ljava/lang/String;)V
    :try_end_5
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method
