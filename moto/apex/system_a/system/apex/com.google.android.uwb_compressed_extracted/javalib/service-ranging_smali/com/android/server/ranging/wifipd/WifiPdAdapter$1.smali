.class Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;
.super Landroid/net/wifi/rtt/ContinuousRangingResultCallback;
.source "WifiPdAdapter.java"


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/wifipd/WifiPdAdapter;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)V
    .registers 2

    .line 257
    iput-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdAdapter;

    invoke-direct {p0}, Landroid/net/wifi/rtt/ContinuousRangingResultCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onRangingFailure(I)V
    .registers 5

    .line 260
    invoke-static {}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRangingFailure: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 261
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$smconvertReason(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->closeForReason(I)V

    return-void
.end method

.method public onRangingResults(Ljava/util/List;)V
    .registers 10

    if-eqz p1, :cond_8

    .line 272
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 273
    :cond_8
    invoke-static {}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Wifi PD range results are empty"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_11
    const/4 v0, 0x0

    .line 275
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/wifi/rtt/RangingResult;

    .line 276
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getStatus()I

    move-result v0

    if-eqz v0, :cond_28

    .line 278
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$smconvertReason(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->closeForReason(I)V

    return-void

    .line 281
    :cond_28
    new-instance v0, Landroid/ranging/RangingData$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingData$Builder;-><init>()V

    const/4 v1, 0x5

    .line 282
    invoke-virtual {v0, v1}, Landroid/ranging/RangingData$Builder;->setRangingTechnology(I)Landroid/ranging/RangingData$Builder;

    move-result-object v0

    new-instance v1, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v1}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    .line 284
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getDistanceMm()I

    move-result v2

    int-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v1

    .line 285
    invoke-virtual {v1}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object v1

    .line 283
    invoke-virtual {v0, v1}, Landroid/ranging/RangingData$Builder;->setDistance(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    move-result-object v0

    .line 286
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getRssi()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/ranging/RangingData$Builder;->setRssi(I)Landroid/ranging/RangingData$Builder;

    move-result-object v0

    .line 287
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getRangingTimestampMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingData$Builder;->setTimestampMillis(J)Landroid/ranging/RangingData$Builder;

    move-result-object v0

    .line 289
    new-instance v1, Landroid/ranging/RangingDataExtras$Builder;

    invoke-direct {v1}, Landroid/ranging/RangingDataExtras$Builder;-><init>()V

    new-instance v2, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    invoke-direct {v2}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;-><init>()V

    .line 291
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getNumSuccessfulMeasurements()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setNumSuccessfulMeasurements(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v2

    .line 292
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getNumAttemptedMeasurements()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setNumAttemptedMeasurements(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v2

    .line 293
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getMeasurementBandwidth()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setMeasurementBandwidth(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v2

    .line 295
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getMeasurementChannelFrequencyMHz()I

    move-result v3

    .line 294
    invoke-virtual {v2, v3}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setMeasurementChannelFrequencyMHz(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v2

    .line 296
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getLci()[B

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setLci([B)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v2

    .line 298
    invoke-virtual {p1}, Landroid/net/wifi/rtt/RangingResult;->getDistanceStdDevMm()I

    move-result p1

    int-to-double v6, p1

    div-double/2addr v6, v4

    .line 297
    invoke-virtual {v2, v6, v7}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setDistanceStandardDeviationMeters(D)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object p1

    .line 299
    invoke-virtual {p1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->build()Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    move-result-object p1

    .line 290
    invoke-virtual {v1, p1}, Landroid/ranging/RangingDataExtras$Builder;->setRttSpecificData(Landroid/ranging/wifi/rtt/WifiRttSpecificData;)Landroid/ranging/RangingDataExtras$Builder;

    move-result-object p1

    .line 300
    invoke-virtual {p1}, Landroid/ranging/RangingDataExtras$Builder;->build()Landroid/ranging/RangingDataExtras;

    move-result-object p1

    .line 289
    invoke-virtual {v0, p1}, Landroid/ranging/RangingData$Builder;->setRangingDataExtras(Landroid/ranging/RangingDataExtras;)Landroid/ranging/RangingData$Builder;

    .line 301
    iget-object p1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$fgetmLock(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 302
    :try_start_b0
    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdAdapter;

    invoke-static {v1}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v1

    sget-object v2, Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;->STARTED:Lcom/android/server/ranging/wifipd/WifiPdAdapter$State;

    if-ne v1, v2, :cond_d4

    .line 303
    iget-object v1, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdAdapter;

    invoke-static {v1}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$fgetmCallback(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object v1

    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$fgetmPeer(Lcom/android/server/ranging/wifipd/WifiPdAdapter;)Landroid/ranging/RangingDevice;

    move-result-object p0

    invoke-virtual {v0}, Landroid/ranging/RangingData$Builder;->build()Landroid/ranging/RangingData;

    move-result-object v0

    invoke-interface {v1, p0, v0}, Lcom/android/server/ranging/RangingAdapter$Callback;->onRangingData(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V

    goto :goto_d4

    :catchall_d2
    move-exception p0

    goto :goto_d6

    .line 305
    :cond_d4
    :goto_d4
    monitor-exit p1

    return-void

    :goto_d6
    monitor-exit p1
    :try_end_d7
    .catchall {:try_start_b0 .. :try_end_d7} :catchall_d2

    throw p0
.end method

.method public onRangingStopped(I)V
    .registers 5

    .line 266
    invoke-static {}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onRangingStopped: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 267
    iget-object p0, p0, Lcom/android/server/ranging/wifipd/WifiPdAdapter$1;->this$0:Lcom/android/server/ranging/wifipd/WifiPdAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->-$$Nest$smconvertReason(I)I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/android/server/ranging/wifipd/WifiPdAdapter;->closeForReason(I)V

    return-void
.end method
