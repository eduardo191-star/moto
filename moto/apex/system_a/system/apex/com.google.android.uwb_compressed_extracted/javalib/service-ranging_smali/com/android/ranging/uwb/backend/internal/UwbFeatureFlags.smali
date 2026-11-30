.class public Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;
.super Ljava/lang/Object;
.source "UwbFeatureFlags.java"


# instance fields
.field private final mAzimuthSupport:Z

.field private final mElevationSupport:Z

.field private final mReversedByteOrderFiraParams:Z

.field private final mSkipRangingCapabilitiesCheck:Z


# direct methods
.method private constructor <init>(ZZZZ)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-boolean p1, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->mSkipRangingCapabilitiesCheck:Z

    .line 29
    iput-boolean p2, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->mAzimuthSupport:Z

    .line 30
    iput-boolean p3, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->mElevationSupport:Z

    .line 31
    iput-boolean p4, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->mReversedByteOrderFiraParams:Z

    return-void
.end method

.method synthetic constructor <init>(ZZZZLcom/android/ranging/uwb/backend/internal/UwbFeatureFlags-IA;)V
    .registers 6

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;-><init>(ZZZZ)V

    return-void
.end method


# virtual methods
.method public hasAzimuthSupport()Z
    .registers 1

    .line 39
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->mAzimuthSupport:Z

    return p0
.end method

.method public hasElevationSupport()Z
    .registers 1

    .line 43
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->mElevationSupport:Z

    return p0
.end method

.method public isReversedByteOrderFiraParams()Z
    .registers 1

    .line 47
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->mReversedByteOrderFiraParams:Z

    return p0
.end method

.method public skipRangingCapabilitiesCheck()Z
    .registers 1

    .line 35
    iget-boolean p0, p0, Lcom/android/ranging/uwb/backend/internal/UwbFeatureFlags;->mSkipRangingCapabilitiesCheck:Z

    return p0
.end method
