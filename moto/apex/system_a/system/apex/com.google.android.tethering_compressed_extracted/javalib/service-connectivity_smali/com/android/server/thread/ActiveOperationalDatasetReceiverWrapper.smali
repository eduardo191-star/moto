.class final Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;
.super Ljava/lang/Object;
.source "ActiveOperationalDatasetReceiverWrapper.java"


# static fields
.field private static final sPendingReceivers:Ljava/util/Set;

.field private static final sPendingReceiversLock:Ljava/lang/Object;


# instance fields
.field private final mReceiver:Landroid/net/connectivity/android/net/thread/IActiveOperationalDatasetReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 39
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->sPendingReceiversLock:Ljava/lang/Object;

    .line 42
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    return-void
.end method

.method public constructor <init>(Landroid/net/connectivity/android/net/thread/IActiveOperationalDatasetReceiver;)V
    .registers 3

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->mReceiver:Landroid/net/connectivity/android/net/thread/IActiveOperationalDatasetReceiver;

    .line 48
    sget-object p1, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->sPendingReceiversLock:Ljava/lang/Object;

    monitor-enter p1

    .line 49
    :try_start_8
    sget-object v0, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 50
    monitor-exit p1

    return-void

    :catchall_f
    move-exception p0

    monitor-exit p1
    :try_end_11
    .catchall {:try_start_8 .. :try_end_11} :catchall_f

    throw p0
.end method


# virtual methods
.method public onError(ILjava/lang/String;)V
    .registers 5

    .line 90
    sget-object v0, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->sPendingReceiversLock:Ljava/lang/Object;

    monitor-enter v0

    .line 91
    :try_start_3
    sget-object v1, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 92
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_f

    .line 95
    :try_start_9
    iget-object p0, p0, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->mReceiver:Landroid/net/connectivity/android/net/thread/IActiveOperationalDatasetReceiver;

    invoke-interface {p0, p1, p2}, Landroid/net/connectivity/android/net/thread/IActiveOperationalDatasetReceiver;->onError(ILjava/lang/String;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_e

    :catch_e
    return-void

    :catchall_f
    move-exception p0

    .line 92
    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p0
.end method

.method public onError(Ljava/lang/Throwable;)V
    .registers 3

    .line 79
    instance-of v0, p1, Landroid/net/thread/ThreadNetworkException;

    if-eqz v0, :cond_12

    .line 80
    check-cast p1, Landroid/net/thread/ThreadNetworkException;

    .line 81
    invoke-virtual {p1}, Landroid/net/thread/ThreadNetworkException;->getErrorCode()I

    move-result v0

    invoke-virtual {p1}, Landroid/net/thread/ThreadNetworkException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->onError(ILjava/lang/String;)V

    return-void

    .line 82
    :cond_12
    instance-of v0, p1, Landroid/os/RemoteException;

    if-eqz v0, :cond_1d

    const/4 p1, 0x1

    .line 83
    const-string v0, "Thread stack error"

    invoke-virtual {p0, p1, v0}, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->onError(ILjava/lang/String;)V

    return-void

    .line 85
    :cond_1d
    new-instance p0, Ljava/lang/AssertionError;

    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p0
.end method

.method public onSuccess(Landroid/net/thread/ActiveOperationalDataset;)V
    .registers 4

    .line 67
    sget-object v0, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->sPendingReceiversLock:Ljava/lang/Object;

    monitor-enter v0

    .line 68
    :try_start_3
    sget-object v1, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->sPendingReceivers:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 69
    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_f

    .line 72
    :try_start_9
    iget-object p0, p0, Lcom/android/server/thread/ActiveOperationalDatasetReceiverWrapper;->mReceiver:Landroid/net/connectivity/android/net/thread/IActiveOperationalDatasetReceiver;

    invoke-interface {p0, p1}, Landroid/net/connectivity/android/net/thread/IActiveOperationalDatasetReceiver;->onSuccess(Landroid/net/thread/ActiveOperationalDataset;)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_e} :catch_e

    :catch_e
    return-void

    :catchall_f
    move-exception p0

    .line 69
    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p0
.end method
