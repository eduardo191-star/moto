.class public Lcom/android/uwb/fusion/primers/AoaPrimer;
.super Ljava/lang/Object;
.source "AoaPrimer.java"

# interfaces
.implements Lcom/android/uwb/fusion/primers/IPrimer;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public prime(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;Lcom/android/uwb/fusion/math/SphericalVector;Lcom/android/uwb/fusion/pose/PoseSourceBase;J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
    .registers 6

    .line 50
    iget-boolean p0, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasElevation:Z

    if-eqz p0, :cond_23

    iget-boolean p0, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasAzimuth:Z

    if-eqz p0, :cond_23

    .line 53
    new-instance p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    iget p2, p1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iget p3, p1, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    iget p4, p1, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    .line 54
    invoke-static {p2, p3, p4}, Lcom/android/uwb/fusion/math/AoaVector;->fromRadians(FFF)Lcom/android/uwb/fusion/math/AoaVector;

    move-result-object p2

    .line 57
    invoke-virtual {p2}, Lcom/android/uwb/fusion/math/AoaVector;->toSphericalVector()Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p2

    iget-boolean p3, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasDistance:Z

    const/4 p4, 0x1

    invoke-direct {p0, p2, p4, p4, p3}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;-><init>(Lcom/android/uwb/fusion/math/SphericalVector;ZZZ)V

    .line 61
    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->copyFomFrom(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object p0

    return-object p0

    :cond_23
    return-object p1
.end method
