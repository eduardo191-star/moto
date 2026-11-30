.class public Lcom/android/uwb/fusion/pose/RotationPoseSource;
.super Lcom/android/uwb/fusion/pose/PoseSourceBase;
.source "RotationPoseSource.java"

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

    .line 58
    invoke-direct {p0}, Lcom/android/uwb/fusion/pose/PoseSourceBase;-><init>()V

    const/4 v0, 0x0

    const v1, -0x4036f025

    .line 52
    invoke-static {v0, v1, v0}, Lcom/android/uwb/fusion/math/Quaternion;->yawPitchRoll(FFF)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object v0

    iput-object v0, p0, Lcom/android/uwb/fusion/pose/RotationPoseSource;->mRotator:Lcom/android/uwb/fusion/math/Quaternion;

    .line 59
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    sget v0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->MIN_INTERVAL_MS:I

    if-lt p2, v0, :cond_43

    sget v0, Lcom/android/uwb/fusion/pose/PoseSourceBase;->MAX_INTERVAL_MS:I

    if-gt p2, v0, :cond_43

    .line 63
    const-class v0, Landroid/hardware/SensorManager;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/hardware/SensorManager;

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/RotationPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    if-eqz p1, :cond_3b

    const/16 v0, 0xb

    .line 67
    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    move-result-object p1

    iput-object p1, p0, Lcom/android/uwb/fusion/pose/RotationPoseSource;->mSensor:Landroid/hardware/Sensor;

    if-eqz p1, :cond_33

    mul-int/lit16 p2, p2, 0x3e8

    .line 71
    iput p2, p0, Lcom/android/uwb/fusion/pose/RotationPoseSource;->mIntervalUs:I

    return-void

    .line 69
    :cond_33
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Device does not support the rotation vector."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 65
    :cond_3b
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    const-string p1, "Sensor manager is not available."

    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 61
    :cond_43
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Invalid interval."

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public close()V
    .registers 2

    .line 87
    iget-object v0, p0, Lcom/android/uwb/fusion/pose/RotationPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    return-void
.end method

.method public getCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 121
    sget-object p0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->UPRIGHT_ROTATION:Ljava/util/EnumSet;

    return-object p0
.end method

.method public onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .registers 3

    .line 0
    return-void
.end method

.method public onSensorChanged(Landroid/hardware/SensorEvent;)V
    .registers 7

    .line 95
    iget-object v0, p1, Landroid/hardware/SensorEvent;->sensor:Landroid/hardware/Sensor;

    invoke-virtual {v0}, Landroid/hardware/Sensor;->getType()I

    move-result v0

    const/16 v1, 0xb

    if-ne v0, v1, :cond_2d

    .line 97
    new-instance v0, Lcom/android/uwb/fusion/math/Quaternion;

    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    const/4 v1, 0x0

    aget v1, p1, v1

    const/4 v2, 0x1

    aget v2, p1, v2

    const/4 v3, 0x2

    aget v3, p1, v3

    const/4 v4, 0x3

    aget p1, p1, v4

    invoke-direct {v0, v1, v2, v3, p1}, Lcom/android/uwb/fusion/math/Quaternion;-><init>(FFFF)V

    .line 103
    new-instance p1, Lcom/android/uwb/fusion/math/Pose;

    sget-object v1, Lcom/android/uwb/fusion/math/Vector3;->ORIGIN:Lcom/android/uwb/fusion/math/Vector3;

    iget-object v2, p0, Lcom/android/uwb/fusion/pose/RotationPoseSource;->mRotator:Lcom/android/uwb/fusion/math/Quaternion;

    invoke-static {v2, v0}, Lcom/android/uwb/fusion/math/Quaternion;->multiply(Lcom/android/uwb/fusion/math/Quaternion;Lcom/android/uwb/fusion/math/Quaternion;)Lcom/android/uwb/fusion/math/Quaternion;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Lcom/android/uwb/fusion/math/Pose;-><init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V

    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->publish(Lcom/android/uwb/fusion/math/Pose;)V

    :cond_2d
    return-void
.end method

.method public start()V
    .registers 4

    .line 79
    iget-object v0, p0, Lcom/android/uwb/fusion/pose/RotationPoseSource;->mSensorManager:Landroid/hardware/SensorManager;

    iget-object v1, p0, Lcom/android/uwb/fusion/pose/RotationPoseSource;->mSensor:Landroid/hardware/Sensor;

    iget v2, p0, Lcom/android/uwb/fusion/pose/RotationPoseSource;->mIntervalUs:I

    invoke-virtual {v0, p0, v1, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    return-void
.end method
