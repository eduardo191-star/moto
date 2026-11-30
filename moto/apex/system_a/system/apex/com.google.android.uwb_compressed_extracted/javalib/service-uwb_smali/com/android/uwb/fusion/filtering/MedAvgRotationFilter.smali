.class public Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter;
.super Lcom/android/uwb/fusion/filtering/MedAvgFilter;
.source "MedAvgRotationFilter.java"


# direct methods
.method public static synthetic $r8$lambda$DYujYhcFhdeAy_q6pEF1-42MlkI(Lcom/android/uwb/fusion/filtering/Sample;)D
    .registers 3

    .line 84
    iget p0, p0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic $r8$lambda$RpS_xH4DzbSabWa-8yiRlydPexo(Lcom/android/uwb/fusion/filtering/Sample;)D
    .registers 3

    .line 85
    iget p0, p0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v0

    return-wide v0
.end method

.method public static synthetic $r8$lambda$s2NcApbRQ84sP5pLhV3fk6laC2g(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;F)F
    .registers 2

    .line 66
    invoke-interface {p0, p1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;->run(F)F

    move-result p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result p0

    return p0
.end method

.method public constructor <init>(IF)V
    .registers 3

    .line 41
    invoke-direct {p0, p1, p2}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;-><init>(IF)V

    return-void
.end method


# virtual methods
.method protected averageSamples(Ljava/util/Collection;)Lcom/android/uwb/fusion/filtering/Sample;
    .registers 2

    .line 55
    invoke-super {p0, p1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->averageSamples(Ljava/util/Collection;)Lcom/android/uwb/fusion/filtering/Sample;

    move-result-object p0

    .line 56
    iget p1, p0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    invoke-static {p1}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result p1

    iput p1, p0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    return-object p0
.end method

.method public remap(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;)V
    .registers 3

    .line 66
    new-instance v0, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter$$ExternalSyntheticLambda2;-><init>(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;)V

    invoke-super {p0, v0}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->remap(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;)V

    return-void
.end method

.method protected sortSamples(Ljava/util/Collection;)Ljava/util/List;
    .registers 13

    .line 76
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 77
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    const/4 v0, 0x2

    if-ge p1, v0, :cond_d

    return-object p0

    .line 84
    :cond_d
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v0

    new-instance v1, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/Stream;->mapToDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/stream/DoubleStream;->sum()D

    move-result-wide v0

    .line 85
    invoke-interface {p0}, Ljava/util/List;->stream()Ljava/util/stream/Stream;

    move-result-object v2

    new-instance v3, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/android/uwb/fusion/filtering/MedAvgRotationFilter$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {v2, v3}, Ljava/util/stream/Stream;->mapToDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/stream/DoubleStream;->sum()D

    move-result-wide v2

    .line 83
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x40490fdb    # (float)Math.PI

    sub-float/2addr v0, v1

    .line 89
    invoke-static {v0}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result v0

    const/4 v1, 0x0

    :goto_3d
    if-ge v1, p1, :cond_5f

    .line 94
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/uwb/fusion/filtering/Sample;

    .line 95
    iget v3, v2, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    cmpg-float v4, v3, v0

    if-gez v4, :cond_5c

    .line 96
    new-instance v5, Lcom/android/uwb/fusion/filtering/Sample;

    const v4, 0x40c90fdb

    add-float v6, v3, v4

    iget-wide v7, v2, Lcom/android/uwb/fusion/filtering/Sample;->timeMs:J

    iget-wide v9, v2, Lcom/android/uwb/fusion/filtering/Sample;->fom:D

    invoke-direct/range {v5 .. v10}, Lcom/android/uwb/fusion/filtering/Sample;-><init>(FJD)V

    invoke-interface {p0, v1, v5}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    :cond_5c
    add-int/lit8 v1, v1, 0x1

    goto :goto_3d

    .line 101
    :cond_5f
    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object p0
.end method
