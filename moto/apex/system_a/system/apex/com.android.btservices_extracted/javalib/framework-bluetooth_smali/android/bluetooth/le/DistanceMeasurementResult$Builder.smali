.class public final Landroid/bluetooth/le/DistanceMeasurementResult$Builder;
.super Ljava/lang/Object;
.source "DistanceMeasurementResult.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/bluetooth/le/DistanceMeasurementResult;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private blacklist mAltitudeAngle:D

.field private blacklist mAzimuthAngle:D

.field private blacklist mConfidenceLevel:D

.field private blacklist mDelaySpreadMeters:D

.field private blacklist mDetectedAttackLevel:I

.field private blacklist mErrorAltitudeAngle:D

.field private blacklist mErrorAzimuthAngle:D

.field private blacklist mErrorMeters:D

.field private blacklist mMeters:D

.field private blacklist mVelocityMetersPerSecond:D


# direct methods
.method public constructor whitelist <init>(DD)V
    .registers 8
    .param p1, "meters"    # D
    .param p3, "errorMeters"    # D

    .line 422
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 403
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    iput-wide v0, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mMeters:D

    .line 404
    iput-wide v0, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mErrorMeters:D

    .line 405
    iput-wide v0, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mAzimuthAngle:D

    .line 406
    iput-wide v0, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mErrorAzimuthAngle:D

    .line 407
    iput-wide v0, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mAltitudeAngle:D

    .line 408
    iput-wide v0, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mErrorAltitudeAngle:D

    .line 409
    iput-wide v0, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mDelaySpreadMeters:D

    .line 410
    iput-wide v0, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mConfidenceLevel:D

    .line 411
    const/16 v2, 0xff

    iput v2, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mDetectedAttackLevel:I

    .line 412
    iput-wide v0, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mVelocityMetersPerSecond:D

    .line 423
    invoke-static {p1, p2}, Ljava/lang/Double;->isNaN(D)Z

    move-result v0

    if-nez v0, :cond_4f

    const-wide/16 v0, 0x0

    cmpg-double v2, p1, v0

    if-ltz v2, :cond_4f

    .line 426
    invoke-static {p3, p4}, Ljava/lang/Double;->isNaN(D)Z

    move-result v2

    if-nez v2, :cond_36

    cmpg-double v0, p3, v0

    if-ltz v0, :cond_36

    .line 430
    iput-wide p1, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mMeters:D

    .line 431
    iput-wide p3, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mErrorMeters:D

    .line 432
    return-void

    .line 427
    :cond_36
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "errorMeters must be >= 0.0 and not NaN: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 424
    :cond_4f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "meters must be >= 0.0 and not NaN: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public whitelist build()Landroid/bluetooth/le/DistanceMeasurementResult;
    .registers 27
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 599
    move-object/from16 v0, p0

    new-instance v22, Landroid/bluetooth/le/DistanceMeasurementResult;

    move-object/from16 v1, v22

    iget-wide v2, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mMeters:D

    iget-wide v4, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mErrorMeters:D

    iget-wide v6, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mAzimuthAngle:D

    iget-wide v8, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mErrorAzimuthAngle:D

    iget-wide v10, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mAltitudeAngle:D

    iget-wide v12, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mErrorAltitudeAngle:D

    iget-wide v14, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mDelaySpreadMeters:D

    move-object/from16 v23, v1

    move-wide/from16 v24, v2

    iget-wide v1, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mConfidenceLevel:D

    move-wide/from16 v16, v1

    iget v1, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mDetectedAttackLevel:I

    move/from16 v18, v1

    iget-wide v1, v0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mVelocityMetersPerSecond:D

    move-wide/from16 v19, v1

    const/16 v21, 0x0

    move-object/from16 v1, v23

    move-wide/from16 v2, v24

    invoke-direct/range {v1 .. v21}, Landroid/bluetooth/le/DistanceMeasurementResult;-><init>(DDDDDDDDIDLandroid/bluetooth/le/DistanceMeasurementResult-IA;)V

    return-object v22
.end method

.method public whitelist setAltitudeAngle(D)Landroid/bluetooth/le/DistanceMeasurementResult$Builder;
    .registers 6
    .param p1, "angle"    # D
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 480
    const-wide v0, 0x4056800000000000L    # 90.0

    cmpl-double v0, p1, v0

    if-gtz v0, :cond_15

    const-wide v0, -0x3fa9800000000000L    # -90.0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_15

    .line 484
    iput-wide p1, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mAltitudeAngle:D

    .line 485
    return-object p0

    .line 481
    :cond_15
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "angle must be in the range from -90.0 to 90.0 : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setAzimuthAngle(D)Landroid/bluetooth/le/DistanceMeasurementResult$Builder;
    .registers 6
    .param p1, "angle"    # D
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 444
    const-wide v0, 0x4076800000000000L    # 360.0

    cmpl-double v0, p1, v0

    if-gtz v0, :cond_12

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_12

    .line 448
    iput-wide p1, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mAzimuthAngle:D

    .line 449
    return-object p0

    .line 445
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "angle must be in the range from 0.0 to 360.0 : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setConfidenceLevel(D)Landroid/bluetooth/le/DistanceMeasurementResult$Builder;
    .registers 6
    .param p1, "confidenceLevel"    # D
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 537
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    cmpl-double v0, p1, v0

    if-gtz v0, :cond_f

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_f

    .line 542
    iput-wide p1, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mConfidenceLevel:D

    .line 543
    return-object p0

    .line 538
    :cond_f
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "error confidenceLevel must be in the range from 0.0 to 100.0 : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setDelaySpreadMeters(D)Landroid/bluetooth/le/DistanceMeasurementResult$Builder;
    .registers 5
    .param p1, "delaySpreadMeters"    # D
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 517
    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_9

    .line 520
    iput-wide p1, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mDelaySpreadMeters:D

    .line 521
    return-object p0

    .line 518
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "delaySpreadMeters must be > 0.0"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setDetectedAttackLevel(I)Landroid/bluetooth/le/DistanceMeasurementResult$Builder;
    .registers 5
    .param p1, "detectedAttackLevel"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 558
    sparse-switch p1, :sswitch_data_20

    .line 570
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid value "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 567
    :sswitch_1c
    iput p1, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mDetectedAttackLevel:I

    .line 568
    nop

    .line 572
    return-object p0

    :sswitch_data_20
    .sparse-switch
        0x0 -> :sswitch_1c
        0x1 -> :sswitch_1c
        0x2 -> :sswitch_1c
        0x3 -> :sswitch_1c
        0x4 -> :sswitch_1c
        0x5 -> :sswitch_1c
        0x6 -> :sswitch_1c
        0xff -> :sswitch_1c
    .end sparse-switch
.end method

.method public whitelist setErrorAltitudeAngle(D)Landroid/bluetooth/le/DistanceMeasurementResult$Builder;
    .registers 6
    .param p1, "angle"    # D
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 498
    const-wide v0, 0x4066800000000000L    # 180.0

    cmpl-double v0, p1, v0

    if-gtz v0, :cond_12

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_12

    .line 502
    iput-wide p1, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mErrorAltitudeAngle:D

    .line 503
    return-object p0

    .line 499
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "error angle must be in the range from 0.0 to 180.0 : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setErrorAzimuthAngle(D)Landroid/bluetooth/le/DistanceMeasurementResult$Builder;
    .registers 6
    .param p1, "angle"    # D
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 462
    const-wide v0, 0x4076800000000000L    # 360.0

    cmpl-double v0, p1, v0

    if-gtz v0, :cond_12

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    if-ltz v0, :cond_12

    .line 466
    iput-wide p1, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mErrorAzimuthAngle:D

    .line 467
    return-object p0

    .line 463
    :cond_12
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "error angle must be in the range from 0.0 to 360.0 : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setVelocityMetersPerSecond(D)Landroid/bluetooth/le/DistanceMeasurementResult$Builder;
    .registers 3
    .param p1, "velocityMetersPerSecond"    # D
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 586
    iput-wide p1, p0, Landroid/bluetooth/le/DistanceMeasurementResult$Builder;->mVelocityMetersPerSecond:D

    .line 587
    return-object p0
.end method
