.class public final synthetic Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public synthetic f$0:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

.field public synthetic f$1:I

.field public synthetic f$2:J


# virtual methods
.method public final run()V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda0;->f$1:I

    .line 4
    .line 5
    iget-wide v2, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda0;->f$2:J

    .line 6
    .line 7
    if-ltz v1, :cond_6c

    .line 8
    .line 9
    const-wide/16 v4, 0x0

    .line 10
    .line 11
    cmp-long p0, v2, v4

    .line 12
    .line 13
    if-gez p0, :cond_f

    .line 14
    .line 15
    goto :goto_6c

    .line 16
    :cond_f
    iget-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 17
    .line 18
    if-eqz p0, :cond_1a

    .line 19
    .line 20
    invoke-static {p0}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->-$$Nest$fgetsensorValue(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    if-gt v1, p0, :cond_1a

    .line 25
    .line 26
    goto :goto_6c

    .line 27
    :cond_1a
    iget-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 28
    .line 29
    if-eqz p0, :cond_27

    .line 30
    .line 31
    invoke-static {p0}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->-$$Nest$fgetsensorTimestampNanos(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)J

    .line 32
    .line 33
    .line 34
    move-result-wide v4

    .line 35
    cmp-long p0, v2, v4

    .line 36
    .line 37
    if-gtz p0, :cond_27

    .line 38
    .line 39
    goto :goto_6c

    .line 40
    :cond_27
    iget-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 41
    .line 42
    if-eqz p0, :cond_32

    .line 43
    .line 44
    invoke-static {p0}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->-$$Nest$fgetsensorValue(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)I

    .line 45
    .line 46
    .line 47
    move-result p0

    .line 48
    if-gt v1, p0, :cond_32

    .line 49
    .line 50
    goto :goto_6c

    .line 51
    :cond_32
    iget-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 52
    .line 53
    if-eqz p0, :cond_3f

    .line 54
    .line 55
    invoke-static {p0}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->-$$Nest$fgetsensorTimestampNanos(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)J

    .line 56
    .line 57
    .line 58
    move-result-wide v4

    .line 59
    cmp-long p0, v2, v4

    .line 60
    .line 61
    if-gtz p0, :cond_3f

    .line 62
    .line 63
    goto :goto_6c

    .line 64
    :cond_3f
    iget-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 65
    .line 66
    if-nez p0, :cond_4b

    .line 67
    .line 68
    new-instance p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 69
    .line 70
    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;-><init>(IJ)V

    .line 71
    .line 72
    .line 73
    iput-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 74
    .line 75
    return-void

    .line 76
    :cond_4b
    new-instance p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 77
    .line 78
    invoke-direct {p0, v1, v2, v3}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;-><init>(IJ)V

    .line 79
    .line 80
    .line 81
    iput-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 82
    .line 83
    iget-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingBatchWriteFuture:Ljava/util/Optional;

    .line 84
    .line 85
    invoke-virtual {p0}, Ljava/util/Optional;->isEmpty()Z

    .line 86
    .line 87
    .line 88
    move-result p0

    .line 89
    if-nez p0, :cond_68

    .line 90
    .line 91
    iget-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingBatchWriteFuture:Ljava/util/Optional;

    .line 92
    .line 93
    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    check-cast p0, Ljava/util/concurrent/ScheduledFuture;

    .line 98
    .line 99
    invoke-interface {p0}, Ljava/util/concurrent/ScheduledFuture;->isDone()Z

    .line 100
    .line 101
    .line 102
    move-result p0

    .line 103
    if-eqz p0, :cond_6c

    .line 104
    .line 105
    :cond_68
    const/4 p0, 0x0

    .line 106
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->writeBatchAndScheduleNextWrite(Z)V

    .line 107
    .line 108
    .line 109
    :cond_6c
    :goto_6c
    return-void
.end method
