.class public Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;
.super Ljava/lang/Object;
.source "SessionTelemetryLogger.java"


# instance fields
.field private final mAttributionSource:Landroid/content/AttributionSource;

.field private final mDeviceRole:I

.field private final mInjector:Lcom/android/server/ranging/RangingInjector;

.field private mLastStateChangeTimestampMs:J

.field private final mSessionHandle:Landroid/ranging/SessionHandle;

.field private final mSessionType:I

.field private final mStateMachine:Lcom/android/server/ranging/common/StateMachine;


# direct methods
.method protected constructor <init>(Landroid/ranging/SessionHandle;IILandroid/content/AttributionSource;Lcom/android/server/ranging/RangingInjector;)V
    .registers 6

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 50
    iput-object p1, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 51
    iput p2, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mDeviceRole:I

    .line 52
    iput p3, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionType:I

    .line 53
    new-instance p1, Lcom/android/server/ranging/common/StateMachine;

    if-nez p3, :cond_10

    .line 55
    sget-object p2, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->STARTING:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    goto :goto_12

    .line 56
    :cond_10
    sget-object p2, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->OOB:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    :goto_12
    invoke-direct {p1, p2}, Lcom/android/server/ranging/common/StateMachine;-><init>(Ljava/lang/Enum;)V

    iput-object p1, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 57
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mLastStateChangeTimestampMs:J

    .line 58
    iput-object p4, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 59
    iput-object p5, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mInjector:Lcom/android/server/ranging/RangingInjector;

    return-void
.end method

.method private coerceUnknownEnumValueToZero(II)I
    .registers 3

    .line 0
    if-lt p1, p2, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    add-int/lit8 p1, p1, 0x1

    return p1
.end method

.method private covertInternalReason(I)I
    .registers 2

    .line 0
    const/16 p0, 0x9

    if-ne p1, p0, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    return p1
.end method


# virtual methods
.method public declared-synchronized logPeerDisconnected(Lcom/android/server/ranging/oob/packets/DeviceType;Landroid/ranging/RangingData;)V
    .registers 12

    monitor-enter p0

    .line 135
    :try_start_1
    invoke-virtual {p2}, Landroid/ranging/RangingData;->getRangingTechnology()I

    move-result v0

    sget-object v1, Lcom/android/server/ranging/RangingTechnology;->TECHNOLOGIES:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-virtual {v1}, Ljava/util/AbstractCollection;->size()I

    move-result v1

    .line 134
    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->coerceUnknownEnumValueToZero(II)I

    move-result v6

    .line 137
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 139
    invoke-virtual {v0}, Landroid/ranging/SessionHandle;->hashCode()I

    move-result v0

    int-to-long v3, v0

    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 140
    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v5

    .line 142
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/DeviceType;->toShort()S

    move-result v7

    .line 143
    invoke-virtual {p2}, Landroid/ranging/RangingData;->getDistance()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement;->getMeasurement()D

    move-result-wide v0

    double-to-float v8, v0

    const/16 v2, 0x4bf

    .line 137
    invoke-static/range {v2 .. v8}, Lcom/android/server/ranging/telemetry/RangingStatsLog;->write(IJIIIF)V

    .line 144
    invoke-virtual {p2}, Landroid/ranging/RangingData;->hasRssi()Z

    move-result v0

    if-eqz v0, :cond_52

    .line 145
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 147
    invoke-virtual {v0}, Landroid/ranging/SessionHandle;->hashCode()I

    move-result v0

    int-to-long v3, v0

    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 148
    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v5

    .line 150
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/DeviceType;->toShort()S

    move-result v7

    .line 151
    invoke-virtual {p2}, Landroid/ranging/RangingData;->getRssi()I

    move-result v8

    const/16 v2, 0x4c3

    .line 145
    invoke-static/range {v2 .. v8}, Lcom/android/server/ranging/telemetry/RangingStatsLog;->write(IJIIII)V

    goto :goto_52

    :catchall_4f
    move-exception v0

    move-object p1, v0

    goto :goto_9e

    .line 153
    :cond_52
    :goto_52
    invoke-virtual {p2}, Landroid/ranging/RangingData;->getDistance()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement;->hasRawConfidence()Z

    move-result v0

    if-eqz v0, :cond_7b

    .line 154
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 156
    invoke-virtual {v0}, Landroid/ranging/SessionHandle;->hashCode()I

    move-result v0

    int-to-long v3, v0

    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 157
    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v5

    .line 159
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/DeviceType;->toShort()S

    move-result v7

    .line 160
    invoke-virtual {p2}, Landroid/ranging/RangingData;->getDistance()Landroid/ranging/RangingMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/ranging/RangingMeasurement;->getRawConfidence()D

    move-result-wide v0

    double-to-float v8, v0

    const/16 v2, 0x4c5

    .line 154
    invoke-static/range {v2 .. v8}, Lcom/android/server/ranging/telemetry/RangingStatsLog;->write(IJIIIF)V

    .line 162
    :cond_7b
    invoke-virtual {p2}, Landroid/ranging/RangingData;->hasDelaySpread()Z

    move-result v0

    if-eqz v0, :cond_9c

    .line 163
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 165
    invoke-virtual {v0}, Landroid/ranging/SessionHandle;->hashCode()I

    move-result v0

    int-to-long v3, v0

    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 166
    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v5

    .line 168
    invoke-virtual {p1}, Lcom/android/server/ranging/oob/packets/DeviceType;->toShort()S

    move-result v7

    .line 169
    invoke-virtual {p2}, Landroid/ranging/RangingData;->getDelaySpreadMeters()D

    move-result-wide p1

    double-to-float v8, p1

    const/16 v2, 0x4c4

    .line 163
    invoke-static/range {v2 .. v8}, Lcom/android/server/ranging/telemetry/RangingStatsLog;->write(IJIIIF)V
    :try_end_9c
    .catchall {:try_start_1 .. :try_end_9c} :catchall_4f

    .line 171
    :cond_9c
    monitor-exit p0

    return-void

    :goto_9e
    :try_start_9e
    monitor-exit p0
    :try_end_9f
    .catchall {:try_start_9e .. :try_end_9f} :catchall_4f

    throw p1
.end method

.method public declared-synchronized logSessionClosed(I)V
    .registers 11

    monitor-enter p0

    .line 122
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 124
    invoke-virtual {v0}, Landroid/ranging/SessionHandle;->hashCode()I

    move-result v0

    int-to-long v2, v0

    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 126
    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    invoke-virtual {v0}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->toInt()I

    move-result v0

    invoke-static {}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->values()[Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    move-result-object v1

    array-length v1, v1

    .line 125
    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->coerceUnknownEnumValueToZero(II)I

    move-result v4

    .line 127
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v5, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mLastStateChangeTimestampMs:J

    sub-long v5, v0, v5

    .line 128
    invoke-direct {p0, p1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->covertInternalReason(I)I

    move-result v7

    iget-object p1, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 129
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    move-result v8

    const/16 v1, 0x3e3

    .line 122
    invoke-static/range {v1 .. v8}, Lcom/android/server/ranging/telemetry/RangingStatsLog;->write(IJIJII)V

    .line 130
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mLastStateChangeTimestampMs:J
    :try_end_3a
    .catchall {:try_start_1 .. :try_end_3a} :catchall_3c

    .line 131
    monitor-exit p0

    return-void

    :catchall_3c
    move-exception v0

    move-object p1, v0

    :try_start_3e
    monitor-exit p0
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3c

    throw p1
.end method

.method public declared-synchronized logSessionConfigured(I)V
    .registers 12

    monitor-enter p0

    .line 63
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 65
    invoke-virtual {v0}, Landroid/ranging/SessionHandle;->hashCode()I

    move-result v0

    int-to-long v2, v0

    .line 66
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    invoke-virtual {v0}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object v0

    sget-object v1, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->OOB:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    if-ne v0, v1, :cond_1e

    .line 67
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mLastStateChangeTimestampMs:J

    sub-long/2addr v0, v4

    :goto_19
    move-wide v4, v0

    goto :goto_21

    :catchall_1b
    move-exception v0

    move-object p1, v0

    goto :goto_49

    :cond_1e
    const-wide/16 v0, 0x0

    goto :goto_19

    .line 68
    :goto_21
    iget v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionType:I

    const/4 v1, 0x2

    .line 69
    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->coerceUnknownEnumValueToZero(II)I

    move-result v6

    iget v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mDeviceRole:I

    .line 70
    invoke-direct {p0, v0, v1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->coerceUnknownEnumValueToZero(II)I

    move-result v7

    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 72
    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v9

    const/16 v1, 0x3e1

    move v8, p1

    .line 63
    invoke-static/range {v1 .. v9}, Lcom/android/server/ranging/telemetry/RangingStatsLog;->write(IJJIIII)V

    .line 73
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mLastStateChangeTimestampMs:J

    .line 74
    iget-object p1, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->STARTING:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    invoke-virtual {p1, v0}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V
    :try_end_47
    .catchall {:try_start_1 .. :try_end_47} :catchall_1b

    .line 75
    monitor-exit p0

    return-void

    :goto_49
    :try_start_49
    monitor-exit p0
    :try_end_4a
    .catchall {:try_start_49 .. :try_end_4a} :catchall_1b

    throw p1
.end method

.method public declared-synchronized logSessionStarted()V
    .registers 9

    monitor-enter p0

    .line 78
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 80
    invoke-virtual {v0}, Landroid/ranging/SessionHandle;->hashCode()I

    move-result v0

    int-to-long v2, v0

    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 81
    invoke-virtual {v0}, Landroid/content/AttributionSource;->getUid()I

    move-result v4

    .line 82
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v5, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mLastStateChangeTimestampMs:J

    sub-long v5, v0, v5

    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mInjector:Lcom/android/server/ranging/RangingInjector;

    iget-object v1, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 84
    invoke-virtual {v1}, Landroid/content/AttributionSource;->getUid()I

    move-result v1

    iget-object v7, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 85
    invoke-virtual {v7}, Landroid/content/AttributionSource;->getPackageName()Ljava/lang/String;

    move-result-object v7

    .line 83
    invoke-virtual {v0, v1, v7}, Lcom/android/server/ranging/RangingInjector;->isPrivilegedApp(ILjava/lang/String;)Z

    move-result v7

    const/16 v1, 0x3e2

    .line 78
    invoke-static/range {v1 .. v7}, Lcom/android/server/ranging/telemetry/RangingStatsLog;->write(IJIJZ)V

    .line 86
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mLastStateChangeTimestampMs:J

    .line 87
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    sget-object v1, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->RANGING:Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    invoke-virtual {v0, v1}, Lcom/android/server/ranging/common/StateMachine;->setState(Ljava/lang/Enum;)V
    :try_end_3a
    .catchall {:try_start_1 .. :try_end_3a} :catchall_3c

    .line 88
    monitor-exit p0

    return-void

    :catchall_3c
    move-exception v0

    :try_start_3d
    monitor-exit p0
    :try_end_3e
    .catchall {:try_start_3d .. :try_end_3e} :catchall_3c

    throw v0
.end method

.method public declared-synchronized logTechnologyStarted(Lcom/android/server/ranging/RangingTechnology;I)V
    .registers 10

    monitor-enter p0

    .line 91
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 93
    invoke-virtual {v0}, Landroid/ranging/SessionHandle;->hashCode()I

    move-result v0

    int-to-long v2, v0

    .line 95
    invoke-virtual {p1}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result p1

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->TECHNOLOGIES:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    .line 94
    invoke-direct {p0, p1, v0}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->coerceUnknownEnumValueToZero(II)I

    move-result v4

    iget-object p1, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 97
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    move-result v6

    const/16 v1, 0x3e4

    move v5, p2

    .line 91
    invoke-static/range {v1 .. v6}, Lcom/android/server/ranging/telemetry/RangingStatsLog;->write(IJIII)V
    :try_end_22
    .catchall {:try_start_1 .. :try_end_22} :catchall_24

    .line 98
    monitor-exit p0

    return-void

    :catchall_24
    move-exception v0

    move-object p1, v0

    :try_start_26
    monitor-exit p0
    :try_end_27
    .catchall {:try_start_26 .. :try_end_27} :catchall_24

    throw p1
.end method

.method public declared-synchronized logTechnologyStopped(Lcom/android/server/ranging/RangingTechnology;II)V
    .registers 13

    monitor-enter p0

    .line 109
    :try_start_1
    iget-object v0, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mSessionHandle:Landroid/ranging/SessionHandle;

    .line 111
    invoke-virtual {v0}, Landroid/ranging/SessionHandle;->hashCode()I

    move-result v0

    int-to-long v2, v0

    .line 113
    invoke-virtual {p1}, Lcom/android/server/ranging/RangingTechnology;->getValue()I

    move-result p1

    sget-object v0, Lcom/android/server/ranging/RangingTechnology;->TECHNOLOGIES:Lcom/android/x/ranging/com/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    .line 112
    invoke-direct {p0, p1, v0}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->coerceUnknownEnumValueToZero(II)I

    move-result v4

    iget-object p1, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mStateMachine:Lcom/android/server/ranging/common/StateMachine;

    .line 115
    invoke-virtual {p1}, Lcom/android/server/ranging/common/StateMachine;->getState()Ljava/lang/Enum;

    move-result-object p1

    check-cast p1, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    invoke-virtual {p1}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->toInt()I

    move-result p1

    invoke-static {}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;->values()[Lcom/android/server/ranging/telemetry/SessionTelemetryLogger$State;

    move-result-object v0

    array-length v0, v0

    .line 114
    invoke-direct {p0, p1, v0}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->coerceUnknownEnumValueToZero(II)I

    move-result v5

    .line 116
    invoke-direct {p0, p3}, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->covertInternalReason(I)I

    move-result v6

    iget-object p1, p0, Lcom/android/server/ranging/telemetry/SessionTelemetryLogger;->mAttributionSource:Landroid/content/AttributionSource;

    .line 118
    invoke-virtual {p1}, Landroid/content/AttributionSource;->getUid()I

    move-result v8

    const/16 v1, 0x3e5

    move v7, p2

    .line 109
    invoke-static/range {v1 .. v8}, Lcom/android/server/ranging/telemetry/RangingStatsLog;->write(IJIIIII)V
    :try_end_3b
    .catchall {:try_start_1 .. :try_end_3b} :catchall_3d

    .line 119
    monitor-exit p0

    return-void

    :catchall_3d
    move-exception v0

    move-object p1, v0

    :try_start_3f
    monitor-exit p0
    :try_end_40
    .catchall {:try_start_3f .. :try_end_40} :catchall_3d

    throw p1
.end method
