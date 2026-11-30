.class public final Lcom/android/graphics/surfaceflinger/flags/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/graphics/surfaceflinger/flags/FeatureFlags;


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public greylist addSfSkippedFramesToTrace()Z
    .registers 2

    .line 10
    const/4 v0, 0x1

    return v0
.end method

.method public greylist adpfGpuSf()Z
    .registers 2

    .line 17
    const/4 v0, 0x1

    return v0
.end method

.method public greylist allowNVsyncsInTargeter()Z
    .registers 2

    .line 24
    const/4 v0, 0x0

    return v0
.end method

.method public greylist cacheWhenSourceCropLayerOnlyMoved()Z
    .registers 2

    .line 31
    const/4 v0, 0x0

    return v0
.end method

.method public greylist ceFencePromise()Z
    .registers 2

    .line 38
    const/4 v0, 0x1

    return v0
.end method

.method public greylist commitNotComposited()Z
    .registers 2

    .line 45
    const/4 v0, 0x0

    return v0
.end method

.method public greylist connectedDisplay()Z
    .registers 2

    .line 52
    const/4 v0, 0x1

    return v0
.end method

.method public greylist deprecateVsyncSf()Z
    .registers 2

    .line 59
    const/4 v0, 0x0

    return v0
.end method

.method public greylist detachedMirror()Z
    .registers 2

    .line 66
    const/4 v0, 0x1

    return v0
.end method

.method public greylist displayProtected()Z
    .registers 2

    .line 73
    const/4 v0, 0x1

    return v0
.end method

.method public greylist dontSkipOnEarlyRo()Z
    .registers 2

    .line 80
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableFroDependentFeatures()Z
    .registers 2

    .line 87
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableLayerCommandBatching()Z
    .registers 2

    .line 94
    const/4 v0, 0x1

    return v0
.end method

.method public greylist enableSmallAreaDetection()Z
    .registers 2

    .line 101
    const/4 v0, 0x1

    return v0
.end method

.method public greylist flushBufferSlotsToUncache()Z
    .registers 2

    .line 108
    const/4 v0, 0x0

    return v0
.end method

.method public greylist forceCompileGraphiteRenderengine()Z
    .registers 2

    .line 115
    const/4 v0, 0x0

    return v0
.end method

.method public greylist fp16ClientTarget()Z
    .registers 2

    .line 122
    const/4 v0, 0x0

    return v0
.end method

.method public greylist frameRateCategoryMrr()Z
    .registers 2

    .line 129
    const/4 v0, 0x0

    return v0
.end method

.method public greylist gameDefaultFrameRate()Z
    .registers 2

    .line 136
    const/4 v0, 0x1

    return v0
.end method

.method public greylist graphiteRenderengine()Z
    .registers 2

    .line 143
    const/4 v0, 0x0

    return v0
.end method

.method public greylist hdcpLevelHal()Z
    .registers 2

    .line 150
    const/4 v0, 0x0

    return v0
.end method

.method public greylist hotplug2()Z
    .registers 2

    .line 157
    const/4 v0, 0x1

    return v0
.end method

.method public greylist latchUnsignaledWithAutoRefreshChanged()Z
    .registers 2

    .line 164
    const/4 v0, 0x1

    return v0
.end method

.method public greylist localTonemapScreenshots()Z
    .registers 2

    .line 171
    const/4 v0, 0x0

    return v0
.end method

.method public greylist misc1()Z
    .registers 2

    .line 178
    const/4 v0, 0x1

    return v0
.end method

.method public greylist multithreadedPresent()Z
    .registers 2

    .line 185
    const/4 v0, 0x1

    return v0
.end method

.method public greylist overrideTrustedOverlay()Z
    .registers 2

    .line 192
    const/4 v0, 0x1

    return v0
.end method

.method public greylist protectedIfClient()Z
    .registers 2

    .line 199
    const/4 v0, 0x1

    return v0
.end method

.method public greylist refreshRateOverlayOnExternalDisplay()Z
    .registers 2

    .line 206
    const/4 v0, 0x0

    return v0
.end method

.method public greylist renderableBufferUsage()Z
    .registers 2

    .line 213
    const/4 v0, 0x0

    return v0
.end method

.method public greylist restoreBlurStep()Z
    .registers 2

    .line 220
    const/4 v0, 0x1

    return v0
.end method

.method public greylist screenshotFencePreservation()Z
    .registers 2

    .line 227
    const/4 v0, 0x1

    return v0
.end method

.method public greylist singleHopScreenshot()Z
    .registers 2

    .line 234
    const/4 v0, 0x1

    return v0
.end method

.method public greylist useKnownRefreshRateForFpsConsistency()Z
    .registers 2

    .line 241
    const/4 v0, 0x0

    return v0
.end method

.method public greylist vrrBugfix24q4()Z
    .registers 2

    .line 248
    const/4 v0, 0x0

    return v0
.end method

.method public greylist vrrConfig()Z
    .registers 2

    .line 255
    const/4 v0, 0x1

    return v0
.end method

.method public greylist vulkanRenderengine()Z
    .registers 2

    .line 262
    const/4 v0, 0x0

    return v0
.end method
