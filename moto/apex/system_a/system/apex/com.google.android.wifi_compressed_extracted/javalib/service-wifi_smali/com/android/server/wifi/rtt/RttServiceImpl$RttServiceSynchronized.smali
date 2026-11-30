.class Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;
.super Ljava/lang/Object;
.source "RttServiceImpl.java"


# instance fields
.field public mHandler:Landroid/os/Handler;

.field private mNextCommandId:I

.field private mRangingTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

.field private mRttRequestQueue:Ljava/util/List;

.field private mRttRequesterInfo:Ljava/util/Map;

.field final synthetic this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;


# direct methods
.method public static synthetic $r8$lambda$2VnmLr1HG5fiv8Fw3xtiP1uLQ1s(Landroid/net/wifi/rtt/ResponderConfig;)Z
    .registers 2

    .line 1762
    iget p0, p0, Landroid/net/wifi/rtt/ResponderConfig;->responderType:I

    const/4 v0, 0x4

    if-ne p0, v0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public static synthetic $r8$lambda$BJoK2uYtWqfHDvWShZ0vd4SYDk8(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->lambda$new$0()V

    return-void
.end method

.method public static synthetic $r8$lambda$nht-qa0p7OJok9h4FiKDwORYnjE(Ljava/lang/Integer;)I
    .registers 1

    .line 1669
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mcleanUpClientRequests(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;ILandroid/os/WorkSource;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->cleanUpClientRequests(ILandroid/os/WorkSource;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcleanUpOnDisable(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->cleanUpOnDisable()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mexecuteNextRangingRequestIfPossible(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->executeNextRangingRequestIfPossible(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monRangingResults(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;ILjava/util/List;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->onRangingResults(ILjava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprocessReceivedAwarePeerMacAddresses(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->processReceivedAwarePeerMacAddresses(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mqueueRangingRequest(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;ILandroid/os/WorkSource;Landroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V
    .registers 11

    .line 0
    invoke-direct/range {p0 .. p10}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->queueRangingRequest(ILandroid/os/WorkSource;Landroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V

    return-void
.end method

.method constructor <init>(Lcom/android/server/wifi/rtt/RttServiceImpl;Landroid/os/Looper;)V
    .registers 6

    .line 1220
    iput-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x3e8

    .line 1215
    iput v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mNextCommandId:I

    .line 1216
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequesterInfo:Ljava/util/Map;

    .line 1217
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    const/4 v0, 0x0

    .line 1218
    iput-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRangingTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    .line 1221
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    .line 1222
    new-instance p2, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;)V

    const-string v2, "RttServiceImpl HAL Ranging Timeout"

    invoke-direct {p2, p1, v0, v2, v1}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;-><init>(Landroid/content/Context;Landroid/os/Handler;Ljava/lang/String;Ljava/lang/Runnable;)V

    iput-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRangingTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    return-void
.end method

.method private cancelRanging(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)V
    .registers 5

    .line 1229
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1230
    iget-object v1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    iget-object v1, v1, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/rtt/ResponderConfig;

    .line 1231
    iget-object v2, v2, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 1234
    :cond_1f
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object v1

    if-eqz v1, :cond_33

    .line 1235
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object p0

    iget p1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->cmdId:I

    invoke-virtual {p0, p1, v0}, Lcom/android/server/wifi/hal/WifiRttController;->rangeCancel(ILjava/util/ArrayList;)Z

    return-void

    .line 1237
    :cond_33
    const-string p0, "RttServiceImpl"

    const-string p1, "Could not call cancelRanging, rttControllerHal is null"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private cleanUpClientRequests(ILandroid/os/WorkSource;)V
    .registers 10

    .line 1279
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->listIterator()Ljava/util/ListIterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    .line 1280
    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/ListIterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_5e

    .line 1281
    invoke-interface {v0}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    .line 1283
    iget v5, v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->uid:I

    if-ne v5, p1, :cond_1b

    move v5, v4

    goto :goto_1c

    :cond_1b
    move v5, v1

    .line 1284
    :goto_1c
    iget-object v6, v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->workSource:Landroid/os/WorkSource;

    if-eqz v6, :cond_2e

    if-eqz p2, :cond_2e

    .line 1285
    invoke-virtual {v6, p2}, Landroid/os/WorkSource;->remove(Landroid/os/WorkSource;)Z

    .line 1286
    iget-object v6, v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->workSource:Landroid/os/WorkSource;

    invoke-virtual {v6}, Landroid/os/WorkSource;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2e

    move v5, v4

    :cond_2e
    if-eqz v5, :cond_8

    .line 1292
    iget-boolean v5, v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dispatchedToNative:Z

    if-nez v5, :cond_3f

    .line 1293
    invoke-interface {v0}, Ljava/util/ListIterator;->remove()V

    .line 1294
    iget-object v4, v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->binder:Landroid/os/IBinder;

    iget-object v3, v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dr:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v4, v3, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    goto :goto_8

    .line 1297
    :cond_3f
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "Client death - cancelling RTT operation in progress: cmdId="

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v5, v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->cmdId:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "RttServiceImpl"

    invoke-static {v5, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1299
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRangingTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-virtual {v2}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    .line 1300
    invoke-direct {p0, v3}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->cancelRanging(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)V

    move v2, v4

    goto :goto_8

    :cond_5e
    if-eqz v2, :cond_63

    .line 1312
    invoke-direct {p0, v4}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->executeNextRangingRequestIfPossible(Z)V

    :cond_63
    return-void
.end method

.method private cleanUpOnDisable()V
    .registers 6

    .line 1243
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    .line 1245
    :try_start_12
    iget-boolean v2, v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dispatchedToNative:Z

    if-eqz v2, :cond_1c

    .line 1249
    invoke-direct {p0, v1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->cancelRanging(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)V

    goto :goto_1c

    :catch_1a
    move-exception v2

    goto :goto_2d

    .line 1251
    :cond_1c
    :goto_1c
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v2

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    .line 1253
    iget-object v2, v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    const/4 v3, 0x2

    invoke-interface {v2, v3}, Landroid/net/wifi/rtt/IRttCallback;->onRangingFailure(I)V
    :try_end_2c
    .catch Landroid/os/RemoteException; {:try_start_12 .. :try_end_2c} :catch_1a

    goto :goto_40

    .line 1256
    :goto_2d
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "RttServiceSynchronized.startRanging: disabled, callback failed -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RttServiceImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1259
    :goto_40
    iget-object v2, v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->binder:Landroid/os/IBinder;

    iget-object v1, v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dr:Landroid/os/IBinder$DeathRecipient;

    const/4 v3, 0x0

    invoke-interface {v2, v1, v3}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    goto :goto_6

    .line 1261
    :cond_49
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1262
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRangingTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    return-void
.end method

.method private executeNextRangingRequestIfPossible(Z)V
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_22

    .line 1427
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_13

    .line 1428
    const-string p1, "RttServiceImpl"

    const-string v1, "executeNextRangingRequestIfPossible: pop requested - but empty queue!? Ignoring pop."

    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_22

    .line 1431
    :cond_13
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    .line 1432
    iget-object v1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->binder:Landroid/os/IBinder;

    iget-object p1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dr:Landroid/os/IBinder$DeathRecipient;

    invoke-interface {v1, p1, v0}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 1436
    :cond_22
    :goto_22
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_2b

    goto :goto_3f

    .line 1442
    :cond_2b
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    .line 1443
    iget-boolean v0, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->peerHandlesTranslated:Z

    if-nez v0, :cond_3f

    iget-boolean v0, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dispatchedToNative:Z

    if-eqz v0, :cond_3c

    goto :goto_3f

    .line 1451
    :cond_3c
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->startRanging(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)V

    :cond_3f
    :goto_3f
    return-void
.end method

.method private isRequestorSpamming(Landroid/os/WorkSource;)Z
    .registers 10

    .line 1384
    new-instance v0, Landroid/util/SparseIntArray;

    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 1386
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_54

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    move v5, v3

    .line 1387
    :goto_1a
    iget-object v6, v2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->workSource:Landroid/os/WorkSource;

    invoke-virtual {v6}, Landroid/os/WorkSource;->size()I

    move-result v6

    .line 1392
    iget-object v7, v2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->workSource:Landroid/os/WorkSource;

    if-ge v5, v6, :cond_33

    .line 1388
    invoke-virtual {v7, v5}, Landroid/os/WorkSource;->getUid(I)I

    move-result v6

    .line 1389
    invoke-virtual {v0, v6}, Landroid/util/SparseIntArray;->get(I)I

    move-result v7

    add-int/2addr v7, v4

    invoke-virtual {v0, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    .line 1392
    :cond_33
    invoke-virtual {v7}, Landroid/os/WorkSource;->getWorkChains()Ljava/util/List;

    move-result-object v2

    if-eqz v2, :cond_b

    .line 1394
    :goto_39
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_b

    .line 1395
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/WorkSource$WorkChain;

    invoke-virtual {v5}, Landroid/os/WorkSource$WorkChain;->getAttributionUid()I

    move-result v5

    .line 1396
    invoke-virtual {v0, v5}, Landroid/util/SparseIntArray;->get(I)I

    move-result v6

    add-int/2addr v6, v4

    invoke-virtual {v0, v5, v6}, Landroid/util/SparseIntArray;->put(II)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_39

    :cond_54
    move v1, v3

    .line 1401
    :goto_55
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v2

    const/16 v5, 0x14

    if-ge v1, v2, :cond_6b

    .line 1402
    invoke-virtual {p1, v1}, Landroid/os/WorkSource;->getUid(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    if-ge v2, v5, :cond_68

    return v3

    :cond_68
    add-int/lit8 v1, v1, 0x1

    goto :goto_55

    .line 1407
    :cond_6b
    invoke-virtual {p1}, Landroid/os/WorkSource;->getWorkChains()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_8c

    move v2, v3

    .line 1409
    :goto_72
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v2, v6, :cond_8c

    .line 1410
    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/WorkSource$WorkChain;

    invoke-virtual {v6}, Landroid/os/WorkSource$WorkChain;->getAttributionUid()I

    move-result v6

    .line 1411
    invoke-virtual {v0, v6}, Landroid/util/SparseIntArray;->get(I)I

    move-result v6

    if-ge v6, v5, :cond_89

    return v3

    :cond_89
    add-int/lit8 v2, v2, 0x1

    goto :goto_72

    .line 1417
    :cond_8c
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/rtt/RttServiceImpl;)Z

    move-result p0

    if-eqz p0, :cond_af

    .line 1418
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "isRequestorSpamming: ws="

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, ", someone is spamming: "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "RttServiceImpl"

    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_af
    return v4
.end method

.method private synthetic lambda$new$0()V
    .registers 1

    .line 1224
    invoke-direct {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->timeoutRangingRequest()V

    return-void
.end method

.method private onRangingResults(ILjava/util/List;)V
    .registers 13

    .line 1741
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, "RttServiceImpl"

    if-nez v0, :cond_10

    .line 1742
    const-string p0, "RttServiceSynchronized.onRangingResults: no current RTT request pending!?"

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1746
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRangingTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->cancel()V

    .line 1747
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    .line 1755
    iget v3, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->cmdId:I

    if-eq v3, p1, :cond_3e

    .line 1756
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "RttServiceSynchronized.onRangingResults: cmdId="

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", does not match pending RTT request cmdId="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->cmdId:I

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1761
    :cond_3e
    iget-object p1, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    iget-object p1, p1, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object p1

    new-instance v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p1, v3}, Ljava/util/stream/Stream;->allMatch(Ljava/util/function/Predicate;)Z

    move-result p1

    const/4 v3, 0x1

    if-eqz p1, :cond_69

    .line 1764
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastT()Z

    move-result p1

    if-eqz p1, :cond_69

    .line 1767
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p1

    iget-object v4, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->attributionSource:Ljava/lang/Object;

    check-cast v4, Landroid/content/AttributionSource;

    const-string v5, "wifi aware on ranging result"

    invoke-virtual {p1, v4, v3, v5}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkNearbyDevicesPermission(Landroid/content/AttributionSource;ZLjava/lang/String;)Z

    move-result p1

    goto :goto_6a

    :cond_69
    move p1, v2

    :goto_6a
    if-nez p1, :cond_8e

    .line 1772
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object v4

    iget-object v5, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callingPackage:Ljava/lang/String;

    iget-object v6, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callingFeatureId:Ljava/lang/String;

    iget v7, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->uid:I

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 1773
    invoke-virtual/range {v4 .. v9}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->checkCallersLocationPermission(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_8d

    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiPermissionsUtil(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/util/WifiPermissionsUtil;

    move-result-object p1

    .line 1777
    invoke-virtual {p1}, Lcom/android/server/wifi/util/WifiPermissionsUtil;->isLocationModeEnabled()Z

    move-result p1

    if-eqz p1, :cond_8d

    move v2, v3

    :cond_8d
    move p1, v2

    :cond_8e
    if-eqz p1, :cond_c7

    .line 1781
    :try_start_90
    iget-object p1, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    iget-boolean v2, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->isCalledFromPrivilegedContext:Z

    invoke-direct {p0, p1, p2, v2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->postProcessResults(Landroid/net/wifi/rtt/RangingRequest;Ljava/util/List;Z)Ljava/util/List;

    move-result-object p1

    .line 1783
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v2

    invoke-virtual {v2, v3}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    .line 1784
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v2

    iget-object v4, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    iget-object v5, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v5}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v5

    .line 1785
    invoke-virtual {v5}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v5

    iget-object v7, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v7}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmLastRequestTimestamp(Lcom/android/server/wifi/rtt/RttServiceImpl;)J

    move-result-wide v7

    sub-long/2addr v5, v7

    long-to-int v5, v5

    .line 1784
    invoke-virtual {v2, v4, p2, v5}, Lcom/android/server/wifi/rtt/RttMetrics;->recordResult(Landroid/net/wifi/rtt/RangingRequest;Ljava/util/List;I)V

    .line 1790
    iget-object p2, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    invoke-interface {p2, p1}, Landroid/net/wifi/rtt/IRttCallback;->onRangingResults(Ljava/util/List;)V

    goto :goto_ee

    :catch_c4
    move-exception v0

    move-object p1, v0

    goto :goto_dd

    .line 1792
    :cond_c7
    const-string p1, "RttServiceSynchronized.onRangingResults: location permission revoked - not forwarding results"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1794
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    .line 1796
    iget-object p1, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    invoke-interface {p1, v3}, Landroid/net/wifi/rtt/IRttCallback;->onRangingFailure(I)V
    :try_end_dc
    .catch Landroid/os/RemoteException; {:try_start_90 .. :try_end_dc} :catch_c4

    goto :goto_ee

    .line 1800
    :goto_dd
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "RttServiceSynchronized.onRangingResults: callback exception -- "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1804
    :goto_ee
    invoke-direct {p0, v3}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->executeNextRangingRequestIfPossible(Z)V

    return-void
.end method

.method private postProcessResults(Landroid/net/wifi/rtt/RangingRequest;Ljava/util/List;Z)Ljava/util/List;
    .registers 13

    .line 1815
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 1816
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_9
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/rtt/RangingResult;

    .line 1817
    invoke-virtual {v1}, Landroid/net/wifi/rtt/RangingResult;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v2

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    .line 1820
    :cond_1d
    new-instance p2, Ljava/util/ArrayList;

    iget-object v1, p1, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {p2, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 1822
    iget-object p1, p1, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1ae

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/rtt/ResponderConfig;

    .line 1823
    iget-object v2, v1, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/rtt/RangingResult;

    if-eqz v2, :cond_15b

    .line 1824
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getStatus()I

    move-result v3

    if-eqz v3, :cond_4c

    goto/16 :goto_15b

    .line 1849
    :cond_4c
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getLci()[B

    move-result-object v3

    .line 1850
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getLcr()[B

    move-result-object v4

    .line 1852
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getUnverifiedResponderLocation()Landroid/net/wifi/rtt/ResponderLocation;

    move-result-object v5

    if-eqz v5, :cond_5c

    if-nez p3, :cond_5e

    :cond_5c
    const/4 v3, 0x0

    move-object v4, v3

    .line 1857
    :cond_5e
    new-instance v6, Landroid/net/wifi/rtt/RangingResult$Builder;

    invoke-direct {v6}, Landroid/net/wifi/rtt/RangingResult$Builder;-><init>()V

    const/4 v7, 0x0

    .line 1858
    invoke-virtual {v6, v7}, Landroid/net/wifi/rtt/RangingResult$Builder;->setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v7

    .line 1859
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getDistanceMm()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v7

    .line 1860
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getDistanceStdDevMm()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setDistanceStdDevMm(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v7

    .line 1861
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getRssi()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRssi(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v7

    .line 1863
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getNumAttemptedMeasurements()I

    move-result v8

    .line 1862
    invoke-virtual {v7, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumAttemptedMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v7

    .line 1865
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getNumSuccessfulMeasurements()I

    move-result v8

    .line 1864
    invoke-virtual {v7, v8}, Landroid/net/wifi/rtt/RangingResult$Builder;->setNumSuccessfulMeasurements(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v7

    .line 1866
    invoke-virtual {v7, v3}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLci([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1867
    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/RangingResult$Builder;->setLcr([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1868
    invoke-virtual {v3, v5}, Landroid/net/wifi/rtt/RangingResult$Builder;->setUnverifiedResponderLocation(Landroid/net/wifi/rtt/ResponderLocation;)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1869
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getRangingTimestampMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingTimestampMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1870
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->is80211mcMeasurement()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211mcMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1872
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getMeasurementChannelFrequencyMHz()I

    move-result v4

    .line 1871
    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMeasurementChannelFrequencyMHz(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1873
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getMeasurementBandwidth()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMeasurementBandwidth(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1874
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->is80211azNtbMeasurement()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azNtbMeasurement(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1876
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getMinTimeBetweenNtbMeasurementsMicros()J

    move-result-wide v4

    .line 1875
    invoke-virtual {v3, v4, v5}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMinTimeBetweenNtbMeasurementsMicros(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1878
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getMaxTimeBetweenNtbMeasurementsMicros()J

    move-result-wide v4

    .line 1877
    invoke-virtual {v3, v4, v5}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMaxTimeBetweenNtbMeasurementsMicros(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1880
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->get80211azInitiatorTxLtfRepetitionsCount()I

    move-result v4

    .line 1879
    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azInitiatorTxLtfRepetitionsCount(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1882
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->get80211azResponderTxLtfRepetitionsCount()I

    move-result v4

    .line 1881
    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azResponderTxLtfRepetitionsCount(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1884
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->get80211azNumberOfTxSpatialStreams()I

    move-result v4

    .line 1883
    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azNumberOfTxSpatialStreams(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v3

    .line 1886
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->get80211azNumberOfRxSpatialStreams()I

    move-result v4

    .line 1885
    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/RangingResult$Builder;->set80211azNumberOfRxSpatialStreams(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1887
    iget-object v3, v1, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-nez v3, :cond_ff

    .line 1888
    invoke-virtual {v1}, Landroid/net/wifi/rtt/ResponderConfig;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/RangingResult$Builder;

    goto :goto_102

    .line 1890
    :cond_ff
    invoke-virtual {v6, v3}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPeerHandle(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1892
    :goto_102
    invoke-static {}, Lcom/android/wifi/x/com/android/modules/utils/build/SdkLevel;->isAtLeastV()Z

    move-result v1

    if-eqz v1, :cond_11f

    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getVendorData()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_11f

    .line 1893
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getVendorData()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11f

    .line 1894
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getVendorData()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setVendorData(Ljava/util/List;)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1897
    :cond_11f
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->isRangingFrameProtected()Z

    move-result v1

    invoke-virtual {v6, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingFrameProtected(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1898
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->isRangingAuthenticated()Z

    move-result v3

    invoke-virtual {v1, v3}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRangingAuthenticated(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1899
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->isSecureHeLtfEnabled()Z

    move-result v3

    invoke-virtual {v1, v3}, Landroid/net/wifi/rtt/RangingResult$Builder;->setSecureHeLtfEnabled(Z)Landroid/net/wifi/rtt/RangingResult$Builder;

    move-result-object v1

    .line 1901
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getSecureHeLtfProtocolVersion()I

    move-result v3

    .line 1900
    invoke-virtual {v1, v3}, Landroid/net/wifi/rtt/RangingResult$Builder;->setSecureHeLtfProtocolVersion(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1902
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getPasnComebackCookie()[B

    move-result-object v1

    if-eqz v1, :cond_152

    .line 1903
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getPasnComebackCookie()[B

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPasnComebackCookie([B)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1905
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getPasnComebackAfterMillis()J

    move-result-wide v1

    .line 1904
    invoke-virtual {v6, v1, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPasnComebackAfterMillis(J)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1907
    :cond_152
    invoke-virtual {v6}, Landroid/net/wifi/rtt/RangingResult$Builder;->build()Landroid/net/wifi/rtt/RangingResult;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2e

    .line 1826
    :cond_15b
    :goto_15b
    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmVerboseLoggingEnabled(Lcom/android/server/wifi/rtt/RttServiceImpl;)Z

    move-result v3

    if-eqz v3, :cond_178

    .line 1827
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "postProcessResults: missing="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, v1, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "RttServiceImpl"

    invoke-static {v4, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1829
    :cond_178
    new-instance v3, Landroid/net/wifi/rtt/RangingResult$Builder;

    invoke-direct {v3}, Landroid/net/wifi/rtt/RangingResult$Builder;-><init>()V

    if-eqz v2, :cond_192

    .line 1830
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getStatus()I

    move-result v4

    const/16 v5, 0xc

    if-ne v4, v5, :cond_192

    .line 1832
    invoke-virtual {v3, v5}, Landroid/net/wifi/rtt/RangingResult$Builder;->setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1834
    invoke-virtual {v2}, Landroid/net/wifi/rtt/RangingResult;->getRetryAfterDurationMillis()I

    move-result v2

    .line 1833
    invoke-virtual {v3, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setRetryAfterDurationMillis(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    goto :goto_196

    :cond_192
    const/4 v2, 0x1

    .line 1836
    invoke-virtual {v3, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setStatus(I)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1838
    :goto_196
    iget-object v2, v1, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-nez v2, :cond_1a2

    .line 1839
    invoke-virtual {v1}, Landroid/net/wifi/rtt/ResponderConfig;->getMacAddress()Landroid/net/MacAddress;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/net/wifi/rtt/RangingResult$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/RangingResult$Builder;

    goto :goto_1a5

    .line 1841
    :cond_1a2
    invoke-virtual {v3, v2}, Landroid/net/wifi/rtt/RangingResult$Builder;->setPeerHandle(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/RangingResult$Builder;

    .line 1843
    :goto_1a5
    invoke-virtual {v3}, Landroid/net/wifi/rtt/RangingResult$Builder;->build()Landroid/net/wifi/rtt/RangingResult;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_2e

    :cond_1ae
    return-object p2
.end method

.method private preExecThrottleCheck(Landroid/os/WorkSource;Ljava/lang/String;)Z
    .registers 12

    const/4 v0, 0x0

    move v1, v0

    .line 1534
    :goto_2
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v2

    const/16 v3, 0x7d

    const/4 v4, 0x1

    if-ge v1, v2, :cond_20

    .line 1535
    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmActivityManager(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/app/ActivityManager;

    move-result-object v2

    invoke-virtual {p1, v1}, Landroid/os/WorkSource;->getUid(I)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/app/ActivityManager;->getUidImportance(I)I

    move-result v2

    if-gt v2, v3, :cond_1d

    move v1, v0

    goto :goto_21

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_20
    move v1, v4

    .line 1546
    :goto_21
    invoke-virtual {p1}, Landroid/os/WorkSource;->getWorkChains()Ljava/util/List;

    move-result-object v2

    if-eqz v1, :cond_4b

    if-eqz v2, :cond_4b

    move v5, v0

    .line 1548
    :goto_2a
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_4b

    .line 1549
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/os/WorkSource$WorkChain;

    .line 1550
    iget-object v7, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v7}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmActivityManager(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/app/ActivityManager;

    move-result-object v7

    invoke-virtual {v6}, Landroid/os/WorkSource$WorkChain;->getAttributionUid()I

    move-result v6

    invoke-virtual {v7, v6}, Landroid/app/ActivityManager;->getUidImportance(I)I

    move-result v6

    if-gt v6, v3, :cond_48

    move v1, v0

    goto :goto_4b

    :cond_48
    add-int/lit8 v5, v5, 0x1

    goto :goto_2a

    :cond_4b
    :goto_4b
    if-eqz v1, :cond_6f

    .line 1563
    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v5, 0x7f010002

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    .line 1565
    array-length v5, v3

    move v6, v0

    :goto_60
    if-ge v6, v5, :cond_6f

    aget-object v7, v3, v6

    .line 1566
    invoke-static {v7, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_6c

    move v1, v0

    goto :goto_6f

    :cond_6c
    add-int/lit8 v6, v6, 0x1

    goto :goto_60

    .line 1576
    :cond_6f
    :goto_6f
    iget-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p2}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmContext(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v3, 0x7f05007c

    invoke-virtual {p2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p2

    .line 1578
    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v3

    .line 1579
    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    int-to-long v7, p2

    sub-long/2addr v5, v7

    if-eqz v1, :cond_e8

    move p2, v0

    .line 1581
    :goto_8f
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v1

    if-ge p2, v1, :cond_b3

    .line 1582
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequesterInfo:Ljava/util/Map;

    invoke-virtual {p1, p2}, Landroid/os/WorkSource;->getUid(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;

    if-eqz v1, :cond_b1

    .line 1583
    iget-wide v7, v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;->lastRangingExecuted:J

    cmp-long v1, v7, v5

    if-gez v1, :cond_ae

    goto :goto_b1

    :cond_ae
    add-int/lit8 p2, p2, 0x1

    goto :goto_8f

    :cond_b1
    :goto_b1
    move p2, v4

    goto :goto_b4

    :cond_b3
    move p2, v0

    :goto_b4
    if-eqz v2, :cond_b8

    move v1, v4

    goto :goto_b9

    :cond_b8
    move v1, v0

    :goto_b9
    xor-int/lit8 v3, p2, 0x1

    and-int/2addr v1, v3

    if-eqz v1, :cond_e7

    move v1, v0

    .line 1590
    :goto_bf
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_e7

    .line 1591
    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/WorkSource$WorkChain;

    .line 1592
    iget-object v7, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequesterInfo:Ljava/util/Map;

    invoke-virtual {v3}, Landroid/os/WorkSource$WorkChain;->getAttributionUid()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;

    if-eqz v3, :cond_e8

    .line 1593
    iget-wide v7, v3, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;->lastRangingExecuted:J

    cmp-long v3, v7, v5

    if-gez v3, :cond_e4

    goto :goto_e8

    :cond_e4
    add-int/lit8 v1, v1, 0x1

    goto :goto_bf

    :cond_e7
    move v4, p2

    :cond_e8
    :goto_e8
    if-eqz v4, :cond_166

    move p2, v0

    .line 1606
    :goto_eb
    invoke-virtual {p1}, Landroid/os/WorkSource;->size()I

    move-result v1

    const/4 v3, 0x0

    if-ge p2, v1, :cond_125

    .line 1607
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequesterInfo:Ljava/util/Map;

    invoke-virtual {p1, p2}, Landroid/os/WorkSource;->getUid(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;

    if-nez v1, :cond_116

    .line 1609
    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;

    invoke-direct {v1, v3}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl-IA;)V

    .line 1610
    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequesterInfo:Ljava/util/Map;

    invoke-virtual {p1, p2}, Landroid/os/WorkSource;->getUid(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1612
    :cond_116
    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    iput-wide v5, v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;->lastRangingExecuted:J

    add-int/lit8 p2, p2, 0x1

    goto :goto_eb

    :cond_125
    if-eqz v2, :cond_166

    .line 1616
    :goto_127
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p1

    if-ge v0, p1, :cond_166

    .line 1617
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/WorkSource$WorkChain;

    .line 1618
    iget-object p2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequesterInfo:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/os/WorkSource$WorkChain;->getAttributionUid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;

    if-nez p2, :cond_157

    .line 1620
    new-instance p2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;

    invoke-direct {p2, v3}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl-IA;)V

    .line 1621
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequesterInfo:Ljava/util/Map;

    invoke-virtual {p1}, Landroid/os/WorkSource$WorkChain;->getAttributionUid()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1623
    :cond_157
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object p1

    invoke-virtual {p1}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v5

    iput-wide v5, p2, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequesterInfo;->lastRangingExecuted:J

    add-int/lit8 v0, v0, 0x1

    goto :goto_127

    :cond_166
    return v4
.end method

.method private processAwarePeerHandles(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)Z
    .registers 7

    .line 1643
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1644
    iget-object v1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    iget-object v1, v1, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/rtt/ResponderConfig;

    .line 1645
    iget-object v3, v2, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-eqz v3, :cond_d

    iget-object v2, v2, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    if-nez v2, :cond_d

    .line 1646
    iget v2, v3, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 1650
    :cond_2b
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_33

    const/4 p0, 0x0

    return p0

    .line 1654
    :cond_33
    iget-boolean v1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->peerHandlesTranslated:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_76

    .line 1655
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "processAwarePeerHandles: request="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ": PeerHandles translated - but information still missing!?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "RttServiceImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1658
    :try_start_50
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v0

    const/4 v3, 0x7

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    .line 1660
    iget-object p1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    invoke-interface {p1, v2}, Landroid/net/wifi/rtt/IRttCallback;->onRangingFailure(I)V
    :try_end_5f
    .catch Landroid/os/RemoteException; {:try_start_50 .. :try_end_5f} :catch_60

    goto :goto_72

    :catch_60
    move-exception p1

    .line 1662
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "processAwarePeerHandles: onRangingResults failure -- "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1664
    :goto_72
    invoke-direct {p0, v2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->executeNextRangingRequestIfPossible(Z)V

    return v2

    .line 1668
    :cond_76
    iput-boolean v2, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->peerHandlesTranslated:Z

    .line 1669
    invoke-interface {v0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToInt(Ljava/util/function/ToIntFunction;)Ljava/util/stream/IntStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/IntStream;->toArray()[I

    move-result-object v0

    .line 1670
    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmAwareManager(Lcom/android/server/wifi/rtt/RttServiceImpl;)Landroid/net/wifi/aware/WifiAwareManager;

    move-result-object v1

    iget v3, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->uid:I

    new-instance v4, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;

    invoke-direct {v4, p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized$1;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)V

    invoke-virtual {v1, v3, v0, v4}, Landroid/net/wifi/aware/WifiAwareManager;->requestMacAddresses(I[ILandroid/net/wifi/aware/IWifiAwareMacAddressProvider;)V

    return v2
.end method

.method private processReceivedAwarePeerMacAddresses(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;[Landroid/net/wifi/aware/MacAddrMapping;)V
    .registers 11

    .line 1696
    new-instance v0, Landroid/net/wifi/rtt/RangingRequest$Builder;

    invoke-direct {v0}, Landroid/net/wifi/rtt/RangingRequest$Builder;-><init>()V

    .line 1697
    iget-object v1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    iget-object v1, v1, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/wifi/rtt/ResponderConfig;

    .line 1698
    iget-object v3, v2, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    if-eqz v3, :cond_b3

    iget-object v3, v2, Landroid/net/wifi/rtt/ResponderConfig;->macAddress:Landroid/net/MacAddress;

    if-nez v3, :cond_b3

    .line 1700
    array-length v3, p2

    const/4 v4, 0x0

    :goto_23
    if-ge v4, v3, :cond_35

    aget-object v5, p2, v4

    .line 1701
    iget v6, v5, Landroid/net/wifi/aware/MacAddrMapping;->peerId:I

    iget-object v7, v2, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget v7, v7, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    if-ne v6, v7, :cond_32

    .line 1702
    iget-object v3, v5, Landroid/net/wifi/aware/MacAddrMapping;->macAddress:[B

    goto :goto_36

    :cond_32
    add-int/lit8 v4, v4, 0x1

    goto :goto_23

    :cond_35
    const/4 v3, 0x0

    :goto_36
    if-eqz v3, :cond_9a

    .line 1706
    array-length v4, v3

    const/4 v5, 0x6

    if-eq v4, v5, :cond_3d

    goto :goto_9a

    .line 1717
    :cond_3d
    new-instance v4, Landroid/net/wifi/rtt/ResponderConfig$Builder;

    invoke-direct {v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;-><init>()V

    .line 1718
    invoke-static {v3}, Landroid/net/MacAddress;->fromBytes([B)Landroid/net/MacAddress;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setMacAddress(Landroid/net/MacAddress;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    iget-object v4, v2, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    .line 1719
    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setPeerHandle(Landroid/net/wifi/aware/PeerHandle;)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    .line 1720
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getResponderType()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setResponderType(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    .line 1721
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->is80211mcSupported()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->set80211mcSupported(Z)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    .line 1722
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->is80211azNtbSupported()Z

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->set80211azNtbSupported(Z)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    .line 1723
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getChannelWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setChannelWidth(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    .line 1724
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getFrequencyMhz()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setFrequencyMhz(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    .line 1725
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getCenterFreq1Mhz()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setCenterFreq1Mhz(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    .line 1726
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getCenterFreq0Mhz()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setCenterFreq0Mhz(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v3

    .line 1727
    invoke-virtual {v2}, Landroid/net/wifi/rtt/ResponderConfig;->getPreamble()I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/net/wifi/rtt/ResponderConfig$Builder;->setPreamble(I)Landroid/net/wifi/rtt/ResponderConfig$Builder;

    move-result-object v2

    .line 1728
    new-instance v3, Landroid/net/wifi/rtt/ResponderConfig;

    invoke-direct {v3, v2}, Landroid/net/wifi/rtt/ResponderConfig;-><init>(Landroid/net/wifi/rtt/ResponderConfig$Builder;)V

    invoke-virtual {v0, v3}, Landroid/net/wifi/rtt/RangingRequest$Builder;->addResponder(Landroid/net/wifi/rtt/ResponderConfig;)Landroid/net/wifi/rtt/RangingRequest$Builder;

    goto/16 :goto_d

    .line 1707
    :cond_9a
    :goto_9a
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "processReceivedAwarePeerMacAddresses: received an invalid MAC address for peerId="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, v2, Landroid/net/wifi/rtt/ResponderConfig;->peerHandle:Landroid/net/wifi/aware/PeerHandle;

    iget v2, v2, Landroid/net/wifi/aware/PeerHandle;->peerId:I

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "RttServiceImpl"

    invoke-static {v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_d

    .line 1730
    :cond_b3
    invoke-virtual {v0, v2}, Landroid/net/wifi/rtt/RangingRequest$Builder;->addResponder(Landroid/net/wifi/rtt/ResponderConfig;)Landroid/net/wifi/rtt/RangingRequest$Builder;

    goto/16 :goto_d

    .line 1733
    :cond_b8
    iget-object p2, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    invoke-virtual {p2}, Landroid/net/wifi/rtt/RangingRequest;->getRttBurstSize()I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/net/wifi/rtt/RangingRequest$Builder;->setRttBurstSize(I)Landroid/net/wifi/rtt/RangingRequest$Builder;

    .line 1734
    invoke-virtual {v0}, Landroid/net/wifi/rtt/RangingRequest$Builder;->build()Landroid/net/wifi/rtt/RangingRequest;

    move-result-object p2

    iput-object p2, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    .line 1737
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->startRanging(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)V

    return-void
.end method

.method private queueRangingRequest(ILandroid/os/WorkSource;Landroid/os/IBinder;Landroid/os/IBinder$DeathRecipient;Ljava/lang/String;Ljava/lang/String;Landroid/net/wifi/rtt/RangingRequest;Landroid/net/wifi/rtt/IRttCallback;ZLjava/lang/Object;)V
    .registers 14

    .line 1345
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v0

    invoke-virtual {v0, p2, p7}, Lcom/android/server/wifi/rtt/RttMetrics;->recordRequest(Landroid/os/WorkSource;Landroid/net/wifi/rtt/RangingRequest;)V

    .line 1347
    invoke-direct {p0, p2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->isRequestorSpamming(Landroid/os/WorkSource;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_50

    .line 1348
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p5, "Work source "

    invoke-direct {p1, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, " is spamming, dropping request: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "RttServiceImpl"

    invoke-static {p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1350
    invoke-interface {p3, p4, v1}, Landroid/os/IBinder;->unlinkToDeath(Landroid/os/IBinder$DeathRecipient;I)Z

    .line 1352
    :try_start_2e
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object p0

    const/4 p1, 0x5

    invoke-virtual {p0, p1}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    const/4 p0, 0x1

    .line 1353
    invoke-interface {p8, p0}, Landroid/net/wifi/rtt/IRttCallback;->onRangingFailure(I)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_3c} :catch_3d

    return-void

    :catch_3d
    move-exception p0

    .line 1355
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "RttServiceSynchronized.queueRangingRequest: spamming, callback failed -- "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1361
    :cond_50
    new-instance v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    const/4 v2, 0x0

    invoke-direct {v0, v2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;-><init>(Lcom/android/server/wifi/rtt/RttServiceImpl-IA;)V

    .line 1362
    iput p1, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->uid:I

    .line 1363
    iput-object p2, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->workSource:Landroid/os/WorkSource;

    .line 1364
    iput-object p3, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->binder:Landroid/os/IBinder;

    .line 1365
    iput-object p4, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dr:Landroid/os/IBinder$DeathRecipient;

    .line 1366
    iput-object p5, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callingPackage:Ljava/lang/String;

    .line 1367
    iput-object p6, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callingFeatureId:Ljava/lang/String;

    .line 1368
    iput-object p7, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    .line 1369
    iput-object p8, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    .line 1370
    iput-boolean p9, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->isCalledFromPrivilegedContext:Z

    .line 1371
    iput-object p10, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->attributionSource:Ljava/lang/Object;

    .line 1372
    iget-object p1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1378
    invoke-direct {p0, v1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->executeNextRangingRequestIfPossible(Z)V

    return-void
.end method

.method private startRanging(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)V
    .registers 8

    .line 1459
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-virtual {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->isAvailable()Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "RttServiceImpl"

    if-nez v0, :cond_37

    .line 1460
    const-string v0, "RttServiceSynchronized.startRanging: disabled"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1462
    :try_start_10
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v0

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    .line 1464
    iget-object v0, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    const/4 v3, 0x2

    invoke-interface {v0, v3}, Landroid/net/wifi/rtt/IRttCallback;->onRangingFailure(I)V
    :try_end_20
    .catch Landroid/os/RemoteException; {:try_start_10 .. :try_end_20} :catch_21

    goto :goto_37

    :catch_21
    move-exception p1

    .line 1467
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "RttServiceSynchronized.startRanging: disabled, callback failed -- "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1469
    invoke-direct {p0, v1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->executeNextRangingRequestIfPossible(Z)V

    return-void

    .line 1474
    :cond_37
    :goto_37
    invoke-direct {p0, p1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->processAwarePeerHandles(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)Z

    move-result v0

    if-eqz v0, :cond_3e

    return-void

    .line 1482
    :cond_3e
    iget-object v0, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->workSource:Landroid/os/WorkSource;

    iget-object v3, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callingPackage:Ljava/lang/String;

    invoke-direct {p0, v0, v3}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->preExecThrottleCheck(Landroid/os/WorkSource;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_89

    .line 1483
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "RttServiceSynchronized.startRanging: execution throttled - nextRequest="

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ", mRttRequesterInfo="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequesterInfo:Ljava/util/Map;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1486
    :try_start_63
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v0

    const/4 v3, 0x5

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    .line 1487
    iget-object p1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    invoke-interface {p1, v1}, Landroid/net/wifi/rtt/IRttCallback;->onRangingFailure(I)V
    :try_end_72
    .catch Landroid/os/RemoteException; {:try_start_63 .. :try_end_72} :catch_73

    goto :goto_85

    :catch_73
    move-exception p1

    .line 1489
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "RttServiceSynchronized.startRanging: throttled, callback failed -- "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1492
    :goto_85
    invoke-direct {p0, v1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->executeNextRangingRequestIfPossible(Z)V

    return-void

    .line 1496
    :cond_89
    iget v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mNextCommandId:I

    add-int/lit8 v3, v0, 0x1

    iput v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mNextCommandId:I

    iput v0, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->cmdId:I

    .line 1497
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v3

    invoke-static {v0, v3, v4}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fputmLastRequestTimestamp(Lcom/android/server/wifi/rtt/RttServiceImpl;J)V

    .line 1498
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object v0

    if-eqz v0, :cond_d5

    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object v0

    iget v3, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->cmdId:I

    iget-object v4, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    .line 1499
    invoke-virtual {v0, v3, v4}, Lcom/android/server/wifi/hal/WifiRttController;->rangeRequest(ILandroid/net/wifi/rtt/RangingRequest;)Z

    move-result v0

    if-eqz v0, :cond_d5

    .line 1500
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRangingTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    iget-object v2, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v2}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmClock(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/Clock;

    move-result-object v2

    .line 1501
    invoke-virtual {v2}, Lcom/android/server/wifi/Clock;->getElapsedSinceBootMillis()J

    move-result-wide v2

    iget-object v4, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->request:Landroid/net/wifi/rtt/RangingRequest;

    iget-object v4, v4, Landroid/net/wifi/rtt/RangingRequest;->mRttPeers:Ljava/util/List;

    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmCapabilities(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController$Capabilities;

    move-result-object p0

    invoke-static {v4, p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->calculateRangeRequestTimeoutMs(Ljava/util/List;Lcom/android/server/wifi/hal/WifiRttController$Capabilities;)J

    move-result-wide v4

    add-long/2addr v2, v4

    .line 1500
    invoke-virtual {v0, v2, v3}, Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;->schedule(J)V

    goto :goto_10c

    .line 1504
    :cond_d5
    const-string v0, "RttServiceSynchronized.startRanging: native rangeRequest call failed"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1505
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object v0

    if-nez v0, :cond_e7

    .line 1506
    const-string v0, "mWifiRttController is null"

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1509
    :cond_e7
    :try_start_e7
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v0

    const/4 v3, 0x6

    invoke-virtual {v0, v3}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    .line 1511
    iget-object v0, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    invoke-interface {v0, v1}, Landroid/net/wifi/rtt/IRttCallback;->onRangingFailure(I)V
    :try_end_f6
    .catch Landroid/os/RemoteException; {:try_start_e7 .. :try_end_f6} :catch_f7

    goto :goto_109

    :catch_f7
    move-exception v0

    .line 1513
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "RttServiceSynchronized.startRanging: HAL request failed, callback failed -- "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1516
    :goto_109
    invoke-direct {p0, v1}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->executeNextRangingRequestIfPossible(Z)V

    .line 1518
    :goto_10c
    iput-boolean v1, p1, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dispatchedToNative:Z

    return-void
.end method

.method private timeoutRangingRequest()V
    .registers 6

    .line 1321
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const-string v1, "RttServiceImpl"

    if-nez v0, :cond_10

    .line 1322
    const-string p0, "RttServiceSynchronized.timeoutRangingRequest: but nothing in queue!?"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1325
    :cond_10
    iget-object v0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;

    .line 1326
    iget-boolean v2, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->dispatchedToNative:Z

    if-nez v2, :cond_23

    .line 1327
    const-string p0, "RttServiceSynchronized.timeoutRangingRequest: command not dispatched to native!?"

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1331
    :cond_23
    invoke-direct {p0, v0}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->cancelRanging(Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;)V

    const/4 v2, 0x1

    .line 1333
    :try_start_27
    iget-object v3, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v3}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object v3

    const/4 v4, 0x4

    invoke-virtual {v3, v4}, Lcom/android/server/wifi/rtt/RttMetrics;->recordOverallStatus(I)V

    .line 1334
    iget-object v0, v0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttRequestInfo;->callback:Landroid/net/wifi/rtt/IRttCallback;

    invoke-interface {v0, v2}, Landroid/net/wifi/rtt/IRttCallback;->onRangingFailure(I)V
    :try_end_36
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_36} :catch_37

    goto :goto_49

    :catch_37
    move-exception v0

    .line 1336
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "RttServiceSynchronized.timeoutRangingRequest: callback failed: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1338
    :goto_49
    invoke-direct {p0, v2}, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->executeNextRangingRequestIfPossible(Z)V

    return-void
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 6

    .line 1915
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mNextCommandId: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mNextCommandId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1916
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mRttRequesterInfo: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequesterInfo:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1917
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mRttRequestQueue: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRttRequestQueue:Ljava/util/List;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1918
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mRangingTimeoutMessage: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->mRangingTimeoutMessage:Lcom/android/wifi/x/com/android/internal/util/WakeupMessage;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1919
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mWifiRttController: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmWifiRttController(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/hal/WifiRttController;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1920
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "  mHalDeviceManager: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {v1}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmHalDeviceManager(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/HalDeviceManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1921
    iget-object p0, p0, Lcom/android/server/wifi/rtt/RttServiceImpl$RttServiceSynchronized;->this$0:Lcom/android/server/wifi/rtt/RttServiceImpl;

    invoke-static {p0}, Lcom/android/server/wifi/rtt/RttServiceImpl;->-$$Nest$fgetmRttMetrics(Lcom/android/server/wifi/rtt/RttServiceImpl;)Lcom/android/server/wifi/rtt/RttMetrics;

    move-result-object p0

    invoke-virtual {p0, p1, p2, p3}, Lcom/android/server/wifi/rtt/RttMetrics;->dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method
