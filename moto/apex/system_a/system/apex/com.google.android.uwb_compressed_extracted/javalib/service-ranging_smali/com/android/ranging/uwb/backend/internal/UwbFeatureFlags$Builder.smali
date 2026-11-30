.class public Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;
.super Ljava/lang/Object;
.source "UwbFeatureFlags.java"


# instance fields
.field private mAzimuthSupport:Z

.field private mElevationSupport:Z

.field private mReversedByteOrderFiraParams:Z

.field private mSkipRangingCapabilitiesCheck:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 52
    iput-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;->mSkipRangingCapabilitiesCheck:Z

    .line 53
    iput-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;->mAzimuthSupport:Z

    .line 54
    iput-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;->mElevationSupport:Z

    .line 55
    iput-boolean v0, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;->mReversedByteOrderFiraParams:Z

    return-void
.end method


# virtual methods
.method public build()Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;
    .registers 7

    .line 80
    new-instance v0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;

    iget-boolean v1, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;->mSkipRangingCapabilitiesCheck:Z

    iget-boolean v2, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;->mAzimuthSupport:Z

    iget-boolean v3, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;->mElevationSupport:Z

    iget-boolean v4, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags$Builder;->mReversedByteOrderFiraParams:Z

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;-><init>(ZZZZLcom/android/ranging/uwb/backend/internal/UwbFeatureFlags-IA;)V

    return-object v0
.end method
