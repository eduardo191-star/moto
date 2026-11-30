.class Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;
.super Ljava/lang/Object;
.source "BleRssiAdapter.java"

# interfaces
.implements Landroid/bluetooth/le/DistanceMeasurementSession$Callback;


# instance fields
.field final synthetic this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;


# direct methods
.method constructor <init>(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)V
    .registers 2

    .line 278
    iput-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;->this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onResult(Landroid/bluetooth/BluetoothDevice;Landroid/bluetooth/le/DistanceMeasurementResult;)V
    .registers 6

    .line 299
    iget-object p1, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;->this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$fgetmDataNotificationManager(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Lcom/android/server/ranging/common/DataNotificationManager;

    move-result-object p1

    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getResultMeters()D

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/android/server/ranging/common/DataNotificationManager;->shouldSendResult(D)Z

    move-result p1

    if-nez p1, :cond_11

    return-void

    .line 302
    :cond_11
    invoke-static {}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DistanceMeasurement onResult ! "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 303
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getResultMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 305
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getErrorMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 302
    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    new-instance p1, Landroid/ranging/RangingData$Builder;

    invoke-direct {p1}, Landroid/ranging/RangingData$Builder;-><init>()V

    const/4 v0, 0x3

    .line 307
    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setRangingTechnology(I)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    .line 309
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getResultMeters()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 310
    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    .line 308
    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setDistance(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 314
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Landroid/ranging/RangingData$Builder;->setTimestampMillis(J)Landroid/ranging/RangingData$Builder;

    move-result-object p1

    .line 315
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getAzimuthAngle()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_7b

    .line 316
    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    .line 317
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getAzimuthAngle()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object v0

    .line 318
    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    .line 316
    invoke-virtual {p1, v0}, Landroid/ranging/RangingData$Builder;->setAzimuth(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    .line 320
    :cond_7b
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getAltitudeAngle()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_99

    .line 321
    new-instance v0, Landroid/ranging/RangingMeasurement$Builder;

    invoke-direct {v0}, Landroid/ranging/RangingMeasurement$Builder;-><init>()V

    .line 322
    invoke-virtual {p2}, Landroid/bluetooth/le/DistanceMeasurementResult;->getAltitudeAngle()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/ranging/RangingMeasurement$Builder;->setMeasurement(D)Landroid/ranging/RangingMeasurement$Builder;

    move-result-object p2

    .line 323
    invoke-virtual {p2}, Landroid/ranging/RangingMeasurement$Builder;->build()Landroid/ranging/RangingMeasurement;

    move-result-object p2

    .line 321
    invoke-virtual {p1, p2}, Landroid/ranging/RangingData$Builder;->setElevation(Landroid/ranging/RangingMeasurement;)Landroid/ranging/RangingData$Builder;

    .line 326
    :cond_99
    iget-object p2, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;->this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    invoke-static {p2}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$fgetmLock(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Ljava/lang/Object;

    move-result-object p2

    monitor-enter p2

    .line 327
    :try_start_a0
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;->this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$fgetmStateMachine(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Lcom/android/server/ranging/common/StateMachine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;->STARTED:Lcom/android/server/ranging/blerssi/BleRssiAdapter$State;

    if-ne v0, v1, :cond_c4

    .line 328
    iget-object v0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;->this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    invoke-static {v0}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$fgetmCallbacks(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Lcom/android/server/ranging/RangingAdapter$Callback;

    move-result-object v0

    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;->this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    invoke-static {p0}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$fgetmRangingDevice(Lcom/android/server/ranging/blerssi/BleRssiAdapter;)Landroid/ranging/RangingDevice;

    move-result-object p0

    invoke-virtual {p1}, Landroid/ranging/RangingData$Builder;->build()Landroid/ranging/RangingData;

    move-result-object p1

    invoke-interface {v0, p0, p1}, Lcom/android/server/ranging/RangingAdapter$Callback;->onRangingData(Landroid/ranging/RangingDevice;Landroid/ranging/RangingData;)V

    goto :goto_c4

    :catchall_c2
    move-exception p0

    goto :goto_c6

    .line 330
    :cond_c4
    :goto_c4
    monitor-exit p2

    return-void

    :goto_c6
    monitor-exit p2
    :try_end_c7
    .catchall {:try_start_a0 .. :try_end_c7} :catchall_c2

    throw p0
.end method

.method public onStartFail(I)V
    .registers 5

    .line 289
    invoke-static {}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "DistanceMeasurement onStartFail ! reason "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 290
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;->this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    invoke-static {p1}, Lcom/android/server/ranging/common/RangingUtils;->convertBluetoothReasonCode(I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/blerssi/BleRssiAdapter;I)V

    return-void
.end method

.method public onStarted(Landroid/bluetooth/le/DistanceMeasurementSession;)V
    .registers 4

    .line 280
    invoke-static {}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object v0

    const-string v1, "DistanceMeasurement onStarted !"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 281
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;->this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    invoke-static {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$fputmSession(Lcom/android/server/ranging/blerssi/BleRssiAdapter;Landroid/bluetooth/le/DistanceMeasurementSession;)V

    return-void
.end method

.method public onStopped(Landroid/bluetooth/le/DistanceMeasurementSession;I)V
    .registers 5

    .line 294
    invoke-static {}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "DistanceMeasurement onStopped ! reason "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 295
    iget-object p0, p0, Lcom/android/server/ranging/blerssi/BleRssiAdapter$1;->this$0:Lcom/android/server/ranging/blerssi/BleRssiAdapter;

    invoke-static {p2}, Lcom/android/server/ranging/common/RangingUtils;->convertBluetoothReasonCode(I)I

    move-result p1

    invoke-static {p0, p1}, Lcom/android/server/ranging/blerssi/BleRssiAdapter;->-$$Nest$mcloseForReason(Lcom/android/server/ranging/blerssi/BleRssiAdapter;I)V

    return-void
.end method
