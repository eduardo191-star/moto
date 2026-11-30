.class public Lcom/android/uwb/fusion/pose/IntegPoseSource;
.super Lcom/android/uwb/fusion/pose/PoseSourceBase;
.source "IntegPoseSource.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field private mAccelCal:Lcom/android/uwb/fusion/math/Vector3;

.field private final mAccelSensor:Landroid/hardware/Sensor;

.field private final mIntervalUs:I

.field private mLastUpdateMs:J

.field private mPosition:Lcom/android/uwb/fusion/math/Vector3;

.field private final mRotationSensor:Landroid/hardware/Sensor;

.field private final mRotator:Lcom/android/uwb/fusion/math/Quaternion;

.field private final mSensorManager:Landroid/hardware/SensorManager;

.field private mSpeed:Lcom/android/uwb/fusion/math/Vector3;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 5

    .line 82
    invoke-direct {p0}, Lcom/android/uwb/fusion/pose/PoseSourceBase;-><init>()V

    .line 69
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    iput-object v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mAccelCal:Lcom/android/uwb/fusion/math/Vector3;

    .line 70
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    invoke-direct {v0, v1, v1, v1}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    iput-object v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mPosition:Lcom/android/uwb/fusion/math/Vector3;

    .line 71
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    invoke-direct {v0, v1, v1, v1}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    iput-object v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mSpeed:Lcom/android/uwb/fusion/math/Vector3;

    const v0, -0x4036f025

    .line 76
    invoke-static {v1, v0, v1}, Lcom/android/uwb/fusion/math/Quaternion;->yawPitchRoll(FFF)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object v0

    iput-object v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mRotator:Lcom/android/uwb/fusion/math/Quaternion;

    .line 83
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    sget v0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->MIN_INTERVAL_MS:I

    if-lt p2, v0, :cond_60

    sget v0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->MAX_INTERVAL_MS:I

    if-gt p2, v0, :cond_60

    .line 87
    const-class v0, Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v0, 0xb

    .line 88
    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mRotationSensor:Landroid/hardware/Sensor;

    if-eqz v0, :cond_58

    const/16 v0, 0xa

    .line 93
    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mAccelSensor:Landroid/hardware/Sensor;

    if-eqz p1, :cond_50

    mul-int/lit16 p2, p2, 0x3e8

    .line 99
    iput p2, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mIntervalUs:I

    return-void

    .line 95
    :cond_50
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Device does not support the required linear acceleration sensors."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 90
    :cond_58
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Device does not support the required rotation vector sensors."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 85
    :cond_60
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Invalid interval."

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 116
    iget-object v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

.method public getCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 180
    sget-object p0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->ALL:Ljava/util/EnumSet;

    return-object p0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 9

    .line 124
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0xa

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v0, v1, :cond_e9

    .line 125
    iget-wide v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mLastUpdateMs:J

    const-wide/16 v5, 0x0

    cmp-long v0, v0, v5

    if-nez v0, :cond_20

    .line 126
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object p1

    invoke-virtual {p1}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mLastUpdateMs:J

    return-void

    .line 129
    :cond_20
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    .line 130
    iget-wide v5, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mLastUpdateMs:J

    sub-long v5, v0, v5

    long-to-float v5, v5

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v5, v6

    .line 131
    iput-wide v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mLastUpdateMs:J

    .line 132
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, p1, v4

    iget-object v4, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mAccelCal:Lcom/android/uwb/fusion/math/Vector3;

    iget v6, v4, Lcom/android/uwb/fusion/math/Vector3;->x:F

    sub-float/2addr v1, v6

    aget v3, p1, v3

    iget v6, v4, Lcom/android/uwb/fusion/math/Vector3;->y:F

    sub-float/2addr v3, v6

    aget p1, p1, v2

    iget v2, v4, Lcom/android/uwb/fusion/math/Vector3;->z:F

    sub-float/2addr p1, v2

    invoke-direct {v0, v1, v3, p1}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    .line 137
    new-instance p1, Lcom/android/uwb/fusion/math/Vector3;

    iget-object v1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mAccelCal:Lcom/android/uwb/fusion/math/Vector3;

    iget v1, v1, Lcom/android/uwb/fusion/math/Vector3;->x:F

    iget v2, v0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    .line 138
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3b03126f    # 0.002f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget v4, v0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    invoke-static {v4}, Ljava/lang/Math;->signum(F)F

    move-result v4

    mul-float/2addr v2, v4

    add-float/2addr v1, v2

    iget-object v2, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mAccelCal:Lcom/android/uwb/fusion/math/Vector3;

    iget v2, v2, Lcom/android/uwb/fusion/math/Vector3;->y:F

    iget v4, v0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    .line 139
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v4, v3}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget v6, v0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    invoke-static {v6}, Ljava/lang/Math;->signum(F)F

    move-result v6

    mul-float/2addr v4, v6

    add-float/2addr v2, v4

    iget-object v4, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mAccelCal:Lcom/android/uwb/fusion/math/Vector3;

    iget v4, v4, Lcom/android/uwb/fusion/math/Vector3;->z:F

    iget v6, v0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    .line 140
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    invoke-static {v6, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iget v6, v0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    invoke-static {v6}, Ljava/lang/Math;->signum(F)F

    move-result v6

    mul-float/2addr v3, v6

    add-float/2addr v4, v3

    invoke-direct {p1, v1, v2, v4}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mAccelCal:Lcom/android/uwb/fusion/math/Vector3;

    .line 142
    new-instance p1, Lcom/android/uwb/fusion/math/Vector3;

    iget-object v1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mSpeed:Lcom/android/uwb/fusion/math/Vector3;

    iget v2, v1, Lcom/android/uwb/fusion/math/Vector3;->x:F

    iget v3, v0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    mul-float/2addr v3, v5

    add-float/2addr v2, v3

    const v3, 0x3f733333    # 0.95f

    mul-float/2addr v2, v3

    iget v4, v1, Lcom/android/uwb/fusion/math/Vector3;->y:F

    iget v6, v0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    mul-float/2addr v6, v5

    add-float/2addr v4, v6

    mul-float/2addr v4, v3

    iget v1, v1, Lcom/android/uwb/fusion/math/Vector3;->z:F

    iget v0, v0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    mul-float/2addr v0, v5

    add-float/2addr v1, v0

    mul-float/2addr v1, v3

    invoke-direct {p1, v2, v4, v1}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mSpeed:Lcom/android/uwb/fusion/math/Vector3;

    .line 147
    new-instance p1, Lcom/android/uwb/fusion/math/Vector3;

    iget-object v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mPosition:Lcom/android/uwb/fusion/math/Vector3;

    iget v1, v0, Lcom/android/uwb/fusion/math/Vector3;->x:F

    iget-object v2, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mSpeed:Lcom/android/uwb/fusion/math/Vector3;

    iget v3, v2, Lcom/android/uwb/fusion/math/Vector3;->x:F

    mul-float/2addr v3, v5

    add-float/2addr v1, v3

    const v3, 0x3f7fbe77    # 0.999f

    mul-float/2addr v1, v3

    iget v4, v0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    iget v6, v2, Lcom/android/uwb/fusion/math/Vector3;->y:F

    mul-float/2addr v6, v5

    add-float/2addr v4, v6

    mul-float/2addr v4, v3

    iget v0, v0, Lcom/android/uwb/fusion/math/Vector3;->z:F

    iget v2, v2, Lcom/android/uwb/fusion/math/Vector3;->z:F

    mul-float/2addr v2, v5

    add-float/2addr v0, v2

    mul-float/2addr v0, v3

    invoke-direct {p1, v1, v4, v0}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mPosition:Lcom/android/uwb/fusion/math/Vector3;

    .line 152
    invoke-virtual {p1}, Lcom/android/uwb/fusion/math/Vector3;->lengthSquared()F

    move-result p1

    const/high16 v0, 0x43c80000    # 400.0f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_113

    .line 153
    sget-object p1, Lcom/android/uwb/fusion/math/Vector3;->ORIGIN:Lcom/android/uwb/fusion/math/Vector3;

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mPosition:Lcom/android/uwb/fusion/math/Vector3;

    return-void

    .line 155
    :cond_e9
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_113

    .line 156
    new-instance v0, Lcom/android/uwb/fusion/math/Quaternion;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    aget v1, p1, v4

    aget v3, p1, v3

    aget v2, p1, v2

    const/4 v4, 0x3

    aget p1, p1, v4

    invoke-direct {v0, v1, v3, v2, p1}, Lcom/android/uwb/fusion/math/Quaternion;-><init>(FFFF)V

    .line 162
    new-instance p1, Lcom/android/uwb/fusion/math/Pose;

    iget-object v1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mPosition:Lcom/android/uwb/fusion/math/Vector3;

    iget-object v2, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mRotator:Lcom/android/uwb/fusion/math/Quaternion;

    invoke-static {v2, v0}, Lcom/android/uwb/fusion/math/Quaternion;->multiply(Lcom/android/uwb/fusion/math/Quaternion;Lcom/android/uwb/fusion/math/Quaternion;)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lcom/android/uwb/fusion/math/Pose;-><init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V

    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->publish(Lcom/android/uwb/fusion/math/Pose;)V

    :cond_113
    return-void
.end method

.method public start()V
    .registers 4

    .line 107
    iget-object v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mRotationSensor:Landroid/hardware/Sensor;

    iget v2, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mIntervalUs:I

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 108
    iget-object v0, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mAccelSensor:Landroid/hardware/Sensor;

    iget v2, p0, Lcom/android/uwb/fusion/pose/IntegPoseSource;->mIntervalUs:I

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method
