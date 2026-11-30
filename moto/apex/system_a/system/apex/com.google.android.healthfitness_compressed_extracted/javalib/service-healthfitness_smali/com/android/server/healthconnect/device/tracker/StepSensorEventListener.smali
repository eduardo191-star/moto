.class public final Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# static fields
.field static final MIN_STEPS_PER_MINUTE:D = 30.0


# instance fields
.field public mContext:Landroid/content/Context;

.field public mDeviceDataSourceHelper:Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;

.field public mDeviceRecordHelper:Lcom/android/server/healthconnect/device/DeviceRecordHelper;

.field mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

.field mPendingBatchWriteFuture:Ljava/util/Optional;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Optional<",
            "Ljava/util/concurrent/ScheduledFuture<",
            "*>;>;"
        }
    .end annotation
.end field

.field mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

.field public mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;


# direct methods
.method public static estimateStartTime(IJJZ)J
    .registers 12

    .line 1
    if-eqz p5, :cond_3

    .line 2
    .line 3
    goto :goto_32

    .line 4
    :cond_3
    sub-long v0, p3, p1

    .line 5
    .line 6
    const-wide/16 v2, 0x0

    .line 7
    .line 8
    cmp-long p5, v0, v2

    .line 9
    .line 10
    const-wide v2, 0xdf8475800L

    .line 11
    .line 12
    .line 13
    .line 14
    .line 15
    if-gtz p5, :cond_1a

    .line 16
    .line 17
    const-string p5, "HealthConnectStepSensorEventListener"

    .line 18
    .line 19
    const-string v0, "Invalid start and end timestamps"

    .line 20
    .line 21
    invoke-static {p5, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 22
    .line 23
    .line 24
    const/high16 p5, -0x40800000    # -1.0f

    .line 25
    .line 26
    goto :goto_20

    .line 27
    :cond_1a
    long-to-float p5, v0

    .line 28
    long-to-float v0, v2

    .line 29
    div-float/2addr p5, v0

    .line 30
    int-to-float v0, p0

    .line 31
    div-float p5, v0, p5

    .line 32
    .line 33
    :goto_20
    float-to-double v0, p5

    .line 34
    const-wide/high16 v4, 0x403e000000000000L    # 30.0

    .line 35
    .line 36
    cmpg-double p5, v0, v4

    .line 37
    .line 38
    if-gez p5, :cond_32

    .line 39
    .line 40
    int-to-double v0, p0

    .line 41
    div-double/2addr v0, v4

    .line 42
    long-to-double v2, v2

    .line 43
    mul-double/2addr v0, v2

    .line 44
    double-to-long v0, v0

    .line 45
    sub-long/2addr p3, v0

    .line 46
    invoke-static {p3, p4, p1, p2}, Ljava/lang/Math;->max(JJ)J

    .line 47
    .line 48
    .line 49
    move-result-wide p0

    .line 50
    return-wide p0

    .line 51
    :cond_32
    :goto_32
    return-wide p1
.end method


# virtual methods
.method public computeBootTime()Ljava/time/Instant;
    .registers 5

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    sub-long/2addr v0, v2

    .line 10
    invoke-static {v0, v1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public getBatchingDurationMillis()J
    .registers 3

    .line 1
    const-wide/32 v0, 0xea60

    .line 2
    .line 3
    .line 4
    return-wide v0
.end method

.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    .line 1
    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 3

    .line 1
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->processSensorEvent(Landroid/hardware/SensorEvent;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    .line 2
    .line 3
    .line 4
    return-void

    .line 5
    :catch_4
    move-exception p0

    .line 6
    new-instance p1, Ljava/lang/StringBuilder;

    .line 7
    .line 8
    const-string v0, "Error processing sensor event: "

    .line 9
    .line 10
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    const-string p1, "HealthConnectStepSensorEventListener"

    .line 21
    .line 22
    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final processSensorEvent(Landroid/hardware/SensorEvent;)V
    .registers 6

    .line 1
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/16 v1, 0x13

    .line 8
    .line 9
    if-eq v0, v1, :cond_24

    .line 10
    .line 11
    new-instance p0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v0, "Not expecting sensor type: "

    .line 14
    .line 15
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    iget-object p1, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/hardware/Sensor;->getName()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    const-string p1, "HealthConnectStepSensorEventListener"

    .line 32
    .line 33
    invoke-static {p1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_24
    iget-object v0, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 38
    .line 39
    const/4 v1, 0x0

    .line 40
    aget v0, v0, v1

    .line 41
    .line 42
    float-to-int v0, v0

    .line 43
    iget-wide v1, p1, Landroid/hardware/SensorEvent;->timestamp:J

    .line 44
    .line 45
    iget-object p1, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 46
    .line 47
    new-instance v3, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda0;

    .line 48
    .line 49
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 50
    .line 51
    .line 52
    iput-object p0, v3, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda0;->f$0:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 53
    .line 54
    iput v0, v3, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda0;->f$1:I

    .line 55
    .line 56
    iput-wide v1, v3, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda0;->f$2:J

    .line 57
    .line 58
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 59
    .line 60
    .line 61
    iget-object p0, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mPassiveTrackerExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 62
    .line 63
    invoke-static {v3}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->getSafeRunnable(Ljava/lang/Runnable;)Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    invoke-static {p0, p1}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->safeExecute(Ljava/util/concurrent/ThreadPoolExecutor;Ljava/lang/Runnable;)V

    .line 68
    .line 69
    .line 70
    return-void
.end method

.method public final writeBatchAndScheduleNextWrite(Z)V
    .registers 11

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 2
    .line 3
    const-string v1, "HealthConnectStepSensorEventListener"

    .line 4
    .line 5
    if-eqz v0, :cond_128

    .line 6
    .line 7
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 8
    .line 9
    if-nez v0, :cond_c

    .line 10
    .line 11
    goto/16 :goto_128

    .line 12
    .line 13
    :cond_c
    invoke-static {v0}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->-$$Nest$fgetsensorValue(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    iget-object v2, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 18
    .line 19
    invoke-static {v2}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->-$$Nest$fgetsensorValue(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    sub-int v3, v0, v2

    .line 24
    .line 25
    if-nez v3, :cond_21

    .line 26
    .line 27
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iput-object p1, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingBatchWriteFuture:Ljava/util/Optional;

    .line 32
    .line 33
    return-void

    .line 34
    :cond_21
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->computeBootTime()Ljava/time/Instant;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    iget-object v2, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 39
    .line 40
    invoke-static {v2}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->-$$Nest$fgetsensorTimestampNanos(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)J

    .line 41
    .line 42
    .line 43
    move-result-wide v4

    .line 44
    iget-object v2, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 45
    .line 46
    invoke-static {v2}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->-$$Nest$fgetsensorTimestampNanos(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)J

    .line 47
    .line 48
    .line 49
    move-result-wide v6

    .line 50
    move v8, p1

    .line 51
    invoke-static/range {v3 .. v8}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->estimateStartTime(IJJZ)J

    .line 52
    .line 53
    .line 54
    move-result-wide v4

    .line 55
    invoke-virtual {v0, v4, v5}, Ljava/time/Instant;->plusNanos(J)Ljava/time/Instant;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    iget-object v2, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 60
    .line 61
    invoke-static {v2}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;->-$$Nest$fgetsensorTimestampNanos(Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;)J

    .line 62
    .line 63
    .line 64
    move-result-wide v4

    .line 65
    invoke-virtual {v0, v4, v5}, Ljava/time/Instant;->plusNanos(J)Ljava/time/Instant;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    int-to-float v2, v3

    .line 70
    new-instance v3, Landroid/health/connect/internal/datatypes/StepsRecordInternal;

    .line 71
    .line 72
    invoke-direct {v3}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;-><init>()V

    .line 73
    .line 74
    .line 75
    float-to-int v2, v2

    .line 76
    invoke-virtual {v3, v2}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;->setCount(I)Landroid/health/connect/internal/datatypes/StepsRecordInternal;

    .line 77
    .line 78
    .line 79
    const/4 v2, 0x2

    .line 80
    invoke-virtual {v3, v2}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;->setRecordingMethod(I)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 81
    .line 82
    .line 83
    invoke-virtual {p1}, Ljava/time/Instant;->toEpochMilli()J

    .line 84
    .line 85
    .line 86
    move-result-wide v4

    .line 87
    invoke-virtual {v3, v4, v5}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;->setStartTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 88
    .line 89
    .line 90
    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    .line 91
    .line 92
    .line 93
    move-result-wide v4

    .line 94
    invoke-virtual {v3, v4, v5}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;->setEndTime(J)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 95
    .line 96
    .line 97
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    .line 98
    .line 99
    .line 100
    move-result-object v4

    .line 101
    invoke-virtual {v4}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    .line 102
    .line 103
    .line 104
    move-result-object v4

    .line 105
    invoke-virtual {v4, p1}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    invoke-virtual {p1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    .line 110
    .line 111
    .line 112
    move-result p1

    .line 113
    invoke-virtual {v3, p1}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;->setStartZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 114
    .line 115
    .line 116
    invoke-static {}, Ljava/time/ZoneOffset;->systemDefault()Ljava/time/ZoneId;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    invoke-virtual {p1}, Ljava/time/ZoneId;->getRules()Ljava/time/zone/ZoneRules;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    invoke-virtual {p1, v0}, Ljava/time/zone/ZoneRules;->getOffset(Ljava/time/Instant;)Ljava/time/ZoneOffset;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    invoke-virtual {p1}, Ljava/time/ZoneOffset;->getTotalSeconds()I

    .line 129
    .line 130
    .line 131
    move-result p1

    .line 132
    invoke-virtual {v3, p1}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;->setEndZoneOffset(I)Landroid/health/connect/internal/datatypes/IntervalRecordInternal;

    .line 133
    .line 134
    .line 135
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 136
    .line 137
    .line 138
    move-result-wide v4

    .line 139
    invoke-virtual {v3, v4, v5}, Landroid/health/connect/internal/datatypes/StepsRecordInternal;->setLastModifiedTime(J)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 140
    .line 141
    .line 142
    iget-object p1, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mDeviceRecordHelper:Lcom/android/server/healthconnect/device/DeviceRecordHelper;

    .line 143
    .line 144
    iget-object v0, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mDeviceDataSourceHelper:Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;

    .line 145
    .line 146
    iget-object v4, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mContext:Landroid/content/Context;

    .line 147
    .line 148
    invoke-virtual {v0, v4}, Lcom/android/server/healthconnect/device/DeviceDataSourceHelper;->getCurrentDevice(Landroid/content/Context;)Lcom/android/server/healthconnect/device/DeviceDataSource;

    .line 149
    .line 150
    .line 151
    invoke-static {v3}, Ljava/util/List;->of(Ljava/lang/Object;)Ljava/util/List;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 156
    .line 157
    .line 158
    move-result-object v3

    .line 159
    :goto_9e
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 160
    .line 161
    .line 162
    move-result v4

    .line 163
    if-eqz v4, :cond_b8

    .line 164
    .line 165
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object v4

    .line 169
    check-cast v4, Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 170
    .line 171
    sget-object v5, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 172
    .line 173
    invoke-virtual {v4, v5}, Landroid/health/connect/internal/datatypes/RecordInternal;->setManufacturer(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 174
    .line 175
    .line 176
    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 177
    .line 178
    invoke-virtual {v4, v5}, Landroid/health/connect/internal/datatypes/RecordInternal;->setModel(Ljava/lang/String;)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 179
    .line 180
    .line 181
    invoke-virtual {v4, v2}, Landroid/health/connect/internal/datatypes/RecordInternal;->setDeviceType(I)Landroid/health/connect/internal/datatypes/RecordInternal;

    .line 182
    .line 183
    .line 184
    goto :goto_9e

    .line 185
    :cond_b8
    iget-object p1, p1, Lcom/android/server/healthconnect/device/DeviceRecordHelper;->mUpsertHelper:Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;

    .line 186
    .line 187
    sget-object v2, Lcom/android/server/healthconnect/device/DeviceRecordHelper;->EMPTY_EXTRA_PERMISSION_MAPPING:Landroid/util/ArrayMap;

    .line 188
    .line 189
    const/4 v3, 0x0

    .line 190
    const-string v4, "android"

    .line 191
    .line 192
    invoke-virtual {p1, v4, v0, v2, v3}, Lcom/android/server/healthconnect/fitness/FitnessRecordUpsertHelper;->insertRecords(Ljava/lang/String;Ljava/util/List;Landroid/util/ArrayMap;Z)Ljava/util/List;

    .line 193
    .line 194
    .line 195
    iget-object p1, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 196
    .line 197
    iput-object p1, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mLastSavedData:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$SensorData;

    .line 198
    .line 199
    iget-object p1, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mThreadScheduler:Lcom/android/server/healthconnect/HealthConnectThreadScheduler;

    .line 200
    .line 201
    new-instance v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda1;

    .line 202
    .line 203
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 204
    .line 205
    .line 206
    iput-object p0, v0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener$$ExternalSyntheticLambda1;->f$0:Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;

    .line 207
    .line 208
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 209
    .line 210
    .line 211
    invoke-virtual {p0}, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->getBatchingDurationMillis()J

    .line 212
    .line 213
    .line 214
    move-result-wide v2

    .line 215
    iget-object p1, p1, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->mPassiveTrackerExecutor:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 216
    .line 217
    invoke-static {v0}, Lcom/android/server/healthconnect/HealthConnectThreadScheduler;->getSafeRunnable(Ljava/lang/Runnable;)Lcom/android/server/healthconnect/HealthConnectThreadScheduler$$ExternalSyntheticLambda2;

    .line 218
    .line 219
    .line 220
    move-result-object v0

    .line 221
    const-string v4, "HealthConnectScheduler"

    .line 222
    .line 223
    :try_start_de
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 224
    .line 225
    invoke-virtual {p1, v0, v2, v3, v5}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    .line 226
    .line 227
    .line 228
    move-result-object v0

    .line 229
    invoke-static {v0}, Ljava/util/Optional;->of(Ljava/lang/Object;)Ljava/util/Optional;

    .line 230
    .line 231
    .line 232
    move-result-object p1
    :try_end_e8
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_de .. :try_end_e8} :catch_eb
    .catch Ljava/lang/NullPointerException; {:try_start_de .. :try_end_e8} :catch_e9

    .line 233
    goto :goto_11a

    .line 234
    :catch_e9
    move-exception v0

    .line 235
    goto :goto_ed

    .line 236
    :catch_eb
    move-exception v0

    .line 237
    goto :goto_102

    .line 238
    :goto_ed
    new-instance v2, Ljava/lang/StringBuilder;

    .line 239
    .line 240
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 241
    .line 242
    .line 243
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 244
    .line 245
    .line 246
    const-string p1, " threw a NullPointerException"

    .line 247
    .line 248
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 249
    .line 250
    .line 251
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object p1

    .line 255
    invoke-static {v4, p1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 256
    .line 257
    .line 258
    goto :goto_116

    .line 259
    :goto_102
    new-instance v2, Ljava/lang/StringBuilder;

    .line 260
    .line 261
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 262
    .line 263
    .line 264
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 265
    .line 266
    .line 267
    const-string p1, " is shutting down or already terminated!"

    .line 268
    .line 269
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    .line 271
    .line 272
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    move-result-object p1

    .line 276
    invoke-static {v4, p1, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 277
    .line 278
    .line 279
    :goto_116
    invoke-static {}, Ljava/util/Optional;->empty()Ljava/util/Optional;

    .line 280
    .line 281
    .line 282
    move-result-object p1

    .line 283
    :goto_11a
    iput-object p1, p0, Lcom/android/server/healthconnect/device/tracker/StepSensorEventListener;->mPendingBatchWriteFuture:Ljava/util/Optional;

    .line 284
    .line 285
    invoke-virtual {p1}, Ljava/util/Optional;->isEmpty()Z

    .line 286
    .line 287
    .line 288
    move-result p0

    .line 289
    if-eqz p0, :cond_127

    .line 290
    .line 291
    const-string p0, "Failed to schedule a write"

    .line 292
    .line 293
    invoke-static {v1, p0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    .line 295
    .line 296
    :cond_127
    return-void

    .line 297
    :cond_128
    :goto_128
    const-string p0, "Last saved or pending data is null, aborting"

    .line 298
    .line 299
    invoke-static {v1, p0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    .line 301
    .line 302
    return-void
.end method
