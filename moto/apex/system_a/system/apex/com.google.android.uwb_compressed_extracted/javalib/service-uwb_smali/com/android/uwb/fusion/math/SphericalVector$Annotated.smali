.class public Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
.super Lcom/android/uwb/fusion/math/SphericalVector;
.source "SphericalVector.java"


# instance fields
.field public azimuthFom:D

.field public distanceFom:D

.field public elevationFom:D

.field public final hasAzimuth:Z

.field public final hasDistance:Z

.field public final hasElevation:Z


# direct methods
.method public constructor <init>(Lcom/android/uwb/fusion/math/SphericalVector;ZZZ)V
    .registers 8

    .line 285
    iget v0, p1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iget v1, p1, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    iget p1, p1, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, p1, v2}, Lcom/android/uwb/fusion/math/SphericalVector;-><init>(FFFLcom/android/uwb/fusion/math/SphericalVector$1;)V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 252
    iput-wide v0, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    .line 253
    iput-wide v0, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    .line 254
    iput-wide v0, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->distanceFom:D

    .line 286
    iput-boolean p2, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasAzimuth:Z

    .line 287
    iput-boolean p3, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasElevation:Z

    .line 288
    iput-boolean p4, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasDistance:Z

    return-void
.end method


# virtual methods
.method public copyFomFrom(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
    .registers 4

    .line 308
    iget-wide v0, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    iput-wide v0, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    .line 309
    iget-wide v0, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    iput-wide v0, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    .line 310
    iget-wide v0, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->distanceFom:D

    iput-wide v0, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->distanceFom:D

    return-object p0
.end method

.method public isComplete()Z
    .registers 2

    .line 297
    iget-boolean v0, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasAzimuth:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasElevation:Z

    if-eqz v0, :cond_e

    iget-boolean p0, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasDistance:Z

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    .line 339
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    .line 340
    iget-boolean v1, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasAzimuth:Z

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    if-eqz v1, :cond_28

    .line 341
    iget v1, p0, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    float-to-double v4, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v1

    iget-wide v4, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    mul-double/2addr v4, v2

    double-to-int v4, v4

    .line 342
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    filled-new-array {v1, v4}, [Ljava/lang/Object;

    move-result-object v1

    .line 341
    const-string v4, "% 6.1f %d%%"

    invoke-static {v0, v4, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2a

    .line 340
    :cond_28
    const-string v1, "   x  "

    .line 344
    :goto_2a
    iget-boolean v4, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasElevation:Z

    const-string v5, "  x  "

    if-eqz v4, :cond_4e

    .line 345
    iget v4, p0, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    float-to-double v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    iget-wide v6, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    mul-double/2addr v6, v2

    double-to-int v6, v6

    .line 346
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    filled-new-array {v4, v6}, [Ljava/lang/Object;

    move-result-object v4

    .line 345
    const-string v6, "% 5.1f %d%%"

    invoke-static {v0, v6, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    goto :goto_4f

    :cond_4e
    move-object v4, v5

    .line 348
    :goto_4f
    iget-boolean v6, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasDistance:Z

    if-eqz v6, :cond_6b

    .line 349
    iget v5, p0, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    iget-wide v6, p0, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->distanceFom:D

    mul-double/2addr v6, v2

    double-to-int p0, v6

    .line 350
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {v5, p0}, [Ljava/lang/Object;

    move-result-object p0

    .line 349
    const-string v2, "%5.2f %d%%"

    invoke-static {v0, v2, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .line 353
    :cond_6b
    const-string p0, "[\u29a1%s,\u29a8%s,\u2920%s]"

    filled-new-array {v1, v4, v5}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v0, p0, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
