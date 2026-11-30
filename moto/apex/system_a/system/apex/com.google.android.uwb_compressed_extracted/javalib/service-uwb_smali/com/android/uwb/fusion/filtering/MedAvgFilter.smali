.class public Lcom/android/uwb/fusion/filtering/MedAvgFilter;
.super Ljava/lang/Object;
.source "MedAvgFilter.java"

# interfaces
.implements Lcom/android/uwb/fusion/filtering/IFilter;


# instance fields
.field private mCut:F

.field private mResult:Lcom/android/uwb/fusion/filtering/Sample;

.field private final mWindow:Ljava/util/ArrayDeque;

.field private mWindowSize:I


# direct methods
.method public static synthetic $r8$lambda$5IoJDdPMWkVCRdIicg3S8o2LHFo(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;Lcom/android/uwb/fusion/filtering/Sample;)V
    .registers 3

    .line 128
    iget v0, p1, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    invoke-interface {p0, v0}, Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;->run(F)F

    move-result p0

    iput p0, p1, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    return-void
.end method

.method public static synthetic $r8$lambda$U-oVFSwqDVCY-wSxv_ELI8QFjxQ(Lcom/android/uwb/fusion/filtering/Sample;)D
    .registers 3

    .line 206
    iget-wide v0, p0, Lcom/android/uwb/fusion/filtering/Sample;->fom:D

    return-wide v0
.end method

.method public static synthetic $r8$lambda$t5uuk9g7mBxJWGxlZN39v4ThwzY(FF)F
    .registers 2

    .line 140
    add-float/2addr p1, p0

    return p1
.end method

.method public constructor <init>(IF)V
    .registers 10

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mWindow:Ljava/util/ArrayDeque;

    .line 38
    new-instance v1, Lcom/android/uwb/fusion/filtering/Sample;

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    const/4 v2, 0x0

    invoke-direct/range {v1 .. v6}, Lcom/android/uwb/fusion/filtering/Sample;-><init>(FJD)V

    iput-object v1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mResult:Lcom/android/uwb/fusion/filtering/Sample;

    .line 48
    invoke-virtual {p0, p1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->setWindowSize(I)V

    .line 49
    invoke-virtual {p0, p2}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->setCut(F)V

    return-void
.end method

.method private compute()Lcom/android/uwb/fusion/filtering/Sample;
    .registers 6

    .line 149
    iget-object v0, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mWindow:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->size()I

    move-result v0

    if-eqz v0, :cond_3f

    .line 156
    iget-object v1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mWindow:Ljava/util/ArrayDeque;

    const/4 v2, 0x1

    if-ne v0, v2, :cond_14

    .line 154
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->getFirst()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/uwb/fusion/filtering/Sample;

    return-object p0

    .line 156
    :cond_14
    invoke-virtual {p0, v1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->sortSamples(Ljava/util/Collection;)Ljava/util/List;

    move-result-object v1

    .line 158
    iget v2, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mCut:F

    const/high16 v3, 0x3f800000    # 1.0f

    cmpl-float v4, v2, v3

    if-nez v4, :cond_25

    .line 164
    invoke-virtual {p0, v1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->averageSamples(Ljava/util/Collection;)Lcom/android/uwb/fusion/filtering/Sample;

    move-result-object p0

    return-object p0

    :cond_25
    int-to-float v4, v0

    sub-float/2addr v3, v2

    mul-float/2addr v4, v3

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v4, v2

    .line 167
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v2

    mul-int/lit8 v3, v2, 0x2

    if-lt v3, v0, :cond_35

    add-int/lit8 v2, v2, -0x1

    :cond_35
    sub-int/2addr v0, v2

    .line 173
    invoke-interface {v1, v2, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->averageSamples(Ljava/util/Collection;)Lcom/android/uwb/fusion/filtering/Sample;

    move-result-object p0

    return-object p0

    .line 151
    :cond_3f
    const-string p0, "The filter is empty."

    invoke-static {p0}, Lcom/android/server/uwb/UwbServiceCore$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public add(FJD)V
    .registers 13

    .line 116
    iget-object v0, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mWindow:Ljava/util/ArrayDeque;

    new-instance v1, Lcom/android/uwb/fusion/filtering/Sample;

    move v2, p1

    move-wide v3, p2

    move-wide v5, p4

    invoke-direct/range {v1 .. v6}, Lcom/android/uwb/fusion/filtering/Sample;-><init>(FJD)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->addLast(Ljava/lang/Object;)V

    .line 117
    :goto_d
    iget-object p1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mWindow:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->size()I

    move-result p1

    iget p2, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mWindowSize:I

    if-le p1, p2, :cond_1d

    .line 118
    iget-object p1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mWindow:Ljava/util/ArrayDeque;

    invoke-virtual {p1}, Ljava/util/ArrayDeque;->removeFirst()Ljava/lang/Object;

    goto :goto_d

    .line 120
    :cond_1d
    invoke-direct {p0}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->compute()Lcom/android/uwb/fusion/filtering/Sample;

    move-result-object p1

    iput-object p1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mResult:Lcom/android/uwb/fusion/filtering/Sample;

    return-void
.end method

.method protected averageSamples(Ljava/util/Collection;)Lcom/android/uwb/fusion/filtering/Sample;
    .registers 16

    .line 194
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_74

    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v1, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda1;-><init>()V

    invoke-interface {p0, v1}, Ljava/util/stream/Stream;->anyMatch(Ljava/util/function/Predicate;)Z

    move-result p0

    if-eqz p0, :cond_17

    goto :goto_74

    .line 203
    :cond_17
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/Stream;->findFirst()Ljava/util/Optional;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/Optional;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/android/uwb/fusion/filtering/Sample;

    iget-wide v1, p0, Lcom/android/uwb/fusion/filtering/Sample;->timeMs:J

    .line 206
    invoke-interface {p1}, Ljava/util/Collection;->stream()Ljava/util/stream/Stream;

    move-result-object p0

    new-instance v3, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda2;

    invoke-direct {v3}, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda2;-><init>()V

    invoke-interface {p0, v3}, Ljava/util/stream/Stream;->mapToDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/stream/DoubleStream;->sum()D

    move-result-wide v3

    double-to-float p0, v3

    const/4 v3, 0x0

    cmpl-float v4, p0, v3

    if-nez v4, :cond_3f

    return-object v0

    .line 213
    :cond_3f
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x0

    :goto_47
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_64

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/uwb/fusion/filtering/Sample;

    .line 215
    iget v8, v0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    iget-wide v9, v0, Lcom/android/uwb/fusion/filtering/Sample;->fom:D

    double-to-float v11, v9

    mul-float/2addr v8, v11

    add-float/2addr v3, v8

    .line 216
    iget-wide v11, v0, Lcom/android/uwb/fusion/filtering/Sample;->timeMs:J

    sub-long/2addr v11, v1

    long-to-double v11, v11

    mul-double/2addr v11, v9

    double-to-long v11, v11

    add-long/2addr v6, v11

    mul-double/2addr v9, v9

    add-double/2addr v4, v9

    goto :goto_47

    .line 219
    :cond_64
    new-instance v8, Lcom/android/uwb/fusion/filtering/Sample;

    div-float v9, v3, p0

    long-to-float p1, v6

    div-float/2addr p1, p0

    float-to-long v6, p1

    add-long v10, v1, v6

    float-to-double p0, p0

    div-double v12, v4, p0

    invoke-direct/range {v8 .. v13}, Lcom/android/uwb/fusion/filtering/Sample;-><init>(FJD)V

    return-object v8

    :cond_74
    :goto_74
    return-object v0
.end method

.method public compensate(F)V
    .registers 3

    .line 140
    new-instance v0, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda0;-><init>(F)V

    invoke-virtual {p0, v0}, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->remap(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;)V

    return-void
.end method

.method public getResult()Lcom/android/uwb/fusion/filtering/Sample;
    .registers 1

    .line 104
    iget-object p0, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mResult:Lcom/android/uwb/fusion/filtering/Sample;

    return-object p0
.end method

.method protected remap(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;)V
    .registers 10

    .line 128
    iget-object v0, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mWindow:Ljava/util/ArrayDeque;

    new-instance v1, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda3;

    invoke-direct {v1, p1}, Lcom/android/uwb/fusion/filtering/MedAvgFilter$$ExternalSyntheticLambda3;-><init>(Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayDeque;->forEach(Ljava/util/function/Consumer;)V

    .line 129
    new-instance v2, Lcom/android/uwb/fusion/filtering/Sample;

    iget-object v0, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mResult:Lcom/android/uwb/fusion/filtering/Sample;

    iget v0, v0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    invoke-interface {p1, v0}, Lcom/android/uwb/fusion/filtering/MedAvgFilter$RemapFunction;->run(F)F

    move-result v3

    iget-object p1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mResult:Lcom/android/uwb/fusion/filtering/Sample;

    iget-wide v4, p1, Lcom/android/uwb/fusion/filtering/Sample;->timeMs:J

    iget-wide v6, p1, Lcom/android/uwb/fusion/filtering/Sample;->fom:D

    invoke-direct/range {v2 .. v7}, Lcom/android/uwb/fusion/filtering/Sample;-><init>(FJD)V

    iput-object v2, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mResult:Lcom/android/uwb/fusion/filtering/Sample;

    return-void
.end method

.method public setCut(F)V
    .registers 3

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_e

    const/high16 v0, 0x3f800000    # 1.0f

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_e

    .line 93
    iput p1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mCut:F

    return-void

    .line 90
    :cond_e
    const-string p0, "Value is out of range; must be between 0 and 1 inclusive"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method public setWindowSize(I)V
    .registers 3

    if-lez p1, :cond_9

    const/16 v0, 0xff

    if-gt p1, v0, :cond_9

    .line 70
    iput p1, p0, Lcom/android/uwb/fusion/filtering/MedAvgFilter;->mWindowSize:I

    return-void

    .line 67
    :cond_9
    const-string p0, "Value is out of range; must be between 1 and 255 inclusive."

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    return-void
.end method

.method protected sortSamples(Ljava/util/Collection;)Ljava/util/List;
    .registers 2

    .line 183
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 184
    invoke-static {p0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object p0
.end method
