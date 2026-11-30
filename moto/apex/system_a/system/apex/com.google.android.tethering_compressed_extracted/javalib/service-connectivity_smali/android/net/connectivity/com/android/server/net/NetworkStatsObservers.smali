.class Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;
.super Ljava/lang/Object;
.source "NetworkStatsObservers.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$UserUsageRequestInfo;,
        Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$NetworkUsageRequestInfo;
    }
.end annotation


# static fields
.field static final MAX_REQUESTS_PER_UID:I = 0x64


# instance fields
.field private final mDataUsageRequests:Landroid/util/SparseArray;

.field private final mDataUsageRequestsPerUid:Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;

.field private volatile mHandler:Landroid/os/Handler;

.field private mHandlerCallback:Landroid/os/Handler$Callback;

.field private final mNextDataUsageRequestId:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method static bridge synthetic -$$Nest$mhandleRegister(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->handleRegister(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUnregister(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/DataUsageRequest;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->handleUnregister(Landroid/net/DataUsageRequest;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhandleUpdateStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->handleUpdateStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V

    return-void
.end method

.method constructor <init>()V
    .registers 3

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequests:Landroid/util/SparseArray;

    .line 76
    new-instance v0, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;-><init>(I)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequestsPerUid:Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;

    .line 79
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mNextDataUsageRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 155
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$1;

    invoke-direct {v0, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$1;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mHandlerCallback:Landroid/os/Handler$Callback;

    return-void
.end method

.method private buildRequest(Landroid/content/Context;Landroid/net/DataUsageRequest;I)Landroid/net/DataUsageRequest;
    .registers 8

    .line 228
    const-string v0, "android.permission.MAINLINE_NETWORK_STACK"

    .line 227
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    .line 226
    invoke-virtual {p1, v0, v1, p3}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p1

    if-nez p1, :cond_f

    .line 228
    iget-wide v0, p2, Landroid/net/DataUsageRequest;->thresholdInBytes:J

    goto :goto_18

    :cond_f
    const-wide/32 v0, 0x200000

    .line 229
    iget-wide v2, p2, Landroid/net/DataUsageRequest;->thresholdInBytes:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    .line 230
    :goto_18
    iget-wide v2, p2, Landroid/net/DataUsageRequest;->thresholdInBytes:J

    cmp-long p1, v0, v2

    if-lez p1, :cond_3e

    .line 231
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "Threshold was too low for "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p3, ". Overriding to a safer default of "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p3, " bytes"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "NetworkStatsObservers"

    invoke-static {p3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 234
    :cond_3e
    new-instance p1, Landroid/net/DataUsageRequest;

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mNextDataUsageRequestId:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result p0

    iget-object p2, p2, Landroid/net/DataUsageRequest;->template:Landroid/net/NetworkTemplate;

    invoke-direct {p1, p0, p2, v0, v1}, Landroid/net/DataUsageRequest;-><init>(ILandroid/net/NetworkTemplate;J)V

    return-object p1
.end method

.method private buildRequestInfo(Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;
    .registers 15

    const/4 v0, 0x1

    if-gt p6, v0, :cond_10

    .line 242
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$UserUsageRequestInfo;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$UserUsageRequestInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)V

    return-object v0

    :cond_10
    const/4 v0, 0x2

    if-lt p6, v0, :cond_20

    .line 250
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$NetworkUsageRequestInfo;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move-object v6, p5

    move v7, p6

    invoke-direct/range {v0 .. v7}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$NetworkUsageRequestInfo;-><init>(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)V

    return-object v0

    .line 247
    :cond_20
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "accessLevel "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " is less than DEVICESUMMARY."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getHandler()Landroid/os/Handler;
    .registers 4

    .line 132
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_1d

    .line 133
    monitor-enter p0

    .line 134
    :try_start_5
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mHandler:Landroid/os/Handler;

    if-nez v0, :cond_19

    .line 136
    new-instance v0, Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->getHandlerLooperLocked()Landroid/os/Looper;

    move-result-object v1

    iget-object v2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mHandlerCallback:Landroid/os/Handler$Callback;

    invoke-direct {v0, v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    iput-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mHandler:Landroid/os/Handler;

    goto :goto_19

    :catchall_17
    move-exception v0

    goto :goto_1b

    .line 138
    :cond_19
    :goto_19
    monitor-exit p0

    goto :goto_1d

    :goto_1b
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_5 .. :try_end_1c} :catchall_17

    throw v0

    .line 140
    :cond_1d
    :goto_1d
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private handleRegister(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;)V
    .registers 3

    .line 184
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequests:Landroid/util/SparseArray;

    iget-object v0, p1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mRequest:Landroid/net/DataUsageRequest;

    iget v0, v0, Landroid/net/DataUsageRequest;->requestId:I

    invoke-virtual {p0, v0, p1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method private handleUnregister(Landroid/net/DataUsageRequest;I)V
    .registers 6

    .line 194
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequests:Landroid/util/SparseArray;

    iget v1, p1, Landroid/net/DataUsageRequest;->requestId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;

    .line 195
    const-string v1, "NetworkStatsObservers"

    if-nez v0, :cond_20

    .line 196
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Trying to unregister unknown request "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_20
    const/16 v2, 0x3e8

    if-eq v2, p2, :cond_42

    .line 199
    iget v2, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingUid:I

    if-eq v2, p2, :cond_42

    .line 200
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "Caller uid "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " is not owner of "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 204
    :cond_42
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "Unregistering "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 205
    iget-object p2, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequests:Landroid/util/SparseArray;

    iget p1, p1, Landroid/net/DataUsageRequest;->requestId:I

    invoke-virtual {p2, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 206
    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequestsPerUid:Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;

    iget p1, v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->mCallingUid:I

    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->decrementCountOrThrow(I)V

    .line 207
    invoke-static {v0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->-$$Nest$munlinkDeathRecipient(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;)V

    const/4 p0, 0x1

    .line 208
    invoke-static {v0, p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->-$$Nest$mcallCallback(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;I)V

    return-void
.end method

.method private handleUpdateStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V
    .registers 4

    .line 212
    iget-object v0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequests:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_20

    :cond_9
    const/4 v0, 0x0

    .line 216
    :goto_a
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequests:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 217
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequests:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;

    .line 218
    invoke-static {v1, p1}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;->-$$Nest$mupdateStats(Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_20
    :goto_20
    return-void
.end method


# virtual methods
.method public dump(Landroid/net/connectivity/android/util/IndentingPrintWriter;)V
    .registers 5

    const/4 v0, 0x0

    .line 483
    :goto_1
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequests:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    const/16 v2, 0xc8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v0, v1, :cond_1b

    .line 484
    iget-object v1, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequests:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1b
    return-void
.end method

.method protected getHandlerLooperLocked()Landroid/os/Looper;
    .registers 2

    .line 150
    new-instance p0, Landroid/os/HandlerThread;

    const-string v0, "NetworkStatsObservers"

    invoke-direct {p0, v0}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 151
    invoke-virtual {p0}, Landroid/os/HandlerThread;->start()V

    .line 152
    invoke-virtual {p0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p0

    return-object p0
.end method

.method public register(Landroid/content/Context;Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)Landroid/net/DataUsageRequest;
    .registers 8

    .line 97
    invoke-direct {p0, p1, p2, p5}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->buildRequest(Landroid/content/Context;Landroid/net/DataUsageRequest;I)Landroid/net/DataUsageRequest;

    move-result-object p1

    move-object p2, p3

    move p3, p4

    move p4, p5

    move-object p5, p6

    move p6, p7

    .line 98
    invoke-direct/range {p0 .. p6}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->buildRequestInfo(Landroid/net/DataUsageRequest;Landroid/net/connectivity/android/net/netstats/IUsageCallback;IILjava/lang/String;I)Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$RequestInfo;

    move-result-object p2

    .line 100
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p5, "Registering observer for "

    invoke-direct {p3, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string p5, "NetworkStatsObservers"

    invoke-static {p5, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    iget-object p3, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mDataUsageRequestsPerUid:Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;

    invoke-virtual {p3, p4}, Landroid/net/connectivity/com/android/net/module/util/PerUidCounter;->incrementCountOrThrow(I)V

    .line 103
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->getHandler()Landroid/os/Handler;

    move-result-object p3

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mHandler:Landroid/os/Handler;

    const/4 p4, 0x1

    invoke-virtual {p0, p4, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p3, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-object p1
.end method

.method public unregister(Landroid/net/DataUsageRequest;I)V
    .registers 6

    .line 113
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    const/4 v2, 0x0

    invoke-virtual {p0, v1, p2, v2, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method

.method public updateStats(Landroid/net/NetworkStats;Landroid/net/NetworkStats;Landroid/util/ArrayMap;Landroid/util/ArrayMap;J)V
    .registers 14

    .line 126
    new-instance v0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-wide v5, p5

    invoke-direct/range {v0 .. v6}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers$StatsContext;-><init>(Landroid/net/NetworkStats;Landroid/net/NetworkStats;Landroid/util/ArrayMap;Landroid/util/ArrayMap;J)V

    .line 128
    invoke-direct {p0}, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->getHandler()Landroid/os/Handler;

    move-result-object p1

    iget-object p0, p0, Landroid/net/connectivity/com/android/server/net/NetworkStatsObservers;->mHandler:Landroid/os/Handler;

    const/4 p2, 0x3

    invoke-virtual {p0, p2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    return-void
.end method
