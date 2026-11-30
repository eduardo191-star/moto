.class Lcom/android/server/ranging/rtt/RttAdapter$RttListener;
.super Ljava/lang/Object;
.source "RttAdapter.java"

# interfaces
.implements Lcom/android/ranging/rtt/backend/RttRangingSessionCallback;


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/rtt/RttAdapter;


# direct methods
.method private constructor <init>(Lcom/android/server/ranging/rtt/RttAdapter;)V
    .registers 2

    .line 252
    iput-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/server/ranging/rtt/RttAdapter;Lcom/android/server/ranging/rtt/RttAdapter-IA;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;-><init>(Lcom/android/server/ranging/rtt/RttAdapter;)V

    return-void
.end method

.method private static convertReason(I)I
    .registers 2

    .line 0
    const/4 v0, 0x0

    packed-switch p0, :pswitch_data_10

    return v0

    :pswitch_5
    const/4 p0, 0x4

    return p0

    :pswitch_7
    const/4 p0, 0x5

    return p0

    :pswitch_9
    const/4 p0, 0x1

    return p0

    :pswitch_b
    const/4 p0, 0x2

    return p0

    :pswitch_d
    const/4 p0, 0x3

    return p0

    :pswitch_f
    return v0

    :pswitch_data_10
    .packed-switch 0x0
        :pswitch_f
        :pswitch_d
        :pswitch_d
        :pswitch_b
        :pswitch_9
        :pswitch_7
        :pswitch_5
        :pswitch_d
    .end packed-switch
.end method


# virtual methods
.method public onRangingInitialized(Lcom/android/ranging/rtt/backend/RttDevice;)V
    .registers 4

    .line 255
    invoke-static {}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "onRangingInitialized"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    iget-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$fgetmLock(Lcom/android/server/ranging/rtt/RttAdapter;)Ljava/lang/Object;

    move-result-object p1

    monitor-enter p1

    .line 257
    :try_start_10
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/rtt/RttAdapter;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/rtt/RttAdapter$State;->STARTED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    if-ne v0, v1, :cond_34

    .line 258
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/rtt/RttAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$fgetmPeerDevice(Lcom/android/server/ranging/rtt/RttAdapter;)Landroid/ranging/RangingDevice;

    move-result-object p0

    invoke-static {p0}, Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;->of(Ljava/lang/Object;)Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;

    move-result-object p0

    invoke-interface {v0, p0}, Lcom/android/server/ranging/RangingAdapter$Callback;->onStarted(Lcom/android/x/ranging/com/google/common/collect/ImmutableSet;)V

    goto :goto_34

    :catchall_32
    move-exception p0

    goto :goto_36

    .line 260
    :cond_34
    :goto_34
    monitor-exit p1

    return-void

    :goto_36
    monitor-exit p1
    :try_end_37
    .catchall {:try_start_10 .. :try_end_37} :catchall_32

    throw p0
.end method

.method public onRangingResult(Lcom/android/ranging/rtt/backend/RttDevice;Lcom/android/ranging/rtt/backend/RttRangingPosition;)V
    .registers 8

    .line 265
    iget-object p1, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$fgetmDataNotificationManager(Lcom/android/server/ranging/rtt/RttAdapter;)Lcom/android/server/ranging/common/DataNotificationManager;

    move-result-object p1

    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getDistanceMeters()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/android/server/ranging/common/DataNotificationManager;->shouldSendResult(D)Z

    move-result p1

    if-nez p1, :cond_11

    return-void

    .line 268
    :cond_11
    new-instance p1, Landroid/ranging/RangingData$Builder;

    invoke-direct {p1}, Landroid/ranging/RangingData$Builder;-><init>()V

    .line 269
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    iget-object v0, v0, Lcom/android/server/ranging/rtt/RttAdapter;->mTech:Lcom/android/server/ranging/RangingTechnology;

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->RTT_STATION:Lcom/android/server/ranging/RangingTechnology;

    const/4 v2, 0x2

    if-ne v0, v1, :cond_21

    const/4 v0, 0x4

    goto :goto_22

    :cond_21
    move v0, v2

    :goto_22
    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setRangingTechnology(I)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    .line 273
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getDistanceMeters()D

    move-result-wide v3

    invoke-virtual {v0, v3, v4}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 274
    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    .line 272
    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setDistance(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 275
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getRssiDbm()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setRssi(I)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 276
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getRangingTimestampMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/ranging/RangingData$Builder;->setTimestampMillis(J)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 279
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getNumSuccessfulMeasurements()I

    move-result v0

    if-lt v0, v2, :cond_58

    .line 280
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getDistanceStdDevMeters()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/ranging/RangingData$Builder;->setDistanceStandardDeviation(D)Landroid/ranging/RangingData$Builder;

    .line 283
    :cond_58
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getAzimuth()Lcom/android/ranging/rtt/backend/RttRangingPosition$Azimuth;

    .line 288
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getElevation()Lcom/android/ranging/rtt/backend/RttRangingPosition$Elevation;

    .line 293
    new-instance v0, Landroid/ranging/RangingDataExtras$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingDataExtras$Builder;-><init>()V

    new-instance v1, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    invoke-direct {v1}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;-><init>()V

    .line 295
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getNumSuccessfulMeasurements()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setNumSuccessfulMeasurements(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v1

    .line 296
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getNumAttemptedMeasurements()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setNumAttemptedMeasurements(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v1

    .line 297
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getMeasurementBandwidth()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setMeasurementBandwidth(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v1

    .line 299
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getMeasurementChannelFrequencyMHz()I

    move-result v2

    .line 298
    invoke-virtual {v1, v2}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setMeasurementChannelFrequencyMHz(I)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v1

    .line 300
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getLci()[B

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setLci([B)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object v1

    .line 301
    invoke-virtual {p2}, Lcom/android/ranging/rtt/backend/RttRangingPosition;->getDistanceStdDevMeters()D

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->setDistanceStandardDeviationMeters(D)Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;

    move-result-object p2

    .line 302
    invoke-virtual {p2}, Landroid/ranging/wifi/rtt/WifiRttSpecificData$Builder;->build()Landroid/ranging/wifi/rtt/WifiRttSpecificData;

    move-result-object p2

    .line 294
    invoke-virtual {v0, p2}, Landroid/ranging/RangingDataExtras$Builder;->setRttSpecificData(Landroid/ranging/wifi/rtt/WifiRttSpecificData;)Landroid/ranging/RangingDataExtras$Builder;

    move-result-object p2

    .line 303
    invoke-virtual {p2}, Landroid/ranging/RangingDataExtras$Builder;->build()Landroid/ranging/RangingDataExtras;

    move-result-object p2

    .line 293
    invoke-virtual {p1, p2}, Landroid/ranging/RangingData$Builder;->setRangingDataExtras(Landroid/ranging/RangingDataExtras;)Landroid/ranging/RangingData$Builder;

    .line 304
    iget-object p2, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {p2}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$fgetmLock(Lcom/android/server/ranging/rtt/RttAdapter;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 305
    :try_start_ae
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/rtt/RttAdapter;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/rtt/RttAdapter$State;->STARTED:Lcom/android/server/ranging/rtt/RttAdapter$State;

    if-ne v0, v1, :cond_d2

    .line 306
    iget-object v0, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/rtt/RttAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$fgetmPeerDevice(Lcom/android/server/ranging/rtt/RttAdapter;)Landroid/ranging/RangingDevice;

    move-result-object p0

    invoke-virtual {p1}, Landroid/ranging/RangingData$Builder;->build()Landroid/ranging/RangingData;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onRangingData(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V

    goto :goto_d2

    :catchall_d0
    move-exception p0

    goto :goto_d4

    .line 308
    :cond_d2
    :goto_d2
    monitor-exit p2

    return-void

    :goto_d4
    monitor-exit p2
    :try_end_d5
    .catchall {:try_start_ae .. :try_end_d5} :catchall_d0

    throw p0
.end method

.method public onRangingSuspended(Lcom/android/ranging/rtt/backend/RttDevice;I)V
    .registers 5

    .line 327
    invoke-static {}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onRangingSuspended: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    iget-object p0, p0, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->this$0:Lcom/android/server/ranging/rtt/RttAdapter;

    invoke-static {p2}, Lcom/android/server/ranging/rtt/RttAdapter$RttListener;->convertReason(I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/ranging/rtt/RttAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/rtt/RttAdapter;I)V

    return-void
.end method
