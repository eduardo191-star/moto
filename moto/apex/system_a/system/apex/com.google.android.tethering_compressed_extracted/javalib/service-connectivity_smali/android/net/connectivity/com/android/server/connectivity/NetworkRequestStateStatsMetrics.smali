.class public Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;
.super Ljava/lang/Object;
.source "NetworkRequestStateStatsMetrics.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;,
        Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;
    }
.end annotation


# static fields
.field private static final CMD_SEND_MAYBE_ENQUEUE_NETWORK_REQUEST_STATE_METRIC:I = 0x1

.field private static final CMD_SEND_PENDING_NETWORK_REQUEST_STATE_METRIC:I = 0x0

.field static final MAX_QUEUED_REQUESTS:I = 0x14


# instance fields
.field private final mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;

.field private final mNRStateInfoDeps:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;

.field private final mNetworkRequestsActive:Landroid/util/SparseArray;

.field private final mStatsLoggingHandler:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;


# direct methods
.method static bridge synthetic -$$Nest$fgetmDependencies(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;)Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;
    .registers 1

    .line 0
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;

    return-object p0
.end method

.method public constructor <init>()V
    .registers 3

    .line 66
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;

    invoke-direct {v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;-><init>()V

    new-instance v1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;

    invoke-direct {v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;-><init>()V

    invoke-direct {p0, v0, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;)V

    return-void
.end method

.method constructor <init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;)V
    .registers 4

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 72
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mNetworkRequestsActive:Landroid/util/SparseArray;

    .line 73
    iput-object p1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mDependencies:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;

    .line 74
    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mNRStateInfoDeps:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;

    .line 75
    const-string p2, "NetworkRequestStateStatsMetrics"

    invoke-virtual {p1, p2}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$Dependencies;->makeHandlerThread(Ljava/lang/String;)Landroid/os/HandlerThread;

    move-result-object p1

    .line 76
    invoke-virtual {p1}, Landroid/os/HandlerThread;->start()V

    .line 77
    new-instance p2, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;

    invoke-virtual {p1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p1

    invoke-direct {p2, p0, p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;Landroid/os/Looper;)V

    iput-object p2, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mStatsLoggingHandler:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;

    return-void
.end method


# virtual methods
.method public onNetworkRequestReceived(Landroid/net/NetworkRequest;)V
    .registers 5

    .line 86
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mNetworkRequestsActive:Landroid/util/SparseArray;

    iget v1, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    const-string v1, "NetworkRequestStateStatsMetrics"

    if-eqz v0, :cond_20

    .line 87
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Received already registered network request, id = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 90
    :cond_20
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Registered nr with ID = "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", package_uid = "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Landroid/net/NetworkRequest;->networkCapabilities:Landroid/net/NetworkCapabilities;

    .line 91
    invoke-virtual {v2}, Landroid/net/NetworkCapabilities;->getRequestorUid()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 90
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    new-instance v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;

    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mNRStateInfoDeps:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;

    invoke-direct {v0, p1, v1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;-><init>(Landroid/net/NetworkRequest;Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo$Dependencies;)V

    .line 94
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mNetworkRequestsActive:Landroid/util/SparseArray;

    iget p1, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v1, p1, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 95
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mStatsLoggingHandler:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;

    const/4 p1, 0x1

    invoke-static {p0, p1, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public onNetworkRequestRemoved(Landroid/net/NetworkRequest;)V
    .registers 6

    .line 108
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mNetworkRequestsActive:Landroid/util/SparseArray;

    iget v1, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;

    .line 110
    const-string v1, "NetworkRequestStateStatsMetrics"

    if-nez v0, :cond_22

    .line 111
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "This NR hasn\'t been registered. NR id = "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget p1, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 113
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Removed nr with ID = "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mNetworkRequestsActive:Landroid/util/SparseArray;

    iget p1, p1, Landroid/net/NetworkRequest;->requestId:I

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 115
    new-instance p1, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;

    invoke-direct {p1, v0}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;-><init>(Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;)V

    .line 116
    invoke-virtual {p1}, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateInfo;->setNetworkRequestRemoved()V

    .line 117
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics;->mStatsLoggingHandler:Landroid/net/connectivity/com/android/server/connectivity/NetworkRequestStateStatsMetrics$StatsLoggingHandler;

    const/4 v0, 0x1

    invoke-static {p0, v0, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
