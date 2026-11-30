.class public Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;
.super Ljava/lang/Object;
.source "BackAzimuthPrimer.java"

# interfaces
.implements Lcom/android/uwb/fusion/primers/IPrimer;


# static fields
.field private static final sDebug:Z


# instance fields
.field private mDeterminationCount:I

.field private final mDiscrepancyCoefficient:F

.field private final mDiscrepancyHistory:Ljava/util/Queue;

.field private mFomFilterValue:D

.field private mLastAzimuthPrediction:F

.field private mLastGoodReferenceTimeMs:D

.field private mLastInput:Lcom/android/uwb/fusion/math/SphericalVector;

.field private mLastPose:Lcom/android/uwb/fusion/math/Pose;

.field private mLastSampleTimeMs:J

.field private final mMaskRawAzimuthWhenBackfacing:Z

.field private final mMirrorThresholdRadPerSec:F

.field private mMirrored:Z

.field private final mNormalThresholdRadPerSec:F

.field private final mScoreHistory:Ljava/util/Queue;

.field private final mStdDev:F

.field private final mWindowSize:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 64
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    if-eqz v0, :cond_c

    const-string v1, "userdebug"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    :cond_c
    const-string v0, "DEBUG"

    .line 65
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    sput-boolean v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->sDebug:Z

    return-void
.end method

.method public constructor <init>(FFIZFF)V
    .registers 10

    .line 115
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDiscrepancyHistory:Ljava/util/Queue;

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrored:Z

    const-wide/high16 v1, -0x8000000000000000L

    .line 79
    iput-wide v1, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastSampleTimeMs:J

    .line 82
    iput v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDeterminationCount:I

    const-wide v0, 0x3fb99999a0000000L    # 0.10000000149011612

    .line 83
    iput-wide v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mFomFilterValue:D

    .line 116
    iput p1, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mNormalThresholdRadPerSec:F

    .line 117
    iput p2, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrorThresholdRadPerSec:F

    .line 118
    iput-boolean p4, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMaskRawAzimuthWhenBackfacing:Z

    .line 119
    iput p6, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDiscrepancyCoefficient:F

    .line 120
    new-instance p1, Ljava/util/ArrayDeque;

    invoke-direct {p1}, Ljava/util/ArrayDeque;-><init>()V

    iput-object p1, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mScoreHistory:Ljava/util/Queue;

    .line 121
    iput p3, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mWindowSize:I

    .line 122
    iput p5, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mStdDev:F

    return-void
.end method

.method private bell(FF)F
    .registers 3

    mul-float/2addr p2, p2

    mul-float/2addr p1, p1

    const/high16 p0, 0x40000000    # 2.0f

    mul-float/2addr p2, p0

    div-float/2addr p1, p2

    neg-float p0, p1

    float-to-double p0, p0

    .line 401
    invoke-static {p0, p1}, Ljava/lang/Math;->exp(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method private biasScore(FFF)F
    .registers 4

    .line 336
    iget-object p3, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDiscrepancyHistory:Ljava/util/Queue;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-interface {p3, p2}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 338
    iget-object p2, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDiscrepancyHistory:Ljava/util/Queue;

    invoke-interface {p2}, Ljava/util/Queue;->size()I

    move-result p2

    iget p3, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mWindowSize:I

    if-le p2, p3, :cond_34

    .line 339
    iget-object p2, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDiscrepancyHistory:Ljava/util/Queue;

    invoke-interface {p2}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 340
    iget-object p2, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDiscrepancyHistory:Ljava/util/Queue;

    .line 341
    invoke-interface {p2}, Ljava/util/Queue;->stream()Ljava/util/stream/Stream;

    move-result-object p2

    new-instance p3, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer$$ExternalSyntheticLambda0;

    invoke-direct {p3}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p2, p3}, Ljava/util/stream/Stream;->mapToDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/stream/DoubleStream;->average()Ljava/util/OptionalDouble;

    move-result-object p2

    .line 342
    invoke-virtual {p2}, Ljava/util/OptionalDouble;->getAsDouble()D

    move-result-wide p2

    double-to-float p2, p2

    .line 346
    iget p0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDiscrepancyCoefficient:F

    mul-float/2addr p2, p0

    sub-float/2addr p1, p2

    :cond_34
    return p1
.end method

.method private flipScoreHistory()V
    .registers 4

    const/4 v0, 0x0

    .line 316
    :goto_1
    iget-object v1, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mScoreHistory:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->size()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 317
    iget-object v1, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mScoreHistory:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    .line 318
    iget-object v2, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mScoreHistory:Ljava/util/Queue;

    if-nez v1, :cond_17

    const/4 v1, 0x0

    goto :goto_20

    :cond_17
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    neg-float v1, v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :goto_20
    invoke-interface {v2, v1}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_26
    return-void
.end method

.method private forceAzimuth(Lcom/android/uwb/fusion/math/SphericalVector;Z)Lcom/android/uwb/fusion/math/SphericalVector;
    .registers 5

    .line 385
    iget v0, p1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3fc90fdb

    cmpg-float v0, v0, v1

    if-gez v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    if-ne p2, v0, :cond_17

    .line 386
    invoke-direct {p0, p1}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mirrorAzimuth(Lcom/android/uwb/fusion/math/SphericalVector;)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p0

    return-object p0

    :cond_17
    return-object p1
.end method

.method private mirrorAzimuth(Lcom/android/uwb/fusion/math/SphericalVector;)Lcom/android/uwb/fusion/math/SphericalVector;
    .registers 4

    .line 370
    iget p0, p1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    .line 371
    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result p0

    iget v0, p1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x40490fdb    # (float)Math.PI

    sub-float/2addr v1, v0

    mul-float/2addr p0, v1

    iget v0, p1, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    iget p1, p1, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    .line 370
    invoke-static {p0, v0, p1}, Lcom/android/uwb/fusion/math/SphericalVector;->fromRadians(FFF)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p0

    return-object p0
.end method

.method private transformSpherical(Lcom/android/uwb/fusion/math/SphericalVector;Lcom/android/uwb/fusion/math/Pose;)Lcom/android/uwb/fusion/math/SphericalVector;
    .registers 3

    .line 359
    invoke-virtual {p1}, Lcom/android/uwb/fusion/math/SphericalVector;->toCartesian()Lcom/android/uwb/fusion/math/Vector3;

    move-result-object p0

    invoke-virtual {p2, p0}, Lcom/android/uwb/fusion/math/Pose;->transformPoint(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;

    move-result-object p0

    invoke-static {p0}, Lcom/android/uwb/fusion/math/SphericalVector;->fromCartesian(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p0

    return-object p0
.end method

.method private updateFom(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;FF)V
    .registers 8

    .line 289
    iget-boolean v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrored:Z

    if-eqz v0, :cond_2d

    float-to-double p2, p3

    .line 291
    iget-boolean v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMaskRawAzimuthWhenBackfacing:Z

    if-eqz v0, :cond_33

    .line 293
    iget-wide v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastSampleTimeMs:J

    long-to-double v0, v0

    iget-wide v2, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastGoodReferenceTimeMs:D

    sub-double/2addr v0, v2

    const-wide v2, 0x408f400000000000L    # 1000.0

    div-double/2addr v0, v2

    const-wide v2, 0x3fc99999a0000000L    # 0.20000000298023224

    mul-double/2addr v0, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    sub-double/2addr v2, v0

    const-wide v0, 0x3fb99999a0000000L    # 0.10000000149011612

    .line 294
    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    .line 295
    iget-wide v2, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    mul-double/2addr v2, v0

    iput-wide v2, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    goto :goto_33

    :cond_2d
    float-to-double p2, p2

    .line 301
    iget-wide v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastSampleTimeMs:J

    long-to-double v0, v0

    iput-wide v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastGoodReferenceTimeMs:D

    .line 303
    :cond_33
    :goto_33
    iget-wide v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mFomFilterValue:D

    const-wide v2, 0x3feccccccccccccdL    # 0.9

    mul-double/2addr v0, v2

    const-wide v2, 0x3fb999999999999aL    # 0.1

    mul-double/2addr p2, v2

    add-double/2addr v0, p2

    iput-wide v0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mFomFilterValue:D

    .line 304
    iget-wide p2, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    mul-double/2addr p2, v0

    iput-wide p2, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    .line 306
    iget p0, p0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDeterminationCount:I

    const/4 v0, 0x4

    if-ge p0, v0, :cond_5b

    int-to-double v0, p0

    const-wide/high16 v2, 0x4010000000000000L    # 4.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    const-wide/high16 v2, 0x3fe0000000000000L    # 0.5

    add-double/2addr v0, v2

    mul-double/2addr p2, v0

    .line 309
    iput-wide p2, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    :cond_5b
    return-void
.end method


# virtual methods
.method public prime(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;Lcom/android/uwb/fusion/math/SphericalVector;Lcom/android/uwb/fusion/pose/PoseSourceBase;J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
    .registers 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-wide/from16 v3, p4

    .line 141
    iget-boolean v5, v1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasAzimuth:Z

    if-eqz v5, :cond_1e7

    if-eqz p3, :cond_1e7

    if-nez v2, :cond_12

    goto/16 :goto_1e7

    .line 147
    :cond_12
    iget-wide v5, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastSampleTimeMs:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x5

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v5

    const-wide/16 v7, 0x1388

    invoke-static {v7, v8, v5, v6}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v5

    const/high16 v7, 0x447a0000    # 1000.0f

    long-to-float v8, v5

    div-float/2addr v7, v8

    .line 149
    iput-wide v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastSampleTimeMs:J

    .line 152
    iget v3, v2, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    const v4, 0x3fc90fdb

    cmpl-float v3, v3, v4

    const/4 v8, 0x0

    const/4 v9, 0x1

    if-lez v3, :cond_47

    iget v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastAzimuthPrediction:F

    .line 153
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_47

    .line 155
    iput-boolean v9, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrored:Z

    .line 156
    invoke-direct {v0}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->flipScoreHistory()V

    goto :goto_60

    .line 157
    :cond_47
    iget v3, v2, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v4

    if-gtz v3, :cond_60

    iget v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastAzimuthPrediction:F

    .line 158
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v3, v3, v4

    if-lez v3, :cond_60

    .line 160
    iput-boolean v8, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrored:Z

    .line 161
    invoke-direct {v0}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->flipScoreHistory()V

    .line 163
    :cond_60
    :goto_60
    iget v3, v2, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iput v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastAzimuthPrediction:F

    .line 169
    invoke-direct {v0, v1, v8}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->forceAzimuth(Lcom/android/uwb/fusion/math/SphericalVector;Z)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object v3

    .line 170
    invoke-direct {v0, v1, v9}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->forceAzimuth(Lcom/android/uwb/fusion/math/SphericalVector;Z)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object v4

    .line 172
    invoke-virtual/range {p3 .. p3}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->getPose()Lcom/android/uwb/fusion/math/Pose;

    move-result-object v10

    .line 173
    iget-object v11, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastPose:Lcom/android/uwb/fusion/math/Pose;

    if-eqz v11, :cond_1e3

    if-eqz v10, :cond_1e3

    if-eq v11, v10, :cond_1e3

    iget-object v11, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastInput:Lcom/android/uwb/fusion/math/SphericalVector;

    if-nez v11, :cond_7e

    goto/16 :goto_1e3

    .line 183
    :cond_7e
    invoke-virtual {v10}, Lcom/android/uwb/fusion/math/Pose;->inverted()Lcom/android/uwb/fusion/math/Pose;

    move-result-object v11

    iget-object v12, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastPose:Lcom/android/uwb/fusion/math/Pose;

    invoke-static {v11, v12}, Lcom/android/uwb/fusion/math/Pose;->compose(Lcom/android/uwb/fusion/math/Pose;Lcom/android/uwb/fusion/math/Pose;)Lcom/android/uwb/fusion/math/Pose;

    move-result-object v11

    .line 187
    iget-object v12, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastInput:Lcom/android/uwb/fusion/math/SphericalVector;

    invoke-direct {v0, v12, v11}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->transformSpherical(Lcom/android/uwb/fusion/math/SphericalVector;Lcom/android/uwb/fusion/math/Pose;)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object v12

    .line 188
    iget-object v13, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastInput:Lcom/android/uwb/fusion/math/SphericalVector;

    invoke-direct {v0, v13}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mirrorAzimuth(Lcom/android/uwb/fusion/math/SphericalVector;)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object v13

    invoke-direct {v0, v13, v11}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->transformSpherical(Lcom/android/uwb/fusion/math/SphericalVector;Lcom/android/uwb/fusion/math/Pose;)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object v11

    .line 192
    iget v13, v12, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iget-object v14, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastInput:Lcom/android/uwb/fusion/math/SphericalVector;

    iget v14, v14, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    sub-float/2addr v13, v14

    .line 193
    invoke-static {v13}, Ljava/lang/Math;->abs(F)F

    move-result v13

    invoke-static {v13}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result v13

    .line 196
    iget v12, v12, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iget v14, v3, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    sub-float/2addr v12, v14

    invoke-static {v12}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result v12

    invoke-static {v12}, Ljava/lang/Math;->abs(F)F

    move-result v12

    .line 197
    iget v11, v11, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iget v4, v4, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    sub-float/2addr v11, v4

    invoke-static {v11}, Lcom/android/uwb/fusion/math/MathHelper;->normalizeRadians(F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    .line 201
    iget v11, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mStdDev:F

    invoke-direct {v0, v12, v11}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->bell(FF)F

    move-result v11

    .line 202
    iget v14, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mStdDev:F

    invoke-direct {v0, v4, v14}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->bell(FF)F

    move-result v14

    sub-float v15, v11, v14

    mul-float/2addr v15, v13

    mul-float/2addr v15, v7

    .line 210
    invoke-direct {v0, v15, v12, v4}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->biasScore(FFF)F

    move-result v7

    .line 212
    iput-object v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastInput:Lcom/android/uwb/fusion/math/SphericalVector;

    .line 213
    iput-object v10, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastPose:Lcom/android/uwb/fusion/math/Pose;

    .line 215
    iget-object v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mScoreHistory:Ljava/util/Queue;

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v10

    invoke-interface {v3, v10}, Ljava/util/Queue;->offer(Ljava/lang/Object;)Z

    .line 218
    iget-object v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mScoreHistory:Ljava/util/Queue;

    invoke-interface {v3}, Ljava/util/Queue;->size()I

    move-result v3

    iget v10, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mWindowSize:I

    if-le v3, v10, :cond_14e

    .line 219
    iget-object v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mScoreHistory:Ljava/util/Queue;

    invoke-interface {v3}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 221
    iget-object v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mScoreHistory:Ljava/util/Queue;

    invoke-interface {v3}, Ljava/util/Queue;->stream()Ljava/util/stream/Stream;

    move-result-object v3

    new-instance v10, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer$$ExternalSyntheticLambda0;

    invoke-direct {v10}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v3, v10}, Ljava/util/stream/Stream;->mapToDouble(Ljava/util/function/ToDoubleFunction;)Ljava/util/stream/DoubleStream;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/stream/DoubleStream;->sorted()Ljava/util/stream/DoubleStream;

    move-result-object v3

    iget v10, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mWindowSize:I

    div-int/lit8 v10, v10, 0x2

    move/from16 p4, v9

    int-to-long v9, v10

    .line 222
    invoke-interface {v3, v9, v10}, Ljava/util/stream/DoubleStream;->skip(J)Ljava/util/stream/DoubleStream;

    move-result-object v3

    iget v9, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mWindowSize:I

    rem-int/lit8 v9, v9, 0x2

    add-int/lit8 v9, v9, 0x1

    int-to-long v9, v9

    invoke-interface {v3, v9, v10}, Ljava/util/stream/DoubleStream;->limit(J)Ljava/util/stream/DoubleStream;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/stream/DoubleStream;->average()Ljava/util/OptionalDouble;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/OptionalDouble;->getAsDouble()D

    move-result-wide v9

    .line 225
    iget v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mNormalThresholdRadPerSec:F

    move-wide/from16 v16, v9

    float-to-double v8, v3

    cmpl-double v3, v16, v8

    const/4 v8, 0x4

    if-lez v3, :cond_138

    const/4 v3, 0x0

    .line 226
    iput-boolean v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrored:Z

    .line 227
    iget v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDeterminationCount:I

    if-ge v3, v8, :cond_14b

    add-int/lit8 v3, v3, 0x1

    .line 228
    iput v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDeterminationCount:I

    goto :goto_14b

    .line 230
    :cond_138
    iget v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrorThresholdRadPerSec:F

    neg-float v3, v3

    float-to-double v9, v3

    cmpg-double v3, v16, v9

    if-gez v3, :cond_14b

    move/from16 v3, p4

    .line 231
    iput-boolean v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrored:Z

    .line 232
    iget v9, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDeterminationCount:I

    if-ge v9, v8, :cond_14b

    add-int/2addr v9, v3

    .line 233
    iput v9, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mDeterminationCount:I

    :cond_14b
    :goto_14b
    move-wide/from16 v9, v16

    goto :goto_150

    :cond_14e
    const-wide/16 v9, 0x0

    .line 238
    :goto_150
    sget-boolean v3, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->sDebug:Z

    if-eqz v3, :cond_1b7

    .line 243
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v16

    float-to-double v5, v13

    .line 244
    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v17

    float-to-double v5, v12

    .line 245
    invoke-static {v5, v6}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v18

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float v5, v11, v3

    float-to-int v5, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v19

    float-to-double v4, v4

    .line 246
    invoke-static {v4, v5}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v20

    mul-float/2addr v3, v14

    float-to-int v3, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v21

    float-to-double v3, v15

    .line 247
    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v22

    float-to-double v3, v7

    .line 248
    invoke-static {v3, v4}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v23

    .line 249
    invoke-static {v9, v10}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v24

    .line 250
    iget-boolean v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrored:Z

    if-eqz v3, :cond_1a5

    const-string v3, "mirr"

    :goto_1a2
    move-object/from16 v25, v3

    goto :goto_1a8

    :cond_1a5
    const-string v3, "norm"

    goto :goto_1a2

    :goto_1a8
    filled-new-array/range {v16 .. v25}, [Ljava/lang/Object;

    move-result-object v3

    .line 240
    const-string v4, "time %4d, pose % 6.1f, nd % 6.1f (%3d%%), md % 6.1f (%3d%%), rawSco % 5.1f, sco % 5.1f, aggSco % 5.1f, %s"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .line 239
    const-string v4, "BackAzimuthPrimer"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    :cond_1b7
    iget-boolean v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrored:Z

    if-eqz v3, :cond_1ca

    iget-boolean v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMaskRawAzimuthWhenBackfacing:Z

    if-eqz v3, :cond_1ca

    .line 259
    iget v3, v2, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iget v2, v2, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    iget v4, v1, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    invoke-static {v3, v2, v4}, Lcom/android/uwb/fusion/math/SphericalVector;->fromRadians(FFF)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object v2

    goto :goto_1cb

    :cond_1ca
    move-object v2, v1

    .line 265
    :goto_1cb
    iget-boolean v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mMirrored:Z

    invoke-direct {v0, v2, v3}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->forceAzimuth(Lcom/android/uwb/fusion/math/SphericalVector;Z)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object v2

    .line 267
    new-instance v3, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    iget-boolean v4, v1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasElevation:Z

    iget-boolean v5, v1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasDistance:Z

    const/4 v6, 0x1

    invoke-direct {v3, v2, v6, v4, v5}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;-><init>(Lcom/android/uwb/fusion/math/SphericalVector;ZZZ)V

    .line 271
    invoke-virtual {v3, v1}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->copyFomFrom(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object v1

    .line 273
    invoke-direct {v0, v1, v11, v14}, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->updateFom(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;FF)V

    return-object v1

    .line 175
    :cond_1e3
    :goto_1e3
    iput-object v10, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastPose:Lcom/android/uwb/fusion/math/Pose;

    .line 176
    iput-object v3, v0, Lcom/android/uwb/fusion/primers/BackAzimuthPrimer;->mLastInput:Lcom/android/uwb/fusion/math/SphericalVector;

    :cond_1e7
    :goto_1e7
    return-object v1
.end method
