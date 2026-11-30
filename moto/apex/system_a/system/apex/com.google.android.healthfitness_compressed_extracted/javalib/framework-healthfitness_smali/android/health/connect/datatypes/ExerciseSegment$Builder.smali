.class public final Landroid/health/connect/datatypes/ExerciseSegment$Builder;
.super Ljava/lang/Object;
.source "ExerciseSegment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/health/connect/datatypes/ExerciseSegment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final blacklist mInterval:Landroid/health/connect/datatypes/TimeInterval;

.field private blacklist mRateOfPerceivedExertion:F

.field private blacklist mRepetitionsCount:I

.field private final blacklist mSegmentType:I

.field private blacklist mSetIndex:I

.field private blacklist mWeight:Landroid/health/connect/datatypes/units/Mass;


# direct methods
.method public constructor whitelist <init>(Ljava/time/Instant;Ljava/time/Instant;I)V
    .registers 5
    .param p1, "startTime"    # Ljava/time/Instant;
    .param p2, "endTime"    # Ljava/time/Instant;
    .param p3, "segmentType"    # I

    .line 265
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 254
    const/4 v0, 0x0

    iput v0, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mRepetitionsCount:I

    .line 258
    const/4 v0, -0x1

    iput v0, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mSetIndex:I

    .line 260
    const/4 v0, 0x1

    iput v0, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mRateOfPerceivedExertion:F

    .line 266
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 267
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 268
    new-instance v0, Landroid/health/connect/datatypes/TimeInterval;

    invoke-direct {v0, p1, p2}, Landroid/health/connect/datatypes/TimeInterval;-><init>(Ljava/time/Instant;Ljava/time/Instant;)V

    iput-object v0, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    .line 269
    iput p3, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mSegmentType:I

    .line 270
    return-void
.end method


# virtual methods
.method public whitelist build()Landroid/health/connect/datatypes/ExerciseSegment;
    .registers 10

    .line 414
    new-instance v0, Landroid/health/connect/datatypes/ExerciseSegment;

    iget-object v1, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    iget v2, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mSegmentType:I

    iget v3, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mRepetitionsCount:I

    iget-object v4, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mWeight:Landroid/health/connect/datatypes/units/Mass;

    iget v5, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mSetIndex:I

    iget v6, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mRateOfPerceivedExertion:F

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Landroid/health/connect/datatypes/ExerciseSegment;-><init>(Landroid/health/connect/datatypes/TimeInterval;IILandroid/health/connect/datatypes/units/Mass;IFZLandroid/health/connect/datatypes/ExerciseSegment-IA;)V

    return-object v0
.end method

.method public blacklist buildWithoutValidation()Landroid/health/connect/datatypes/ExerciseSegment;
    .registers 10

    .line 398
    new-instance v0, Landroid/health/connect/datatypes/ExerciseSegment;

    iget-object v1, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mInterval:Landroid/health/connect/datatypes/TimeInterval;

    iget v2, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mSegmentType:I

    iget v3, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mRepetitionsCount:I

    iget-object v4, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mWeight:Landroid/health/connect/datatypes/units/Mass;

    iget v5, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mSetIndex:I

    iget v6, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mRateOfPerceivedExertion:F

    const/4 v7, 0x1

    const/4 v8, 0x0

    invoke-direct/range {v0 .. v8}, Landroid/health/connect/datatypes/ExerciseSegment;-><init>(Landroid/health/connect/datatypes/TimeInterval;IILandroid/health/connect/datatypes/units/Mass;IFZLandroid/health/connect/datatypes/ExerciseSegment-IA;)V

    return-object v0
.end method

.method public whitelist clearRateOfPerceivedExertion()Landroid/health/connect/datatypes/ExerciseSegment$Builder;
    .registers 2

    .line 388
    const/4 v0, 0x1

    iput v0, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mRateOfPerceivedExertion:F

    .line 389
    return-object p0
.end method

.method public whitelist clearSetIndex()Landroid/health/connect/datatypes/ExerciseSegment$Builder;
    .registers 2

    .line 354
    const/4 v0, -0x1

    iput v0, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mSetIndex:I

    .line 355
    return-object p0
.end method

.method public whitelist clearWeight()Landroid/health/connect/datatypes/ExerciseSegment$Builder;
    .registers 2

    .line 313
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mWeight:Landroid/health/connect/datatypes/units/Mass;

    .line 314
    return-object p0
.end method

.method public whitelist setRateOfPerceivedExertion(F)Landroid/health/connect/datatypes/ExerciseSegment$Builder;
    .registers 4
    .param p1, "rateOfPerceivedExertion"    # F

    .line 372
    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-ltz v0, :cond_e

    const/high16 v0, 0x41200000    # 10.0f

    cmpl-float v0, p1, v0

    if-gtz v0, :cond_e

    .line 376
    iput p1, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mRateOfPerceivedExertion:F

    .line 377
    return-object p0

    .line 373
    :cond_e
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Rate of perceived exertion must be in the range 0 to 10 inclusive"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setRepetitionsCount(I)Landroid/health/connect/datatypes/ExerciseSegment$Builder;
    .registers 4
    .param p1, "repetitionsCount"    # I

    .line 278
    if-ltz p1, :cond_5

    .line 281
    iput p1, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mRepetitionsCount:I

    .line 282
    return-object p0

    .line 279
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Number of repetitions must be non negative."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setSetIndex(I)Landroid/health/connect/datatypes/ExerciseSegment$Builder;
    .registers 4
    .param p1, "setIndex"    # I

    .line 339
    if-ltz p1, :cond_5

    .line 342
    iput p1, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mSetIndex:I

    .line 343
    return-object p0

    .line 340
    :cond_5
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Set index must be non-negative"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public whitelist setWeight(Landroid/health/connect/datatypes/units/Mass;)Landroid/health/connect/datatypes/ExerciseSegment$Builder;
    .registers 6
    .param p1, "weight"    # Landroid/health/connect/datatypes/units/Mass;

    .line 295
    invoke-virtual {p1}, Landroid/health/connect/datatypes/units/Mass;->getInGrams()D

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    if-ltz v0, :cond_22

    .line 298
    invoke-virtual {p1}, Landroid/health/connect/datatypes/units/Mass;->getInGrams()D

    move-result-wide v0

    const-wide v2, 0x414312d000000000L    # 2500000.0

    cmpl-double v0, v0, v2

    if-gtz v0, :cond_1a

    .line 301
    iput-object p1, p0, Landroid/health/connect/datatypes/ExerciseSegment$Builder;->mWeight:Landroid/health/connect/datatypes/units/Mass;

    .line 302
    return-object p0

    .line 299
    :cond_1a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Weight must not exceed 2500kg."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 296
    :cond_22
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Weight must be non negative."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
