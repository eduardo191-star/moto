.class public final Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;
.super Ljava/lang/Object;
.source "FiraPoseUpdateParams.java"


# instance fields
.field public mPoseInfo:[D


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 75
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;
    .registers 6

    .line 108
    iget-object v0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;->mPoseInfo:[D

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_18

    aget-wide v3, v0, v2

    .line 109
    invoke-static {v3, v4}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_11

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 110
    :cond_11
    const-string p0, "Cannot set pose; non-real numbers."

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 114
    :cond_18
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;->mPoseInfo:[D

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;-><init>([DLcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$1;)V

    return-object v0
.end method

.method public setPose([D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;
    .registers 4

    .line 95
    array-length v0, p1

    const/4 v1, 0x7

    if-eq v0, v1, :cond_11

    array-length v0, p1

    const/16 v1, 0x10

    if-ne v0, v1, :cond_a

    goto :goto_11

    .line 96
    :cond_a
    const-string p0, "Pose must be 7 elements (vector3 xyz and quaternion xyzw) or 16 elements (4x4 transformation matrix)."

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0

    .line 100
    :cond_11
    :goto_11
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;->mPoseInfo:[D

    return-object p0
.end method
