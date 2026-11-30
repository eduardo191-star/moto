.class public abstract Landroid/view/IWindowManager$Stub;
.super Landroid/os/Binder;
.source "IWindowManager.java"

# interfaces
.implements Landroid/view/IWindowManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/view/IWindowManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/view/IWindowManager$Stub$Proxy;
    }
.end annotation


# static fields
.field public static final greylist-max-o DESCRIPTOR:Ljava/lang/String; = "android.view.IWindowManager"

.field static final blacklist TRANSACTION_addKeyguardLockedStateListener:I = 0x21

.field static final blacklist TRANSACTION_addShellRoot:I = 0x14

.field static final blacklist TRANSACTION_addToSurfaceSyncGroup:I = 0x8d

.field static final greylist-max-o TRANSACTION_addWindowToken:I = 0x11

.field static final blacklist TRANSACTION_attachWindowContextToDisplayArea:I = 0x7c

.field static final blacklist TRANSACTION_attachWindowContextToDisplayContent:I = 0x7e

.field static final blacklist TRANSACTION_attachWindowContextToWindowToken:I = 0x7d

.field static final blacklist TRANSACTION_captureDisplay:I = 0x8b

.field static final greylist-max-o TRANSACTION_clearForcedDisplayDensityForUser:I = 0xd

.field static final greylist-max-o TRANSACTION_clearForcedDisplaySize:I = 0x8

.field static final greylist-max-o TRANSACTION_clearWindowContentFrameStats:I = 0x4c

.field static final greylist-max-o TRANSACTION_closeSystemDialogs:I = 0x24

.field static final greylist-max-o TRANSACTION_createInputConsumer:I = 0x54

.field static final greylist-max-o TRANSACTION_destroyInputConsumer:I = 0x55

.field static final blacklist TRANSACTION_detachWindowContext:I = 0x7f

.field static final greylist-max-o TRANSACTION_disableKeyguard:I = 0x1b

.field static final greylist-max-o TRANSACTION_dismissKeyguard:I = 0x20

.field static final greylist-max-o TRANSACTION_endProlongedAnimations:I = 0x18

.field static final greylist-max-o TRANSACTION_exitKeyguardSecurely:I = 0x1d

.field static final blacklist TRANSACTION_freezeDisplayRotation:I = 0x39

.field static final greylist-max-o TRANSACTION_freezeRotation:I = 0x36

.field static final greylist-max-o TRANSACTION_getAnimationScale:I = 0x25

.field static final greylist-max-o TRANSACTION_getAnimationScales:I = 0x26

.field static final greylist-max-o TRANSACTION_getBaseDisplayDensity:I = 0xa

.field static final greylist-max-o TRANSACTION_getBaseDisplaySize:I = 0x6

.field static final greylist-max-o TRANSACTION_getCurrentAnimatorScale:I = 0x29

.field static final greylist-max-o TRANSACTION_getCurrentImeTouchRegion:I = 0x56

.field static final greylist-max-o TRANSACTION_getDefaultDisplayRotation:I = 0x30

.field static final blacklist TRANSACTION_getDisplayIdByUniqueId:I = 0xb

.field static final blacklist TRANSACTION_getDisplayImePolicy:I = 0x6a

.field static final blacklist TRANSACTION_getDisplayUserRotation:I = 0x31

.field static final greylist-max-o TRANSACTION_getDockedStackSide:I = 0x4e

.field static final blacklist TRANSACTION_getImeDisplayId:I = 0x83

.field static final greylist-max-o TRANSACTION_getInitialDisplayDensity:I = 0x9

.field static final greylist-max-o TRANSACTION_getInitialDisplaySize:I = 0x5

.field static final blacklist TRANSACTION_getLetterboxBackgroundColorInArgb:I = 0x89

.field static final blacklist TRANSACTION_getPossibleDisplayInfo:I = 0x73

.field static final greylist-max-o TRANSACTION_getPreferredOptionsPanelGravity:I = 0x35

.field static final blacklist TRANSACTION_getRemoveContentMode:I = 0x64

.field static final greylist-max-o TRANSACTION_getStableInsets:I = 0x52

.field static final blacklist TRANSACTION_getSupportedDisplayHashAlgorithms:I = 0x79

.field static final greylist-max-o TRANSACTION_getWindowContentFrameStats:I = 0x4d

.field static final blacklist TRANSACTION_getWindowInsets:I = 0x72

.field static final blacklist TRANSACTION_getWindowingMode:I = 0x62

.field static final greylist-max-o TRANSACTION_hasNavigationBar:I = 0x49

.field static final blacklist TRANSACTION_hideTransientBars:I = 0x45

.field static final blacklist TRANSACTION_holdLock:I = 0x78

.field static final blacklist TRANSACTION_isDisplayRotationFrozen:I = 0x3b

.field static final blacklist TRANSACTION_isGlobalKey:I = 0x8c

.field static final blacklist TRANSACTION_isInTouchMode:I = 0x2c

.field static final greylist-max-o TRANSACTION_isKeyguardLocked:I = 0x1e

.field static final greylist-max-o TRANSACTION_isKeyguardSecure:I = 0x1f

.field static final blacklist TRANSACTION_isLayerTracing:I = 0x6d

.field static final blacklist TRANSACTION_isLetterboxBackgroundMultiColored:I = 0x8a

.field static final greylist-max-o TRANSACTION_isRotationFrozen:I = 0x38

.field static final greylist-max-o TRANSACTION_isSafeModeEnabled:I = 0x4b

.field static final blacklist TRANSACTION_isTaskSnapshotSupported:I = 0x82

.field static final blacklist TRANSACTION_isTransitionTraceEnabled:I = 0x61

.field static final greylist-max-o TRANSACTION_isViewServerRunning:I = 0x3

.field static final blacklist TRANSACTION_isWindowToken:I = 0x10

.field static final greylist-max-o TRANSACTION_isWindowTraceEnabled:I = 0x5e

.field static final greylist-max-o TRANSACTION_lockNow:I = 0x4a

.field static final blacklist TRANSACTION_markSurfaceSyncGroupReady:I = 0x8e

.field static final blacklist TRANSACTION_mirrorDisplay:I = 0x6f

.field static final blacklist TRANSACTION_mirrorWallpaperSurface:I = 0x3f

.field static final blacklist TRANSACTION_notifyScreenshotListeners:I = 0x8f

.field static final greylist-max-o TRANSACTION_openSession:I = 0x4

.field static final greylist-max-o TRANSACTION_overridePendingAppTransitionMultiThumbFuture:I = 0x16

.field static final greylist-max-o TRANSACTION_overridePendingAppTransitionRemote:I = 0x17

.field static final greylist-max-o TRANSACTION_reenableKeyguard:I = 0x1c

.field static final greylist-max-o TRANSACTION_refreshScreenCaptureDisabled:I = 0x2f

.field static final blacklist TRANSACTION_registerCrossWindowBlurEnabledListener:I = 0x80

.field static final blacklist TRANSACTION_registerDecorViewGestureListener:I = 0x91

.field static final blacklist TRANSACTION_registerDisplayFoldListener:I = 0x57

.field static final blacklist TRANSACTION_registerDisplayWindowListener:I = 0x59

.field static final blacklist TRANSACTION_registerPinnedTaskListener:I = 0x4f

.field static final blacklist TRANSACTION_registerProposedRotationListener:I = 0x34

.field static final blacklist TRANSACTION_registerScreenRecordingCallback:I = 0x95

.field static final greylist-max-o TRANSACTION_registerShortcutKey:I = 0x53

.field static final blacklist TRANSACTION_registerSystemGestureExclusionListener:I = 0x42

.field static final blacklist TRANSACTION_registerTaskFpsCallback:I = 0x85

.field static final blacklist TRANSACTION_registerTrustedPresentationListener:I = 0x93

.field static final greylist-max-o TRANSACTION_registerWallpaperVisibilityListener:I = 0x40

.field static final blacklist TRANSACTION_removeKeyguardLockedStateListener:I = 0x22

.field static final greylist-max-o TRANSACTION_removeRotationWatcher:I = 0x33

.field static final greylist-max-o TRANSACTION_removeWindowToken:I = 0x12

.field static final blacklist TRANSACTION_replaceContentOnDisplay:I = 0x90

.field static final greylist-max-o TRANSACTION_requestAppKeyboardShortcuts:I = 0x50

.field static final greylist-max-o TRANSACTION_requestAssistScreenshot:I = 0x44

.field static final blacklist TRANSACTION_requestImeKeyboardShortcuts:I = 0x51

.field static final blacklist TRANSACTION_requestScrollCapture:I = 0x77

.field static final blacklist TRANSACTION_saveWindowTraceToFile:I = 0x5d

.field static final greylist-max-o TRANSACTION_screenshotWallpaper:I = 0x3e

.field static final blacklist TRANSACTION_setActiveTransactionTracing:I = 0x76

.field static final greylist-max-o TRANSACTION_setAnimationScale:I = 0x27

.field static final greylist-max-o TRANSACTION_setAnimationScales:I = 0x28

.field static final blacklist TRANSACTION_setDisplayChangeWindowController:I = 0x13

.field static final blacklist TRANSACTION_setDisplayHashThrottlingEnabled:I = 0x7b

.field static final blacklist TRANSACTION_setDisplayImePolicy:I = 0x6b

.field static final blacklist TRANSACTION_setDisplayWindowInsetsController:I = 0x70

.field static final greylist-max-o TRANSACTION_setEventDispatching:I = 0xf

.field static final blacklist TRANSACTION_setFixedToUserRotation:I = 0x3c

.field static final greylist-max-o TRANSACTION_setForcedDisplayDensityForUser:I = 0xc

.field static final greylist-max-o TRANSACTION_setForcedDisplayScalingMode:I = 0xe

.field static final greylist-max-o TRANSACTION_setForcedDisplaySize:I = 0x7

.field static final blacklist TRANSACTION_setGlobalDragListener:I = 0x97

.field static final blacklist TRANSACTION_setIgnoreOrientationRequest:I = 0x3d

.field static final greylist-max-o TRANSACTION_setInTouchMode:I = 0x2a

.field static final blacklist TRANSACTION_setInTouchModeOnAllDisplays:I = 0x2b

.field static final blacklist TRANSACTION_setLayerTracing:I = 0x6e

.field static final blacklist TRANSACTION_setLayerTracingFlags:I = 0x75

.field static final greylist-max-o TRANSACTION_setNavBarVirtualKeyHapticFeedbackEnabled:I = 0x48

.field static final blacklist TRANSACTION_setRecentsAppBehindSystemBars:I = 0x88

.field static final greylist-max-o TRANSACTION_setRecentsVisibility:I = 0x46

.field static final blacklist TRANSACTION_setRemoveContentMode:I = 0x65

.field static final blacklist TRANSACTION_setShellRootAccessibilityWindow:I = 0x15

.field static final blacklist TRANSACTION_setShouldShowSystemDecors:I = 0x69

.field static final blacklist TRANSACTION_setShouldShowWithInsecureKeyguard:I = 0x67

.field static final greylist-max-o TRANSACTION_setStrictModeVisualIndicatorPreference:I = 0x2e

.field static final greylist-max-o TRANSACTION_setSwitchingUser:I = 0x23

.field static final blacklist TRANSACTION_setTaskSnapshotEnabled:I = 0x84

.field static final blacklist TRANSACTION_setWindowingMode:I = 0x63

.field static final blacklist TRANSACTION_shouldShowSystemDecors:I = 0x68

.field static final blacklist TRANSACTION_shouldShowWithInsecureKeyguard:I = 0x66

.field static final blacklist TRANSACTION_showGlobalActions:I = 0x74

.field static final greylist-max-o TRANSACTION_showStrictModeViolation:I = 0x2d

.field static final blacklist TRANSACTION_snapshotTaskForRecents:I = 0x87

.field static final greylist-max-o TRANSACTION_startFreezingScreen:I = 0x19

.field static final blacklist TRANSACTION_startTransitionTrace:I = 0x5f

.field static final greylist-max-o TRANSACTION_startViewServer:I = 0x1

.field static final greylist-max-o TRANSACTION_startWindowTrace:I = 0x5b

.field static final greylist-max-o TRANSACTION_stopFreezingScreen:I = 0x1a

.field static final blacklist TRANSACTION_stopTransitionTrace:I = 0x60

.field static final greylist-max-o TRANSACTION_stopViewServer:I = 0x2

.field static final greylist-max-o TRANSACTION_stopWindowTrace:I = 0x5c

.field static final blacklist TRANSACTION_syncInputTransactions:I = 0x6c

.field static final blacklist TRANSACTION_thawDisplayRotation:I = 0x3a

.field static final greylist-max-o TRANSACTION_thawRotation:I = 0x37

.field static final blacklist TRANSACTION_transferTouchGesture:I = 0x98

.field static final blacklist TRANSACTION_unregisterCrossWindowBlurEnabledListener:I = 0x81

.field static final blacklist TRANSACTION_unregisterDecorViewGestureListener:I = 0x92

.field static final blacklist TRANSACTION_unregisterDisplayFoldListener:I = 0x58

.field static final blacklist TRANSACTION_unregisterDisplayWindowListener:I = 0x5a

.field static final blacklist TRANSACTION_unregisterScreenRecordingCallback:I = 0x96

.field static final blacklist TRANSACTION_unregisterSystemGestureExclusionListener:I = 0x43

.field static final blacklist TRANSACTION_unregisterTaskFpsCallback:I = 0x86

.field static final blacklist TRANSACTION_unregisterTrustedPresentationListener:I = 0x94

.field static final greylist-max-o TRANSACTION_unregisterWallpaperVisibilityListener:I = 0x41

.field static final blacklist TRANSACTION_updateDisplayWindowRequestedVisibleTypes:I = 0x71

.field static final blacklist TRANSACTION_updateStaticPrivacyIndicatorBounds:I = 0x47

.field static final blacklist TRANSACTION_verifyDisplayHash:I = 0x7a

.field static final greylist-max-o TRANSACTION_watchRotation:I = 0x32


# instance fields
.field private final blacklist mEnforcer:Landroid/os/PermissionEnforcer;


# direct methods
.method public constructor greylist <init>()V
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 1130
    nop

    .line 1131
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    move-result-object v0

    .line 1130
    invoke-static {v0}, Landroid/os/PermissionEnforcer;->fromContext(Landroid/content/Context;)Landroid/os/PermissionEnforcer;

    move-result-object v0

    invoke-direct {p0, v0}, Landroid/view/IWindowManager$Stub;-><init>(Landroid/os/PermissionEnforcer;)V

    .line 1132
    return-void
.end method

.method public constructor blacklist <init>(Landroid/os/PermissionEnforcer;)V
    .registers 4
    .param p1, "enforcer"    # Landroid/os/PermissionEnforcer;

    .line 1120
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 1121
    const-string v0, "android.view.IWindowManager"

    invoke-virtual {p0, p0, v0}, Landroid/view/IWindowManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 1122
    if-eqz p1, :cond_d

    .line 1125
    iput-object p1, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    .line 1126
    return-void

    .line 1123
    :cond_d
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "enforcer cannot be null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static greylist asInterface(Landroid/os/IBinder;)Landroid/view/IWindowManager;
    .registers 3
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 1139
    if-nez p0, :cond_4

    .line 1140
    const/4 v0, 0x0

    return-object v0

    .line 1142
    :cond_4
    const-string v0, "android.view.IWindowManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 1143
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_14

    instance-of v1, v0, Landroid/view/IWindowManager;

    if-eqz v1, :cond_14

    .line 1144
    move-object v1, v0

    check-cast v1, Landroid/view/IWindowManager;

    return-object v1

    .line 1146
    :cond_14
    new-instance v1, Landroid/view/IWindowManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/view/IWindowManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static blacklist getDefaultTransactionName(I)Ljava/lang/String;
    .registers 2
    .param p0, "transactionCode"    # I

    .line 1155
    packed-switch p0, :pswitch_data_222

    .line 1767
    const/4 v0, 0x0

    return-object v0

    .line 1763
    :pswitch_5
    const-string/jumbo v0, "transferTouchGesture"

    return-object v0

    .line 1759
    :pswitch_9
    const-string/jumbo v0, "setGlobalDragListener"

    return-object v0

    .line 1755
    :pswitch_d
    const-string/jumbo v0, "unregisterScreenRecordingCallback"

    return-object v0

    .line 1751
    :pswitch_11
    const-string/jumbo v0, "registerScreenRecordingCallback"

    return-object v0

    .line 1747
    :pswitch_15
    const-string/jumbo v0, "unregisterTrustedPresentationListener"

    return-object v0

    .line 1743
    :pswitch_19
    const-string/jumbo v0, "registerTrustedPresentationListener"

    return-object v0

    .line 1739
    :pswitch_1d
    const-string/jumbo v0, "unregisterDecorViewGestureListener"

    return-object v0

    .line 1735
    :pswitch_21
    const-string/jumbo v0, "registerDecorViewGestureListener"

    return-object v0

    .line 1731
    :pswitch_25
    const-string/jumbo v0, "replaceContentOnDisplay"

    return-object v0

    .line 1727
    :pswitch_29
    const-string v0, "notifyScreenshotListeners"

    return-object v0

    .line 1723
    :pswitch_2c
    const-string v0, "markSurfaceSyncGroupReady"

    return-object v0

    .line 1719
    :pswitch_2f
    const-string v0, "addToSurfaceSyncGroup"

    return-object v0

    .line 1715
    :pswitch_32
    const-string v0, "isGlobalKey"

    return-object v0

    .line 1711
    :pswitch_35
    const-string v0, "captureDisplay"

    return-object v0

    .line 1707
    :pswitch_38
    const-string v0, "isLetterboxBackgroundMultiColored"

    return-object v0

    .line 1703
    :pswitch_3b
    const-string v0, "getLetterboxBackgroundColorInArgb"

    return-object v0

    .line 1699
    :pswitch_3e
    const-string/jumbo v0, "setRecentsAppBehindSystemBars"

    return-object v0

    .line 1695
    :pswitch_42
    const-string/jumbo v0, "snapshotTaskForRecents"

    return-object v0

    .line 1691
    :pswitch_46
    const-string/jumbo v0, "unregisterTaskFpsCallback"

    return-object v0

    .line 1687
    :pswitch_4a
    const-string/jumbo v0, "registerTaskFpsCallback"

    return-object v0

    .line 1683
    :pswitch_4e
    const-string/jumbo v0, "setTaskSnapshotEnabled"

    return-object v0

    .line 1679
    :pswitch_52
    const-string v0, "getImeDisplayId"

    return-object v0

    .line 1675
    :pswitch_55
    const-string v0, "isTaskSnapshotSupported"

    return-object v0

    .line 1671
    :pswitch_58
    const-string/jumbo v0, "unregisterCrossWindowBlurEnabledListener"

    return-object v0

    .line 1667
    :pswitch_5c
    const-string/jumbo v0, "registerCrossWindowBlurEnabledListener"

    return-object v0

    .line 1663
    :pswitch_60
    const-string v0, "detachWindowContext"

    return-object v0

    .line 1659
    :pswitch_63
    const-string v0, "attachWindowContextToDisplayContent"

    return-object v0

    .line 1655
    :pswitch_66
    const-string v0, "attachWindowContextToWindowToken"

    return-object v0

    .line 1651
    :pswitch_69
    const-string v0, "attachWindowContextToDisplayArea"

    return-object v0

    .line 1647
    :pswitch_6c
    const-string/jumbo v0, "setDisplayHashThrottlingEnabled"

    return-object v0

    .line 1643
    :pswitch_70
    const-string/jumbo v0, "verifyDisplayHash"

    return-object v0

    .line 1639
    :pswitch_74
    const-string v0, "getSupportedDisplayHashAlgorithms"

    return-object v0

    .line 1635
    :pswitch_77
    const-string v0, "holdLock"

    return-object v0

    .line 1631
    :pswitch_7a
    const-string/jumbo v0, "requestScrollCapture"

    return-object v0

    .line 1627
    :pswitch_7e
    const-string/jumbo v0, "setActiveTransactionTracing"

    return-object v0

    .line 1623
    :pswitch_82
    const-string/jumbo v0, "setLayerTracingFlags"

    return-object v0

    .line 1619
    :pswitch_86
    const-string/jumbo v0, "showGlobalActions"

    return-object v0

    .line 1615
    :pswitch_8a
    const-string v0, "getPossibleDisplayInfo"

    return-object v0

    .line 1611
    :pswitch_8d
    const-string v0, "getWindowInsets"

    return-object v0

    .line 1607
    :pswitch_90
    const-string/jumbo v0, "updateDisplayWindowRequestedVisibleTypes"

    return-object v0

    .line 1603
    :pswitch_94
    const-string/jumbo v0, "setDisplayWindowInsetsController"

    return-object v0

    .line 1599
    :pswitch_98
    const-string v0, "mirrorDisplay"

    return-object v0

    .line 1595
    :pswitch_9b
    const-string/jumbo v0, "setLayerTracing"

    return-object v0

    .line 1591
    :pswitch_9f
    const-string v0, "isLayerTracing"

    return-object v0

    .line 1587
    :pswitch_a2
    const-string/jumbo v0, "syncInputTransactions"

    return-object v0

    .line 1583
    :pswitch_a6
    const-string/jumbo v0, "setDisplayImePolicy"

    return-object v0

    .line 1579
    :pswitch_aa
    const-string v0, "getDisplayImePolicy"

    return-object v0

    .line 1575
    :pswitch_ad
    const-string/jumbo v0, "setShouldShowSystemDecors"

    return-object v0

    .line 1571
    :pswitch_b1
    const-string/jumbo v0, "shouldShowSystemDecors"

    return-object v0

    .line 1567
    :pswitch_b5
    const-string/jumbo v0, "setShouldShowWithInsecureKeyguard"

    return-object v0

    .line 1563
    :pswitch_b9
    const-string/jumbo v0, "shouldShowWithInsecureKeyguard"

    return-object v0

    .line 1559
    :pswitch_bd
    const-string/jumbo v0, "setRemoveContentMode"

    return-object v0

    .line 1555
    :pswitch_c1
    const-string v0, "getRemoveContentMode"

    return-object v0

    .line 1551
    :pswitch_c4
    const-string/jumbo v0, "setWindowingMode"

    return-object v0

    .line 1547
    :pswitch_c8
    const-string v0, "getWindowingMode"

    return-object v0

    .line 1543
    :pswitch_cb
    const-string v0, "isTransitionTraceEnabled"

    return-object v0

    .line 1539
    :pswitch_ce
    const-string/jumbo v0, "stopTransitionTrace"

    return-object v0

    .line 1535
    :pswitch_d2
    const-string/jumbo v0, "startTransitionTrace"

    return-object v0

    .line 1531
    :pswitch_d6
    const-string v0, "isWindowTraceEnabled"

    return-object v0

    .line 1527
    :pswitch_d9
    const-string/jumbo v0, "saveWindowTraceToFile"

    return-object v0

    .line 1523
    :pswitch_dd
    const-string/jumbo v0, "stopWindowTrace"

    return-object v0

    .line 1519
    :pswitch_e1
    const-string/jumbo v0, "startWindowTrace"

    return-object v0

    .line 1515
    :pswitch_e5
    const-string/jumbo v0, "unregisterDisplayWindowListener"

    return-object v0

    .line 1511
    :pswitch_e9
    const-string/jumbo v0, "registerDisplayWindowListener"

    return-object v0

    .line 1507
    :pswitch_ed
    const-string/jumbo v0, "unregisterDisplayFoldListener"

    return-object v0

    .line 1503
    :pswitch_f1
    const-string/jumbo v0, "registerDisplayFoldListener"

    return-object v0

    .line 1499
    :pswitch_f5
    const-string v0, "getCurrentImeTouchRegion"

    return-object v0

    .line 1495
    :pswitch_f8
    const-string v0, "destroyInputConsumer"

    return-object v0

    .line 1491
    :pswitch_fb
    const-string v0, "createInputConsumer"

    return-object v0

    .line 1487
    :pswitch_fe
    const-string/jumbo v0, "registerShortcutKey"

    return-object v0

    .line 1483
    :pswitch_102
    const-string v0, "getStableInsets"

    return-object v0

    .line 1479
    :pswitch_105
    const-string/jumbo v0, "requestImeKeyboardShortcuts"

    return-object v0

    .line 1475
    :pswitch_109
    const-string/jumbo v0, "requestAppKeyboardShortcuts"

    return-object v0

    .line 1471
    :pswitch_10d
    const-string/jumbo v0, "registerPinnedTaskListener"

    return-object v0

    .line 1467
    :pswitch_111
    const-string v0, "getDockedStackSide"

    return-object v0

    .line 1463
    :pswitch_114
    const-string v0, "getWindowContentFrameStats"

    return-object v0

    .line 1459
    :pswitch_117
    const-string v0, "clearWindowContentFrameStats"

    return-object v0

    .line 1455
    :pswitch_11a
    const-string v0, "isSafeModeEnabled"

    return-object v0

    .line 1451
    :pswitch_11d
    const-string v0, "lockNow"

    return-object v0

    .line 1447
    :pswitch_120
    const-string v0, "hasNavigationBar"

    return-object v0

    .line 1443
    :pswitch_123
    const-string/jumbo v0, "setNavBarVirtualKeyHapticFeedbackEnabled"

    return-object v0

    .line 1439
    :pswitch_127
    const-string/jumbo v0, "updateStaticPrivacyIndicatorBounds"

    return-object v0

    .line 1435
    :pswitch_12b
    const-string/jumbo v0, "setRecentsVisibility"

    return-object v0

    .line 1431
    :pswitch_12f
    const-string v0, "hideTransientBars"

    return-object v0

    .line 1427
    :pswitch_132
    const-string/jumbo v0, "requestAssistScreenshot"

    return-object v0

    .line 1423
    :pswitch_136
    const-string/jumbo v0, "unregisterSystemGestureExclusionListener"

    return-object v0

    .line 1419
    :pswitch_13a
    const-string/jumbo v0, "registerSystemGestureExclusionListener"

    return-object v0

    .line 1415
    :pswitch_13e
    const-string/jumbo v0, "unregisterWallpaperVisibilityListener"

    return-object v0

    .line 1411
    :pswitch_142
    const-string/jumbo v0, "registerWallpaperVisibilityListener"

    return-object v0

    .line 1407
    :pswitch_146
    const-string v0, "mirrorWallpaperSurface"

    return-object v0

    .line 1403
    :pswitch_149
    const-string/jumbo v0, "screenshotWallpaper"

    return-object v0

    .line 1399
    :pswitch_14d
    const-string/jumbo v0, "setIgnoreOrientationRequest"

    return-object v0

    .line 1395
    :pswitch_151
    const-string/jumbo v0, "setFixedToUserRotation"

    return-object v0

    .line 1391
    :pswitch_155
    const-string v0, "isDisplayRotationFrozen"

    return-object v0

    .line 1387
    :pswitch_158
    const-string/jumbo v0, "thawDisplayRotation"

    return-object v0

    .line 1383
    :pswitch_15c
    const-string v0, "freezeDisplayRotation"

    return-object v0

    .line 1379
    :pswitch_15f
    const-string v0, "isRotationFrozen"

    return-object v0

    .line 1375
    :pswitch_162
    const-string/jumbo v0, "thawRotation"

    return-object v0

    .line 1371
    :pswitch_166
    const-string v0, "freezeRotation"

    return-object v0

    .line 1367
    :pswitch_169
    const-string v0, "getPreferredOptionsPanelGravity"

    return-object v0

    .line 1363
    :pswitch_16c
    const-string/jumbo v0, "registerProposedRotationListener"

    return-object v0

    .line 1359
    :pswitch_170
    const-string/jumbo v0, "removeRotationWatcher"

    return-object v0

    .line 1355
    :pswitch_174
    const-string/jumbo v0, "watchRotation"

    return-object v0

    .line 1351
    :pswitch_178
    const-string v0, "getDisplayUserRotation"

    return-object v0

    .line 1347
    :pswitch_17b
    const-string v0, "getDefaultDisplayRotation"

    return-object v0

    .line 1343
    :pswitch_17e
    const-string/jumbo v0, "refreshScreenCaptureDisabled"

    return-object v0

    .line 1339
    :pswitch_182
    const-string/jumbo v0, "setStrictModeVisualIndicatorPreference"

    return-object v0

    .line 1335
    :pswitch_186
    const-string/jumbo v0, "showStrictModeViolation"

    return-object v0

    .line 1331
    :pswitch_18a
    const-string v0, "isInTouchMode"

    return-object v0

    .line 1327
    :pswitch_18d
    const-string/jumbo v0, "setInTouchModeOnAllDisplays"

    return-object v0

    .line 1323
    :pswitch_191
    const-string/jumbo v0, "setInTouchMode"

    return-object v0

    .line 1319
    :pswitch_195
    const-string v0, "getCurrentAnimatorScale"

    return-object v0

    .line 1315
    :pswitch_198
    const-string/jumbo v0, "setAnimationScales"

    return-object v0

    .line 1311
    :pswitch_19c
    const-string/jumbo v0, "setAnimationScale"

    return-object v0

    .line 1307
    :pswitch_1a0
    const-string v0, "getAnimationScales"

    return-object v0

    .line 1303
    :pswitch_1a3
    const-string v0, "getAnimationScale"

    return-object v0

    .line 1299
    :pswitch_1a6
    const-string v0, "closeSystemDialogs"

    return-object v0

    .line 1295
    :pswitch_1a9
    const-string/jumbo v0, "setSwitchingUser"

    return-object v0

    .line 1291
    :pswitch_1ad
    const-string/jumbo v0, "removeKeyguardLockedStateListener"

    return-object v0

    .line 1287
    :pswitch_1b1
    const-string v0, "addKeyguardLockedStateListener"

    return-object v0

    .line 1283
    :pswitch_1b4
    const-string v0, "dismissKeyguard"

    return-object v0

    .line 1279
    :pswitch_1b7
    const-string v0, "isKeyguardSecure"

    return-object v0

    .line 1275
    :pswitch_1ba
    const-string v0, "isKeyguardLocked"

    return-object v0

    .line 1271
    :pswitch_1bd
    const-string v0, "exitKeyguardSecurely"

    return-object v0

    .line 1267
    :pswitch_1c0
    const-string/jumbo v0, "reenableKeyguard"

    return-object v0

    .line 1263
    :pswitch_1c4
    const-string v0, "disableKeyguard"

    return-object v0

    .line 1259
    :pswitch_1c7
    const-string/jumbo v0, "stopFreezingScreen"

    return-object v0

    .line 1255
    :pswitch_1cb
    const-string/jumbo v0, "startFreezingScreen"

    return-object v0

    .line 1251
    :pswitch_1cf
    const-string v0, "endProlongedAnimations"

    return-object v0

    .line 1247
    :pswitch_1d2
    const-string/jumbo v0, "overridePendingAppTransitionRemote"

    return-object v0

    .line 1243
    :pswitch_1d6
    const-string/jumbo v0, "overridePendingAppTransitionMultiThumbFuture"

    return-object v0

    .line 1239
    :pswitch_1da
    const-string/jumbo v0, "setShellRootAccessibilityWindow"

    return-object v0

    .line 1235
    :pswitch_1de
    const-string v0, "addShellRoot"

    return-object v0

    .line 1231
    :pswitch_1e1
    const-string/jumbo v0, "setDisplayChangeWindowController"

    return-object v0

    .line 1227
    :pswitch_1e5
    const-string/jumbo v0, "removeWindowToken"

    return-object v0

    .line 1223
    :pswitch_1e9
    const-string v0, "addWindowToken"

    return-object v0

    .line 1219
    :pswitch_1ec
    const-string v0, "isWindowToken"

    return-object v0

    .line 1215
    :pswitch_1ef
    const-string/jumbo v0, "setEventDispatching"

    return-object v0

    .line 1211
    :pswitch_1f3
    const-string/jumbo v0, "setForcedDisplayScalingMode"

    return-object v0

    .line 1207
    :pswitch_1f7
    const-string v0, "clearForcedDisplayDensityForUser"

    return-object v0

    .line 1203
    :pswitch_1fa
    const-string/jumbo v0, "setForcedDisplayDensityForUser"

    return-object v0

    .line 1199
    :pswitch_1fe
    const-string v0, "getDisplayIdByUniqueId"

    return-object v0

    .line 1195
    :pswitch_201
    const-string v0, "getBaseDisplayDensity"

    return-object v0

    .line 1191
    :pswitch_204
    const-string v0, "getInitialDisplayDensity"

    return-object v0

    .line 1187
    :pswitch_207
    const-string v0, "clearForcedDisplaySize"

    return-object v0

    .line 1183
    :pswitch_20a
    const-string/jumbo v0, "setForcedDisplaySize"

    return-object v0

    .line 1179
    :pswitch_20e
    const-string v0, "getBaseDisplaySize"

    return-object v0

    .line 1175
    :pswitch_211
    const-string v0, "getInitialDisplaySize"

    return-object v0

    .line 1171
    :pswitch_214
    const-string v0, "openSession"

    return-object v0

    .line 1167
    :pswitch_217
    const-string v0, "isViewServerRunning"

    return-object v0

    .line 1163
    :pswitch_21a
    const-string/jumbo v0, "stopViewServer"

    return-object v0

    .line 1159
    :pswitch_21e
    const-string/jumbo v0, "startViewServer"

    return-object v0

    :pswitch_data_222
    .packed-switch 0x1
        :pswitch_21e
        :pswitch_21a
        :pswitch_217
        :pswitch_214
        :pswitch_211
        :pswitch_20e
        :pswitch_20a
        :pswitch_207
        :pswitch_204
        :pswitch_201
        :pswitch_1fe
        :pswitch_1fa
        :pswitch_1f7
        :pswitch_1f3
        :pswitch_1ef
        :pswitch_1ec
        :pswitch_1e9
        :pswitch_1e5
        :pswitch_1e1
        :pswitch_1de
        :pswitch_1da
        :pswitch_1d6
        :pswitch_1d2
        :pswitch_1cf
        :pswitch_1cb
        :pswitch_1c7
        :pswitch_1c4
        :pswitch_1c0
        :pswitch_1bd
        :pswitch_1ba
        :pswitch_1b7
        :pswitch_1b4
        :pswitch_1b1
        :pswitch_1ad
        :pswitch_1a9
        :pswitch_1a6
        :pswitch_1a3
        :pswitch_1a0
        :pswitch_19c
        :pswitch_198
        :pswitch_195
        :pswitch_191
        :pswitch_18d
        :pswitch_18a
        :pswitch_186
        :pswitch_182
        :pswitch_17e
        :pswitch_17b
        :pswitch_178
        :pswitch_174
        :pswitch_170
        :pswitch_16c
        :pswitch_169
        :pswitch_166
        :pswitch_162
        :pswitch_15f
        :pswitch_15c
        :pswitch_158
        :pswitch_155
        :pswitch_151
        :pswitch_14d
        :pswitch_149
        :pswitch_146
        :pswitch_142
        :pswitch_13e
        :pswitch_13a
        :pswitch_136
        :pswitch_132
        :pswitch_12f
        :pswitch_12b
        :pswitch_127
        :pswitch_123
        :pswitch_120
        :pswitch_11d
        :pswitch_11a
        :pswitch_117
        :pswitch_114
        :pswitch_111
        :pswitch_10d
        :pswitch_109
        :pswitch_105
        :pswitch_102
        :pswitch_fe
        :pswitch_fb
        :pswitch_f8
        :pswitch_f5
        :pswitch_f1
        :pswitch_ed
        :pswitch_e9
        :pswitch_e5
        :pswitch_e1
        :pswitch_dd
        :pswitch_d9
        :pswitch_d6
        :pswitch_d2
        :pswitch_ce
        :pswitch_cb
        :pswitch_c8
        :pswitch_c4
        :pswitch_c1
        :pswitch_bd
        :pswitch_b9
        :pswitch_b5
        :pswitch_b1
        :pswitch_ad
        :pswitch_aa
        :pswitch_a6
        :pswitch_a2
        :pswitch_9f
        :pswitch_9b
        :pswitch_98
        :pswitch_94
        :pswitch_90
        :pswitch_8d
        :pswitch_8a
        :pswitch_86
        :pswitch_82
        :pswitch_7e
        :pswitch_7a
        :pswitch_77
        :pswitch_74
        :pswitch_70
        :pswitch_6c
        :pswitch_69
        :pswitch_66
        :pswitch_63
        :pswitch_60
        :pswitch_5c
        :pswitch_58
        :pswitch_55
        :pswitch_52
        :pswitch_4e
        :pswitch_4a
        :pswitch_46
        :pswitch_42
        :pswitch_3e
        :pswitch_3b
        :pswitch_38
        :pswitch_35
        :pswitch_32
        :pswitch_2f
        :pswitch_2c
        :pswitch_29
        :pswitch_25
        :pswitch_21
        :pswitch_1d
        :pswitch_19
        :pswitch_15
        :pswitch_11
        :pswitch_d
        :pswitch_9
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method protected blacklist addShellRoot_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6476
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.MANAGE_APP_TOKENS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6477
    return-void
.end method

.method public whitelist asBinder()Landroid/os/IBinder;
    .registers 1

    .line 1150
    return-object p0
.end method

.method protected blacklist clearForcedDisplayDensityForUser_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6461
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6462
    return-void
.end method

.method protected blacklist clearForcedDisplaySize_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6448
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6449
    return-void
.end method

.method protected blacklist exitKeyguardSecurely_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6493
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.DISABLE_KEYGUARD"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6494
    return-void
.end method

.method protected blacklist getCurrentImeTouchRegion_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6558
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.RESTRICTED_VR_ACCESS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6559
    return-void
.end method

.method public blacklist getMaxTransactionId()I
    .registers 2

    .line 6645
    const/16 v0, 0x97

    return v0
.end method

.method public blacklist getTransactionName(I)Ljava/lang/String;
    .registers 3
    .param p1, "transactionCode"    # I

    .line 1774
    invoke-static {p1}, Landroid/view/IWindowManager$Stub;->getDefaultTransactionName(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public whitelist onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .registers 22
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 1778
    move-object/from16 v6, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    const-string v10, "android.view.IWindowManager"

    .line 1779
    .local v10, "descriptor":Ljava/lang/String;
    const/4 v11, 0x1

    if-lt v7, v11, :cond_15

    const v0, 0xffffff

    if-gt v7, v0, :cond_15

    .line 1780
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 1782
    :cond_15
    const v0, 0x5f4e5446

    if-ne v7, v0, :cond_1e

    .line 1783
    invoke-virtual {v9, v10}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 1784
    return v11

    .line 1786
    :cond_1e
    packed-switch v7, :pswitch_data_b88

    .line 3308
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 3297
    :pswitch_26
    sget-object v0, Landroid/window/InputTransferToken;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/window/InputTransferToken;

    .line 3299
    .local v0, "_arg0":Landroid/window/InputTransferToken;
    sget-object v1, Landroid/window/InputTransferToken;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/window/InputTransferToken;

    .line 3300
    .local v1, "_arg1":Landroid/window/InputTransferToken;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3301
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->transferTouchGesture(Landroid/window/InputTransferToken;Landroid/window/InputTransferToken;)Z

    move-result v2

    .line 3302
    .local v2, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3303
    invoke-virtual {v9, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3304
    goto/16 :goto_b86

    .line 3288
    .end local v0    # "_arg0":Landroid/window/InputTransferToken;
    .end local v1    # "_arg1":Landroid/window/InputTransferToken;
    .end local v2    # "_result":Z
    :pswitch_45
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/window/IGlobalDragListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/window/IGlobalDragListener;

    move-result-object v0

    .line 3289
    .local v0, "_arg0":Landroid/window/IGlobalDragListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3290
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setGlobalDragListener(Landroid/window/IGlobalDragListener;)V

    .line 3291
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3292
    goto/16 :goto_b86

    .line 3279
    .end local v0    # "_arg0":Landroid/window/IGlobalDragListener;
    :pswitch_58
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/window/IScreenRecordingCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/window/IScreenRecordingCallback;

    move-result-object v0

    .line 3280
    .local v0, "_arg0":Landroid/window/IScreenRecordingCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3281
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->unregisterScreenRecordingCallback(Landroid/window/IScreenRecordingCallback;)V

    .line 3282
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3283
    goto/16 :goto_b86

    .line 3269
    .end local v0    # "_arg0":Landroid/window/IScreenRecordingCallback;
    :pswitch_6b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/window/IScreenRecordingCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/window/IScreenRecordingCallback;

    move-result-object v0

    .line 3270
    .restart local v0    # "_arg0":Landroid/window/IScreenRecordingCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3271
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->registerScreenRecordingCallback(Landroid/window/IScreenRecordingCallback;)Z

    move-result v1

    .line 3272
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3273
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3274
    goto/16 :goto_b86

    .line 3258
    .end local v0    # "_arg0":Landroid/window/IScreenRecordingCallback;
    .end local v1    # "_result":Z
    :pswitch_82
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/window/ITrustedPresentationListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/window/ITrustedPresentationListener;

    move-result-object v0

    .line 3260
    .local v0, "_arg0":Landroid/window/ITrustedPresentationListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3261
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3262
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->unregisterTrustedPresentationListener(Landroid/window/ITrustedPresentationListener;I)V

    .line 3263
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3264
    goto/16 :goto_b86

    .line 3243
    .end local v0    # "_arg0":Landroid/window/ITrustedPresentationListener;
    .end local v1    # "_arg1":I
    :pswitch_99
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 3245
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/window/ITrustedPresentationListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/window/ITrustedPresentationListener;

    move-result-object v1

    .line 3247
    .local v1, "_arg1":Landroid/window/ITrustedPresentationListener;
    sget-object v2, Landroid/window/TrustedPresentationThresholds;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/window/TrustedPresentationThresholds;

    .line 3249
    .local v2, "_arg2":Landroid/window/TrustedPresentationThresholds;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 3250
    .local v3, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3251
    invoke-virtual {v6, v0, v1, v2, v3}, Landroid/view/IWindowManager$Stub;->registerTrustedPresentationListener(Landroid/os/IBinder;Landroid/window/ITrustedPresentationListener;Landroid/window/TrustedPresentationThresholds;I)V

    .line 3252
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3253
    goto/16 :goto_b86

    .line 3232
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":Landroid/window/ITrustedPresentationListener;
    .end local v2    # "_arg2":Landroid/window/TrustedPresentationThresholds;
    .end local v3    # "_arg3":I
    :pswitch_bc
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IDecorViewGestureListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IDecorViewGestureListener;

    move-result-object v0

    .line 3234
    .local v0, "_arg0":Landroid/view/IDecorViewGestureListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3235
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3236
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->unregisterDecorViewGestureListener(Landroid/view/IDecorViewGestureListener;I)V

    .line 3237
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3238
    goto/16 :goto_b86

    .line 3221
    .end local v0    # "_arg0":Landroid/view/IDecorViewGestureListener;
    .end local v1    # "_arg1":I
    :pswitch_d3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IDecorViewGestureListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IDecorViewGestureListener;

    move-result-object v0

    .line 3223
    .restart local v0    # "_arg0":Landroid/view/IDecorViewGestureListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 3224
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3225
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->registerDecorViewGestureListener(Landroid/view/IDecorViewGestureListener;I)V

    .line 3226
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3227
    goto/16 :goto_b86

    .line 3209
    .end local v0    # "_arg0":Landroid/view/IDecorViewGestureListener;
    .end local v1    # "_arg1":I
    :pswitch_ea
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 3211
    .local v0, "_arg0":I
    sget-object v1, Landroid/view/SurfaceControl;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/SurfaceControl;

    .line 3212
    .local v1, "_arg1":Landroid/view/SurfaceControl;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3213
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->replaceContentOnDisplay(ILandroid/view/SurfaceControl;)Z

    move-result v2

    .line 3214
    .local v2, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3215
    invoke-virtual {v9, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3216
    goto/16 :goto_b86

    .line 3199
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/view/SurfaceControl;
    .end local v2    # "_result":Z
    :pswitch_105
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 3200
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3201
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->notifyScreenshotListeners(I)Ljava/util/List;

    move-result-object v1

    .line 3202
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3203
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 3204
    goto/16 :goto_b86

    .line 3191
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/content/ComponentName;>;"
    :pswitch_118
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 3192
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3193
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->markSurfaceSyncGroupReady(Landroid/os/IBinder;)V

    .line 3194
    goto/16 :goto_b86

    .line 3174
    .end local v0    # "_arg0":Landroid/os/IBinder;
    :pswitch_124
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 3176
    .restart local v0    # "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 3178
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/window/ISurfaceSyncGroupCompletedListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/window/ISurfaceSyncGroupCompletedListener;

    move-result-object v2

    .line 3180
    .local v2, "_arg2":Landroid/window/ISurfaceSyncGroupCompletedListener;
    new-instance v3, Landroid/window/AddToSurfaceSyncGroupResult;

    invoke-direct {v3}, Landroid/window/AddToSurfaceSyncGroupResult;-><init>()V

    .line 3181
    .local v3, "_arg3":Landroid/window/AddToSurfaceSyncGroupResult;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3182
    invoke-virtual {v6, v0, v1, v2, v3}, Landroid/view/IWindowManager$Stub;->addToSurfaceSyncGroup(Landroid/os/IBinder;ZLandroid/window/ISurfaceSyncGroupCompletedListener;Landroid/window/AddToSurfaceSyncGroupResult;)Z

    move-result v4

    .line 3183
    .local v4, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3184
    invoke-virtual {v9, v4}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3185
    invoke-virtual {v9, v3, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3186
    goto/16 :goto_b86

    .line 3164
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":Z
    .end local v2    # "_arg2":Landroid/window/ISurfaceSyncGroupCompletedListener;
    .end local v3    # "_arg3":Landroid/window/AddToSurfaceSyncGroupResult;
    .end local v4    # "_result":Z
    :pswitch_14b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 3165
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3166
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->isGlobalKey(I)Z

    move-result v1

    .line 3167
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3168
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3169
    goto/16 :goto_b86

    .line 3152
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_15e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 3154
    .restart local v0    # "_arg0":I
    sget-object v1, Landroid/window/ScreenCapture$CaptureArgs;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/window/ScreenCapture$CaptureArgs;

    .line 3156
    .local v1, "_arg1":Landroid/window/ScreenCapture$CaptureArgs;
    sget-object v2, Landroid/window/ScreenCapture$ScreenCaptureListener;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v2}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/window/ScreenCapture$ScreenCaptureListener;

    .line 3157
    .local v2, "_arg2":Landroid/window/ScreenCapture$ScreenCaptureListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3158
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->captureDisplay(ILandroid/window/ScreenCapture$CaptureArgs;Landroid/window/ScreenCapture$ScreenCaptureListener;)V

    .line 3159
    goto/16 :goto_b86

    .line 3144
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/window/ScreenCapture$CaptureArgs;
    .end local v2    # "_arg2":Landroid/window/ScreenCapture$ScreenCaptureListener;
    :pswitch_17a
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->isLetterboxBackgroundMultiColored()Z

    move-result v0

    .line 3145
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3146
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3147
    goto/16 :goto_b86

    .line 3137
    .end local v0    # "_result":Z
    :pswitch_186
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->getLetterboxBackgroundColorInArgb()I

    move-result v0

    .line 3138
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3139
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3140
    goto/16 :goto_b86

    .line 3129
    .end local v0    # "_result":I
    :pswitch_192
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 3130
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3131
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setRecentsAppBehindSystemBars(Z)V

    .line 3132
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3133
    goto/16 :goto_b86

    .line 3119
    .end local v0    # "_arg0":Z
    :pswitch_1a1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 3120
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3121
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->snapshotTaskForRecents(I)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 3122
    .local v1, "_result":Landroid/graphics/Bitmap;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3123
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3124
    goto/16 :goto_b86

    .line 3110
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Landroid/graphics/Bitmap;
    :pswitch_1b4
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/window/ITaskFpsCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/window/ITaskFpsCallback;

    move-result-object v0

    .line 3111
    .local v0, "_arg0":Landroid/window/ITaskFpsCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3112
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->unregisterTaskFpsCallback(Landroid/window/ITaskFpsCallback;)V

    .line 3113
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3114
    goto/16 :goto_b86

    .line 3099
    .end local v0    # "_arg0":Landroid/window/ITaskFpsCallback;
    :pswitch_1c7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 3101
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/window/ITaskFpsCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/window/ITaskFpsCallback;

    move-result-object v1

    .line 3102
    .local v1, "_arg1":Landroid/window/ITaskFpsCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3103
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->registerTaskFpsCallback(ILandroid/window/ITaskFpsCallback;)V

    .line 3104
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3105
    goto/16 :goto_b86

    .line 3090
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/window/ITaskFpsCallback;
    :pswitch_1de
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 3091
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3092
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setTaskSnapshotEnabled(Z)V

    .line 3093
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3094
    goto/16 :goto_b86

    .line 3082
    .end local v0    # "_arg0":Z
    :pswitch_1ed
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->getImeDisplayId()I

    move-result v0

    .line 3083
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3084
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 3085
    goto/16 :goto_b86

    .line 3075
    .end local v0    # "_result":I
    :pswitch_1f9
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->isTaskSnapshotSupported()Z

    move-result v0

    .line 3076
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3077
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3078
    goto/16 :goto_b86

    .line 3067
    .end local v0    # "_result":Z
    :pswitch_205
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ICrossWindowBlurEnabledListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/ICrossWindowBlurEnabledListener;

    move-result-object v0

    .line 3068
    .local v0, "_arg0":Landroid/view/ICrossWindowBlurEnabledListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3069
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->unregisterCrossWindowBlurEnabledListener(Landroid/view/ICrossWindowBlurEnabledListener;)V

    .line 3070
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3071
    goto/16 :goto_b86

    .line 3057
    .end local v0    # "_arg0":Landroid/view/ICrossWindowBlurEnabledListener;
    :pswitch_218
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ICrossWindowBlurEnabledListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/ICrossWindowBlurEnabledListener;

    move-result-object v0

    .line 3058
    .restart local v0    # "_arg0":Landroid/view/ICrossWindowBlurEnabledListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3059
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->registerCrossWindowBlurEnabledListener(Landroid/view/ICrossWindowBlurEnabledListener;)Z

    move-result v1

    .line 3060
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3061
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 3062
    goto/16 :goto_b86

    .line 3048
    .end local v0    # "_arg0":Landroid/view/ICrossWindowBlurEnabledListener;
    .end local v1    # "_result":Z
    :pswitch_22f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 3049
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3050
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->detachWindowContext(Landroid/os/IBinder;)V

    .line 3051
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3052
    goto/16 :goto_b86

    .line 3034
    .end local v0    # "_arg0":Landroid/os/IBinder;
    :pswitch_23e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/IApplicationThread$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/IApplicationThread;

    move-result-object v0

    .line 3036
    .local v0, "_arg0":Landroid/app/IApplicationThread;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 3038
    .local v1, "_arg1":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 3039
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3040
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->attachWindowContextToDisplayContent(Landroid/app/IApplicationThread;Landroid/os/IBinder;I)Landroid/window/WindowContextInfo;

    move-result-object v3

    .line 3041
    .local v3, "_result":Landroid/window/WindowContextInfo;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3042
    invoke-virtual {v9, v3, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3043
    goto/16 :goto_b86

    .line 3020
    .end local v0    # "_arg0":Landroid/app/IApplicationThread;
    .end local v1    # "_arg1":Landroid/os/IBinder;
    .end local v2    # "_arg2":I
    .end local v3    # "_result":Landroid/window/WindowContextInfo;
    :pswitch_25d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/IApplicationThread$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/IApplicationThread;

    move-result-object v0

    .line 3022
    .restart local v0    # "_arg0":Landroid/app/IApplicationThread;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 3024
    .restart local v1    # "_arg1":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    .line 3025
    .local v2, "_arg2":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3026
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->attachWindowContextToWindowToken(Landroid/app/IApplicationThread;Landroid/os/IBinder;Landroid/os/IBinder;)Landroid/window/WindowContextInfo;

    move-result-object v3

    .line 3027
    .restart local v3    # "_result":Landroid/window/WindowContextInfo;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3028
    invoke-virtual {v9, v3, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3029
    goto/16 :goto_b86

    .line 3002
    .end local v0    # "_arg0":Landroid/app/IApplicationThread;
    .end local v1    # "_arg1":Landroid/os/IBinder;
    .end local v2    # "_arg2":Landroid/os/IBinder;
    .end local v3    # "_result":Landroid/window/WindowContextInfo;
    :pswitch_27c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/IApplicationThread$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/IApplicationThread;

    move-result-object v12

    .line 3004
    .local v12, "_arg0":Landroid/app/IApplicationThread;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v13

    .line 3006
    .local v13, "_arg1":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v14

    .line 3008
    .local v14, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 3010
    .local v15, "_arg3":I
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    move-object/from16 v16, v0

    check-cast v16, Landroid/os/Bundle;

    .line 3011
    .local v16, "_arg4":Landroid/os/Bundle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 3012
    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v13

    move v3, v14

    move v4, v15

    move-object/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Landroid/view/IWindowManager$Stub;->attachWindowContextToDisplayArea(Landroid/app/IApplicationThread;Landroid/os/IBinder;IILandroid/os/Bundle;)Landroid/window/WindowContextInfo;

    move-result-object v0

    .line 3013
    .local v0, "_result":Landroid/window/WindowContextInfo;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 3014
    invoke-virtual {v9, v0, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 3015
    goto/16 :goto_b86

    .line 2993
    .end local v0    # "_result":Landroid/window/WindowContextInfo;
    .end local v12    # "_arg0":Landroid/app/IApplicationThread;
    .end local v13    # "_arg1":Landroid/os/IBinder;
    .end local v14    # "_arg2":I
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":Landroid/os/Bundle;
    :pswitch_2b1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2994
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2995
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setDisplayHashThrottlingEnabled(Z)V

    .line 2996
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2997
    goto/16 :goto_b86

    .line 2983
    .end local v0    # "_arg0":Z
    :pswitch_2c0
    sget-object v0, Landroid/view/displayhash/DisplayHash;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/displayhash/DisplayHash;

    .line 2984
    .local v0, "_arg0":Landroid/view/displayhash/DisplayHash;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2985
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->verifyDisplayHash(Landroid/view/displayhash/DisplayHash;)Landroid/view/displayhash/VerifiedDisplayHash;

    move-result-object v1

    .line 2986
    .local v1, "_result":Landroid/view/displayhash/VerifiedDisplayHash;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2987
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2988
    goto/16 :goto_b86

    .line 2975
    .end local v0    # "_arg0":Landroid/view/displayhash/DisplayHash;
    .end local v1    # "_result":Landroid/view/displayhash/VerifiedDisplayHash;
    :pswitch_2d7
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->getSupportedDisplayHashAlgorithms()[Ljava/lang/String;

    move-result-object v0

    .line 2976
    .local v0, "_result":[Ljava/lang/String;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2977
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeStringArray([Ljava/lang/String;)V

    .line 2978
    goto/16 :goto_b86

    .line 2965
    .end local v0    # "_result":[Ljava/lang/String;
    :pswitch_2e3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 2967
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2968
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2969
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->holdLock(Landroid/os/IBinder;I)V

    .line 2970
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2971
    goto/16 :goto_b86

    .line 2950
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":I
    :pswitch_2f6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2952
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2954
    .local v1, "_arg1":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 2956
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/view/IScrollCaptureResponseListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IScrollCaptureResponseListener;

    move-result-object v3

    .line 2957
    .local v3, "_arg3":Landroid/view/IScrollCaptureResponseListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2958
    invoke-virtual {v6, v0, v1, v2, v3}, Landroid/view/IWindowManager$Stub;->requestScrollCapture(ILandroid/os/IBinder;ILandroid/view/IScrollCaptureResponseListener;)V

    .line 2959
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2960
    goto/16 :goto_b86

    .line 2941
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/os/IBinder;
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":Landroid/view/IScrollCaptureResponseListener;
    :pswitch_315
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2942
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2943
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setActiveTransactionTracing(Z)V

    .line 2944
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2945
    goto/16 :goto_b86

    .line 2932
    .end local v0    # "_arg0":Z
    :pswitch_324
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2933
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2934
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setLayerTracingFlags(I)V

    .line 2935
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2936
    goto/16 :goto_b86

    .line 2925
    .end local v0    # "_arg0":I
    :pswitch_333
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->showGlobalActions()V

    .line 2926
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2927
    goto/16 :goto_b86

    .line 2916
    :pswitch_33b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2917
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2918
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getPossibleDisplayInfo(I)Ljava/util/List;

    move-result-object v1

    .line 2919
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/view/DisplayInfo;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2920
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;I)V

    .line 2921
    goto/16 :goto_b86

    .line 2901
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/view/DisplayInfo;>;"
    :pswitch_34e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2903
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 2905
    .local v1, "_arg1":Landroid/os/IBinder;
    new-instance v2, Landroid/view/InsetsState;

    invoke-direct {v2}, Landroid/view/InsetsState;-><init>()V

    .line 2906
    .local v2, "_arg2":Landroid/view/InsetsState;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2907
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->getWindowInsets(ILandroid/os/IBinder;Landroid/view/InsetsState;)Z

    move-result v3

    .line 2908
    .local v3, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2909
    invoke-virtual {v9, v3}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2910
    invoke-virtual {v9, v2, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2911
    goto/16 :goto_b86

    .line 2890
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/os/IBinder;
    .end local v2    # "_arg2":Landroid/view/InsetsState;
    .end local v3    # "_result":Z
    :pswitch_36d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2892
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2893
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2894
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->updateDisplayWindowRequestedVisibleTypes(II)V

    .line 2895
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2896
    goto/16 :goto_b86

    .line 2879
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_380
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2881
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/view/IDisplayWindowInsetsController$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IDisplayWindowInsetsController;

    move-result-object v1

    .line 2882
    .local v1, "_arg1":Landroid/view/IDisplayWindowInsetsController;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2883
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setDisplayWindowInsetsController(ILandroid/view/IDisplayWindowInsetsController;)V

    .line 2884
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2885
    goto/16 :goto_b86

    .line 2866
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/view/IDisplayWindowInsetsController;
    :pswitch_397
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2868
    .restart local v0    # "_arg0":I
    new-instance v1, Landroid/view/SurfaceControl;

    invoke-direct {v1}, Landroid/view/SurfaceControl;-><init>()V

    .line 2869
    .local v1, "_arg1":Landroid/view/SurfaceControl;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2870
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->mirrorDisplay(ILandroid/view/SurfaceControl;)Z

    move-result v2

    .line 2871
    .local v2, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2872
    invoke-virtual {v9, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2873
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2874
    goto/16 :goto_b86

    .line 2857
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/view/SurfaceControl;
    .end local v2    # "_result":Z
    :pswitch_3b2
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2858
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2859
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setLayerTracing(Z)V

    .line 2860
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2861
    goto/16 :goto_b86

    .line 2849
    .end local v0    # "_arg0":Z
    :pswitch_3c1
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->isLayerTracing()Z

    move-result v0

    .line 2850
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2851
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2852
    goto/16 :goto_b86

    .line 2841
    .end local v0    # "_result":Z
    :pswitch_3cd
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2842
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2843
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->syncInputTransactions(Z)V

    .line 2844
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2845
    goto/16 :goto_b86

    .line 2830
    .end local v0    # "_arg0":Z
    :pswitch_3dc
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2832
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2833
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2834
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setDisplayImePolicy(II)V

    .line 2835
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2836
    goto/16 :goto_b86

    .line 2820
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_3ef
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2821
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2822
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getDisplayImePolicy(I)I

    move-result v1

    .line 2823
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2824
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2825
    goto/16 :goto_b86

    .line 2809
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_402
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2811
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 2812
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2813
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setShouldShowSystemDecors(IZ)V

    .line 2814
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2815
    goto/16 :goto_b86

    .line 2799
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    :pswitch_415
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2800
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2801
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->shouldShowSystemDecors(I)Z

    move-result v1

    .line 2802
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2803
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2804
    goto/16 :goto_b86

    .line 2788
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_428
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2790
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 2791
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2792
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setShouldShowWithInsecureKeyguard(IZ)V

    .line 2793
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2794
    goto/16 :goto_b86

    .line 2778
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    :pswitch_43b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2779
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2780
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->shouldShowWithInsecureKeyguard(I)Z

    move-result v1

    .line 2781
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2782
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2783
    goto/16 :goto_b86

    .line 2767
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_44e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2769
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2770
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2771
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setRemoveContentMode(II)V

    .line 2772
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2773
    goto/16 :goto_b86

    .line 2757
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_461
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2758
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2759
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getRemoveContentMode(I)I

    move-result v1

    .line 2760
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2761
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2762
    goto/16 :goto_b86

    .line 2746
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_474
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2748
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2749
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2750
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setWindowingMode(II)V

    .line 2751
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2752
    goto/16 :goto_b86

    .line 2736
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_487
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2737
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2738
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getWindowingMode(I)I

    move-result v1

    .line 2739
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2740
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2741
    goto/16 :goto_b86

    .line 2728
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_49a
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->isTransitionTraceEnabled()Z

    move-result v0

    .line 2729
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2730
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2731
    goto/16 :goto_b86

    .line 2722
    .end local v0    # "_result":Z
    :pswitch_4a6
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->stopTransitionTrace()V

    .line 2723
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2724
    goto/16 :goto_b86

    .line 2716
    :pswitch_4ae
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->startTransitionTrace()V

    .line 2717
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2718
    goto/16 :goto_b86

    .line 2709
    :pswitch_4b6
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->isWindowTraceEnabled()Z

    move-result v0

    .line 2710
    .restart local v0    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2711
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2712
    goto/16 :goto_b86

    .line 2703
    .end local v0    # "_result":Z
    :pswitch_4c2
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->saveWindowTraceToFile()V

    .line 2704
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2705
    goto/16 :goto_b86

    .line 2697
    :pswitch_4ca
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->stopWindowTrace()V

    .line 2698
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2699
    goto/16 :goto_b86

    .line 2691
    :pswitch_4d2
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->startWindowTrace()V

    .line 2692
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2693
    goto/16 :goto_b86

    .line 2683
    :pswitch_4da
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IDisplayWindowListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IDisplayWindowListener;

    move-result-object v0

    .line 2684
    .local v0, "_arg0":Landroid/view/IDisplayWindowListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2685
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->unregisterDisplayWindowListener(Landroid/view/IDisplayWindowListener;)V

    .line 2686
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2687
    goto/16 :goto_b86

    .line 2673
    .end local v0    # "_arg0":Landroid/view/IDisplayWindowListener;
    :pswitch_4ed
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IDisplayWindowListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IDisplayWindowListener;

    move-result-object v0

    .line 2674
    .restart local v0    # "_arg0":Landroid/view/IDisplayWindowListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2675
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->registerDisplayWindowListener(Landroid/view/IDisplayWindowListener;)[I

    move-result-object v1

    .line 2676
    .local v1, "_result":[I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2677
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 2678
    goto/16 :goto_b86

    .line 2664
    .end local v0    # "_arg0":Landroid/view/IDisplayWindowListener;
    .end local v1    # "_result":[I
    :pswitch_504
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IDisplayFoldListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IDisplayFoldListener;

    move-result-object v0

    .line 2665
    .local v0, "_arg0":Landroid/view/IDisplayFoldListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2666
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->unregisterDisplayFoldListener(Landroid/view/IDisplayFoldListener;)V

    .line 2667
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2668
    goto/16 :goto_b86

    .line 2655
    .end local v0    # "_arg0":Landroid/view/IDisplayFoldListener;
    :pswitch_517
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IDisplayFoldListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IDisplayFoldListener;

    move-result-object v0

    .line 2656
    .restart local v0    # "_arg0":Landroid/view/IDisplayFoldListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2657
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->registerDisplayFoldListener(Landroid/view/IDisplayFoldListener;)V

    .line 2658
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2659
    goto/16 :goto_b86

    .line 2647
    .end local v0    # "_arg0":Landroid/view/IDisplayFoldListener;
    :pswitch_52a
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->getCurrentImeTouchRegion()Landroid/graphics/Region;

    move-result-object v0

    .line 2648
    .local v0, "_result":Landroid/graphics/Region;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2649
    invoke-virtual {v9, v0, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2650
    goto/16 :goto_b86

    .line 2636
    .end local v0    # "_result":Landroid/graphics/Region;
    :pswitch_536
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 2638
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2639
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2640
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->destroyInputConsumer(Landroid/os/IBinder;I)Z

    move-result v2

    .line 2641
    .restart local v2    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2642
    invoke-virtual {v9, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2643
    goto/16 :goto_b86

    .line 2620
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Z
    :pswitch_54d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 2622
    .restart local v0    # "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2624
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 2626
    .local v2, "_arg2":I
    new-instance v3, Landroid/view/InputChannel;

    invoke-direct {v3}, Landroid/view/InputChannel;-><init>()V

    .line 2627
    .local v3, "_arg3":Landroid/view/InputChannel;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2628
    invoke-virtual {v6, v0, v1, v2, v3}, Landroid/view/IWindowManager$Stub;->createInputConsumer(Landroid/os/IBinder;Ljava/lang/String;ILandroid/view/InputChannel;)V

    .line 2629
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2630
    invoke-virtual {v9, v3, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2631
    goto/16 :goto_b86

    .line 2609
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":Landroid/view/InputChannel;
    :pswitch_56c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    .line 2611
    .local v0, "_arg0":J
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/policy/IShortcutService$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/policy/IShortcutService;

    move-result-object v2

    .line 2612
    .local v2, "_arg1":Lcom/android/internal/policy/IShortcutService;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2613
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->registerShortcutKey(JLcom/android/internal/policy/IShortcutService;)V

    .line 2614
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2615
    goto/16 :goto_b86

    .line 2597
    .end local v0    # "_arg0":J
    .end local v2    # "_arg1":Lcom/android/internal/policy/IShortcutService;
    :pswitch_583
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2599
    .local v0, "_arg0":I
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 2600
    .local v1, "_arg1":Landroid/graphics/Rect;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2601
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->getStableInsets(ILandroid/graphics/Rect;)V

    .line 2602
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2603
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2604
    goto/16 :goto_b86

    .line 2586
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/graphics/Rect;
    :pswitch_59a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/os/IResultReceiver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/os/IResultReceiver;

    move-result-object v0

    .line 2588
    .local v0, "_arg0":Lcom/android/internal/os/IResultReceiver;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2589
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2590
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->requestImeKeyboardShortcuts(Lcom/android/internal/os/IResultReceiver;I)V

    .line 2591
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2592
    goto/16 :goto_b86

    .line 2575
    .end local v0    # "_arg0":Lcom/android/internal/os/IResultReceiver;
    .end local v1    # "_arg1":I
    :pswitch_5b1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/os/IResultReceiver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/os/IResultReceiver;

    move-result-object v0

    .line 2577
    .restart local v0    # "_arg0":Lcom/android/internal/os/IResultReceiver;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2578
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2579
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->requestAppKeyboardShortcuts(Lcom/android/internal/os/IResultReceiver;I)V

    .line 2580
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2581
    goto/16 :goto_b86

    .line 2564
    .end local v0    # "_arg0":Lcom/android/internal/os/IResultReceiver;
    .end local v1    # "_arg1":I
    :pswitch_5c8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2566
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/view/IPinnedTaskListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IPinnedTaskListener;

    move-result-object v1

    .line 2567
    .local v1, "_arg1":Landroid/view/IPinnedTaskListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2568
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->registerPinnedTaskListener(ILandroid/view/IPinnedTaskListener;)V

    .line 2569
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2570
    goto/16 :goto_b86

    .line 2556
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/view/IPinnedTaskListener;
    :pswitch_5df
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->getDockedStackSide()I

    move-result v0

    .line 2557
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2558
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2559
    goto/16 :goto_b86

    .line 2547
    .end local v0    # "_result":I
    :pswitch_5eb
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 2548
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2549
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getWindowContentFrameStats(Landroid/os/IBinder;)Landroid/view/WindowContentFrameStats;

    move-result-object v1

    .line 2550
    .local v1, "_result":Landroid/view/WindowContentFrameStats;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2551
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2552
    goto/16 :goto_b86

    .line 2537
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_result":Landroid/view/WindowContentFrameStats;
    :pswitch_5fe
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 2538
    .restart local v0    # "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2539
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->clearWindowContentFrameStats(Landroid/os/IBinder;)Z

    move-result v1

    .line 2540
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2541
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2542
    goto/16 :goto_b86

    .line 2529
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_result":Z
    :pswitch_611
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->isSafeModeEnabled()Z

    move-result v0

    .line 2530
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2531
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2532
    goto/16 :goto_b86

    .line 2521
    .end local v0    # "_result":Z
    :pswitch_61d
    sget-object v0, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    .line 2522
    .local v0, "_arg0":Landroid/os/Bundle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2523
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->lockNow(Landroid/os/Bundle;)V

    .line 2524
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2525
    goto/16 :goto_b86

    .line 2511
    .end local v0    # "_arg0":Landroid/os/Bundle;
    :pswitch_630
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2512
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2513
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->hasNavigationBar(I)Z

    move-result v1

    .line 2514
    .restart local v1    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2515
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2516
    goto/16 :goto_b86

    .line 2502
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_643
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2503
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2504
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setNavBarVirtualKeyHapticFeedbackEnabled(Z)V

    .line 2505
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2506
    goto/16 :goto_b86

    .line 2492
    .end local v0    # "_arg0":Z
    :pswitch_652
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2494
    .local v0, "_arg0":I
    sget-object v1, Landroid/graphics/Rect;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v1}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/graphics/Rect;

    .line 2495
    .local v1, "_arg1":[Landroid/graphics/Rect;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2496
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->updateStaticPrivacyIndicatorBounds(I[Landroid/graphics/Rect;)V

    .line 2497
    goto/16 :goto_b86

    .line 2484
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[Landroid/graphics/Rect;
    :pswitch_666
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2485
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2486
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setRecentsVisibility(Z)V

    .line 2487
    goto/16 :goto_b86

    .line 2476
    .end local v0    # "_arg0":Z
    :pswitch_672
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2477
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2478
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->hideTransientBars(I)V

    .line 2479
    goto/16 :goto_b86

    .line 2466
    .end local v0    # "_arg0":I
    :pswitch_67e
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/app/IAssistDataReceiver$Stub;->asInterface(Landroid/os/IBinder;)Landroid/app/IAssistDataReceiver;

    move-result-object v0

    .line 2467
    .local v0, "_arg0":Landroid/app/IAssistDataReceiver;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2468
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->requestAssistScreenshot(Landroid/app/IAssistDataReceiver;)Z

    move-result v1

    .line 2469
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2470
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2471
    goto/16 :goto_b86

    .line 2455
    .end local v0    # "_arg0":Landroid/app/IAssistDataReceiver;
    .end local v1    # "_result":Z
    :pswitch_695
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ISystemGestureExclusionListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/ISystemGestureExclusionListener;

    move-result-object v0

    .line 2457
    .local v0, "_arg0":Landroid/view/ISystemGestureExclusionListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2458
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2459
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->unregisterSystemGestureExclusionListener(Landroid/view/ISystemGestureExclusionListener;I)V

    .line 2460
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2461
    goto/16 :goto_b86

    .line 2444
    .end local v0    # "_arg0":Landroid/view/ISystemGestureExclusionListener;
    .end local v1    # "_arg1":I
    :pswitch_6ac
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ISystemGestureExclusionListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/ISystemGestureExclusionListener;

    move-result-object v0

    .line 2446
    .restart local v0    # "_arg0":Landroid/view/ISystemGestureExclusionListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2447
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2448
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->registerSystemGestureExclusionListener(Landroid/view/ISystemGestureExclusionListener;I)V

    .line 2449
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2450
    goto/16 :goto_b86

    .line 2433
    .end local v0    # "_arg0":Landroid/view/ISystemGestureExclusionListener;
    .end local v1    # "_arg1":I
    :pswitch_6c3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IWallpaperVisibilityListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IWallpaperVisibilityListener;

    move-result-object v0

    .line 2435
    .local v0, "_arg0":Landroid/view/IWallpaperVisibilityListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2436
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2437
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->unregisterWallpaperVisibilityListener(Landroid/view/IWallpaperVisibilityListener;I)V

    .line 2438
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2439
    goto/16 :goto_b86

    .line 2421
    .end local v0    # "_arg0":Landroid/view/IWallpaperVisibilityListener;
    .end local v1    # "_arg1":I
    :pswitch_6da
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IWallpaperVisibilityListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IWallpaperVisibilityListener;

    move-result-object v0

    .line 2423
    .restart local v0    # "_arg0":Landroid/view/IWallpaperVisibilityListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2424
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2425
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->registerWallpaperVisibilityListener(Landroid/view/IWallpaperVisibilityListener;I)Z

    move-result v2

    .line 2426
    .local v2, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2427
    invoke-virtual {v9, v2}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2428
    goto/16 :goto_b86

    .line 2411
    .end local v0    # "_arg0":Landroid/view/IWallpaperVisibilityListener;
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Z
    :pswitch_6f5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2412
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2413
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->mirrorWallpaperSurface(I)Landroid/view/SurfaceControl;

    move-result-object v1

    .line 2414
    .local v1, "_result":Landroid/view/SurfaceControl;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2415
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2416
    goto/16 :goto_b86

    .line 2403
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Landroid/view/SurfaceControl;
    :pswitch_708
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->screenshotWallpaper()Landroid/graphics/Bitmap;

    move-result-object v0

    .line 2404
    .local v0, "_result":Landroid/graphics/Bitmap;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2405
    invoke-virtual {v9, v0, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 2406
    goto/16 :goto_b86

    .line 2393
    .end local v0    # "_result":Landroid/graphics/Bitmap;
    :pswitch_714
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2395
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v1

    .line 2396
    .local v1, "_arg1":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2397
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setIgnoreOrientationRequest(IZ)V

    .line 2398
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2399
    goto/16 :goto_b86

    .line 2382
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Z
    :pswitch_727
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2384
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2385
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2386
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setFixedToUserRotation(II)V

    .line 2387
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2388
    goto/16 :goto_b86

    .line 2372
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_73a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2373
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2374
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->isDisplayRotationFrozen(I)Z

    move-result v1

    .line 2375
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2376
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2377
    goto/16 :goto_b86

    .line 2361
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_74d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2363
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2364
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2365
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->thawDisplayRotation(ILjava/lang/String;)V

    .line 2366
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2367
    goto/16 :goto_b86

    .line 2348
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    :pswitch_760
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2350
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2352
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 2353
    .local v2, "_arg2":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2354
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->freezeDisplayRotation(IILjava/lang/String;)V

    .line 2355
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2356
    goto/16 :goto_b86

    .line 2340
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Ljava/lang/String;
    :pswitch_777
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->isRotationFrozen()Z

    move-result v0

    .line 2341
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2342
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2343
    goto/16 :goto_b86

    .line 2332
    .end local v0    # "_result":Z
    :pswitch_783
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 2333
    .local v0, "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2334
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->thawRotation(Ljava/lang/String;)V

    .line 2335
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2336
    goto/16 :goto_b86

    .line 2321
    .end local v0    # "_arg0":Ljava/lang/String;
    :pswitch_792
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2323
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2324
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2325
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->freezeRotation(ILjava/lang/String;)V

    .line 2326
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2327
    goto/16 :goto_b86

    .line 2311
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Ljava/lang/String;
    :pswitch_7a5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2312
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2313
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getPreferredOptionsPanelGravity(I)I

    move-result v1

    .line 2314
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2315
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2316
    goto/16 :goto_b86

    .line 2299
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_7b8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 2301
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/view/IRotationWatcher$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IRotationWatcher;

    move-result-object v1

    .line 2302
    .local v1, "_arg1":Landroid/view/IRotationWatcher;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2303
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->registerProposedRotationListener(Landroid/os/IBinder;Landroid/view/IRotationWatcher;)I

    move-result v2

    .line 2304
    .local v2, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2305
    invoke-virtual {v9, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2306
    goto/16 :goto_b86

    .line 2290
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":Landroid/view/IRotationWatcher;
    .end local v2    # "_result":I
    :pswitch_7d3
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IRotationWatcher$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IRotationWatcher;

    move-result-object v0

    .line 2291
    .local v0, "_arg0":Landroid/view/IRotationWatcher;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2292
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->removeRotationWatcher(Landroid/view/IRotationWatcher;)V

    .line 2293
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2294
    goto/16 :goto_b86

    .line 2278
    .end local v0    # "_arg0":Landroid/view/IRotationWatcher;
    :pswitch_7e6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IRotationWatcher$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IRotationWatcher;

    move-result-object v0

    .line 2280
    .restart local v0    # "_arg0":Landroid/view/IRotationWatcher;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2281
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2282
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->watchRotation(Landroid/view/IRotationWatcher;I)I

    move-result v2

    .line 2283
    .restart local v2    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2284
    invoke-virtual {v9, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 2285
    goto/16 :goto_b86

    .line 2268
    .end local v0    # "_arg0":Landroid/view/IRotationWatcher;
    .end local v1    # "_arg1":I
    .end local v2    # "_result":I
    :pswitch_801
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2269
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2270
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getDisplayUserRotation(I)I

    move-result v1

    .line 2271
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2272
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 2273
    goto/16 :goto_b86

    .line 2260
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_814
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->getDefaultDisplayRotation()I

    move-result v0

    .line 2261
    .local v0, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2262
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 2263
    goto/16 :goto_b86

    .line 2254
    .end local v0    # "_result":I
    :pswitch_820
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->refreshScreenCaptureDisabled()V

    .line 2255
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2256
    goto/16 :goto_b86

    .line 2246
    :pswitch_828
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 2247
    .local v0, "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2248
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setStrictModeVisualIndicatorPreference(Ljava/lang/String;)V

    .line 2249
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2250
    goto/16 :goto_b86

    .line 2237
    .end local v0    # "_arg0":Ljava/lang/String;
    :pswitch_837
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2238
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2239
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->showStrictModeViolation(Z)V

    .line 2240
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2241
    goto/16 :goto_b86

    .line 2227
    .end local v0    # "_arg0":Z
    :pswitch_846
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2228
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2229
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->isInTouchMode(I)Z

    move-result v1

    .line 2230
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2231
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2232
    goto/16 :goto_b86

    .line 2218
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_859
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2219
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2220
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setInTouchModeOnAllDisplays(Z)V

    .line 2221
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2222
    goto/16 :goto_b86

    .line 2207
    .end local v0    # "_arg0":Z
    :pswitch_868
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2209
    .restart local v0    # "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2210
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2211
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setInTouchMode(ZI)V

    .line 2212
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2213
    goto/16 :goto_b86

    .line 2199
    .end local v0    # "_arg0":Z
    .end local v1    # "_arg1":I
    :pswitch_87b
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->getCurrentAnimatorScale()F

    move-result v0

    .line 2200
    .local v0, "_result":F
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2201
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeFloat(F)V

    .line 2202
    goto/16 :goto_b86

    .line 2191
    .end local v0    # "_result":F
    :pswitch_887
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createFloatArray()[F

    move-result-object v0

    .line 2192
    .local v0, "_arg0":[F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2193
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setAnimationScales([F)V

    .line 2194
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2195
    goto/16 :goto_b86

    .line 2180
    .end local v0    # "_arg0":[F
    :pswitch_896
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2182
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readFloat()F

    move-result v1

    .line 2183
    .local v1, "_arg1":F
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2184
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setAnimationScale(IF)V

    .line 2185
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2186
    goto/16 :goto_b86

    .line 2172
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":F
    :pswitch_8a9
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->getAnimationScales()[F

    move-result-object v0

    .line 2173
    .local v0, "_result":[F
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2174
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 2175
    goto/16 :goto_b86

    .line 2163
    .end local v0    # "_result":[F
    :pswitch_8b5
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2164
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2165
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getAnimationScale(I)F

    move-result v1

    .line 2166
    .local v1, "_result":F
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2167
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeFloat(F)V

    .line 2168
    goto/16 :goto_b86

    .line 2154
    .end local v0    # "_arg0":I
    .end local v1    # "_result":F
    :pswitch_8c8
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 2155
    .local v0, "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2156
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->closeSystemDialogs(Ljava/lang/String;)V

    .line 2157
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2158
    goto/16 :goto_b86

    .line 2145
    .end local v0    # "_arg0":Ljava/lang/String;
    :pswitch_8d7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 2146
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2147
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setSwitchingUser(Z)V

    .line 2148
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2149
    goto/16 :goto_b86

    .line 2136
    .end local v0    # "_arg0":Z
    :pswitch_8e6
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/policy/IKeyguardLockedStateListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/policy/IKeyguardLockedStateListener;

    move-result-object v0

    .line 2137
    .local v0, "_arg0":Lcom/android/internal/policy/IKeyguardLockedStateListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2138
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->removeKeyguardLockedStateListener(Lcom/android/internal/policy/IKeyguardLockedStateListener;)V

    .line 2139
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2140
    goto/16 :goto_b86

    .line 2127
    .end local v0    # "_arg0":Lcom/android/internal/policy/IKeyguardLockedStateListener;
    :pswitch_8f9
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/policy/IKeyguardLockedStateListener$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/policy/IKeyguardLockedStateListener;

    move-result-object v0

    .line 2128
    .restart local v0    # "_arg0":Lcom/android/internal/policy/IKeyguardLockedStateListener;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2129
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->addKeyguardLockedStateListener(Lcom/android/internal/policy/IKeyguardLockedStateListener;)V

    .line 2130
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2131
    goto/16 :goto_b86

    .line 2116
    .end local v0    # "_arg0":Lcom/android/internal/policy/IKeyguardLockedStateListener;
    :pswitch_90c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/policy/IKeyguardDismissCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/policy/IKeyguardDismissCallback;

    move-result-object v0

    .line 2118
    .local v0, "_arg0":Lcom/android/internal/policy/IKeyguardDismissCallback;
    sget-object v1, Landroid/text/TextUtils;->CHAR_SEQUENCE_CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v1}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    .line 2119
    .local v1, "_arg1":Ljava/lang/CharSequence;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2120
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->dismissKeyguard(Lcom/android/internal/policy/IKeyguardDismissCallback;Ljava/lang/CharSequence;)V

    .line 2121
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2122
    goto/16 :goto_b86

    .line 2106
    .end local v0    # "_arg0":Lcom/android/internal/policy/IKeyguardDismissCallback;
    .end local v1    # "_arg1":Ljava/lang/CharSequence;
    :pswitch_927
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2107
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2108
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->isKeyguardSecure(I)Z

    move-result v1

    .line 2109
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2110
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2111
    goto/16 :goto_b86

    .line 2098
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_93a
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->isKeyguardLocked()Z

    move-result v0

    .line 2099
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2100
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 2101
    goto/16 :goto_b86

    .line 2090
    .end local v0    # "_result":Z
    :pswitch_946
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IOnKeyguardExitResult$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IOnKeyguardExitResult;

    move-result-object v0

    .line 2091
    .local v0, "_arg0":Landroid/view/IOnKeyguardExitResult;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2092
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->exitKeyguardSecurely(Landroid/view/IOnKeyguardExitResult;)V

    .line 2093
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2094
    goto/16 :goto_b86

    .line 2079
    .end local v0    # "_arg0":Landroid/view/IOnKeyguardExitResult;
    :pswitch_959
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 2081
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2082
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2083
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->reenableKeyguard(Landroid/os/IBinder;I)V

    .line 2084
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2085
    goto/16 :goto_b86

    .line 2066
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":I
    :pswitch_96c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 2068
    .restart local v0    # "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 2070
    .local v1, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 2071
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2072
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->disableKeyguard(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 2073
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2074
    goto/16 :goto_b86

    .line 2059
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":Ljava/lang/String;
    .end local v2    # "_arg2":I
    :pswitch_983
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->stopFreezingScreen()V

    .line 2060
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2061
    goto/16 :goto_b86

    .line 2049
    :pswitch_98b
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2051
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2052
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2053
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->startFreezingScreen(II)V

    .line 2054
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2055
    goto/16 :goto_b86

    .line 2042
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_99e
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->endProlongedAnimations()V

    .line 2043
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2044
    goto/16 :goto_b86

    .line 2032
    :pswitch_9a6
    sget-object v0, Landroid/view/RemoteAnimationAdapter;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v0}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/RemoteAnimationAdapter;

    .line 2034
    .local v0, "_arg0":Landroid/view/RemoteAnimationAdapter;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2035
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2036
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->overridePendingAppTransitionRemote(Landroid/view/RemoteAnimationAdapter;I)V

    .line 2037
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2038
    goto/16 :goto_b86

    .line 2017
    .end local v0    # "_arg0":Landroid/view/RemoteAnimationAdapter;
    .end local v1    # "_arg1":I
    :pswitch_9bd
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IAppTransitionAnimationSpecsFuture$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IAppTransitionAnimationSpecsFuture;

    move-result-object v0

    .line 2019
    .local v0, "_arg0":Landroid/view/IAppTransitionAnimationSpecsFuture;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/os/IRemoteCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IRemoteCallback;

    move-result-object v1

    .line 2021
    .local v1, "_arg1":Landroid/os/IRemoteCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v2

    .line 2023
    .local v2, "_arg2":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 2024
    .local v3, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2025
    invoke-virtual {v6, v0, v1, v2, v3}, Landroid/view/IWindowManager$Stub;->overridePendingAppTransitionMultiThumbFuture(Landroid/view/IAppTransitionAnimationSpecsFuture;Landroid/os/IRemoteCallback;ZI)V

    .line 2026
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2027
    goto/16 :goto_b86

    .line 2004
    .end local v0    # "_arg0":Landroid/view/IAppTransitionAnimationSpecsFuture;
    .end local v1    # "_arg1":Landroid/os/IRemoteCallback;
    .end local v2    # "_arg2":Z
    .end local v3    # "_arg3":I
    :pswitch_9e0
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 2006
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 2008
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/view/IWindow$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IWindow;

    move-result-object v2

    .line 2009
    .local v2, "_arg2":Landroid/view/IWindow;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 2010
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->setShellRootAccessibilityWindow(IILandroid/view/IWindow;)V

    .line 2011
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 2012
    goto/16 :goto_b86

    .line 1990
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Landroid/view/IWindow;
    :pswitch_9fb
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1992
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/view/IWindow$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IWindow;

    move-result-object v1

    .line 1994
    .local v1, "_arg1":Landroid/view/IWindow;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1995
    .local v2, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1996
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->addShellRoot(ILandroid/view/IWindow;I)Landroid/view/SurfaceControl;

    move-result-object v3

    .line 1997
    .local v3, "_result":Landroid/view/SurfaceControl;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1998
    invoke-virtual {v9, v3, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1999
    goto/16 :goto_b86

    .line 1981
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/view/IWindow;
    .end local v2    # "_arg2":I
    .end local v3    # "_result":Landroid/view/SurfaceControl;
    :pswitch_a1a
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IDisplayChangeWindowController$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IDisplayChangeWindowController;

    move-result-object v0

    .line 1982
    .local v0, "_arg0":Landroid/view/IDisplayChangeWindowController;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1983
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setDisplayChangeWindowController(Landroid/view/IDisplayChangeWindowController;)V

    .line 1984
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1985
    goto/16 :goto_b86

    .line 1970
    .end local v0    # "_arg0":Landroid/view/IDisplayChangeWindowController;
    :pswitch_a2d
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 1972
    .local v0, "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1973
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1974
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->removeWindowToken(Landroid/os/IBinder;I)V

    .line 1975
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1976
    goto/16 :goto_b86

    .line 1955
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":I
    :pswitch_a40
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 1957
    .restart local v0    # "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1959
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1961
    .restart local v2    # "_arg2":I
    sget-object v3, Landroid/os/Bundle;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {v8, v3}, Landroid/os/Parcel;->readTypedObject(Landroid/os/Parcelable$Creator;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    .line 1962
    .local v3, "_arg3":Landroid/os/Bundle;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1963
    invoke-virtual {v6, v0, v1, v2, v3}, Landroid/view/IWindowManager$Stub;->addWindowToken(Landroid/os/IBinder;IILandroid/os/Bundle;)V

    .line 1964
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1965
    goto/16 :goto_b86

    .line 1945
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    .end local v3    # "_arg3":Landroid/os/Bundle;
    :pswitch_a5f
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    .line 1946
    .restart local v0    # "_arg0":Landroid/os/IBinder;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1947
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->isWindowToken(Landroid/os/IBinder;)Z

    move-result v1

    .line 1948
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1949
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1950
    goto/16 :goto_b86

    .line 1936
    .end local v0    # "_arg0":Landroid/os/IBinder;
    .end local v1    # "_result":Z
    :pswitch_a72
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readBoolean()Z

    move-result v0

    .line 1937
    .local v0, "_arg0":Z
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1938
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->setEventDispatching(Z)V

    .line 1939
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1940
    goto/16 :goto_b86

    .line 1925
    .end local v0    # "_arg0":Z
    :pswitch_a81
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1927
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1928
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1929
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->setForcedDisplayScalingMode(II)V

    .line 1930
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1931
    goto/16 :goto_b86

    .line 1914
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_a94
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1916
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1917
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1918
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->clearForcedDisplayDensityForUser(II)V

    .line 1919
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1920
    goto/16 :goto_b86

    .line 1901
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    :pswitch_aa7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1903
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1905
    .restart local v1    # "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1906
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1907
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->setForcedDisplayDensityForUser(III)V

    .line 1908
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1909
    goto/16 :goto_b86

    .line 1891
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_abe
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    .line 1892
    .local v0, "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1893
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getDisplayIdByUniqueId(Ljava/lang/String;)I

    move-result v1

    .line 1894
    .local v1, "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1895
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1896
    goto/16 :goto_b86

    .line 1881
    .end local v0    # "_arg0":Ljava/lang/String;
    .end local v1    # "_result":I
    :pswitch_ad1
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1882
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1883
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getBaseDisplayDensity(I)I

    move-result v1

    .line 1884
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1885
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1886
    goto/16 :goto_b86

    .line 1871
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_ae4
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1872
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1873
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->getInitialDisplayDensity(I)I

    move-result v1

    .line 1874
    .restart local v1    # "_result":I
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1875
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 1876
    goto/16 :goto_b86

    .line 1862
    .end local v0    # "_arg0":I
    .end local v1    # "_result":I
    :pswitch_af7
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1863
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1864
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->clearForcedDisplaySize(I)V

    .line 1865
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1866
    goto/16 :goto_b86

    .line 1849
    .end local v0    # "_arg0":I
    :pswitch_b06
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1851
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 1853
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 1854
    .restart local v2    # "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1855
    invoke-virtual {v6, v0, v1, v2}, Landroid/view/IWindowManager$Stub;->setForcedDisplaySize(III)V

    .line 1856
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1857
    goto :goto_b86

    .line 1837
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":I
    :pswitch_b1c
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1839
    .restart local v0    # "_arg0":I
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 1840
    .local v1, "_arg1":Landroid/graphics/Point;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1841
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->getBaseDisplaySize(ILandroid/graphics/Point;)V

    .line 1842
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1843
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1844
    goto :goto_b86

    .line 1825
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/graphics/Point;
    :pswitch_b32
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1827
    .restart local v0    # "_arg0":I
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 1828
    .restart local v1    # "_arg1":Landroid/graphics/Point;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1829
    invoke-virtual {v6, v0, v1}, Landroid/view/IWindowManager$Stub;->getInitialDisplaySize(ILandroid/graphics/Point;)V

    .line 1830
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1831
    invoke-virtual {v9, v1, v11}, Landroid/os/Parcel;->writeTypedObject(Landroid/os/Parcelable;I)V

    .line 1832
    goto :goto_b86

    .line 1815
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Landroid/graphics/Point;
    :pswitch_b48
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/view/IWindowSessionCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/view/IWindowSessionCallback;

    move-result-object v0

    .line 1816
    .local v0, "_arg0":Landroid/view/IWindowSessionCallback;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1817
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->openSession(Landroid/view/IWindowSessionCallback;)Landroid/view/IWindowSession;

    move-result-object v1

    .line 1818
    .local v1, "_result":Landroid/view/IWindowSession;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1819
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeStrongInterface(Landroid/os/IInterface;)V

    .line 1820
    goto :goto_b86

    .line 1807
    .end local v0    # "_arg0":Landroid/view/IWindowSessionCallback;
    .end local v1    # "_result":Landroid/view/IWindowSession;
    :pswitch_b5e
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->isViewServerRunning()Z

    move-result v0

    .line 1808
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1809
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1810
    goto :goto_b86

    .line 1800
    .end local v0    # "_result":Z
    :pswitch_b69
    invoke-virtual/range {p0 .. p0}, Landroid/view/IWindowManager$Stub;->stopViewServer()Z

    move-result v0

    .line 1801
    .restart local v0    # "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1802
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1803
    goto :goto_b86

    .line 1791
    .end local v0    # "_result":Z
    :pswitch_b74
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 1792
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->enforceNoDataAvail()V

    .line 1793
    invoke-virtual {v6, v0}, Landroid/view/IWindowManager$Stub;->startViewServer(I)Z

    move-result v1

    .line 1794
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 1795
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeBoolean(Z)V

    .line 1796
    nop

    .line 3311
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :goto_b86
    return v11

    nop

    :pswitch_data_b88
    .packed-switch 0x1
        :pswitch_b74
        :pswitch_b69
        :pswitch_b5e
        :pswitch_b48
        :pswitch_b32
        :pswitch_b1c
        :pswitch_b06
        :pswitch_af7
        :pswitch_ae4
        :pswitch_ad1
        :pswitch_abe
        :pswitch_aa7
        :pswitch_a94
        :pswitch_a81
        :pswitch_a72
        :pswitch_a5f
        :pswitch_a40
        :pswitch_a2d
        :pswitch_a1a
        :pswitch_9fb
        :pswitch_9e0
        :pswitch_9bd
        :pswitch_9a6
        :pswitch_99e
        :pswitch_98b
        :pswitch_983
        :pswitch_96c
        :pswitch_959
        :pswitch_946
        :pswitch_93a
        :pswitch_927
        :pswitch_90c
        :pswitch_8f9
        :pswitch_8e6
        :pswitch_8d7
        :pswitch_8c8
        :pswitch_8b5
        :pswitch_8a9
        :pswitch_896
        :pswitch_887
        :pswitch_87b
        :pswitch_868
        :pswitch_859
        :pswitch_846
        :pswitch_837
        :pswitch_828
        :pswitch_820
        :pswitch_814
        :pswitch_801
        :pswitch_7e6
        :pswitch_7d3
        :pswitch_7b8
        :pswitch_7a5
        :pswitch_792
        :pswitch_783
        :pswitch_777
        :pswitch_760
        :pswitch_74d
        :pswitch_73a
        :pswitch_727
        :pswitch_714
        :pswitch_708
        :pswitch_6f5
        :pswitch_6da
        :pswitch_6c3
        :pswitch_6ac
        :pswitch_695
        :pswitch_67e
        :pswitch_672
        :pswitch_666
        :pswitch_652
        :pswitch_643
        :pswitch_630
        :pswitch_61d
        :pswitch_611
        :pswitch_5fe
        :pswitch_5eb
        :pswitch_5df
        :pswitch_5c8
        :pswitch_5b1
        :pswitch_59a
        :pswitch_583
        :pswitch_56c
        :pswitch_54d
        :pswitch_536
        :pswitch_52a
        :pswitch_517
        :pswitch_504
        :pswitch_4ed
        :pswitch_4da
        :pswitch_4d2
        :pswitch_4ca
        :pswitch_4c2
        :pswitch_4b6
        :pswitch_4ae
        :pswitch_4a6
        :pswitch_49a
        :pswitch_487
        :pswitch_474
        :pswitch_461
        :pswitch_44e
        :pswitch_43b
        :pswitch_428
        :pswitch_415
        :pswitch_402
        :pswitch_3ef
        :pswitch_3dc
        :pswitch_3cd
        :pswitch_3c1
        :pswitch_3b2
        :pswitch_397
        :pswitch_380
        :pswitch_36d
        :pswitch_34e
        :pswitch_33b
        :pswitch_333
        :pswitch_324
        :pswitch_315
        :pswitch_2f6
        :pswitch_2e3
        :pswitch_2d7
        :pswitch_2c0
        :pswitch_2b1
        :pswitch_27c
        :pswitch_25d
        :pswitch_23e
        :pswitch_22f
        :pswitch_218
        :pswitch_205
        :pswitch_1f9
        :pswitch_1ed
        :pswitch_1de
        :pswitch_1c7
        :pswitch_1b4
        :pswitch_1a1
        :pswitch_192
        :pswitch_186
        :pswitch_17a
        :pswitch_15e
        :pswitch_14b
        :pswitch_124
        :pswitch_118
        :pswitch_105
        :pswitch_ea
        :pswitch_d3
        :pswitch_bc
        :pswitch_99
        :pswitch_82
        :pswitch_6b
        :pswitch_58
        :pswitch_45
        :pswitch_26
    .end packed-switch
.end method

.method protected blacklist registerScreenRecordingCallback_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6633
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.DETECT_SCREEN_RECORDING"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6634
    return-void
.end method

.method protected blacklist setDisplayWindowInsetsController_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6588
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.MANAGE_APP_TOKENS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6589
    return-void
.end method

.method protected blacklist setForcedDisplayDensityForUser_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6456
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6457
    return-void
.end method

.method protected blacklist setForcedDisplayScalingMode_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6466
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6467
    return-void
.end method

.method protected blacklist setForcedDisplaySize_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6443
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.WRITE_SECURE_SETTINGS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6444
    return-void
.end method

.method protected blacklist setNavBarVirtualKeyHapticFeedbackEnabled_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6540
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.STATUS_BAR"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6541
    return-void
.end method

.method protected blacklist setShellRootAccessibilityWindow_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6481
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.MANAGE_APP_TOKENS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6482
    return-void
.end method

.method protected blacklist unregisterScreenRecordingCallback_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6638
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.DETECT_SCREEN_RECORDING"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6639
    return-void
.end method

.method protected blacklist updateDisplayWindowRequestedVisibleTypes_enforcePermission()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/SecurityException;
        }
    .end annotation

    .line 6593
    iget-object v0, p0, Landroid/view/IWindowManager$Stub;->mEnforcer:Landroid/os/PermissionEnforcer;

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingPid()I

    move-result v1

    invoke-static {}, Landroid/view/IWindowManager$Stub;->getCallingUid()I

    move-result v2

    const-string v3, "android.permission.MANAGE_APP_TOKENS"

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/PermissionEnforcer;->enforcePermission(Ljava/lang/String;II)V

    .line 6594
    return-void
.end method
