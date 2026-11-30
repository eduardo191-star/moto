.class public Lcom/android/uwb/fusion/primers/FovPrimer;
.super Ljava/lang/Object;
.source "FovPrimer.java"

# interfaces
.implements Lcom/android/uwb/fusion/primers/IPrimer;


# instance fields
.field private final mCosFov:D

.field private mLastGoodReferenceTimeMs:D


# direct methods
.method public constructor <init>(F)V
    .registers 4

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x40490fdb    # (float)Math.PI

    cmpl-float v1, p1, v0

    if-lez v1, :cond_b

    move p1, v0

    :cond_b
    float-to-double v0, p1

    .line 53
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/android/uwb/fusion/primers/FovPrimer;->mCosFov:D

    return-void
.end method


# virtual methods
.method public prime(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;Lcom/android/uwb/fusion/math/SphericalVector;Lcom/android/uwb/fusion/pose/PoseSourceBase;J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
    .registers 10

    if-nez p2, :cond_3

    return-object p1

    .line 74
    :cond_3
    iget-boolean p3, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasAzimuth:Z

    if-eqz p3, :cond_a

    iget p3, p1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    goto :goto_c

    :cond_a
    iget p3, p2, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    .line 75
    :goto_c
    iget-boolean v0, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasElevation:Z

    if-eqz v0, :cond_13

    iget v0, p1, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    goto :goto_15

    :cond_13
    iget v0, p2, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    :goto_15
    float-to-double v0, v0

    .line 79
    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    float-to-double v2, p3

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    .line 82
    iget-wide v2, p0, Lcom/android/uwb/fusion/primers/FovPrimer;->mCosFov:D

    cmpg-double p3, v0, v2

    if-gez p3, :cond_61

    .line 83
    new-instance p3, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    iget v0, p2, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iget p2, p2, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    iget v1, p1, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    invoke-static {v0, p2, v1}, Lcom/android/uwb/fusion/math/SphericalVector;->fromRadians(FFF)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p2

    iget-boolean v0, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasDistance:Z

    const/4 v1, 0x1

    invoke-direct {p3, p2, v1, v1, v0}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;-><init>(Lcom/android/uwb/fusion/math/SphericalVector;ZZZ)V

    .line 88
    invoke-virtual {p3, p1}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->copyFomFrom(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    long-to-double p1, p4

    .line 91
    iget-wide p4, p0, Lcom/android/uwb/fusion/primers/FovPrimer;->mLastGoodReferenceTimeMs:D

    sub-double/2addr p1, p4

    const-wide p4, 0x408f400000000000L    # 1000.0

    div-double/2addr p1, p4

    const-wide p4, 0x3fc99999a0000000L    # 0.20000000298023224

    mul-double/2addr p1, p4

    const-wide/high16 p4, 0x3ff0000000000000L    # 1.0

    sub-double/2addr p4, p1

    const-wide p0, 0x3fb99999a0000000L    # 0.10000000149011612

    .line 92
    invoke-static {p4, p5, p0, p1}, Ljava/lang/Math;->max(DD)D

    move-result-wide p0

    .line 93
    iget-wide p4, p3, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    mul-double/2addr p4, p0

    iput-wide p4, p3, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    return-object p3

    :cond_61
    long-to-double p2, p4

    .line 97
    iput-wide p2, p0, Lcom/android/uwb/fusion/primers/FovPrimer;->mLastGoodReferenceTimeMs:D

    return-object p1
.end method
