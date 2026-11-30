.class public Lcom/android/uwb/fusion/pose/ApplicationPoseSource;
.super Lcom/android/uwb/fusion/pose/PoseSourceBase;
.source "ApplicationPoseSource.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 44
    invoke-direct {p0}, Lcom/android/uwb/fusion/pose/PoseSourceBase;-><init>()V

    return-void
.end method


# virtual methods
.method public applyPose([D)V
    .registers 2

    .line 75
    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/primitives/Doubles;->asList([D)Ljava/util/List;

    move-result-object p1

    invoke-static {p1}, Lcom/android/x/uwb/com/google/common/primitives/Floats;->toArray(Ljava/util/Collection;)[F

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/pose/ApplicationPoseSource;->applyPose([F)V

    return-void
.end method

.method public applyPose([F)V
    .registers 9

    .line 85
    array-length v0, p1

    const/4 v1, 0x7

    if-ne v0, v1, :cond_2c

    .line 86
    new-instance v0, Lcom/android/uwb/fusion/math/Pose;

    new-instance v1, Lcom/android/uwb/fusion/math/Vector3;

    const/4 v2, 0x0

    aget v2, p1, v2

    const/4 v3, 0x1

    aget v3, p1, v3

    const/4 v4, 0x2

    aget v4, p1, v4

    invoke-direct {v1, v2, v3, v4}, Lcom/android/uwb/fusion/math/Vector3;-><init>(FFF)V

    new-instance v2, Lcom/android/uwb/fusion/math/Quaternion;

    const/4 v3, 0x3

    aget v3, p1, v3

    const/4 v4, 0x4

    aget v4, p1, v4

    const/4 v5, 0x5

    aget v5, p1, v5

    const/4 v6, 0x6

    aget p1, p1, v6

    invoke-direct {v2, v3, v4, v5, p1}, Lcom/android/uwb/fusion/math/Quaternion;-><init>(FFFF)V

    invoke-direct {v0, v1, v2}, Lcom/android/uwb/fusion/math/Pose;-><init>(Lcom/android/uwb/fusion/math/Vector3;Lcom/android/uwb/fusion/math/Quaternion;)V

    invoke-virtual {p0, v0}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->publish(Lcom/android/uwb/fusion/math/Pose;)V

    return-void

    .line 88
    :cond_2c
    array-length v0, p1

    const/16 v1, 0x10

    if-ne v0, v1, :cond_3e

    .line 89
    new-instance v0, Lcom/android/uwb/fusion/math/Matrix;

    invoke-direct {v0, p1}, Lcom/android/uwb/fusion/math/Matrix;-><init>([F)V

    invoke-static {v0}, Lcom/android/uwb/fusion/math/Pose;->fromMatrix(Lcom/android/uwb/fusion/math/Matrix;)Lcom/android/uwb/fusion/math/Pose;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->publish(Lcom/android/uwb/fusion/math/Pose;)V

    return-void

    .line 91
    :cond_3e
    new-instance p0, Ljava/security/InvalidParameterException;

    const-string p1, "Pose must be 7 or 16 entries long."

    invoke-direct {p0, p1}, Ljava/security/InvalidParameterException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public close()V
    .registers 1

    .line 0
    return-void
.end method

.method public getCapabilities()Ljava/util/EnumSet;
    .registers 1

    .line 101
    sget-object p0, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->ALL:Ljava/util/EnumSet;

    return-object p0
.end method

.method public start()V
    .registers 1

    .line 0
    return-void
.end method
