.class public final Lcom/android/server/accessibility/FeatureFlagsImpl;
.super Ljava/lang/Object;
.source "FeatureFlagsImpl.java"

# interfaces
.implements Lcom/android/server/accessibility/FeatureFlags;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public addWindowTokenWithoutLock()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 10
    const/4 v0, 0x0

    return v0
.end method

.method public cleanupA11yOverlays()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 17
    const/4 v0, 0x0

    return v0
.end method

.method public clearDefaultFromA11yShortcutTargetServiceRestore()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 24
    const/4 v0, 0x1

    return v0
.end method

.method public computeWindowChangesOnA11yV2()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 31
    const/4 v0, 0x1

    return v0
.end method

.method public deprecatePackageListObserver()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 38
    const/4 v0, 0x0

    return v0
.end method

.method public disableContinuousShortcutOnForceStop()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 45
    const/4 v0, 0x0

    return v0
.end method

.method public doNotResetKeyEventState()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 52
    const/4 v0, 0x1

    return v0
.end method

.method public enableA11yCheckerLogging()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 59
    const/4 v0, 0x0

    return v0
.end method

.method public enableColorCorrectionSaturation()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 66
    const/4 v0, 0x0

    return v0
.end method

.method public enableHardwareShortcutDisablesWarning()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 73
    const/4 v0, 0x0

    return v0
.end method

.method public enableMagnificationJoystick()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 80
    const/4 v0, 0x0

    return v0
.end method

.method public enableMagnificationMultipleFingerMultipleTapGesture()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 87
    const/4 v0, 0x0

    return v0
.end method

.method public enableMagnificationOneFingerPanningGesture()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 94
    const/4 v0, 0x0

    return v0
.end method

.method public fixDragPointerWhenEndingDrag()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 101
    const/4 v0, 0x0

    return v0
.end method

.method public focusClickPointWindowBoundsFromA11yWindowInfo()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 108
    const/4 v0, 0x0

    return v0
.end method

.method public fullscreenFlingGesture()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 115
    const/4 v0, 0x0

    return v0
.end method

.method public handleMultiDeviceInput()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 122
    const/4 v0, 0x0

    return v0
.end method

.method public managerAvoidReceiverTimeout()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 129
    const/4 v0, 0x1

    return v0
.end method

.method public managerPackageMonitorLogicFix()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 136
    const/4 v0, 0x1

    return v0
.end method

.method public pinchZoomZeroMinSpan()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 143
    const/4 v0, 0x1

    return v0
.end method

.method public proxyUseAppsOnVirtualDeviceListener()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 150
    const/4 v0, 0x1

    return v0
.end method

.method public removeOnWindowInfosChangedHandler()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 157
    const/4 v0, 0x0

    return v0
.end method

.method public resetHoverEventTimerOnActionUp()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 164
    const/4 v0, 0x0

    return v0
.end method

.method public resettableDynamicProperties()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 171
    const/4 v0, 0x0

    return v0
.end method

.method public scanPackagesWithoutLock()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 178
    const/4 v0, 0x1

    return v0
.end method

.method public sendA11yEventsBasedOnState()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 185
    const/4 v0, 0x0

    return v0
.end method

.method public sendHoverEventsBasedOnEventStream()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 192
    const/4 v0, 0x1

    return v0
.end method

.method public skipPackageChangeBeforeUserSwitch()Z
    .registers 2
    .annotation build Landroid/compat/annotation/UnsupportedAppUsage;
    .end annotation

    .annotation build Lcom/android/aconfig/annotations/AconfigFlagAccessor;
    .end annotation

    .line 199
    const/4 v0, 0x0

    return v0
.end method
