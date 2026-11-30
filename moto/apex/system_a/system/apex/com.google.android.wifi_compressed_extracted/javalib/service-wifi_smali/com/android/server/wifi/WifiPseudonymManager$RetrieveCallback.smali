.class Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;
.super Ljava/lang/Object;
.source "WifiPseudonymManager.java"

# interfaces
.implements Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement$Callback;


# instance fields
.field final synthetic this$0:Lcom/android/server/wifi/WifiPseudonymManager;


# direct methods
.method private constructor <init>(Lcom/android/server/wifi/WifiPseudonymManager;)V
    .registers 2

    .line 501
    iput-object p1, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/wifi/WifiPseudonymManager;Lcom/android/server/wifi/WifiPseudonymManager-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;-><init>(Lcom/android/server/wifi/WifiPseudonymManager;)V

    return-void
.end method

.method private retryForConnectionError(I)V
    .registers 8

    .line 533
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmRetryTimesArrayForConnectionError(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/util/SparseIntArray;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 534
    sget-object v1, Lcom/android/server/wifi/WifiPseudonymManager;->RETRY_INTERVALS_FOR_CONNECTION_ERROR:[J

    array-length v2, v1

    if-lt v0, v2, :cond_2a

    .line 535
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "It has reached the maximum retry count "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " for connection error. Exit."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mvlogd(Lcom/android/server/wifi/WifiPseudonymManager;Ljava/lang/String;)V

    return-void

    .line 540
    :cond_2a
    aget-wide v1, v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 542
    iget-object v3, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v3}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmRetryTimesArrayForConnectionError(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/util/SparseIntArray;

    move-result-object v3

    invoke-virtual {v3, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 543
    iget-object v3, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "retryForConnectionError: Schedule retry "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " in "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " milliseconds"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mvlogd(Lcom/android/server/wifi/WifiPseudonymManager;Ljava/lang/String;)V

    .line 545
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mscheduleToRetrieveDelayed(Lcom/android/server/wifi/WifiPseudonymManager;IJ)V

    return-void
.end method

.method private retryForServerError(I)V
    .registers 8

    .line 549
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmRetryTimesArrayForServerError(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/util/SparseIntArray;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    .line 550
    sget-object v1, Lcom/android/server/wifi/WifiPseudonymManager;->RETRY_INTERVALS_FOR_SERVER_ERROR:[J

    array-length v2, v1

    if-lt v0, v2, :cond_2a

    .line 551
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "It has reached the maximum retry count "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " for server error. Exit."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mvlogd(Lcom/android/server/wifi/WifiPseudonymManager;Ljava/lang/String;)V

    return-void

    .line 555
    :cond_2a
    aget-wide v1, v1, v0

    add-int/lit8 v0, v0, 0x1

    .line 557
    iget-object v3, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v3}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmRetryTimesArrayForServerError(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/util/SparseIntArray;

    move-result-object v3

    invoke-virtual {v3, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 558
    iget-object v3, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "retryForServerError: Schedule retry "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " in "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " milliseconds"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mvlogd(Lcom/android/server/wifi/WifiPseudonymManager;Ljava/lang/String;)V

    .line 560
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {p0, p1, v1, v2}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mscheduleToRetrieveDelayed(Lcom/android/server/wifi/WifiPseudonymManager;IJ)V

    return-void
.end method


# virtual methods
.method public onFailure(IILjava/lang/String;)V
    .registers 7

    .line 519
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "RetrieveCallback.onFailure("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/android/server/wifi/entitlement/CarrierSpecificServiceEntitlement;->FAILURE_REASON_NAME:[Ljava/lang/String;

    aget-object v2, v2, p2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-string v0, "WifiPseudonymManager"

    invoke-static {v0, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 521
    iget-object p3, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    iget-object v0, p3, Lcom/android/server/wifi/WifiPseudonymManager;->mLastFailureTimestampArray:Landroid/util/SparseLongArray;

    invoke-static {p3}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmClock(Lcom/android/server/wifi/WifiPseudonymManager;)Lcom/android/server/wifi/Clock;

    move-result-object p3

    invoke-virtual {p3}, Lcom/android/server/wifi/Clock;->getWallClockMillis()J

    move-result-wide v1

    invoke-virtual {v0, p1, v1, v2}, Landroid/util/SparseLongArray;->put(IJ)V

    if-eqz p2, :cond_3e

    const/4 p3, 0x1

    if-eq p2, p3, :cond_3a

    return-void

    .line 527
    :cond_3a
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->retryForServerError(I)V

    return-void

    .line 524
    :cond_3e
    invoke-direct {p0, p1}, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->retryForConnectionError(I)V

    return-void
.end method

.method public onSuccess(ILcom/android/server/wifi/entitlement/PseudonymInfo;)V
    .registers 6

    .line 504
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "RetrieveCallback: OOB pseudonym is retrieved!!! for carrierId "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$mvlogd(Lcom/android/server/wifi/WifiPseudonymManager;Ljava/lang/String;)V

    .line 506
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-virtual {v0, p1, p2}, Lcom/android/server/wifi/WifiPseudonymManager;->setPseudonymAndScheduleRefresh(ILcom/android/server/wifi/entitlement/PseudonymInfo;)V

    .line 507
    iget-object v0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {v0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmPseudonymUpdatingListeners(Lcom/android/server/wifi/WifiPseudonymManager;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;

    .line 508
    invoke-virtual {p2}, Lcom/android/server/wifi/entitlement/PseudonymInfo;->getPseudonym()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Lcom/android/server/wifi/WifiPseudonymManager$PseudonymUpdatingListener;->onUpdated(ILjava/lang/String;)V

    goto :goto_2a

    .line 510
    :cond_3e
    iget-object p2, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    iget-object p2, p2, Lcom/android/server/wifi/WifiPseudonymManager;->mLastFailureTimestampArray:Landroid/util/SparseLongArray;

    const-wide/16 v0, 0x0

    invoke-virtual {p2, p1, v0, v1}, Landroid/util/SparseLongArray;->put(IJ)V

    .line 511
    iget-object p2, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {p2}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmRetryTimesArrayForConnectionError(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/util/SparseIntArray;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    .line 512
    iget-object p0, p0, Lcom/android/server/wifi/WifiPseudonymManager$RetrieveCallback;->this$0:Lcom/android/server/wifi/WifiPseudonymManager;

    invoke-static {p0}, Lcom/android/server/wifi/WifiPseudonymManager;->-$$Nest$fgetmRetryTimesArrayForServerError(Lcom/android/server/wifi/WifiPseudonymManager;)Landroid/util/SparseIntArray;

    move-result-object p0

    invoke-virtual {p0, p1, v0}, Landroid/util/SparseIntArray;->put(II)V

    return-void
.end method
