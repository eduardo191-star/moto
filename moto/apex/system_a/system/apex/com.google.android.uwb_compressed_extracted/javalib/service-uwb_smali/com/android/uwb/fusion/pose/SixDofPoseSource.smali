.class public Lcom/android/uwb/fusion/pose/SixDofPoseSource;
.super Lcom/android/uwb/fusion/pose/PoseSourceBase;
.source "SixDofPoseSource.java"

# interfaces
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field private final mIntervalUs:I

.field private final mRotator:Lcom/android/uwb/fusion/math/Quaternion;

.field private final mSensor:Landroid/hardware/Sensor;

.field private final mSensorManager:Landroid/hardware/SensorManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 5

    .line 60
    invoke-direct {p0}, Lcom/android/uwb/fusion/pose/PoseSourceBase;-><init>()V

    const/4 v0, 0x0

    const v1, -0x4036f025

    .line 54
    invoke-static {v0, v1, v0}, Lcom/android/uwb/fusion/math/Quaternion;->yawPitchRoll(FFF)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object v0

    iput-object v0, p0, Lcom/android/uwb/fusion/pose/SixDofPoseSource;->mRotator:Lcom/android/uwb/fusion/math/Quaternion;

    .line 61
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    sget v0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->MIN_INTERVAL_MS:I

    if-lt p2, v0, :cond_39

    sget v0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->MAX_INTERVAL_MS:I

    if-gt p2, v0, :cond_39

    .line 65
    const-class v0, Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/SixDofPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    const/16 v0, 0x1c

    .line 66
    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/SixDofPoseSource;->mSensor:Landroid/hardware/Sensor;

    if-eqz p1, :cond_31

    mul-int/lit16 p2, p2, 0x3e8

    .line 72
    iput p2, p0, Lcom/android/uwb/fusion/pose/SixDofPoseSource;->mIntervalUs:I

    return-void

    .line 68
    :cond_31
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Device does not support the Pose 6DOF sensor."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 63
    :cond_39
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Invalid interval."

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 88
    iget-object v0, p0, Lcom/android/uwb/fusion/pose/SixDofPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

.method public getCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 131
    sget-object p0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->ALL:Ljava/util/EnumSet;

    return-object p0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 8

    .line 96
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0x1c

    if-ne v0, v1, :cond_3b

    .line 101
    new-instance v0, Lcom/android/uwb/fusion/math/Vector3;

    iget-object v1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v2, 0x4

    aget v2, v1, v2

    const/4 v3, 0x6

    aget v3, v1, v3

    const/4 v4, 0x5

    aget v1, v1, v4

    invoke-direct {v0, v2, v3, v1}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    .line 107
    new-instance v1, Lcom/android/uwb/fusion/math/Quaternion;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v2, 0x0

    aget v2, p1, v2

    const/4 v3, 0x1

    aget v3, p1, v3

    const/4 v4, 0x2

    aget v4, p1, v4

    const/4 v5, 0x3

    aget p1, p1, v5

    invoke-direct {v1, v2, v3, v4, p1}, Lcom/android/uwb/fusion/math/Quaternion;-><init>(FFFF)V

    .line 113
    new-instance p1, Lcom/android/uwb/fusion/math/Pose;

    iget-object v2, p0, Lcom/android/uwb/fusion/pose/SixDofPoseSource;->mRotator:Lcom/android/uwb/fusion/math/Quaternion;

    invoke-static {v2, v1}, Lcom/android/uwb/fusion/math/Quaternion;->multiply(Lcom/android/uwb/fusion/math/Quaternion;Lcom/android/uwb/fusion/math/Quaternion;)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Lcom/android/uwb/fusion/math/Pose;-><init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V

    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->publish(Lcom/android/uwb/fusion/math/Pose;)V

    :cond_3b
    return-void
.end method

.method public start()V
    .registers 4

    .line 80
    iget-object v0, p0, Lcom/android/uwb/fusion/pose/SixDofPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/uwb/fusion/pose/SixDofPoseSource;->mSensor:Landroid/hardware/Sensor;

    iget v2, p0, Lcom/android/uwb/fusion/pose/SixDofPoseSource;->mIntervalUs:I

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method
