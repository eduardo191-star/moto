.class public Lcom/android/uwb/fusion/primers/ElevationPrimer;
.super Ljava/lang/Object;
.source "ElevationPrimer.java"

# interfaces
.implements Lcom/android/uwb/fusion/primers/IPrimer;


# static fields
.field public static ELEVATION_FOM:D = 0.3


# direct methods
.method static constructor <clinit>()V
    .registers 0

    .line 0
    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public prime(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;Lcom/android/uwb/fusion/math/SphericalVector;Lcom/android/uwb/fusion/pose/PoseSourceBase;J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
    .registers 6

    if-eqz p3, :cond_3b

    .line 58
    invoke-virtual {p3}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->getCapabilities()Ljava/util/EnumSet;

    move-result-object p0

    sget-object p2, Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;->UPRIGHT:Lcom/android/uwb/fusion/pose/PoseSourceBase$Capabilities;

    invoke-virtual {p0, p2}, Ljava/util/EnumSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3b

    .line 60
    invoke-virtual {p3}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->getPose()Lcom/android/uwb/fusion/math/Pose;

    move-result-object p0

    if-eqz p0, :cond_3b

    .line 66
    new-instance p2, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    iget p3, p1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iget-object p0, p0, Lcom/android/uwb/fusion/math/Pose;->rotation:Lcom/android/uwb/fusion/math/Quaternion;

    .line 69
    invoke-virtual {p0}, Lcom/android/uwb/fusion/math/Quaternion;->toYawPitchRoll()Lcom/android/uwb/fusion/math/Vector3;

    move-result-object p0

    iget p0, p0, Lcom/android/uwb/fusion/math/Vector3;->y:F

    neg-float p0, p0

    iget p4, p1, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    .line 67
    invoke-static {p3, p0, p4}, Lcom/android/uwb/fusion/math/SphericalVector;->fromRadians(FFF)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p0

    iget-boolean p3, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasAzimuth:Z

    const/4 p4, 0x1

    iget-boolean p5, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasDistance:Z

    invoke-direct {p2, p0, p3, p4, p5}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;-><init>(Lcom/android/uwb/fusion/math/SphericalVector;ZZZ)V

    .line 75
    invoke-virtual {p2, p1}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->copyFomFrom(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object p0

    .line 77
    iget-wide p1, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    sget-wide p3, Lcom/android/uwb/fusion/primers/ElevationPrimer;->ELEVATION_FOM:D

    mul-double/2addr p1, p3

    iput-wide p1, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    return-object p0

    :cond_3b
    return-object p1
.end method
