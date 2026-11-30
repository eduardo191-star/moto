.class public Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;
.super Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;
.source "FiraPoseUpdateParams.java"


# instance fields
.field private final mPoseInfo:[D


# direct methods
.method private constructor <init>([D)V
    .registers 2

    .line 42
    invoke-direct {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraParams;-><init>()V

    .line 43
    iput-object p1, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;->mPoseInfo:[D

    return-void
.end method

.method synthetic constructor <init>([DLcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$1;)V
    .registers 3

    .line 30
    invoke-direct {p0, p1}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;-><init>([D)V

    return-void
.end method

.method public static fromBundle(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;
    .registers 3

    .line 57
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->getBundleVersion(Landroid/os/PersistableBundle;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    .line 59
    invoke-static {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;->parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;

    move-result-object p0

    return-object p0

    .line 62
    :cond_c
    const-string p0, "unknown bundle version"

    invoke-static {p0}, Lcom/android/uwb/fusion/math/Matrix$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    const/4 p0, 0x0

    return-object p0
.end method

.method private static parseBundleVersion1(Landroid/os/PersistableBundle;)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;
    .registers 3

    .line 67
    new-instance v0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;

    invoke-direct {v0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;-><init>()V

    const-string v1, "pose_vq"

    invoke-virtual {p0, v1}, Landroid/os/PersistableBundle;->getDoubleArray(Ljava/lang/String;)[D

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;->setPose([D)Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams$Builder;->build()Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method protected getBundleVersion()I
    .registers 1

    .line 0
    const/4 p0, 0x1

    return p0
.end method

.method public getPoseInfo()[D
    .registers 1

    .line 71
    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;->mPoseInfo:[D

    return-object p0
.end method

.method public toBundle()Landroid/os/PersistableBundle;
    .registers 3

    .line 49
    invoke-super {p0}, Lcom/android/x/uwb/com/google/uwb/support/base/Params;->toBundle()Landroid/os/PersistableBundle;

    move-result-object v0

    .line 50
    const-string v1, "pose_vq"

    iget-object p0, p0, Lcom/android/x/uwb/com/google/uwb/support/fira/FiraPoseUpdateParams;->mPoseInfo:[D

    invoke-virtual {v0, v1, p0}, Landroid/os/PersistableBundle;->putDoubleArray(Ljava/lang/String;[D)V

    return-object v0
.end method
