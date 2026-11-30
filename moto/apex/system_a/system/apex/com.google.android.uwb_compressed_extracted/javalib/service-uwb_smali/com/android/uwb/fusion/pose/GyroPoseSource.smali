.class public Lcom/android/uwb/fusion/pose/GyroPoseSource;
.super Lcom/android/uwb/fusion/pose/PoseSourceBase;
.source "GyroPoseSource.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field mAbsolutePitch:F

.field mAbsoluteRoll:F

.field mAbsoluteYaw:F

.field private final mIntervalMs:I

.field private final mIntervalUs:I

.field private mLastUpdateMs:J

.field private final mSensor:Landroid/hardware/Sensor;

.field private final mSensorManager:Landroid/hardware/SensorManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 4

    .line 67
    invoke-direct {p0}, Lcom/android/uwb/fusion/pose/PoseSourceBase;-><init>()V

    const/4 v0, 0x0

    .line 56
    iput v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsoluteYaw:F

    .line 57
    iput v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsolutePitch:F

    .line 58
    iput v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsoluteRoll:F

    .line 68
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    sget v0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->MIN_INTERVAL_MS:I

    if-lt p2, v0, :cond_37

    sget v0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->MAX_INTERVAL_MS:I

    if-gt p2, v0, :cond_37

    .line 72
    const-class v0, Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    const/4 v0, 0x4

    .line 73
    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mSensor:Landroid/hardware/Sensor;

    if-eqz p1, :cond_2f

    .line 77
    iput p2, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mIntervalMs:I

    mul-int/lit16 p2, p2, 0x3e8

    .line 78
    iput p2, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mIntervalUs:I

    return-void

    .line 75
    :cond_2f
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Device does not support the gyroscope."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 70
    :cond_37
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Invalid interval."

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 94
    iget-object v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

.method public getCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 148
    sget-object p0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->ROTATION:Ljava/util/EnumSet;

    return-object p0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 10

    .line 108
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_63

    .line 109
    invoke-static {}, Ljava/time/Instant;->now()Ljava/time/Instant;

    move-result-object v0

    invoke-virtual {v0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0

    .line 110
    iget-wide v2, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mLastUpdateMs:J

    sub-long v2, v0, v2

    .line 112
    iput-wide v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mLastUpdateMs:J

    .line 113
    iget v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mIntervalMs:I

    int-to-long v4, v0

    const-wide/16 v6, 0x2

    mul-long/2addr v4, v6

    cmp-long v1, v2, v4

    if-lez v1, :cond_22

    int-to-long v2, v0

    .line 119
    :cond_22
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v0, 0x1

    aget v0, p1, v0

    long-to-float v1, v2

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    mul-float/2addr v0, v1

    const/4 v2, 0x0

    .line 120
    aget v2, p1, v2

    mul-float/2addr v2, v1

    const/4 v3, 0x2

    .line 121
    aget p1, p1, v3

    mul-float/2addr p1, v1

    .line 123
    iget v1, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsoluteYaw:F

    add-float/2addr v1, v0

    invoke-static {v1}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result v0

    iput v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsoluteYaw:F

    .line 124
    iget v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsolutePitch:F

    add-float/2addr v0, v2

    invoke-static {v0}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result v0

    iput v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsolutePitch:F

    .line 125
    iget v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsoluteRoll:F

    add-float/2addr v0, p1

    invoke-static {v0}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result p1

    iput p1, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsoluteRoll:F

    .line 127
    new-instance p1, Lcom/android/uwb/fusion/math/Pose;

    sget-object v0, Lcom/android/uwb/fusion/math/Vector3;->ORIGIN:Lcom/android/uwb/fusion/math/Vector3;

    iget v1, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsoluteYaw:F

    iget v2, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsolutePitch:F

    iget v3, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mAbsoluteRoll:F

    .line 129
    invoke-static {v1, v2, v3}, Lcom/android/uwb/fusion/math/Quaternion;->yawPitchRoll(FFF)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/android/uwb/fusion/math/Pose;-><init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V

    .line 127
    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->publish(Lcom/android/uwb/fusion/math/Pose;)V

    :cond_63
    return-void
.end method

.method public start()V
    .registers 4

    .line 86
    iget-object v0, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mSensor:Landroid/hardware/Sensor;

    iget v2, p0, Lcom/android/uwb/fusion/pose/GyroPoseSource;->mIntervalUs:I

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method
