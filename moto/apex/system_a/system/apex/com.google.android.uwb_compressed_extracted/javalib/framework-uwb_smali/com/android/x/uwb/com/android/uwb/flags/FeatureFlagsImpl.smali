.class public final Lcom/android/x/uwb/com/android/uwb/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/x/uwb/com/android/uwb/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist dataTransferPhaseConfig()Z
    .registers 2

    .line 9
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist hwState()Z
    .registers 2

    .line 15
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist hybridSessionSupport()Z
    .registers 2

    .line 21
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist queryTimestampMicros()Z
    .registers 2

    .line 27
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist reasonInbandSessionStop()Z
    .registers 2

    .line 33
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist useUwbsUciVersion()Z
    .registers 2

    .line 39
    const/4 v0, 0x1

    return v0
.end method

.method public blacklist uwbFira3025q4()Z
    .registers 2

    .line 45
    const/4 v0, 0x1

    return v0
.end method
