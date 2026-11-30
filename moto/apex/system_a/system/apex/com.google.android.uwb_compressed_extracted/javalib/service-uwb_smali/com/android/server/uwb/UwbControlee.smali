.class public Lcom/android/server/uwb/UwbControlee;
.super Ljava/lang/Object;
.source "UwbControlee.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final mEngine:Lcom/android/uwb/fusion/UwbFilterEngine;

.field private mLastMeasurementInstant:J

.field private mPredictionTimeoutMilli:J

.field private final mUwbAddress:Landroid/uwb/UwbAddress;

.field private final mUwbInjector:Lcom/android/server/uwb/UwbInjector;


# direct methods
.method public constructor <init>(Landroid/uwb/UwbAddress;Lcom/android/uwb/fusion/UwbFilterEngine;Lcom/android/server/uwb/UwbInjector;)V
    .registers 6

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0xbb8

    .line 41
    iput-wide v0, p0, Lcom/android/server/uwb/UwbControlee;->mPredictionTimeoutMilli:J

    .line 52
    iput-object p1, p0, Lcom/android/server/uwb/UwbControlee;->mUwbAddress:Landroid/uwb/UwbAddress;

    .line 53
    iput-object p2, p0, Lcom/android/server/uwb/UwbControlee;->mEngine:Lcom/android/uwb/fusion/UwbFilterEngine;

    .line 54
    iput-object p3, p0, Lcom/android/server/uwb/UwbControlee;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    if-eqz p3, :cond_23

    .line 56
    invoke-virtual {p3}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object p1

    if-eqz p1, :cond_23

    .line 59
    invoke-virtual {p3}, Lcom/android/server/uwb/UwbInjector;->getDeviceConfigFacade()Lcom/android/server/uwb/DeviceConfigFacade;

    move-result-object p1

    .line 60
    invoke-virtual {p1}, Lcom/android/server/uwb/DeviceConfigFacade;->getPredictionTimeoutSeconds()I

    move-result p1

    int-to-long p1, p1

    const-wide/16 v0, 0x3e8

    mul-long/2addr p1, v0

    iput-wide p1, p0, Lcom/android/server/uwb/UwbControlee;->mPredictionTimeoutMilli:J

    :cond_23
    return-void
.end method

.method private getTime()J
    .registers 3

    .line 155
    iget-object p0, p0, Lcom/android/server/uwb/UwbControlee;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    if-nez p0, :cond_7

    const-wide/16 v0, 0x0

    return-wide v0

    .line 158
    :cond_7
    invoke-virtual {p0}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method private static updateBuilder(Landroid/uwb/RangingMeasurement$Builder;Landroid/uwb/RangingMeasurement;Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)V
    .registers 14

    const/4 v0, 0x0

    .line 176
    invoke-virtual {p0, v0}, Landroid/uwb/RangingMeasurement$Builder;->setStatus(I)Landroid/uwb/RangingMeasurement$Builder;

    .line 178
    invoke-virtual {p1}, Landroid/uwb/RangingMeasurement;->getAngleOfArrivalMeasurement()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v0

    .line 179
    invoke-virtual {p1}, Landroid/uwb/RangingMeasurement;->getDistanceMeasurement()Landroid/uwb/DistanceMeasurement;

    move-result-object p1

    const/4 v1, 0x0

    if-eqz v0, :cond_44

    .line 187
    invoke-virtual {v0}, Landroid/uwb/AngleOfArrivalMeasurement;->getAzimuth()Landroid/uwb/AngleMeasurement;

    move-result-object v2

    if-eqz v2, :cond_28

    .line 189
    new-instance v3, Landroid/uwb/AngleMeasurement;

    iget v2, p2, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    float-to-double v4, v2

    .line 191
    invoke-virtual {v0}, Landroid/uwb/AngleOfArrivalMeasurement;->getAzimuth()Landroid/uwb/AngleMeasurement;

    move-result-object v2

    invoke-virtual {v2}, Landroid/uwb/AngleMeasurement;->getErrorRadians()D

    move-result-wide v6

    iget-wide v8, p2, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    invoke-direct/range {v3 .. v9}, Landroid/uwb/AngleMeasurement;-><init>(DDD)V

    goto :goto_29

    :cond_28
    move-object v3, v1

    .line 196
    :goto_29
    invoke-virtual {v0}, Landroid/uwb/AngleOfArrivalMeasurement;->getAltitude()Landroid/uwb/AngleMeasurement;

    move-result-object v2

    if-eqz v2, :cond_42

    .line 198
    new-instance v4, Landroid/uwb/AngleMeasurement;

    iget v2, p2, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    float-to-double v5, v2

    .line 200
    invoke-virtual {v0}, Landroid/uwb/AngleOfArrivalMeasurement;->getAltitude()Landroid/uwb/AngleMeasurement;

    move-result-object v0

    invoke-virtual {v0}, Landroid/uwb/AngleMeasurement;->getErrorRadians()D

    move-result-wide v7

    iget-wide v9, p2, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    invoke-direct/range {v4 .. v10}, Landroid/uwb/AngleMeasurement;-><init>(DDD)V

    goto :goto_46

    :cond_42
    move-object v4, v1

    goto :goto_46

    :cond_44
    move-object v3, v1

    move-object v4, v3

    :goto_46
    if-eqz v3, :cond_52

    .line 209
    new-instance v1, Landroid/uwb/AngleOfArrivalMeasurement$Builder;

    invoke-direct {v1, v3}, Landroid/uwb/AngleOfArrivalMeasurement$Builder;-><init>(Landroid/uwb/AngleMeasurement;)V

    if-eqz v4, :cond_52

    .line 211
    invoke-virtual {v1, v4}, Landroid/uwb/AngleOfArrivalMeasurement$Builder;->setAltitude(Landroid/uwb/AngleMeasurement;)Landroid/uwb/AngleOfArrivalMeasurement$Builder;

    .line 215
    :cond_52
    new-instance v0, Landroid/uwb/DistanceMeasurement$Builder;

    invoke-direct {v0}, Landroid/uwb/DistanceMeasurement$Builder;-><init>()V

    if-nez p1, :cond_5f

    const-wide/16 v2, 0x0

    .line 221
    invoke-virtual {v0, v2, v3}, Landroid/uwb/DistanceMeasurement$Builder;->setErrorMeters(D)Landroid/uwb/DistanceMeasurement$Builder;

    goto :goto_66

    .line 223
    :cond_5f
    invoke-virtual {p1}, Landroid/uwb/DistanceMeasurement;->getErrorMeters()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/uwb/DistanceMeasurement$Builder;->setErrorMeters(D)Landroid/uwb/DistanceMeasurement$Builder;

    .line 225
    :goto_66
    iget-wide v2, p2, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->distanceFom:D

    invoke-virtual {v0, v2, v3}, Landroid/uwb/DistanceMeasurement$Builder;->setConfidenceLevel(D)Landroid/uwb/DistanceMeasurement$Builder;

    .line 226
    iget p1, p2, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    float-to-double p1, p1

    invoke-virtual {v0, p1, p2}, Landroid/uwb/DistanceMeasurement$Builder;->setMeters(D)Landroid/uwb/DistanceMeasurement$Builder;

    .line 228
    invoke-virtual {v0}, Landroid/uwb/DistanceMeasurement$Builder;->build()Landroid/uwb/DistanceMeasurement;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/uwb/RangingMeasurement$Builder;->setDistanceMeasurement(Landroid/uwb/DistanceMeasurement;)Landroid/uwb/RangingMeasurement$Builder;

    if-eqz v1, :cond_81

    .line 230
    invoke-virtual {v1}, Landroid/uwb/AngleOfArrivalMeasurement$Builder;->build()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/uwb/RangingMeasurement$Builder;->setAngleOfArrivalMeasurement(Landroid/uwb/AngleOfArrivalMeasurement;)Landroid/uwb/RangingMeasurement$Builder;

    :cond_81
    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    .line 76
    iget-object p0, p0, Lcom/android/server/uwb/UwbControlee;->mEngine:Lcom/android/uwb/fusion/UwbFilterEngine;

    if-eqz p0, :cond_7

    .line 77
    invoke-virtual {p0}, Lcom/android/uwb/fusion/UwbFilterEngine;->close()V

    :cond_7
    return-void
.end method

.method public filterMeasurement(Landroid/uwb/RangingMeasurement$Builder;)V
    .registers 23

    move-object/from16 v0, p0

    .line 87
    iget-object v1, v0, Lcom/android/server/uwb/UwbControlee;->mEngine:Lcom/android/uwb/fusion/UwbFilterEngine;

    if-nez v1, :cond_8

    goto/16 :goto_d2

    .line 91
    :cond_8
    invoke-virtual/range {p1 .. p1}, Landroid/uwb/RangingMeasurement$Builder;->build()Landroid/uwb/RangingMeasurement;

    move-result-object v1

    .line 93
    invoke-virtual {v1}, Landroid/uwb/RangingMeasurement;->getStatus()I

    move-result v2

    if-eqz v2, :cond_21

    .line 94
    invoke-direct {v0}, Lcom/android/server/uwb/UwbControlee;->getTime()J

    move-result-wide v2

    iget-wide v4, v0, Lcom/android/server/uwb/UwbControlee;->mPredictionTimeoutMilli:J

    sub-long/2addr v2, v4

    iget-wide v4, v0, Lcom/android/server/uwb/UwbControlee;->mLastMeasurementInstant:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_27

    goto/16 :goto_d2

    .line 99
    :cond_21
    invoke-direct {v0}, Lcom/android/server/uwb/UwbControlee;->getTime()J

    move-result-wide v2

    iput-wide v2, v0, Lcom/android/server/uwb/UwbControlee;->mLastMeasurementInstant:J

    .line 103
    :cond_27
    invoke-virtual {v1}, Landroid/uwb/RangingMeasurement;->getAngleOfArrivalMeasurement()Landroid/uwb/AngleOfArrivalMeasurement;

    move-result-object v2

    .line 104
    invoke-virtual {v1}, Landroid/uwb/RangingMeasurement;->getDistanceMeasurement()Landroid/uwb/DistanceMeasurement;

    move-result-object v3

    .line 114
    iget-object v4, v0, Lcom/android/server/uwb/UwbControlee;->mUwbInjector:Lcom/android/server/uwb/UwbInjector;

    invoke-virtual {v4}, Lcom/android/server/uwb/UwbInjector;->getElapsedSinceBootMillis()J

    move-result-wide v4

    const/4 v9, 0x0

    const/4 v10, 0x0

    if-eqz v2, :cond_96

    .line 116
    invoke-virtual {v2}, Landroid/uwb/AngleOfArrivalMeasurement;->getAzimuth()Landroid/uwb/AngleMeasurement;

    move-result-object v11

    const-wide/16 v12, 0x0

    if-eqz v11, :cond_61

    .line 117
    invoke-virtual {v2}, Landroid/uwb/AngleOfArrivalMeasurement;->getAzimuth()Landroid/uwb/AngleMeasurement;

    move-result-object v11

    invoke-virtual {v11}, Landroid/uwb/AngleMeasurement;->getConfidenceLevel()D

    move-result-wide v14

    cmpl-double v11, v14, v12

    if-lez v11, :cond_61

    .line 119
    invoke-virtual {v2}, Landroid/uwb/AngleOfArrivalMeasurement;->getAzimuth()Landroid/uwb/AngleMeasurement;

    move-result-object v11

    invoke-virtual {v11}, Landroid/uwb/AngleMeasurement;->getRadians()D

    move-result-wide v14

    double-to-float v11, v14

    .line 120
    invoke-virtual {v2}, Landroid/uwb/AngleOfArrivalMeasurement;->getAzimuth()Landroid/uwb/AngleMeasurement;

    move-result-object v14

    invoke-virtual {v14}, Landroid/uwb/AngleMeasurement;->getConfidenceLevel()D

    move-result-wide v14

    const/16 v16, 0x1

    goto :goto_66

    :cond_61
    move v11, v9

    move/from16 v16, v10

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    .line 122
    :goto_66
    invoke-virtual {v2}, Landroid/uwb/AngleOfArrivalMeasurement;->getAltitude()Landroid/uwb/AngleMeasurement;

    move-result-object v17

    if-eqz v17, :cond_8f

    .line 123
    invoke-virtual {v2}, Landroid/uwb/AngleOfArrivalMeasurement;->getAltitude()Landroid/uwb/AngleMeasurement;

    move-result-object v17

    invoke-virtual/range {v17 .. v17}, Landroid/uwb/AngleMeasurement;->getConfidenceLevel()D

    move-result-wide v17

    cmpl-double v12, v17, v12

    if-lez v12, :cond_8f

    .line 125
    invoke-virtual {v2}, Landroid/uwb/AngleOfArrivalMeasurement;->getAltitude()Landroid/uwb/AngleMeasurement;

    move-result-object v12

    invoke-virtual {v12}, Landroid/uwb/AngleMeasurement;->getRadians()D

    move-result-wide v12

    double-to-float v12, v12

    .line 126
    invoke-virtual {v2}, Landroid/uwb/AngleOfArrivalMeasurement;->getAltitude()Landroid/uwb/AngleMeasurement;

    move-result-object v2

    invoke-virtual {v2}, Landroid/uwb/AngleMeasurement;->getConfidenceLevel()D

    move-result-wide v17

    move/from16 v2, v16

    move-wide/from16 v6, v17

    const/4 v8, 0x1

    goto :goto_9e

    :cond_8f
    move v12, v9

    move v8, v10

    move/from16 v2, v16

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    goto :goto_9e

    :cond_96
    move v11, v9

    move v12, v11

    move v2, v10

    move v8, v2

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    :goto_9e
    if-eqz v3, :cond_b1

    .line 131
    invoke-virtual {v3}, Landroid/uwb/DistanceMeasurement;->getMeters()D

    move-result-wide v9

    double-to-float v9, v9

    .line 132
    invoke-virtual {v3}, Landroid/uwb/DistanceMeasurement;->getConfidenceLevel()D

    move-result-wide v16

    move-wide/from16 v19, v16

    move-wide/from16 v16, v4

    move-wide/from16 v3, v19

    const/4 v10, 0x1

    goto :goto_b5

    :cond_b1
    move-wide/from16 v16, v4

    const-wide/high16 v3, 0x3ff0000000000000L    # 1.0

    .line 134
    :goto_b5
    invoke-static {v11, v12, v9}, Lcom/android/uwb/fusion/math/SphericalVector;->fromRadians(FFF)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object v5

    .line 135
    invoke-virtual {v5, v2, v8, v10}, Lcom/android/uwb/fusion/math/SphericalVector;->toAnnotated(ZZZ)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object v2

    .line 137
    iput-wide v14, v2, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    .line 138
    iput-wide v6, v2, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    .line 139
    iput-wide v3, v2, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->distanceFom:D

    .line 142
    iget-object v3, v0, Lcom/android/server/uwb/UwbControlee;->mEngine:Lcom/android/uwb/fusion/UwbFilterEngine;

    move-wide/from16 v4, v16

    invoke-virtual {v3, v2, v4, v5}, Lcom/android/uwb/fusion/UwbFilterEngine;->add(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;J)V

    .line 144
    iget-object v0, v0, Lcom/android/server/uwb/UwbControlee;->mEngine:Lcom/android/uwb/fusion/UwbFilterEngine;

    invoke-virtual {v0, v4, v5}, Lcom/android/uwb/fusion/UwbFilterEngine;->compute(J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object v0

    if-nez v0, :cond_d3

    :goto_d2
    return-void

    :cond_d3
    move-object/from16 v2, p1

    .line 151
    invoke-static {v2, v1, v0}, Lcom/android/server/uwb/UwbControlee;->updateBuilder(Landroid/uwb/RangingMeasurement$Builder;Landroid/uwb/RangingMeasurement;Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)V

    return-void
.end method
