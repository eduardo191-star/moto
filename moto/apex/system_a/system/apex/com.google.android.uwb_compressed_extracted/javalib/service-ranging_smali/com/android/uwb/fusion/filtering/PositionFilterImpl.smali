.class public Lcom/android/uwb/fusion/filtering/PositionFilterImpl;
.super Ljava/lang/Object;
.source "PositionFilterImpl.java"

# interfaces
.implements Lcom/android/uwb/fusion/filtering/IPositionFilter;


# instance fields
.field private final mAzimuthFilter:Lcom/android/uwb/fusion/filtering/IFilter;

.field private final mDistanceFilter:Lcom/android/uwb/fusion/filtering/IFilter;

.field private final mElevationFilter:Lcom/android/uwb/fusion/filtering/IFilter;

.field private mLastPose:Lcom/android/uwb/fusion/math/Pose;


# direct methods
.method public constructor <init>(Lcom/android/uwb/fusion/filtering/IFilter;Lcom/android/uwb/fusion/filtering/IFilter;Lcom/android/uwb/fusion/filtering/IFilter;)V
    .registers 4

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    invoke-static {p3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 48
    iput-object p1, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mAzimuthFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    .line 49
    iput-object p2, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mElevationFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    .line 50
    iput-object p3, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mDistanceFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    return-void
.end method

.method private updatePoseFromDelta(Lcom/android/uwb/fusion/math/Pose;Lcom/android/uwb/fusion/math/SphericalVector;)V
    .registers 6

    .line 133
    invoke-virtual {p2}, Lcom/android/uwb/fusion/math/SphericalVector;->toCartesian()Lcom/android/uwb/fusion/math/Vector3;

    move-result-object v0

    .line 136
    invoke-virtual {p1, v0}, Lcom/android/uwb/fusion/math/Pose;->transformPoint(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/Vector3;

    move-result-object p1

    .line 139
    invoke-static {p1}, Lcom/android/uwb/fusion/math/SphericalVector;->fromCartesian(Lcom/android/uwb/fusion/math/Vector3;)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p1

    .line 142
    iget-object v0, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mAzimuthFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    iget v1, p1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    iget v2, p2, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    sub-float/2addr v1, v2

    invoke-interface {v0, v1}, Lcom/android/uwb/fusion/filtering/IFilter;->compensate(F)V

    .line 143
    iget-object v0, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mElevationFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    iget v1, p1, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    iget v2, p2, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    sub-float/2addr v1, v2

    invoke-interface {v0, v1}, Lcom/android/uwb/fusion/filtering/IFilter;->compensate(F)V

    .line 144
    iget-object p0, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mDistanceFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    iget p1, p1, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    iget p2, p2, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    sub-float/2addr p1, p2

    invoke-interface {p0, p1}, Lcom/android/uwb/fusion/filtering/IFilter;->compensate(F)V

    return-void
.end method


# virtual methods
.method public add(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;J)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 63
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    iget-boolean v2, v1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasAzimuth:Z

    const-wide/16 v3, 0x0

    if-eqz v2, :cond_1c

    iget-wide v9, v1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    cmpl-double v2, v9, v3

    if-eqz v2, :cond_1c

    .line 65
    iget-object v5, v0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mAzimuthFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    iget v6, v1, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    move-wide/from16 v7, p2

    invoke-interface/range {v5 .. v10}, Lcom/android/uwb/fusion/filtering/IFilter;->add(FJD)V

    .line 67
    :cond_1c
    iget-boolean v2, v1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasElevation:Z

    if-eqz v2, :cond_30

    iget-wide v5, v1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    cmpl-double v2, v5, v3

    if-eqz v2, :cond_30

    .line 68
    iget-object v11, v0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mElevationFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    iget v12, v1, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    move-wide/from16 v13, p2

    move-wide v15, v5

    invoke-interface/range {v11 .. v16}, Lcom/android/uwb/fusion/filtering/IFilter;->add(FJD)V

    .line 70
    :cond_30
    iget-boolean v2, v1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasDistance:Z

    if-eqz v2, :cond_44

    iget-wide v5, v1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->distanceFom:D

    cmpl-double v2, v5, v3

    if-eqz v2, :cond_44

    .line 71
    iget-object v11, v0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mDistanceFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    iget v12, v1, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    move-wide/from16 v13, p2

    move-wide v15, v5

    invoke-interface/range {v11 .. v16}, Lcom/android/uwb/fusion/filtering/IFilter;->add(FJD)V

    :cond_44
    return-void
.end method

.method public compute(J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
    .registers 7

    .line 86
    iget-object v0, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mAzimuthFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    invoke-interface {v0, p1, p2}, Lcom/android/uwb/fusion/filtering/IFilter;->getResult(J)Lcom/android/uwb/fusion/filtering/Sample;

    move-result-object v0

    .line 87
    iget-object v1, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mElevationFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    invoke-interface {v1, p1, p2}, Lcom/android/uwb/fusion/filtering/IFilter;->getResult(J)Lcom/android/uwb/fusion/filtering/Sample;

    move-result-object v1

    .line 88
    iget-object p0, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mDistanceFilter:Lcom/android/uwb/fusion/filtering/IFilter;

    invoke-interface {p0, p1, p2}, Lcom/android/uwb/fusion/filtering/IFilter;->getResult(J)Lcom/android/uwb/fusion/filtering/Sample;

    move-result-object p0

    .line 89
    iget p1, v0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    iget p2, v1, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    iget v2, p0, Lcom/android/uwb/fusion/filtering/Sample;->value:F

    invoke-static {p1, p2, v2}, Lcom/android/uwb/fusion/math/SphericalVector;->fromRadians(FFF)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p1

    .line 93
    invoke-virtual {p1}, Lcom/android/uwb/fusion/math/SphericalVector;->toAnnotated()Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object p1

    .line 94
    iget-wide v2, v0, Lcom/android/uwb/fusion/filtering/Sample;->fom:D

    iput-wide v2, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->azimuthFom:D

    .line 95
    iget-wide v0, v1, Lcom/android/uwb/fusion/filtering/Sample;->fom:D

    iput-wide v0, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->elevationFom:D

    .line 96
    iget-wide v0, p0, Lcom/android/uwb/fusion/filtering/Sample;->fom:D

    iput-wide v0, p1, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->distanceFom:D

    return-object p1
.end method

.method public updatePose(Lcom/android/uwb/fusion/pose/PoseSourceBase;J)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 112
    :cond_3
    invoke-virtual {p1}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->getPose()Lcom/android/uwb/fusion/math/Pose;

    move-result-object p1

    .line 113
    iget-object v0, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mLastPose:Lcom/android/uwb/fusion/math/Pose;

    if-eqz v0, :cond_20

    if-eqz p1, :cond_20

    if-eq p1, v0, :cond_20

    .line 114
    invoke-virtual {p1}, Lcom/android/uwb/fusion/math/Pose;->inverted()Lcom/android/uwb/fusion/math/Pose;

    move-result-object v0

    iget-object v1, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mLastPose:Lcom/android/uwb/fusion/math/Pose;

    invoke-static {v0, v1}, Lcom/android/uwb/fusion/math/Pose;->compose(Lcom/android/uwb/fusion/math/Pose;Lcom/android/uwb/fusion/math/Pose;)Lcom/android/uwb/fusion/math/Pose;

    move-result-object v0

    .line 115
    invoke-virtual {p0, p2, p3}, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->compute(J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object p2

    invoke-direct {p0, v0, p2}, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->updatePoseFromDelta(Lcom/android/uwb/fusion/math/Pose;Lcom/android/uwb/fusion/math/SphericalVector;)V

    .line 117
    :cond_20
    iput-object p1, p0, Lcom/android/uwb/fusion/filtering/PositionFilterImpl;->mLastPose:Lcom/android/uwb/fusion/math/Pose;

    return-void
.end method
