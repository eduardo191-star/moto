.class Lcom/android/server/ranging/cs/CsAdapter$1;
.super Ljava/lang/Object;
.source "CsAdapter.java"

# interfaces
.implements Landroid/bluetooth/le/DistanceMeasurementSession$Callback;


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/cs/CsAdapter;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/cs/CsAdapter;)V
    .registers 2

    .line 301
    iput-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter$1;->this$0:Lcom/android/server/ranging/cs/CsAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/DistanceMeasurementResult;)V
    .registers 8

    .line 322
    iget-object p1, p0, Lcom/android/server/ranging/cs/CsAdapter$1;->this$0:Lcom/android/server/ranging/cs/CsAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$fgetmDataNotificationManager(Lcom/android/server/ranging/cs/CsAdapter;)Lcom/android/server/ranging/common/DataNotificationManager;

    move-result-object p1

    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getResultMeters()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/android/server/ranging/common/DataNotificationManager;->shouldSendResult(D)Z

    move-result p1

    if-nez p1, :cond_11

    return-void

    .line 325
    :cond_11
    invoke-static {}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DistanceMeasurement onResult ! "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 326
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getResultMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getErrorMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 325
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 329
    new-instance p1, Landroid/ranging/RangingData$Builder;

    invoke-direct {p1}, Landroid/ranging/RangingData$Builder;-><init>()V

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->CS:Lcom/android/server/ranging/RangingTechnology;

    .line 330
    invoke-virtual {v0}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setRangingTechnology(I)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    .line 332
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getResultMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 334
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getConfidenceLevel()D

    move-result-wide v1

    const-wide/high16 v3, 0x4000000000000000L    # 2.0

    mul-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    long-to-int v1, v1

    .line 333
    invoke-virtual {v0, v1}, Landroid/ranging/RangingMeasurement$Builder;->setConfidence(I)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 335
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getConfidenceLevel()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setRawConfidence(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 336
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getErrorMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setError(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 337
    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    .line 331
    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setDistance(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 339
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getMeasurementTimestampNanos()J

    move-result-wide v0

    .line 338
    invoke-static {v0, v1}, Lcom/android/server/ranging/common/RangingUtils;->convertNanosToMillis(J)J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/ranging/RangingData$Builder;->setTimestampMillis(J)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 340
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getDelaySpreadMeters()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/ranging/RangingData$Builder;->setDelaySpreadMeters(D)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 341
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getDetectedAttackLevel()I

    move-result v0

    int-to-byte v0, v0

    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setDetectedAttackLevel(B)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 342
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getVelocityMetersPerSecond()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/ranging/RangingData$Builder;->setVelocityMetersPerSec(D)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 343
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getAzimuthAngle()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_c5

    .line 344
    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    .line 345
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getAzimuthAngle()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 346
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getErrorAzimuthAngle()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setError(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 347
    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    .line 344
    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setAzimuth(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    .line 349
    :cond_c5
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getAltitudeAngle()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_eb

    .line 350
    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    .line 351
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getAltitudeAngle()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 352
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getErrorAltitudeAngle()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setError(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 353
    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    .line 350
    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setElevation(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    .line 355
    :cond_eb
    new-instance v0, Landroid/ranging/ble/BleSpecificData$Builder;

    invoke-direct {v0}, Landroid/ranging/ble/BleSpecificData$Builder;-><init>()V

    .line 357
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getDelaySpreadMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/ble/BleSpecificData$Builder;->setDelaySpreadMeters(D)Landroid/ranging/ble/BleSpecificData$Builder;

    move-result-object v0

    .line 358
    invoke-static {}, Lcom/android/x/ranging/com/android/bluetooth/flags/Flags;->includePowerAndRssiInDistanceMeasurementResult()Z

    move-result v1

    if-eqz v1, :cond_10c

    .line 359
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getRssiDbm()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/ranging/RangingData$Builder;->setRssi(I)Landroid/ranging/RangingData$Builder;

    .line 361
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getRemoteTxPowerDbm()I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/ranging/ble/BleSpecificData$Builder;->setRemoteTxPowerDbm(I)Landroid/ranging/ble/BleSpecificData$Builder;

    .line 363
    :cond_10c
    new-instance p2, Landroid/ranging/RangingDataExtras$Builder;

    invoke-direct {p2}, Landroid/ranging/RangingDataExtras$Builder;-><init>()V

    .line 365
    invoke-virtual {v0}, Landroid/ranging/ble/BleSpecificData$Builder;->build()Landroid/ranging/ble/BleSpecificData;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/ranging/RangingDataExtras$Builder;->setBleSpecificData(Landroid/ranging/ble/BleSpecificData;)Landroid/ranging/RangingDataExtras$Builder;

    move-result-object p2

    .line 366
    invoke-virtual {p2}, Landroid/ranging/RangingDataExtras$Builder;->build()Landroid/ranging/RangingDataExtras;

    move-result-object p2

    .line 363
    invoke-virtual {p1, p2}, Landroid/ranging/RangingData$Builder;->setRangingDataExtras(Landroid/ranging/RangingDataExtras;)Landroid/ranging/RangingData$Builder;

    .line 367
    iget-object p2, p0, Lcom/android/server/ranging/cs/CsAdapter$1;->this$0:Lcom/android/server/ranging/cs/CsAdapter;

    invoke-static {p2}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$fgetmLock(Lcom/android/server/ranging/cs/CsAdapter;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 368
    :try_start_127
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter$1;->this$0:Lcom/android/server/ranging/cs/CsAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/cs/CsAdapter;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/cs/CsAdapter$State;->STARTED:Lcom/android/server/ranging/cs/CsAdapter$State;

    if-ne v0, v1, :cond_14b

    .line 369
    iget-object v0, p0, Lcom/android/server/ranging/cs/CsAdapter$1;->this$0:Lcom/android/server/ranging/cs/CsAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/cs/CsAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter$1;->this$0:Lcom/android/server/ranging/cs/CsAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$fgetmRangingDevice(Lcom/android/server/ranging/cs/CsAdapter;)Landroid/ranging/RangingDevice;

    move-result-object p0

    invoke-virtual {p1}, Landroid/ranging/RangingData$Builder;->build()Landroid/ranging/RangingData;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onRangingData(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V

    goto :goto_14b

    :catchall_149
    move-exception p0

    goto :goto_14d

    .line 371
    :cond_14b
    :goto_14b
    monitor-exit p2

    return-void

    :goto_14d
    monitor-exit p2
    :try_end_14e
    .catchall {:try_start_127 .. :try_end_14e} :catchall_149

    throw p0
.end method

.method public onStartFail(I)V
    .registers 5

    .line 312
    invoke-static {}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DistanceMeasurement onStartFail ! reason "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter$1;->this$0:Lcom/android/server/ranging/cs/CsAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/common/RangingUtils;->convertBluetoothReasonCode(I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/cs/CsAdapter;I)V

    return-void
.end method

.method public onStarted(Landroid/bluetooth/le/DistanceMeasurementSession;)V
    .registers 4

    .line 303
    invoke-static {}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DistanceMeasurement onStarted !"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 304
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter$1;->this$0:Lcom/android/server/ranging/cs/CsAdapter;

    invoke-static {p0, p1}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$fputmSession(Lcom/android/server/ranging/cs/CsAdapter;Landroid/bluetooth/le/DistanceMeasurementSession;)V

    return-void
.end method

.method public onStopped(Landroid/bluetooth/le/DistanceMeasurementSession;I)V
    .registers 5

    .line 317
    invoke-static {}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DistanceMeasurement onStopped ! reason "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 318
    iget-object p0, p0, Lcom/android/server/ranging/cs/CsAdapter$1;->this$0:Lcom/android/server/ranging/cs/CsAdapter;

    invoke-static {p2}, Lcom/android/server/ranging/common/RangingUtils;->convertBluetoothReasonCode(I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/ranging/cs/CsAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/cs/CsAdapter;I)V

    return-void
.end method
