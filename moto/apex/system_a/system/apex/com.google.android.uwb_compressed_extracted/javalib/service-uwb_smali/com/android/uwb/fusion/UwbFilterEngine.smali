.class public Lcom/android/uwb/fusion/UwbFilterEngine;
.super Ljava/lang/Object;
.source "UwbFilterEngine.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# static fields
.field private static final sDebug:Z


# instance fields
.field private mClosed:Z

.field private final mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

.field private mLastInputState:Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

.field private final mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

.field private final mPrimers:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 46
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    if-eqz v0, :cond_c

    const-string v1, "userdebug"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    :cond_c
    const-string v0, "DEBUG"

    .line 47
    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    :cond_14
    const/4 v0, 0x1

    goto :goto_17

    :cond_16
    const/4 v0, 0x0

    :goto_17
    sput-boolean v0, Lcom/android/uwb/fusion/UwbFilterEngine;->sDebug:Z

    return-void
.end method

.method private constructor <init>(Ljava/util/List;Lcom/android/uwb/fusion/pose/PoseSourceBase;Lcom/android/uwb/fusion/filtering/IPositionFilter;)V
    .registers 4

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 63
    iput-object p1, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mPrimers:Ljava/util/List;

    .line 64
    iput-object p2, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    .line 65
    iput-object p3, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

    if-eqz p2, :cond_e

    .line 67
    invoke-virtual {p2}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->start()V

    :cond_e
    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Lcom/android/uwb/fusion/pose/PoseSourceBase;Lcom/android/uwb/fusion/filtering/IPositionFilter;Lcom/android/uwb/fusion/UwbFilterEngine$1;)V
    .registers 5

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lcom/android/uwb/fusion/UwbFilterEngine;-><init>(Ljava/util/List;Lcom/android/uwb/fusion/pose/PoseSourceBase;Lcom/android/uwb/fusion/filtering/IPositionFilter;)V

    return-void
.end method


# virtual methods
.method public add(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;J)V
    .registers 12

    .line 77
    sget-boolean v0, Lcom/android/uwb/fusion/UwbFilterEngine;->sDebug:Z

    if-eqz v0, :cond_e

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_f

    :cond_e
    const/4 v1, 0x0

    .line 78
    :goto_f
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    invoke-virtual {p0, p2, p3}, Lcom/android/uwb/fusion/UwbFilterEngine;->compute(J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object v4

    if-eqz v0, :cond_25

    .line 83
    const-string v0, "(Prediction "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 84
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 85
    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    :cond_25
    iget-object v0, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mPrimers:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v3, p1

    :goto_2c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Lcom/android/uwb/fusion/primers/IPrimer;

    .line 89
    iget-object v5, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    move-wide v6, p2

    invoke-interface/range {v2 .. v7}, Lcom/android/uwb/fusion/primers/IPrimer;->prime(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;Lcom/android/uwb/fusion/math/SphericalVector;Lcom/android/uwb/fusion/pose/PoseSourceBase;J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object v3

    if-eqz v1, :cond_5a

    .line 91
    const-string p1, " ->"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_5a
    move-wide p2, v6

    goto :goto_2c

    :cond_5c
    move-wide v6, p2

    .line 96
    invoke-virtual {v3}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->isComplete()Z

    move-result p1

    if-nez p1, :cond_8e

    if-nez v4, :cond_66

    goto :goto_8e

    .line 103
    :cond_66
    iget-boolean p1, v3, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasAzimuth:Z

    if-eqz p1, :cond_6d

    iget p1, v3, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    goto :goto_6f

    :cond_6d
    iget p1, v4, Lcom/android/uwb/fusion/math/SphericalVector;->azimuth:F

    .line 104
    :goto_6f
    iget-boolean p2, v3, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasElevation:Z

    if-eqz p2, :cond_76

    iget p2, v3, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    goto :goto_78

    :cond_76
    iget p2, v4, Lcom/android/uwb/fusion/math/SphericalVector;->elevation:F

    .line 105
    :goto_78
    iget-boolean p3, v3, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->hasDistance:Z

    if-eqz p3, :cond_7d

    move-object v4, v3

    :cond_7d
    iget p3, v4, Lcom/android/uwb/fusion/math/SphericalVector;->distance:F

    .line 102
    invoke-static {p1, p2, p3}, Lcom/android/uwb/fusion/math/SphericalVector;->fromRadians(FFF)Lcom/android/uwb/fusion/math/SphericalVector;

    move-result-object p1

    .line 106
    invoke-virtual {p1}, Lcom/android/uwb/fusion/math/SphericalVector;->toAnnotated()Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object p1

    invoke-virtual {p1, v3}, Lcom/android/uwb/fusion/math/SphericalVector$Annotated;->copyFomFrom(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object p1

    iput-object p1, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mLastInputState:Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    goto :goto_90

    .line 97
    :cond_8e
    :goto_8e
    iput-object v3, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mLastInputState:Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    .line 108
    :goto_90
    iget-object p1, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

    if-eqz p1, :cond_b0

    .line 109
    iget-object p2, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    invoke-interface {p1, p2, v6, v7}, Lcom/android/uwb/fusion/filtering/IPositionFilter;->updatePose(Lcom/android/uwb/fusion/pose/PoseSourceBase;J)V

    .line 110
    iget-object p1, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

    iget-object p2, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mLastInputState:Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    invoke-interface {p1, p2, v6, v7}, Lcom/android/uwb/fusion/filtering/IPositionFilter;->add(Lcom/android/uwb/fusion/math/SphericalVector$Annotated;J)V

    if-eqz v1, :cond_b0

    .line 112
    const-string p1, " : filtered="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

    .line 113
    invoke-interface {p0, v6, v7}, Lcom/android/uwb/fusion/filtering/IPositionFilter;->compute(J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_b0
    if-eqz v1, :cond_bb

    .line 117
    const-string p0, "UwbFilterEngine"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_bb
    return-void
.end method

.method public close()V
    .registers 2

    .line 155
    iget-boolean v0, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mClosed:Z

    if-nez v0, :cond_e

    const/4 v0, 0x1

    .line 156
    iput-boolean v0, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mClosed:Z

    .line 157
    iget-object p0, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    if-eqz p0, :cond_e

    .line 158
    invoke-virtual {p0}, Lcom/android/uwb/fusion/pose/PoseSourceBase;->close()V

    :cond_e
    return-void
.end method

.method public compute(J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;
    .registers 5

    .line 128
    iget-object v0, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

    if-eqz v0, :cond_10

    .line 129
    iget-object v1, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mPoseSource:Lcom/android/uwb/fusion/pose/PoseSourceBase;

    invoke-interface {v0, v1, p1, p2}, Lcom/android/uwb/fusion/filtering/IPositionFilter;->updatePose(Lcom/android/uwb/fusion/pose/PoseSourceBase;J)V

    .line 130
    iget-object p0, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mFilter:Lcom/android/uwb/fusion/filtering/IPositionFilter;

    invoke-interface {p0, p1, p2}, Lcom/android/uwb/fusion/filtering/IPositionFilter;->compute(J)Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    move-result-object p0

    return-object p0

    .line 132
    :cond_10
    iget-object p0, p0, Lcom/android/uwb/fusion/UwbFilterEngine;->mLastInputState:Lcom/android/uwb/fusion/math/SphericalVector$Annotated;

    return-object p0
.end method
