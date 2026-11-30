.class final Lcom/android/server/wm/LetterboxUiController;
.super Ljava/lang/Object;
.source "LetterboxUiController.java"


# static fields
.field static final MIN_COUNT_TO_IGNORE_REQUEST_IN_LOOP:I = 0x2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field static final SET_ORIENTATION_REQUEST_COUNTER_TIMEOUT_MS:I = 0x3e8
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "ActivityTaskManager"


# instance fields
.field private final mActivityRecord:Lcom/android/server/wm/ActivityRecord;

.field private final mAllowDisplayOrientationOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mAllowForceResizeOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mAllowIgnoringOrientationRequestWhenLoopDetectedOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mAllowMinAspectRatioOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mAllowOrientationOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mAllowUserAspectRatioFullscreenOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mAllowUserAspectRatioOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mCameraCompatAllowForceRotationOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mCameraCompatAllowRefreshOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mCameraCompatEnableRefreshViaPauseOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private mDoubleTapEvent:Z

.field private final mFakeFocusOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private mFreeformCameraCompatMode:I

.field private final mIgnoreRequestedOrientationOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private final mIsOverrideAnyOrientationEnabled:Z

.field private final mIsOverrideOrientationOnlyForCameraEnabled:Z

.field private final mIsOverrideRespectRequestedOrientationEnabled:Z

.field private final mIsOverrideToNosensorOrientationEnabled:Z

.field private final mIsOverrideToPortraitOrientationEnabled:Z

.field private final mIsOverrideToReverseLandscapeOrientationEnabled:Z

.field private mIsRefreshRequested:Z

.field private mIsRelaunchingAfterRequestedOrientationChanged:Z

.field private final mIsSystemOverrideToFullscreenEnabled:Z

.field private mLastShouldShowLetterboxUi:Z

.field private mLetterbox:Lcom/android/server/wm/Letterbox;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private final mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

.field private mSetOrientationRequestCounter:I

.field private mShowWallpaperForLetterboxBackground:Z

.field private mTimeMsLastSetOrientationRequest:J

.field private final mTmpPoint:Landroid/graphics/Point;

.field private mUserAspectRatio:I


# direct methods
.method public static synthetic $r8$lambda$-82CmHlnGaw0JiAe0R9h_L3mgyw(Lcom/android/server/wm/LetterboxUiController;)Landroid/view/SurfaceControl$Builder;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->lambda$layoutLetterboxIfNeeded$1()Landroid/view/SurfaceControl$Builder;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$G4sUCV8q3g5LMx2Ge3ZdKp2E54k(Lcom/android/server/wm/LetterboxUiController;)I
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxWallpaperBlurRadiusPx()I

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$U7dOvaWj01YWdYa2xRymir-u7iE(Lcom/android/server/wm/LetterboxUiController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->lambda$new$0()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$ZOgS4zc2tXi3fe8w8GwxoxtI_nA(Lcom/android/server/wm/LetterboxUiController;)Z
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->shouldLetterboxHaveRoundedCorners()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$iIxI3pWAaXrxucR9FrttwKxKoaQ(Lcom/android/server/wm/LetterboxUiController;)F
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxWallpaperDarkScrimAlpha()F

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/wm/WindowManagerService;Lcom/android/server/wm/ActivityRecord;)V
    .registers 9
    .param p1, "wmService"    # Lcom/android/server/wm/WindowManagerService;
    .param p2, "activityRecord"    # Lcom/android/server/wm/ActivityRecord;

    .line 240
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    iput-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mTmpPoint:Landroid/graphics/Point;

    .line 195
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/server/wm/LetterboxUiController;->mTimeMsLastSetOrientationRequest:J

    .line 198
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/wm/LetterboxUiController;->mSetOrientationRequestCounter:I

    .line 202
    iput v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    .line 237
    iput v0, p0, Lcom/android/server/wm/LetterboxUiController;->mFreeformCameraCompatMode:I

    .line 241
    iget-object v0, p1, Lcom/android/server/wm/WindowManagerService;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    iput-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 245
    iput-object p2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 247
    iget-object v0, p1, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 249
    .local v0, "packageManager":Landroid/content/pm/PackageManager;
    new-instance v1, Lcom/android/server/wm/utils/OptPropFactory;

    iget-object v2, p2, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    invoke-direct {v1, v0, v2}, Lcom/android/server/wm/utils/OptPropFactory;-><init>(Landroid/content/pm/PackageManager;Ljava/lang/String;)V

    .line 252
    .local v1, "optPropBuilder":Lcom/android/server/wm/utils/OptPropFactory;
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 253
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda0;

    invoke-direct {v3, v2}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wm/LetterboxConfiguration;)V

    .line 252
    invoke-static {v3}, Lcom/android/server/wm/LetterboxUiController;->asLazy(Ljava/util/function/BooleanSupplier;)Ljava/util/function/BooleanSupplier;

    move-result-object v2

    .line 254
    .local v2, "isPolicyForIgnoringRequestedOrientationEnabled":Ljava/util/function/BooleanSupplier;
    const-string v3, "android.window.PROPERTY_COMPAT_IGNORE_REQUESTED_ORIENTATION"

    invoke-virtual {v1, v3, v2}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mIgnoreRequestedOrientationOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 257
    const-string v3, "android.window.PROPERTY_COMPAT_ALLOW_IGNORING_ORIENTATION_REQUEST_WHEN_LOOP_DETECTED"

    invoke-virtual {v1, v3, v2}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowIgnoringOrientationRequestWhenLoopDetectedOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 261
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 262
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda1;

    invoke-direct {v4, v3}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wm/LetterboxConfiguration;)V

    .line 261
    const-string v3, "android.window.PROPERTY_COMPAT_ENABLE_FAKE_FOCUS"

    invoke-virtual {v1, v3, v4}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v3

    iput-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mFakeFocusOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 264
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 265
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda2;

    invoke-direct {v4, v3}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wm/LetterboxConfiguration;)V

    .line 264
    invoke-static {v4}, Lcom/android/server/wm/LetterboxUiController;->asLazy(Ljava/util/function/BooleanSupplier;)Ljava/util/function/BooleanSupplier;

    move-result-object v3

    .line 266
    .local v3, "isCameraCompatTreatmentEnabled":Ljava/util/function/BooleanSupplier;
    const-string v4, "android.window.PROPERTY_CAMERA_COMPAT_ALLOW_FORCE_ROTATION"

    invoke-virtual {v1, v4, v3}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mCameraCompatAllowForceRotationOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 269
    const-string v4, "android.window.PROPERTY_CAMERA_COMPAT_ALLOW_REFRESH"

    invoke-virtual {v1, v4, v3}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mCameraCompatAllowRefreshOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 272
    const-string v4, "android.window.PROPERTY_CAMERA_COMPAT_ENABLE_REFRESH_VIA_PAUSE"

    invoke-virtual {v1, v4, v3}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mCameraCompatEnableRefreshViaPauseOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 276
    const-string v4, "android.window.PROPERTY_COMPAT_ALLOW_ORIENTATION_OVERRIDE"

    invoke-virtual {v1, v4}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowOrientationOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 279
    new-instance v4, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    const-string v5, "android.window.PROPERTY_COMPAT_ALLOW_DISPLAY_ORIENTATION_OVERRIDE"

    invoke-virtual {v1, v5, v4}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowDisplayOrientationOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 289
    const-string v4, "android.window.PROPERTY_COMPAT_ALLOW_MIN_ASPECT_RATIO_OVERRIDE"

    invoke-virtual {v1, v4}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowMinAspectRatioOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 292
    const-string v4, "android.window.PROPERTY_COMPAT_ALLOW_RESIZEABLE_ACTIVITY_OVERRIDES"

    invoke-virtual {v1, v4}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowForceResizeOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 295
    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 297
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda4;

    invoke-direct {v5, v4}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wm/LetterboxConfiguration;)V

    .line 295
    const-string v4, "android.window.PROPERTY_COMPAT_ALLOW_USER_ASPECT_RATIO_OVERRIDE"

    invoke-virtual {v1, v4, v5}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowUserAspectRatioOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 299
    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 301
    invoke-static {v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda5;

    invoke-direct {v5, v4}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda5;-><init>(Lcom/android/server/wm/LetterboxConfiguration;)V

    .line 299
    const-string v4, "android.window.PROPERTY_COMPAT_ALLOW_USER_ASPECT_RATIO_FULLSCREEN_OVERRIDE"

    invoke-virtual {v1, v4, v5}, Lcom/android/server/wm/utils/OptPropFactory;->create(Ljava/lang/String;Ljava/util/function/BooleanSupplier;)Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    move-result-object v4

    iput-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowUserAspectRatioFullscreenOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 303
    const-wide/32 v4, 0xfd2aa87

    invoke-direct {p0, v4, v5}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideAnyOrientationEnabled:Z

    .line 304
    nop

    .line 305
    const-wide/32 v4, 0x1286aeb5

    invoke-direct {p0, v4, v5}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/wm/LetterboxUiController;->mIsSystemOverrideToFullscreenEnabled:Z

    .line 306
    nop

    .line 307
    const-wide/32 v4, 0xfd27b38

    invoke-direct {p0, v4, v5}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideToPortraitOrientationEnabled:Z

    .line 308
    nop

    .line 309
    const-wide/32 v4, 0xfdcbe7f

    invoke-direct {p0, v4, v5}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideToReverseLandscapeOrientationEnabled:Z

    .line 310
    nop

    .line 311
    const-wide/32 v4, 0xfd27655

    invoke-direct {p0, v4, v5}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideToNosensorOrientationEnabled:Z

    .line 312
    nop

    .line 313
    const-wide/32 v4, 0xfd28b98

    invoke-direct {p0, v4, v5}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideOrientationOnlyForCameraEnabled:Z

    .line 314
    nop

    .line 315
    const-wide/32 v4, 0xe1566d4

    invoke-direct {p0, v4, v5}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v4

    iput-boolean v4, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideRespectRequestedOrientationEnabled:Z

    .line 316
    return-void
.end method

.method private adjustBoundsForTaskbar(Lcom/android/server/wm/WindowState;Landroid/graphics/Rect;)V
    .registers 6
    .param p1, "mainWindow"    # Lcom/android/server/wm/WindowState;
    .param p2, "bounds"    # Landroid/graphics/Rect;

    .line 1550
    invoke-virtual {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->getExpandedTaskbarOrNull(Lcom/android/server/wm/WindowState;)Landroid/view/InsetsSource;

    move-result-object v0

    .line 1551
    .local v0, "expandedTaskbarOrNull":Landroid/view/InsetsSource;
    if-eqz v0, :cond_14

    .line 1553
    iget v1, p2, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v0}, Landroid/view/InsetsSource;->getFrame()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p2, Landroid/graphics/Rect;->bottom:I

    .line 1555
    :cond_14
    return-void
.end method

.method private static asLazy(Ljava/util/function/BooleanSupplier;)Ljava/util/function/BooleanSupplier;
    .registers 2
    .param p0, "supplier"    # Ljava/util/function/BooleanSupplier;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .annotation build Landroid/annotation/NonNull;
    .end annotation

    .line 1774
    new-instance v0, Lcom/android/server/wm/LetterboxUiController$1;

    invoke-direct {v0, p0}, Lcom/android/server/wm/LetterboxUiController$1;-><init>(Ljava/util/function/BooleanSupplier;)V

    return-object v0
.end method

.method private getDefaultMinAspectRatio()F
    .registers 2

    .line 1194
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    nop

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1196
    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getIsDisplayAspectRatioEnabledForFixedOrientationLetterbox()Z

    move-result v0

    if-nez v0, :cond_12

    goto :goto_17

    .line 1199
    :cond_12
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getDisplaySizeMinAspectRatio()F

    move-result v0

    return v0

    .line 1197
    :cond_17
    :goto_17
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getFixedOrientationLetterboxAspectRatio()F

    move-result v0

    return v0
.end method

.method private getDefaultMinAspectRatioForUnresizableApps()F
    .registers 3

    .line 1001
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getIsSplitScreenAspectRatioForUnresizableAppsEnabled()Z

    move-result v0

    nop

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1002
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    if-nez v0, :cond_12

    goto :goto_17

    .line 1009
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->getSplitScreenAspectRatio()F

    move-result v0

    return v0

    .line 1004
    :cond_17
    :goto_17
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1003
    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getDefaultMinAspectRatioForUnresizableApps()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2a

    .line 1005
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getDefaultMinAspectRatioForUnresizableApps()F

    move-result v0

    goto :goto_2e

    .line 1006
    :cond_2a
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getDefaultMinAspectRatio()F

    move-result v0

    .line 1003
    :goto_2e
    return v0
.end method

.method private getDisplaySizeMinAspectRatio()F
    .registers 4

    .line 1185
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 1186
    .local v0, "displayArea":Lcom/android/server/wm/DisplayArea;
    if-nez v0, :cond_11

    .line 1187
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v1}, Landroid/content/pm/ActivityInfo;->getMinAspectRatio()F

    move-result v1

    return v1

    .line 1189
    :cond_11
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getAppBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 1190
    .local v1, "bounds":Landroid/graphics/Rect;
    invoke-static {v1}, Lcom/android/server/wm/ActivityRecord;->computeAspectRatio(Landroid/graphics/Rect;)F

    move-result v2

    return v2
.end method

.method private getInsetsStateCornerRadius(Landroid/view/InsetsState;I)I
    .registers 5
    .param p1, "insetsState"    # Landroid/view/InsetsState;
    .param p2, "position"    # I

    .line 1559
    invoke-virtual {p1}, Landroid/view/InsetsState;->getRoundedCorners()Landroid/view/RoundedCorners;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/view/RoundedCorners;->getRoundedCorner(I)Landroid/view/RoundedCorner;

    move-result-object v0

    .line 1560
    .local v0, "corner":Landroid/view/RoundedCorner;
    if-nez v0, :cond_c

    const/4 v1, 0x0

    goto :goto_10

    :cond_c
    invoke-virtual {v0}, Landroid/view/RoundedCorner;->getRadius()I

    move-result v1

    :goto_10
    return v1
.end method

.method private getLetterboxConfiguration()Lcom/android/server/wm/LetterboxConfiguration;
    .registers 2

    .line 1739
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    return-object v0
.end method

.method private getLetterboxOuterBounds(Landroid/graphics/Rect;)V
    .registers 3
    .param p1, "outBounds"    # Landroid/graphics/Rect;

    .line 773
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    if-eqz v0, :cond_e

    .line 774
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->getOuterFrame()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    goto :goto_11

    .line 776
    :cond_e
    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 778
    :goto_11
    return-void
.end method

.method private getLetterboxReasonString(Lcom/android/server/wm/WindowState;)Ljava/lang/String;
    .registers 3
    .param p1, "mainWin"    # Lcom/android/server/wm/WindowState;

    .line 1673
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->inSizeCompatMode()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 1674
    const-string v0, "SIZE_COMPAT_MODE"

    return-object v0

    .line 1676
    :cond_b
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isLetterboxedForFixedOrientationAndAspectRatio()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 1677
    const-string v0, "FIXED_ORIENTATION"

    return-object v0

    .line 1679
    :cond_16
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isLetterboxedForDisplayCutout()Z

    move-result v0

    if-eqz v0, :cond_1f

    .line 1680
    const-string v0, "DISPLAY_CUTOUT"

    return-object v0

    .line 1682
    :cond_1f
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isLetterboxedForAspectRatioOnly()Z

    move-result v0

    if-eqz v0, :cond_2a

    .line 1683
    const-string v0, "ASPECT_RATIO"

    return-object v0

    .line 1685
    :cond_2a
    const-string v0, "UNKNOWN_REASON"

    return-object v0
.end method

.method private getLetterboxWallpaperBlurRadiusPx()I
    .registers 3

    .line 1588
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxBackgroundWallpaperBlurRadiusPx()I

    move-result v0

    .line 1589
    .local v0, "blurRadius":I
    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    return v1
.end method

.method private getLetterboxWallpaperDarkScrimAlpha()F
    .registers 4

    .line 1593
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxBackgroundWallpaperDarkScrimAlpha()F

    move-result v0

    .line 1595
    .local v0, "alpha":F
    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-ltz v2, :cond_11

    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_12

    :cond_11
    goto :goto_13

    :cond_12
    move v1, v0

    :goto_13
    return v1
.end method

.method private isCameraCompatTreatmentActive()Z
    .registers 5

    .line 723
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 724
    .local v0, "displayContent":Lcom/android/server/wm/DisplayContent;
    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 725
    return v1

    .line 727
    :cond_8
    iget-object v2, v0, Lcom/android/server/wm/DisplayContent;->mDisplayRotationCompatPolicy:Lcom/android/server/wm/DisplayRotationCompatPolicy;

    nop

    if-eqz v2, :cond_19

    iget-object v2, v0, Lcom/android/server/wm/DisplayContent;->mDisplayRotationCompatPolicy:Lcom/android/server/wm/DisplayRotationCompatPolicy;

    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 729
    invoke-virtual {v2, v3}, Lcom/android/server/wm/DisplayRotationCompatPolicy;->isTreatmentEnabledForActivity(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v1, 0x1

    goto :goto_1a

    :cond_19
    nop

    .line 727
    :goto_1a
    return v1
.end method

.method private isCompatChangeEnabled(J)Z
    .registers 4
    .param p1, "overrideChangeId"    # J

    .line 742
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->info:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v0, p1, p2}, Landroid/content/pm/ActivityInfo;->isChangeEnabled(J)Z

    move-result v0

    return v0
.end method

.method private isDisplayFullScreenAndInPosture(Z)Z
    .registers 5
    .param p1, "isTabletop"    # Z

    .line 910
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 911
    .local v0, "task":Lcom/android/server/wm/Task;
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    if-eqz v1, :cond_31

    if-eqz v0, :cond_31

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 912
    invoke-virtual {v1}, Lcom/android/server/wm/DisplayContent;->getDisplayRotation()Lcom/android/server/wm/DisplayRotation;

    move-result-object v1

    sget-object v2, Lcom/android/server/wm/DeviceStateController$DeviceState;->HALF_FOLDED:Lcom/android/server/wm/DeviceStateController$DeviceState;

    invoke-virtual {v1, v2, p1}, Lcom/android/server/wm/DisplayRotation;->isDeviceInPosture(Lcom/android/server/wm/DeviceStateController$DeviceState;Z)Z

    move-result v1

    nop

    if-eqz v1, :cond_31

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 914
    invoke-virtual {v1}, Lcom/android/server/wm/DisplayContent;->inTransition()Z

    move-result v1

    if-nez v1, :cond_31

    .line 915
    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_31

    goto :goto_32

    :cond_31
    const/4 v2, 0x0

    .line 911
    :goto_32
    return v2
.end method

.method private isDisplayFullScreenAndSeparatingHinge()Z
    .registers 4

    .line 922
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    .line 923
    .local v0, "task":Lcom/android/server/wm/Task;
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    nop

    if-eqz v1, :cond_25

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 924
    invoke-virtual {v1}, Lcom/android/server/wm/DisplayContent;->getDisplayRotation()Lcom/android/server/wm/DisplayRotation;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayRotation;->isDisplaySeparatingHinge()Z

    move-result v1

    if-eqz v1, :cond_25

    if-eqz v0, :cond_25

    .line 926
    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->getWindowingMode()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_25

    goto :goto_26

    :cond_25
    const/4 v2, 0x0

    .line 923
    :goto_26
    return v2
.end method

.method private isFullScreenAndBookModeEnabled()Z
    .registers 3

    .line 942
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/wm/LetterboxUiController;->isDisplayFullScreenAndInPosture(Z)Z

    move-result v1

    nop

    if-eqz v1, :cond_12

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 943
    invoke-virtual {v1}, Lcom/android/server/wm/LetterboxConfiguration;->getIsAutomaticReachabilityInBookModeEnabled()Z

    move-result v1

    if-eqz v1, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    nop

    .line 942
    :goto_13
    return v0
.end method

.method private isHorizontalReachabilityEnabled(Landroid/content/res/Configuration;)Z
    .registers 9
    .param p1, "parentConfiguration"    # Landroid/content/res/Configuration;

    .line 1313
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->allowHorizontalReachabilityForThinLetterbox()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1314
    return v1

    .line 1316
    :cond_8
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getParentAppBoundsOverride()Landroid/graphics/Rect;

    move-result-object v0

    .line 1317
    .local v0, "parentAppBoundsOverride":Landroid/graphics/Rect;
    if-eqz v0, :cond_12

    .line 1318
    move-object v2, v0

    goto :goto_18

    :cond_12
    iget-object v2, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getAppBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 1321
    .local v2, "parentAppBounds":Landroid/graphics/Rect;
    :goto_18
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v3, v3, Lcom/android/server/wm/ActivityRecord;->mTransparentPolicy:Lcom/android/server/wm/TransparentPolicy;

    .line 1322
    invoke-virtual {v3}, Lcom/android/server/wm/TransparentPolicy;->getFirstOpaqueActivity()Ljava/util/Optional;

    move-result-object v3

    new-instance v4, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda6;

    invoke-direct {v4}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v3, v4}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1323
    invoke-virtual {v4}, Lcom/android/server/wm/ActivityRecord;->getScreenResolvedBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    .line 1324
    .local v3, "opaqueActivityBounds":Landroid/graphics/Rect;
    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v4}, Lcom/android/server/wm/LetterboxConfiguration;->getIsHorizontalReachabilityEnabled()Z

    move-result v4

    nop

    if-eqz v4, :cond_5d

    iget-object v4, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 1325
    invoke-virtual {v4}, Landroid/app/WindowConfiguration;->getWindowingMode()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_5d

    .line 1328
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v6

    if-gt v4, v6, :cond_5d

    .line 1329
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v6

    if-le v4, v6, :cond_5d

    move v1, v5

    goto :goto_5e

    :cond_5d
    nop

    .line 1324
    :goto_5e
    return v1
.end method

.method private isLetterboxWallpaperBlurSupported()Z
    .registers 3

    .line 1599
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    iget-object v0, v0, Lcom/android/server/wm/LetterboxConfiguration;->mContext:Landroid/content/Context;

    const-class v1, Landroid/view/WindowManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    .line 1600
    invoke-interface {v0}, Landroid/view/WindowManager;->isCrossWindowBlurEnabled()Z

    move-result v0

    .line 1599
    return v0
.end method

.method private isLetterboxedNotForDisplayCutout(Lcom/android/server/wm/WindowState;)Z
    .registers 3
    .param p1, "mainWindow"    # Lcom/android/server/wm/WindowState;

    .line 1564
    invoke-virtual {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->shouldShowLetterboxUi(Lcom/android/server/wm/WindowState;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 1565
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isLetterboxedForDisplayCutout()Z

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    .line 1564
    :goto_f
    return v0
.end method

.method private isVerticalReachabilityEnabled(Landroid/content/res/Configuration;)Z
    .registers 9
    .param p1, "parentConfiguration"    # Landroid/content/res/Configuration;

    .line 1352
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->allowVerticalReachabilityForThinLetterbox()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1353
    return v1

    .line 1355
    :cond_8
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getParentAppBoundsOverride()Landroid/graphics/Rect;

    move-result-object v0

    .line 1356
    .local v0, "parentAppBoundsOverride":Landroid/graphics/Rect;
    if-eqz v0, :cond_12

    .line 1357
    move-object v2, v0

    goto :goto_18

    :cond_12
    iget-object v2, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    invoke-virtual {v2}, Landroid/app/WindowConfiguration;->getAppBounds()Landroid/graphics/Rect;

    move-result-object v2

    .line 1360
    .local v2, "parentAppBounds":Landroid/graphics/Rect;
    :goto_18
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v3, v3, Lcom/android/server/wm/ActivityRecord;->mTransparentPolicy:Lcom/android/server/wm/TransparentPolicy;

    .line 1361
    invoke-virtual {v3}, Lcom/android/server/wm/TransparentPolicy;->getFirstOpaqueActivity()Ljava/util/Optional;

    move-result-object v3

    new-instance v4, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda6;

    invoke-direct {v4}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v3, v4}, Ljava/util/Optional;->map(Ljava/util/function/Function;)Ljava/util/Optional;

    move-result-object v3

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1362
    invoke-virtual {v4}, Lcom/android/server/wm/ActivityRecord;->getScreenResolvedBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/Optional;->orElse(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    .line 1363
    .local v3, "opaqueActivityBounds":Landroid/graphics/Rect;
    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v4}, Lcom/android/server/wm/LetterboxConfiguration;->getIsVerticalReachabilityEnabled()Z

    move-result v4

    nop

    if-eqz v4, :cond_5d

    iget-object v4, p1, Landroid/content/res/Configuration;->windowConfiguration:Landroid/app/WindowConfiguration;

    .line 1364
    invoke-virtual {v4}, Landroid/app/WindowConfiguration;->getWindowingMode()I

    move-result v4

    const/4 v5, 0x1

    if-ne v4, v5, :cond_5d

    .line 1367
    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v6

    if-gt v4, v6, :cond_5d

    .line 1368
    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v4

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v6

    if-le v4, v6, :cond_5d

    move v1, v5

    goto :goto_5e

    :cond_5d
    nop

    .line 1363
    :goto_5e
    return v1
.end method

.method private synthetic lambda$layoutLetterboxIfNeeded$1()Landroid/view/SurfaceControl$Builder;
    .registers 3

    .line 812
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/server/wm/WindowContainer;->makeChildSurface(Lcom/android/server/wm/WindowContainer;)Landroid/view/SurfaceControl$Builder;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$new$0()Z
    .registers 3

    .line 281
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    nop

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 282
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    nop

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 283
    invoke-virtual {v0}, Lcom/android/server/wm/DisplayArea;->getIgnoreOrientationRequest()Z

    move-result v0

    nop

    if-eqz v0, :cond_35

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 284
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->inMultiWindowMode()Z

    move-result v0

    nop

    if-nez v0, :cond_35

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 285
    invoke-virtual {v0}, Lcom/android/server/wm/DisplayContent;->getNaturalOrientation()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_35

    const/4 v0, 0x1

    goto :goto_36

    :cond_35
    const/4 v0, 0x0

    .line 281
    :goto_36
    return v0
.end method

.method private letterboxHorizontalReachabilityPositionToLetterboxPosition(I)I
    .registers 5
    .param p1, "position"    # I

    .line 1690
    packed-switch p1, :pswitch_data_20

    .line 1698
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected letterbox horizontal reachability position type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 1696
    :pswitch_1a
    const/4 v0, 0x4

    return v0

    .line 1694
    :pswitch_1c
    const/4 v0, 0x2

    return v0

    .line 1692
    :pswitch_1e
    const/4 v0, 0x3

    return v0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
    .end packed-switch
.end method

.method private letterboxVerticalReachabilityPositionToLetterboxPosition(I)I
    .registers 5
    .param p1, "position"    # I

    .line 1706
    packed-switch p1, :pswitch_data_20

    .line 1714
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected letterbox vertical reachability position type: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 1712
    :pswitch_1a
    const/4 v0, 0x6

    return v0

    .line 1710
    :pswitch_1c
    const/4 v0, 0x2

    return v0

    .line 1708
    :pswitch_1e
    const/4 v0, 0x5

    return v0

    :pswitch_data_20
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_1c
        :pswitch_1a
    .end packed-switch
.end method

.method private logLetterboxPositionChange(I)V
    .registers 4
    .param p1, "letterboxPositionChange"    # I

    .line 1746
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->mTaskSupervisor:Lcom/android/server/wm/ActivityTaskSupervisor;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskSupervisor;->getActivityMetricsLogger()Lcom/android/server/wm/ActivityMetricsLogger;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1747
    invoke-virtual {v0, v1, p1}, Lcom/android/server/wm/ActivityMetricsLogger;->logLetterboxPositionChange(Lcom/android/server/wm/ActivityRecord;I)V

    .line 1748
    return-void
.end method

.method private requiresRoundedCorners(Lcom/android/server/wm/WindowState;)Z
    .registers 3
    .param p1, "mainWindow"    # Lcom/android/server/wm/WindowState;

    .line 1491
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->isLetterboxedNotForDisplayCutout(Lcom/android/server/wm/WindowState;)Z

    move-result v0

    nop

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1492
    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->isLetterboxActivityCornersRounded()Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    .line 1491
    :goto_12
    return v0
.end method

.method private shouldLetterboxHaveRoundedCorners()Z
    .registers 2

    .line 900
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->isLetterboxActivityCornersRounded()Z

    move-result v0

    nop

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 901
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->fillsParent()Z

    move-result v0

    if-eqz v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    .line 900
    :goto_14
    return v0
.end method

.method private static shouldNotLayoutLetterbox(Lcom/android/server/wm/WindowState;)Z
    .registers 4
    .param p0, "w"    # Lcom/android/server/wm/WindowState;

    .line 886
    const/4 v0, 0x1

    if-nez p0, :cond_4

    .line 887
    return v0

    .line 889
    :cond_4
    iget-object v1, p0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    .line 893
    .local v1, "type":I
    if-eq v1, v0, :cond_d

    const/4 v2, 0x3

    if-ne v1, v2, :cond_13

    :cond_d
    iget-boolean v2, p0, Lcom/android/server/wm/WindowState;->mAnimatingExit:Z

    if-eqz v2, :cond_12

    goto :goto_13

    :cond_12
    const/4 v0, 0x0

    :cond_13
    :goto_13
    return v0
.end method

.method private shouldUseSplitScreenAspectRatio(Landroid/content/res/Configuration;)Z
    .registers 9
    .param p1, "parentConfiguration"    # Landroid/content/res/Configuration;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 987
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/wm/LetterboxUiController;->isDisplayFullScreenAndInPosture(Z)Z

    move-result v1

    .line 988
    .local v1, "isBookMode":Z
    invoke-virtual {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->getHorizontalPositionMultiplier(Landroid/content/res/Configuration;)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    cmpl-float v2, v2, v3

    const/4 v3, 0x1

    if-eqz v2, :cond_12

    move v2, v3

    goto :goto_13

    :cond_12
    move v2, v0

    .line 990
    .local v2, "isNotCenteredHorizontally":Z
    :goto_13
    invoke-direct {p0, v3}, Lcom/android/server/wm/LetterboxUiController;->isDisplayFullScreenAndInPosture(Z)Z

    move-result v4

    .line 991
    .local v4, "isTabletopMode":Z
    iget-object v5, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 992
    invoke-virtual {v5}, Lcom/android/server/wm/ActivityRecord;->getOverrideOrientation()I

    move-result v5

    .line 991
    invoke-static {v5}, Landroid/content/pm/ActivityInfo;->isFixedOrientationLandscape(I)Z

    move-result v5

    .line 995
    .local v5, "isLandscape":Z
    if-eqz v1, :cond_25

    if-nez v2, :cond_35

    :cond_25
    if-eqz v4, :cond_29

    if-nez v5, :cond_35

    .line 996
    :cond_29
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isCameraCompatSplitScreenAspectRatioAllowed()Z

    move-result v6

    if-eqz v6, :cond_37

    .line 997
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->isCameraCompatTreatmentActive()Z

    move-result v6

    if-eqz v6, :cond_37

    :cond_35
    move v0, v3

    goto :goto_38

    :cond_37
    nop

    .line 995
    :goto_38
    return v0
.end method

.method private updateRoundedCornersIfNeeded(Lcom/android/server/wm/WindowState;)V
    .registers 5
    .param p1, "mainWindow"    # Lcom/android/server/wm/WindowState;

    .line 1437
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    .line 1438
    .local v0, "windowSurface":Landroid/view/SurfaceControl;
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v1

    if-nez v1, :cond_d

    :cond_c
    goto :goto_24

    .line 1443
    :cond_d
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getSyncTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    .line 1444
    invoke-virtual {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->getCropBoundsIfNeeded(Lcom/android/server/wm/WindowState;)Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/view/SurfaceControl$Transaction;->setCrop(Landroid/view/SurfaceControl;Landroid/graphics/Rect;)Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    .line 1445
    invoke-virtual {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->getRoundedCornersRadius(Lcom/android/server/wm/WindowState;)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v0, v2}, Landroid/view/SurfaceControl$Transaction;->setCornerRadius(Landroid/view/SurfaceControl;F)Landroid/view/SurfaceControl$Transaction;

    .line 1446
    return-void

    .line 1439
    :goto_24
    return-void
.end method

.method private updateWallpaperForLetterbox(Lcom/android/server/wm/WindowState;)V
    .registers 5
    .param p1, "mainWindow"    # Lcom/android/server/wm/WindowState;

    .line 1569
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1570
    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxBackgroundType()I

    move-result v0

    .line 1571
    .local v0, "letterboxBackgroundType":I
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2c

    .line 1574
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->isLetterboxedNotForDisplayCutout(Lcom/android/server/wm/WindowState;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 1576
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxWallpaperBlurRadiusPx()I

    move-result v1

    if-gtz v1, :cond_1e

    .line 1577
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxWallpaperDarkScrimAlpha()F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2c

    .line 1579
    :cond_1e
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxWallpaperBlurRadiusPx()I

    move-result v1

    if-lez v1, :cond_2a

    .line 1580
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->isLetterboxWallpaperBlurSupported()Z

    move-result v1

    if-eqz v1, :cond_2c

    :cond_2a
    const/4 v1, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    :goto_2d
    nop

    .line 1581
    .local v1, "wallpaperShouldBeShown":Z
    iget-boolean v2, p0, Lcom/android/server/wm/LetterboxUiController;->mShowWallpaperForLetterboxBackground:Z

    if-eq v2, v1, :cond_39

    .line 1582
    iput-boolean v1, p0, Lcom/android/server/wm/LetterboxUiController;->mShowWallpaperForLetterboxBackground:Z

    .line 1583
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->requestUpdateWallpaperIfNeeded()V

    .line 1585
    :cond_39
    return-void
.end method


# virtual methods
.method allowHorizontalReachabilityForThinLetterbox()Z
    .registers 3

    .line 1065
    invoke-static {}, Lcom/android/window/flags/Flags;->disableThinLetterboxingPolicy()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    .line 1066
    return v1

    .line 1070
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isHorizontalThinLetterboxed()Z

    move-result v0

    xor-int/2addr v0, v1

    return v0
.end method

.method allowVerticalReachabilityForThinLetterbox()Z
    .registers 3

    .line 1052
    invoke-static {}, Lcom/android/window/flags/Flags;->disableThinLetterboxingPolicy()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_8

    .line 1053
    return v1

    .line 1057
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isVerticalThinLetterboxed()Z

    move-result v0

    xor-int/2addr v0, v1

    return v0
.end method

.method destroy()V
    .registers 2

    .line 320
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    if-eqz v0, :cond_c

    .line 321
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->destroy()V

    .line 322
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    .line 324
    :cond_c
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->mTransparentPolicy:Lcom/android/server/wm/TransparentPolicy;

    invoke-virtual {v0}, Lcom/android/server/wm/TransparentPolicy;->stop()V

    .line 325
    return-void
.end method

.method dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 9
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 1604
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->findMainWindow()Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 1605
    .local v0, "mainWin":Lcom/android/server/wm/WindowState;
    if-nez v0, :cond_9

    .line 1606
    return-void

    .line 1609
    :cond_9
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->areAppWindowBoundsLetterboxed()Z

    move-result v1

    .line 1610
    .local v1, "areBoundsLetterboxed":Z
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "areBoundsLetterboxed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1611
    if-nez v1, :cond_27

    .line 1612
    return-void

    .line 1615
    :cond_27
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  letterboxReason="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, v0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxReasonString(Lcom/android/server/wm/WindowState;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1616
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  activityAspectRatio="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1617
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-static {v3}, Lcom/android/server/wm/ActivityRecord;->computeAspectRatio(Landroid/graphics/Rect;)F

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1616
    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1619
    invoke-virtual {p0, v0}, Lcom/android/server/wm/LetterboxUiController;->shouldShowLetterboxUi(Lcom/android/server/wm/WindowState;)Z

    move-result v2

    .line 1620
    .local v2, "shouldShowLetterboxUi":Z
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "shouldShowLetterboxUi="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1622
    if-nez v2, :cond_81

    .line 1623
    return-void

    .line 1625
    :cond_81
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  isVerticalThinLetterboxed="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isVerticalThinLetterboxed()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1626
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  isHorizontalThinLetterboxed="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isHorizontalThinLetterboxed()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1627
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  letterboxBackgroundColor="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1628
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxBackgroundColor()Landroid/graphics/Color;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Color;->toArgb()I

    move-result v4

    .line 1627
    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1629
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  letterboxBackgroundType="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1631
    invoke-virtual {v4}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxBackgroundType()I

    move-result v4

    .line 1630
    invoke-static {v4}, Lcom/android/server/wm/LetterboxConfiguration;->letterboxBackgroundTypeToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1629
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1632
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  letterboxCornerRadius="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1633
    invoke-virtual {p0, v0}, Lcom/android/server/wm/LetterboxUiController;->getRoundedCornersRadius(Lcom/android/server/wm/WindowState;)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1632
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1634
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v3}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxBackgroundType()I

    move-result v3

    const/4 v4, 0x3

    if-ne v3, v4, :cond_170

    .line 1636
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  isLetterboxWallpaperBlurSupported="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1637
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->isLetterboxWallpaperBlurSupported()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1636
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1638
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  letterboxBackgroundWallpaperDarkScrimAlpha="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1639
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxWallpaperDarkScrimAlpha()F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1638
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1640
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  letterboxBackgroundWallpaperBlurRadius="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1641
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxWallpaperBlurRadiusPx()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1640
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1644
    :cond_170
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  isHorizontalReachabilityEnabled="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1645
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isHorizontalReachabilityEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1644
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1646
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  isVerticalReachabilityEnabled="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isVerticalReachabilityEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1647
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  letterboxHorizontalPositionMultiplier="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1648
    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/android/server/wm/LetterboxUiController;->getHorizontalPositionMultiplier(Landroid/content/res/Configuration;)F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1647
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1649
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  letterboxVerticalPositionMultiplier="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1650
    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    invoke-virtual {p0, v4}, Lcom/android/server/wm/LetterboxUiController;->getVerticalPositionMultiplier(Landroid/content/res/Configuration;)F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1649
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1651
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  letterboxPositionForHorizontalReachability="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1653
    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxPositionForHorizontalReachability(Z)I

    move-result v4

    .line 1652
    invoke-static {v4}, Lcom/android/server/wm/LetterboxConfiguration;->letterboxHorizontalReachabilityPositionToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1651
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1654
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  letterboxPositionForVerticalReachability="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1656
    invoke-virtual {v4, v5}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxPositionForVerticalReachability(Z)I

    move-result v4

    .line 1655
    invoke-static {v4}, Lcom/android/server/wm/LetterboxConfiguration;->letterboxVerticalReachabilityPositionToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1654
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1657
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  fixedOrientationLetterboxAspectRatio="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1658
    invoke-virtual {v4}, Lcom/android/server/wm/LetterboxConfiguration;->getFixedOrientationLetterboxAspectRatio()F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1657
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1659
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  defaultMinAspectRatioForUnresizableApps="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1660
    invoke-virtual {v4}, Lcom/android/server/wm/LetterboxConfiguration;->getDefaultMinAspectRatioForUnresizableApps()F

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1659
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1661
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  isSplitScreenAspectRatioForUnresizableAppsEnabled="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1662
    invoke-virtual {v4}, Lcom/android/server/wm/LetterboxConfiguration;->getIsSplitScreenAspectRatioForUnresizableAppsEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1661
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1663
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  isDisplayAspectRatioEnabledForFixedOrientationLetterbox="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1665
    invoke-virtual {v4}, Lcom/android/server/wm/LetterboxConfiguration;->getIsDisplayAspectRatioEnabledForFixedOrientationLetterbox()Z

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1663
    invoke-virtual {p1, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1666
    return-void
.end method

.method getCropBoundsIfNeeded(Lcom/android/server/wm/WindowState;)Landroid/graphics/Rect;
    .registers 6
    .param p1, "mainWindow"    # Lcom/android/server/wm/WindowState;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1451
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->requiresRoundedCorners(Lcom/android/server/wm/WindowState;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isInLetterboxAnimation()Z

    move-result v0

    if-eqz v0, :cond_10

    :cond_f
    goto :goto_4e

    .line 1460
    :cond_10
    new-instance v0, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 1467
    .local v0, "cropBounds":Landroid/graphics/Rect;
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v2, v2, Lcom/android/server/wm/ActivityRecord;->mTransparentPolicy:Lcom/android/server/wm/TransparentPolicy;

    invoke-virtual {v2}, Lcom/android/server/wm/TransparentPolicy;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_36

    .line 1468
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    iget v3, p1, Lcom/android/server/wm/WindowState;->mRequestedWidth:I

    if-ne v2, v3, :cond_35

    .line 1469
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget v3, p1, Lcom/android/server/wm/WindowState;->mRequestedHeight:I

    if-eq v2, v3, :cond_36

    .line 1470
    :cond_35
    return-object v1

    .line 1476
    :cond_36
    invoke-direct {p0, p1, v0}, Lcom/android/server/wm/LetterboxUiController;->adjustBoundsForTaskbar(Lcom/android/server/wm/WindowState;Landroid/graphics/Rect;)V

    .line 1478
    iget v1, p1, Lcom/android/server/wm/WindowState;->mInvGlobalScale:F

    .line 1479
    .local v1, "scale":F
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_49

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_49

    .line 1480
    invoke-virtual {v0, v1}, Landroid/graphics/Rect;->scale(F)V

    .line 1486
    :cond_49
    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 1487
    return-object v0

    .line 1457
    .end local v0    # "cropBounds":Landroid/graphics/Rect;
    .end local v1    # "scale":F
    :goto_4e
    return-object v1
.end method

.method getExpandedTaskbarOrNull(Lcom/android/server/wm/WindowState;)Landroid/view/InsetsSource;
    .registers 7
    .param p1, "mainWindow"    # Lcom/android/server/wm/WindowState;
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1525
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getInsetsState()Landroid/view/InsetsState;

    move-result-object v0

    .line 1526
    .local v0, "state":Landroid/view/InsetsState;
    invoke-virtual {v0}, Landroid/view/InsetsState;->sourceSize()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_a
    if-ltz v1, :cond_2c

    .line 1527
    invoke-virtual {v0, v1}, Landroid/view/InsetsState;->sourceAt(I)Landroid/view/InsetsSource;

    move-result-object v2

    .line 1528
    .local v2, "source":Landroid/view/InsetsSource;
    invoke-virtual {v2}, Landroid/view/InsetsSource;->getType()I

    move-result v3

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v4

    nop

    if-ne v3, v4, :cond_29

    .line 1529
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/view/InsetsSource;->hasFlags(I)Z

    move-result v3

    if-eqz v3, :cond_29

    .line 1530
    invoke-virtual {v2}, Landroid/view/InsetsSource;->isVisible()Z

    move-result v3

    if-eqz v3, :cond_29

    .line 1531
    return-object v2

    .line 1526
    .end local v2    # "source":Landroid/view/InsetsSource;
    :cond_29
    add-int/lit8 v1, v1, -0x1

    goto :goto_a

    :cond_2c
    nop

    .line 1534
    .end local v1    # "i":I
    const/4 v1, 0x0

    return-object v1
.end method

.method getFixedOrientationLetterboxAspectRatio(Landroid/content/res/Configuration;)F
    .registers 3
    .param p1, "parentConfiguration"    # Landroid/content/res/Configuration;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 958
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->shouldUseSplitScreenAspectRatio(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 959
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->getSplitScreenAspectRatio()F

    move-result v0

    goto :goto_1c

    .line 960
    :cond_b
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->shouldCreateCompatDisplayInsets()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 961
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getDefaultMinAspectRatioForUnresizableApps()F

    move-result v0

    goto :goto_1c

    .line 962
    :cond_18
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getDefaultMinAspectRatio()F

    move-result v0

    .line 958
    :goto_1c
    return v0
.end method

.method getFreeformCameraCompatMode()I
    .registers 2

    .line 734
    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mFreeformCameraCompatMode:I

    return v0
.end method

.method getHorizontalPositionMultiplier(Landroid/content/res/Configuration;)F
    .registers 4
    .param p1, "parentConfiguration"    # Landroid/content/res/Configuration;

    .line 933
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->isFullScreenAndBookModeEnabled()Z

    move-result v0

    .line 934
    .local v0, "bookModeEnabled":Z
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->isHorizontalReachabilityEnabled(Landroid/content/res/Configuration;)Z

    move-result v1

    if-eqz v1, :cond_11

    .line 937
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/LetterboxConfiguration;->getHorizontalMultiplierForReachability(Z)F

    move-result v1

    goto :goto_17

    .line 938
    :cond_11
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxHorizontalPositionMultiplier(Z)F

    move-result v1

    .line 934
    :goto_17
    return v1
.end method

.method getIsRelaunchingAfterRequestedOrientationChanged()Z
    .registers 2

    .line 1538
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mIsRelaunchingAfterRequestedOrientationChanged:Z

    return v0
.end method

.method getLetterboxBackgroundColor()Landroid/graphics/Color;
    .registers 7

    .line 1397
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->findMainWindow()Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 1398
    .local v0, "w":Lcom/android/server/wm/WindowState;
    if-eqz v0, :cond_e

    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->isLetterboxedForDisplayCutout()Z

    move-result v1

    if-eqz v1, :cond_f

    :cond_e
    goto :goto_78

    .line 1401
    :cond_f
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1402
    invoke-virtual {v1}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxBackgroundType()I

    move-result v1

    .line 1403
    .local v1, "letterboxBackgroundType":I
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v2, v2, Lcom/android/server/wm/ActivityRecord;->taskDescription:Landroid/app/ActivityManager$TaskDescription;

    .line 1404
    .local v2, "taskDescription":Landroid/app/ActivityManager$TaskDescription;
    packed-switch v1, :pswitch_data_80

    .line 1428
    new-instance v3, Ljava/lang/AssertionError;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Unexpected letterbox background type: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v3

    .line 1416
    :pswitch_33
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->hasWallpaperBackgroundForLetterbox()Z

    move-result v3

    if-eqz v3, :cond_40

    .line 1418
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v3}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxBackgroundColor()Landroid/graphics/Color;

    move-result-object v3

    return-object v3

    .line 1420
    :cond_40
    const-string v3, "ActivityTaskManager"

    const-string v4, "Wallpaper option is selected for letterbox background but blur is not supported by a device or not supported in the current window configuration or both alpha scrim and blur radius aren\'t provided so using solid color background"

    invoke-static {v3, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1424
    goto :goto_6a

    .line 1406
    :pswitch_48
    if-eqz v2, :cond_6a

    invoke-virtual {v2}, Landroid/app/ActivityManager$TaskDescription;->getBackgroundColorFloating()I

    move-result v3

    if-eqz v3, :cond_6a

    .line 1407
    invoke-virtual {v2}, Landroid/app/ActivityManager$TaskDescription;->getBackgroundColorFloating()I

    move-result v3

    invoke-static {v3}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v3

    return-object v3

    .line 1411
    :pswitch_59
    if-eqz v2, :cond_6a

    invoke-virtual {v2}, Landroid/app/ActivityManager$TaskDescription;->getBackgroundColor()I

    move-result v3

    if-eqz v3, :cond_6a

    .line 1412
    invoke-virtual {v2}, Landroid/app/ActivityManager$TaskDescription;->getBackgroundColor()I

    move-result v3

    invoke-static {v3}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v3

    return-object v3

    .line 1433
    :cond_6a
    :goto_6a
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v3}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxBackgroundColor()Landroid/graphics/Color;

    move-result-object v3

    return-object v3

    .line 1426
    :pswitch_71
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v3}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxBackgroundColor()Landroid/graphics/Color;

    move-result-object v3

    return-object v3

    .line 1399
    .end local v1    # "letterboxBackgroundType":I
    .end local v2    # "taskDescription":Landroid/app/ActivityManager$TaskDescription;
    :goto_78
    const/high16 v1, -0x1000000

    invoke-static {v1}, Landroid/graphics/Color;->valueOf(I)Landroid/graphics/Color;

    move-result-object v1

    return-object v1

    nop

    :pswitch_data_80
    .packed-switch 0x0
        :pswitch_71
        :pswitch_59
        :pswitch_48
        :pswitch_33
    .end packed-switch
.end method

.method getLetterboxDetails()Lcom/android/internal/statusbar/LetterboxDetails;
    .registers 6
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 1752
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->findMainWindow()Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 1753
    .local v0, "w":Lcom/android/server/wm/WindowState;
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    const/4 v2, 0x0

    if-eqz v1, :cond_13

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->isLetterboxedForDisplayCutout()Z

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    goto :goto_3e

    .line 1756
    :cond_14
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    .line 1757
    .local v1, "letterboxInnerBounds":Landroid/graphics/Rect;
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3}, Landroid/graphics/Rect;-><init>()V

    .line 1758
    .local v3, "letterboxOuterBounds":Landroid/graphics/Rect;
    invoke-virtual {p0, v1}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxInnerBounds(Landroid/graphics/Rect;)V

    .line 1759
    invoke-direct {p0, v3}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxOuterBounds(Landroid/graphics/Rect;)V

    .line 1761
    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_30

    invoke-virtual {v3}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_31

    :cond_30
    goto :goto_3d

    .line 1765
    :cond_31
    new-instance v2, Lcom/android/internal/statusbar/LetterboxDetails;

    iget-object v4, v0, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget-object v4, v4, Landroid/view/WindowManager$LayoutParams;->insetsFlags:Landroid/view/InsetsFlags;

    iget v4, v4, Landroid/view/InsetsFlags;->appearance:I

    invoke-direct {v2, v1, v3, v4}, Lcom/android/internal/statusbar/LetterboxDetails;-><init>(Landroid/graphics/Rect;Landroid/graphics/Rect;I)V

    return-object v2

    .line 1762
    :goto_3d
    return-object v2

    .line 1754
    .end local v1    # "letterboxInnerBounds":Landroid/graphics/Rect;
    .end local v3    # "letterboxOuterBounds":Landroid/graphics/Rect;
    :goto_3e
    return-object v2
.end method

.method getLetterboxInnerBounds(Landroid/graphics/Rect;)V
    .registers 3
    .param p1, "outBounds"    # Landroid/graphics/Rect;

    .line 760
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    if-eqz v0, :cond_19

    .line 761
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->getInnerFrame()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 762
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->findMainWindow()Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 763
    .local v0, "w":Lcom/android/server/wm/WindowState;
    if-eqz v0, :cond_18

    .line 764
    invoke-direct {p0, v0, p1}, Lcom/android/server/wm/LetterboxUiController;->adjustBoundsForTaskbar(Lcom/android/server/wm/WindowState;Landroid/graphics/Rect;)V

    .line 766
    .end local v0    # "w":Lcom/android/server/wm/WindowState;
    :cond_18
    goto :goto_1c

    .line 767
    :cond_19
    invoke-virtual {p1}, Landroid/graphics/Rect;->setEmpty()V

    .line 769
    :goto_1c
    return-void
.end method

.method getLetterboxInsets()Landroid/graphics/Rect;
    .registers 2

    .line 751
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    if-eqz v0, :cond_b

    .line 752
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->getInsets()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0

    .line 754
    :cond_b
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    return-object v0
.end method

.method getLetterboxParentSurface()Landroid/view/SurfaceControl;
    .registers 2

    .line 879
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isInLetterboxAnimation()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 880
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    return-object v0

    .line 882
    :cond_13
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v0

    return-object v0
.end method

.method getLetterboxPositionForHorizontalReachability()I
    .registers 3

    .line 1215
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->isFullScreenAndBookModeEnabled()Z

    move-result v0

    .line 1216
    .local v0, "isInFullScreenBookMode":Z
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxPositionForHorizontalReachability(Z)I

    move-result v1

    return v1
.end method

.method getLetterboxPositionForLogging()I
    .registers 4

    .line 1721
    const/4 v0, 0x0

    .line 1722
    .local v0, "positionToLog":I
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isHorizontalReachabilityEnabled()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1723
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxConfiguration()Lcom/android/server/wm/LetterboxConfiguration;

    move-result-object v1

    .line 1725
    const/4 v2, 0x0

    invoke-direct {p0, v2}, Lcom/android/server/wm/LetterboxUiController;->isDisplayFullScreenAndInPosture(Z)Z

    move-result v2

    .line 1724
    invoke-virtual {v1, v2}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxPositionForHorizontalReachability(Z)I

    move-result v1

    .line 1726
    .local v1, "letterboxPositionForHorizontalReachability":I
    invoke-direct {p0, v1}, Lcom/android/server/wm/LetterboxUiController;->letterboxHorizontalReachabilityPositionToLetterboxPosition(I)I

    move-result v0

    .line 1728
    .end local v1    # "letterboxPositionForHorizontalReachability":I
    :cond_18
    goto :goto_30

    :cond_19
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isVerticalReachabilityEnabled()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 1729
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxConfiguration()Lcom/android/server/wm/LetterboxConfiguration;

    move-result-object v1

    .line 1731
    const/4 v2, 0x1

    invoke-direct {p0, v2}, Lcom/android/server/wm/LetterboxUiController;->isDisplayFullScreenAndInPosture(Z)Z

    move-result v2

    .line 1730
    invoke-virtual {v1, v2}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxPositionForVerticalReachability(Z)I

    move-result v1

    .line 1732
    .local v1, "letterboxPositionForVerticalReachability":I
    invoke-direct {p0, v1}, Lcom/android/server/wm/LetterboxUiController;->letterboxVerticalReachabilityPositionToLetterboxPosition(I)I

    move-result v0

    .line 1735
    .end local v1    # "letterboxPositionForVerticalReachability":I
    :goto_30
    return v0
.end method

.method getLetterboxPositionForVerticalReachability()I
    .registers 3

    .line 1208
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->isDisplayFullScreenAndSeparatingHinge()Z

    move-result v0

    .line 1209
    .local v0, "isInFullScreenTabletopMode":Z
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxPositionForVerticalReachability(Z)I

    move-result v1

    return v1
.end method

.method getResources()Landroid/content/res/Resources;
    .registers 2

    .line 1203
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/WindowContainer;->mWmService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    return-object v0
.end method

.method getRoundedCornersRadius(Lcom/android/server/wm/WindowState;)I
    .registers 5
    .param p1, "mainWindow"    # Lcom/android/server/wm/WindowState;

    .line 1501
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->requiresRoundedCorners(Lcom/android/server/wm/WindowState;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 1502
    const/4 v0, 0x0

    return v0

    .line 1506
    :cond_8
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxActivityCornersRadius()I

    move-result v0

    if-ltz v0, :cond_17

    .line 1507
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxActivityCornersRadius()I

    move-result v0

    .local v0, "radius":I
    goto :goto_2b

    .line 1509
    .end local v0    # "radius":I
    :cond_17
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getInsetsState()Landroid/view/InsetsState;

    move-result-object v0

    .line 1510
    .local v0, "insetsState":Landroid/view/InsetsState;
    nop

    .line 1511
    const/4 v1, 0x3

    invoke-direct {p0, v0, v1}, Lcom/android/server/wm/LetterboxUiController;->getInsetsStateCornerRadius(Landroid/view/InsetsState;I)I

    move-result v1

    .line 1512
    const/4 v2, 0x2

    invoke-direct {p0, v0, v2}, Lcom/android/server/wm/LetterboxUiController;->getInsetsStateCornerRadius(Landroid/view/InsetsState;I)I

    move-result v2

    .line 1510
    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    move v0, v1

    .line 1515
    .local v0, "radius":I
    :goto_2b
    iget v1, p1, Lcom/android/server/wm/WindowState;->mInvGlobalScale:F

    .line 1516
    .local v1, "scale":F
    const/high16 v2, 0x3f800000    # 1.0f

    cmpl-float v2, v1, v2

    if-eqz v2, :cond_3c

    const/4 v2, 0x0

    cmpl-float v2, v1, v2

    if-lez v2, :cond_3c

    int-to-float v2, v0

    mul-float/2addr v2, v1

    float-to-int v2, v2

    goto :goto_3d

    :cond_3c
    move v2, v0

    :goto_3d
    return v2
.end method

.method getSetOrientationRequestCounter()I
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 429
    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mSetOrientationRequestCounter:I

    return v0
.end method

.method getSplitScreenAspectRatio()F
    .registers 9

    .line 1075
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 1076
    .local v0, "displayArea":Lcom/android/server/wm/DisplayArea;
    if-nez v0, :cond_d

    .line 1077
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getDefaultMinAspectRatioForUnresizableApps()F

    move-result v1

    return v1

    .line 1079
    :cond_d
    nop

    .line 1080
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x105015d

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 1081
    .local v1, "dividerWindowWidth":I
    nop

    .line 1082
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x105015c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    .line 1083
    .local v2, "dividerInsets":I
    mul-int/lit8 v3, v2, 0x2

    sub-int v3, v1, v3

    .line 1084
    .local v3, "dividerSize":I
    new-instance v4, Landroid/graphics/Rect;

    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->getWindowConfiguration()Landroid/app/WindowConfiguration;

    move-result-object v5

    invoke-virtual {v5}, Landroid/app/WindowConfiguration;->getAppBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 1085
    .local v4, "bounds":Landroid/graphics/Rect;
    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v6

    const/4 v7, 0x0

    if-lt v5, v6, :cond_4d

    .line 1086
    div-int/lit8 v5, v3, 0x2

    invoke-virtual {v4, v5, v7}, Landroid/graphics/Rect;->inset(II)V

    .line 1087
    invoke-virtual {v4}, Landroid/graphics/Rect;->centerX()I

    move-result v5

    iput v5, v4, Landroid/graphics/Rect;->right:I

    goto :goto_58

    .line 1089
    :cond_4d
    div-int/lit8 v5, v3, 0x2

    invoke-virtual {v4, v7, v5}, Landroid/graphics/Rect;->inset(II)V

    .line 1090
    invoke-virtual {v4}, Landroid/graphics/Rect;->centerY()I

    move-result v5

    iput v5, v4, Landroid/graphics/Rect;->bottom:I

    .line 1092
    :goto_58
    invoke-static {v4}, Lcom/android/server/wm/ActivityRecord;->computeAspectRatio(Landroid/graphics/Rect;)F

    move-result v5

    return v5
.end method

.method getUserMinAspectRatio()F
    .registers 4

    .line 1156
    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    packed-switch v0, :pswitch_data_34

    .line 1168
    new-instance v0, Ljava/lang/AssertionError;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unexpected user min aspect ratio override: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 1166
    :pswitch_1e
    const/high16 v0, 0x3fc00000    # 1.5f

    return v0

    .line 1162
    :pswitch_21
    const v0, 0x3fe38e39

    return v0

    .line 1164
    :pswitch_25
    const v0, 0x3faaaaab

    return v0

    .line 1158
    :pswitch_29
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->getDisplaySizeMinAspectRatio()F

    move-result v0

    return v0

    .line 1160
    :pswitch_2e
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->getSplitScreenAspectRatio()F

    move-result v0

    return v0

    nop

    :pswitch_data_34
    .packed-switch 0x1
        :pswitch_2e
        :pswitch_29
        :pswitch_25
        :pswitch_21
        :pswitch_1e
    .end packed-switch
.end method

.method getUserMinAspectRatioOverrideCode()I
    .registers 4
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1176
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/ActivityRecord;->mAtmService:Lcom/android/server/wm/ActivityTaskManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityTaskManagerService;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/ActivityRecord;->packageName:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget v2, v2, Lcom/android/server/wm/ActivityRecord;->mUserId:I

    .line 1177
    invoke-interface {v0, v1, v2}, Landroid/content/pm/IPackageManager;->getUserMinAspectRatio(Ljava/lang/String;I)I

    move-result v0
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_14} :catch_15

    .line 1176
    return v0

    .line 1178
    :catch_15
    move-exception v0

    .line 1179
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Exception thrown retrieving aspect ratio user override "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ActivityTaskManager"

    invoke-static {v2, v1, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1181
    .end local v0    # "e":Landroid/os/RemoteException;
    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    return v0
.end method

.method getVerticalPositionMultiplier(Landroid/content/res/Configuration;)F
    .registers 4
    .param p1, "parentConfiguration"    # Landroid/content/res/Configuration;

    .line 949
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/wm/LetterboxUiController;->isDisplayFullScreenAndInPosture(Z)Z

    move-result v0

    .line 950
    .local v0, "tabletopMode":Z
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->isVerticalReachabilityEnabled(Landroid/content/res/Configuration;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 953
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/LetterboxConfiguration;->getVerticalMultiplierForReachability(Z)F

    move-result v1

    goto :goto_18

    .line 954
    :cond_12
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v1, v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxVerticalPositionMultiplier(Z)F

    move-result v1

    .line 950
    :goto_18
    return v1
.end method

.method handleHorizontalDoubleTap(I)V
    .registers 6
    .param p1, "x"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1222
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isHorizontalReachabilityEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isInTransition()Z

    move-result v0

    if-eqz v0, :cond_10

    :cond_e
    goto/16 :goto_7a

    .line 1226
    :cond_10
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->getInnerFrame()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->left:I

    if-gt v0, p1, :cond_25

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->getInnerFrame()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->right:I

    if-lt v0, p1, :cond_25

    .line 1228
    return-void

    .line 1231
    :cond_25
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->isDisplayFullScreenAndSeparatingHinge()Z

    move-result v0

    const/4 v1, 0x1

    nop

    if-eqz v0, :cond_37

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1232
    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getIsAutomaticReachabilityInBookModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_37

    move v0, v1

    goto :goto_38

    :cond_37
    const/4 v0, 0x0

    :goto_38
    nop

    .line 1233
    .local v0, "isInFullScreenBookMode":Z
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1234
    invoke-virtual {v2, v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxPositionForHorizontalReachability(Z)I

    move-result v2

    .line 1235
    .local v2, "letterboxPositionForHorizontalReachability":I
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v3}, Lcom/android/server/wm/Letterbox;->getInnerFrame()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->left:I

    if-le v3, p1, :cond_5a

    .line 1237
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v3, v0}, Lcom/android/server/wm/LetterboxConfiguration;->movePositionForHorizontalReachabilityToNextLeftStop(Z)V

    .line 1241
    if-ne v2, v1, :cond_52

    .line 1242
    move v3, v1

    goto :goto_53

    .line 1243
    :cond_52
    const/4 v3, 0x4

    :goto_53
    nop

    .line 1244
    .local v3, "changeToLog":I
    invoke-direct {p0, v3}, Lcom/android/server/wm/LetterboxUiController;->logLetterboxPositionChange(I)V

    .line 1245
    iput-boolean v1, p0, Lcom/android/server/wm/LetterboxUiController;->mDoubleTapEvent:Z

    .line 1246
    .end local v3    # "changeToLog":I
    :cond_59
    goto :goto_74

    :cond_5a
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v3}, Lcom/android/server/wm/Letterbox;->getInnerFrame()Landroid/graphics/Rect;

    move-result-object v3

    iget v3, v3, Landroid/graphics/Rect;->right:I

    if-ge v3, p1, :cond_59

    .line 1248
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v3, v0}, Lcom/android/server/wm/LetterboxConfiguration;->movePositionForHorizontalReachabilityToNextRightStop(Z)V

    .line 1252
    if-ne v2, v1, :cond_6d

    .line 1253
    const/4 v3, 0x3

    goto :goto_6e

    .line 1254
    :cond_6d
    const/4 v3, 0x2

    :goto_6e
    nop

    .line 1255
    .restart local v3    # "changeToLog":I
    invoke-direct {p0, v3}, Lcom/android/server/wm/LetterboxUiController;->logLetterboxPositionChange(I)V

    .line 1256
    iput-boolean v1, p0, Lcom/android/server/wm/LetterboxUiController;->mDoubleTapEvent:Z

    .line 1259
    .end local v3    # "changeToLog":I
    :goto_74
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->recomputeConfiguration()V

    .line 1260
    return-void

    .line 1223
    .end local v0    # "isInFullScreenBookMode":Z
    .end local v2    # "letterboxPositionForHorizontalReachability":I
    :goto_7a
    return-void
.end method

.method handleVerticalDoubleTap(I)V
    .registers 6
    .param p1, "y"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1264
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isVerticalReachabilityEnabled()Z

    move-result v0

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isInTransition()Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_e
    goto :goto_6b

    .line 1268
    :cond_f
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->getInnerFrame()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->top:I

    if-gt v0, p1, :cond_24

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->getInnerFrame()Landroid/graphics/Rect;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    if-lt v0, p1, :cond_24

    .line 1270
    return-void

    .line 1272
    :cond_24
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->isDisplayFullScreenAndSeparatingHinge()Z

    move-result v0

    .line 1273
    .local v0, "isInFullScreenTabletopMode":Z
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1274
    invoke-virtual {v1, v0}, Lcom/android/server/wm/LetterboxConfiguration;->getLetterboxPositionForVerticalReachability(Z)I

    move-result v1

    .line 1275
    .local v1, "letterboxPositionForVerticalReachability":I
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v2}, Lcom/android/server/wm/Letterbox;->getInnerFrame()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->top:I

    const/4 v3, 0x1

    if-le v2, p1, :cond_4b

    .line 1277
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v2, v0}, Lcom/android/server/wm/LetterboxConfiguration;->movePositionForVerticalReachabilityToNextTopStop(Z)V

    .line 1281
    if-ne v1, v3, :cond_42

    .line 1282
    const/4 v2, 0x5

    goto :goto_44

    .line 1283
    :cond_42
    const/16 v2, 0x8

    :goto_44
    nop

    .line 1284
    .local v2, "changeToLog":I
    invoke-direct {p0, v2}, Lcom/android/server/wm/LetterboxUiController;->logLetterboxPositionChange(I)V

    .line 1285
    iput-boolean v3, p0, Lcom/android/server/wm/LetterboxUiController;->mDoubleTapEvent:Z

    .line 1286
    .end local v2    # "changeToLog":I
    :cond_4a
    goto :goto_65

    :cond_4b
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v2}, Lcom/android/server/wm/Letterbox;->getInnerFrame()Landroid/graphics/Rect;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Rect;->bottom:I

    if-ge v2, p1, :cond_4a

    .line 1288
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v2, v0}, Lcom/android/server/wm/LetterboxConfiguration;->movePositionForVerticalReachabilityToNextBottomStop(Z)V

    .line 1292
    if-ne v1, v3, :cond_5e

    .line 1293
    const/4 v2, 0x7

    goto :goto_5f

    .line 1294
    :cond_5e
    const/4 v2, 0x6

    :goto_5f
    nop

    .line 1295
    .restart local v2    # "changeToLog":I
    invoke-direct {p0, v2}, Lcom/android/server/wm/LetterboxUiController;->logLetterboxPositionChange(I)V

    .line 1296
    iput-boolean v3, p0, Lcom/android/server/wm/LetterboxUiController;->mDoubleTapEvent:Z

    .line 1299
    .end local v2    # "changeToLog":I
    :goto_65
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->recomputeConfiguration()V

    .line 1300
    return-void

    .line 1265
    .end local v0    # "isInFullScreenTabletopMode":Z
    .end local v1    # "letterboxPositionForVerticalReachability":I
    :goto_6b
    return-void
.end method

.method hasFullscreenOverride()Z
    .registers 2

    .line 1152
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->shouldApplyUserFullscreenOverride()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isSystemOverrideToFullscreenEnabled()Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method hasWallpaperBackgroundForLetterbox()Z
    .registers 2

    .line 746
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mShowWallpaperForLetterboxBackground:Z

    return v0
.end method

.method isCameraCompatSplitScreenAspectRatioAllowed()Z
    .registers 2

    .line 982
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->isCameraCompatSplitScreenAspectRatioEnabled()Z

    move-result v0

    nop

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 983
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->shouldCreateCompatDisplayInsets()Z

    move-result v0

    if-nez v0, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    .line 982
    :goto_14
    return v0
.end method

.method isFromDoubleTap()Z
    .registers 3

    .line 873
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mDoubleTapEvent:Z

    .line 874
    .local v0, "isFromDoubleTap":Z
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/wm/LetterboxUiController;->mDoubleTapEvent:Z

    .line 875
    return v0
.end method

.method isFullyTransparentBarAllowed(Landroid/graphics/Rect;)Z
    .registers 3
    .param p1, "rect"    # Landroid/graphics/Rect;

    .line 785
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/Letterbox;->notIntersectsOrFullyContains(Landroid/graphics/Rect;)Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method isHorizontalReachabilityEnabled()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1334
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wm/LetterboxUiController;->isHorizontalReachabilityEnabled(Landroid/content/res/Configuration;)Z

    move-result v0

    return v0
.end method

.method isHorizontalThinLetterboxed()Z
    .registers 6

    .line 1033
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getThinLetterboxWidthPx()I

    move-result v0

    .line 1034
    .local v0, "thinWidth":I
    const/4 v1, 0x0

    if-gez v0, :cond_a

    .line 1035
    return v1

    .line 1037
    :cond_a
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 1038
    .local v2, "task":Lcom/android/server/wm/Task;
    if-nez v2, :cond_13

    .line 1039
    return v1

    .line 1041
    :cond_13
    nop

    .line 1042
    invoke-virtual {v2}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v3

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v4}, Lcom/android/server/wm/ActivityRecord;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->width()I

    move-result v4

    sub-int/2addr v3, v4

    .line 1041
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    .line 1043
    .local v3, "padding":I
    if-gt v3, v0, :cond_30

    const/4 v1, 0x1

    :cond_30
    return v1
.end method

.method isLetterboxDoubleTapEducationEnabled()Z
    .registers 2

    .line 1338
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isHorizontalReachabilityEnabled()Z

    move-result v0

    if-nez v0, :cond_c

    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isVerticalReachabilityEnabled()Z

    move-result v0

    if-eqz v0, :cond_d

    :cond_c
    goto :goto_f

    :cond_d
    const/4 v0, 0x0

    goto :goto_10

    :goto_f
    const/4 v0, 0x1

    :goto_10
    return v0
.end method

.method isLetterboxEducationEnabled()Z
    .registers 2

    .line 974
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getIsEducationEnabled()Z

    move-result v0

    return v0
.end method

.method isOverrideOrientationOnlyForCameraEnabled()Z
    .registers 2

    .line 649
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideOrientationOnlyForCameraEnabled:Z

    return v0
.end method

.method isOverrideRespectRequestedOrientationEnabled()Z
    .registers 2

    .line 538
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideRespectRequestedOrientationEnabled:Z

    return v0
.end method

.method isRefreshRequested()Z
    .registers 2

    .line 530
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mIsRefreshRequested:Z

    return v0
.end method

.method isSystemOverrideToFullscreenEnabled()Z
    .registers 3

    .line 1144
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mIsSystemOverrideToFullscreenEnabled:Z

    nop

    if-eqz v0, :cond_18

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowOrientationOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 1145
    invoke-virtual {v0}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->isFalse()Z

    move-result v0

    if-nez v0, :cond_18

    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    if-eqz v0, :cond_16

    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_18

    :cond_16
    const/4 v0, 0x1

    goto :goto_19

    :cond_18
    const/4 v0, 0x0

    .line 1144
    :goto_19
    return v0
.end method

.method isUserFullscreenOverrideEnabled()Z
    .registers 2

    .line 1125
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowUserAspectRatioOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    invoke-virtual {v0}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->isFalse()Z

    move-result v0

    nop

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowUserAspectRatioFullscreenOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 1126
    invoke-virtual {v0}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->isFalse()Z

    move-result v0

    nop

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1127
    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->isUserAppAspectRatioFullscreenEnabled()Z

    move-result v0

    if-nez v0, :cond_1b

    goto :goto_1d

    .line 1130
    :cond_1b
    const/4 v0, 0x1

    return v0

    .line 1128
    :cond_1d
    :goto_1d
    const/4 v0, 0x0

    return v0
.end method

.method isVerticalReachabilityEnabled()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1373
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/ConfigurationContainer;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wm/LetterboxUiController;->isVerticalReachabilityEnabled(Landroid/content/res/Configuration;)Z

    move-result v0

    return v0
.end method

.method isVerticalThinLetterboxed()Z
    .registers 6

    .line 1016
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->getThinLetterboxHeightPx()I

    move-result v0

    .line 1017
    .local v0, "thinHeight":I
    const/4 v1, 0x0

    if-gez v0, :cond_a

    .line 1018
    return v1

    .line 1020
    :cond_a
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v2

    .line 1021
    .local v2, "task":Lcom/android/server/wm/Task;
    if-nez v2, :cond_13

    .line 1022
    return v1

    .line 1024
    :cond_13
    nop

    .line 1025
    invoke-virtual {v2}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v3

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v4}, Lcom/android/server/wm/ActivityRecord;->getBounds()Landroid/graphics/Rect;

    move-result-object v4

    invoke-virtual {v4}, Landroid/graphics/Rect;->height()I

    move-result v4

    sub-int/2addr v3, v4

    .line 1024
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    .line 1026
    .local v3, "padding":I
    if-gt v3, v0, :cond_30

    const/4 v1, 0x1

    :cond_30
    return v1
.end method

.method layoutLetterboxIfNeeded(Lcom/android/server/wm/WindowState;)V
    .registers 14
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 805
    invoke-static {p1}, Lcom/android/server/wm/LetterboxUiController;->shouldNotLayoutLetterbox(Lcom/android/server/wm/WindowState;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 806
    return-void

    .line 808
    :cond_7
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->updateRoundedCornersIfNeeded(Lcom/android/server/wm/WindowState;)V

    .line 809
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->updateWallpaperForLetterbox(Lcom/android/server/wm/WindowState;)V

    .line 810
    invoke-virtual {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->shouldShowLetterboxUi(Lcom/android/server/wm/WindowState;)Z

    move-result v0

    if-eqz v0, :cond_f3

    .line 811
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    if-nez v0, :cond_81

    .line 812
    new-instance v0, Lcom/android/server/wm/Letterbox;

    new-instance v2, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda7;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, v1, Lcom/android/server/wm/WindowContainer;->mWmService:Lcom/android/server/wm/WindowManagerService;

    iget-object v3, v1, Lcom/android/server/wm/WindowManagerService;->mTransactionFactory:Ljava/util/function/Supplier;

    new-instance v4, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda8;

    invoke-direct {v4, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    new-instance v5, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda9;

    invoke-direct {v5, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    new-instance v6, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda10;

    invoke-direct {v6, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda10;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    new-instance v7, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda11;

    invoke-direct {v7, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda11;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    new-instance v8, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda12;

    invoke-direct {v8, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    new-instance v9, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda13;

    invoke-direct {v9, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda13;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    new-instance v10, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda14;

    invoke-direct {v10, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    new-instance v11, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda15;

    invoke-direct {v11, p0}, Lcom/android/server/wm/LetterboxUiController$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wm/LetterboxUiController;)V

    move-object v1, v0

    invoke-direct/range {v1 .. v11}, Lcom/android/server/wm/Letterbox;-><init>(Ljava/util/function/Supplier;Ljava/util/function/Supplier;Ljava/util/function/BooleanSupplier;Ljava/util/function/Supplier;Ljava/util/function/BooleanSupplier;Ljava/util/function/IntSupplier;Ljava/util/function/DoubleSupplier;Ljava/util/function/IntConsumer;Ljava/util/function/IntConsumer;Ljava/util/function/Supplier;)V

    iput-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    .line 822
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/Letterbox;->attachInput(Lcom/android/server/wm/WindowState;)V

    .line 823
    sget-boolean v0, Landroid/os/Build;->IS_USER:Z

    if-nez v0, :cond_81

    .line 824
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Show LetterBox: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", reason="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 825
    invoke-direct {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->getLetterboxReasonString(Lcom/android/server/wm/WindowState;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 824
    const-string v1, "ActivityTaskManager"

    invoke-static {v1, v0}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 829
    :cond_81
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isInLetterboxAnimation()Z

    move-result v0

    if-eqz v0, :cond_95

    .line 831
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mTmpPoint:Landroid/graphics/Point;

    invoke-virtual {v0, v1}, Lcom/android/server/wm/ConfigurationContainer;->getPosition(Landroid/graphics/Point;)V

    goto :goto_9c

    .line 833
    :cond_95
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mTmpPoint:Landroid/graphics/Point;

    invoke-virtual {v0, v1}, Lcom/android/server/wm/ConfigurationContainer;->getPosition(Landroid/graphics/Point;)V

    .line 841
    :goto_9c
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowToken;->getFixedRotationTransformDisplayBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 842
    .local v0, "transformedBounds":Landroid/graphics/Rect;
    if-eqz v0, :cond_a6

    .line 843
    move-object v1, v0

    goto :goto_c7

    .line 844
    :cond_a6
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ConfigurationContainer;->inMultiWindowMode()Z

    move-result v1

    if-eqz v1, :cond_b9

    .line 845
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getTaskFragment()Lcom/android/server/wm/TaskFragment;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    goto :goto_c7

    .line 846
    :cond_b9
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getRootTask()Lcom/android/server/wm/Task;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->getParent()Lcom/android/server/wm/WindowContainer;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/server/wm/ConfigurationContainer;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    :goto_c7
    nop

    .line 860
    .local v1, "spaceToFill":Landroid/graphics/Rect;
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v2, v2, Lcom/android/server/wm/ActivityRecord;->mTransparentPolicy:Lcom/android/server/wm/TransparentPolicy;

    invoke-virtual {v2}, Lcom/android/server/wm/TransparentPolicy;->isRunning()Z

    move-result v2

    if-eqz v2, :cond_d9

    .line 861
    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v2}, Lcom/android/server/wm/ActivityRecord;->getBounds()Landroid/graphics/Rect;

    move-result-object v2

    goto :goto_dd

    :cond_d9
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getFrame()Landroid/graphics/Rect;

    move-result-object v2

    .line 862
    .local v2, "innerFrame":Landroid/graphics/Rect;
    :goto_dd
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mTmpPoint:Landroid/graphics/Point;

    invoke-virtual {v3, v1, v2, v4}, Lcom/android/server/wm/Letterbox;->layout(Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Point;)V

    .line 863
    iget-boolean v3, p0, Lcom/android/server/wm/LetterboxUiController;->mDoubleTapEvent:Z

    if-eqz v3, :cond_f2

    .line 865
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->getTask()Lcom/android/server/wm/Task;

    move-result-object v3

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lcom/android/server/wm/Task;->dispatchTaskInfoChangedIfNeeded(Z)V

    .line 867
    .end local v0    # "transformedBounds":Landroid/graphics/Rect;
    .end local v1    # "spaceToFill":Landroid/graphics/Rect;
    .end local v2    # "innerFrame":Landroid/graphics/Rect;
    :cond_f2
    goto :goto_fc

    :cond_f3
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    if-eqz v0, :cond_f2

    .line 868
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->hide()V

    .line 870
    :goto_fc
    return-void
.end method

.method onMovedToDisplay(I)V
    .registers 3
    .param p1, "displayId"    # I

    .line 328
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    if-eqz v0, :cond_9

    .line 329
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/Letterbox;->onMovedToDisplay(I)V

    .line 331
    :cond_9
    return-void
.end method

.method overrideOrientationIfNeeded(I)I
    .registers 12
    .param p1, "candidate"    # I

    .line 562
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 563
    .local v0, "displayContent":Lcom/android/server/wm/DisplayContent;
    const/4 v1, 0x1

    if-eqz v0, :cond_f

    .line 564
    invoke-virtual {v0}, Lcom/android/server/wm/DisplayArea;->getIgnoreOrientationRequest()Z

    move-result v2

    if-eqz v2, :cond_f

    move v2, v1

    goto :goto_10

    :cond_f
    const/4 v2, 0x0

    :goto_10
    nop

    .line 565
    .local v2, "isIgnoreOrientationRequestEnabled":Z
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->shouldApplyUserFullscreenOverride()Z

    move-result v3

    const-string v4, " by user aspect ratio settings."

    const-string v5, "Requested orientation "

    const/4 v6, 0x2

    const-string v7, " is overridden to "

    const-string v8, " for "

    const-string v9, "ActivityTaskManager"

    if-eqz v3, :cond_58

    if-eqz v2, :cond_58

    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 571
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->isCameraActive()Z

    move-result v3

    if-nez v3, :cond_58

    .line 572
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 574
    invoke-static {v6}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 572
    invoke-static {v9, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    return v6

    .line 581
    :cond_58
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v3, v3, Lcom/android/server/wm/WindowContainer;->mWmService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v3, p1}, Lcom/android/server/wm/WindowManagerService;->mapOrientationRequest(I)I

    move-result p1

    .line 583
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->shouldApplyUserMinAspectRatioOverride()Z

    move-result v3

    if-eqz v3, :cond_9c

    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->isFixedOrientation(I)Z

    move-result v3

    if-eqz v3, :cond_70

    const/16 v3, 0xe

    if-ne p1, v3, :cond_9c

    .line 585
    :cond_70
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 587
    invoke-static {v1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 585
    invoke-static {v9, v3}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 589
    return v1

    .line 592
    :cond_9c
    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowOrientationOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    invoke-virtual {v3}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->isFalse()Z

    move-result v3

    if-eqz v3, :cond_a5

    .line 593
    return p1

    .line 596
    :cond_a5
    iget-boolean v3, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideOrientationOnlyForCameraEnabled:Z

    if-eqz v3, :cond_bb

    if-eqz v0, :cond_bb

    iget-object v3, v0, Lcom/android/server/wm/DisplayContent;->mDisplayRotationCompatPolicy:Lcom/android/server/wm/DisplayRotationCompatPolicy;

    nop

    if-eqz v3, :cond_ba

    iget-object v3, v0, Lcom/android/server/wm/DisplayContent;->mDisplayRotationCompatPolicy:Lcom/android/server/wm/DisplayRotationCompatPolicy;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 599
    invoke-virtual {v3, v4}, Lcom/android/server/wm/DisplayRotationCompatPolicy;->isActivityEligibleForOrientationOverride(Lcom/android/server/wm/ActivityRecord;)Z

    move-result v3

    if-nez v3, :cond_bb

    .line 600
    :cond_ba
    return p1

    .line 606
    :cond_bb
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isSystemOverrideToFullscreenEnabled()Z

    move-result v3

    const-string v4, "Requested orientation  "

    if-eqz v3, :cond_f6

    if-eqz v2, :cond_f6

    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 612
    invoke-virtual {v3}, Lcom/android/server/wm/ActivityRecord;->isCameraActive()Z

    move-result v3

    if-nez v3, :cond_f6

    .line 613
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 615
    invoke-static {v6}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 613
    invoke-static {v9, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 616
    return v6

    .line 619
    :cond_f6
    iget-boolean v3, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideToReverseLandscapeOrientationEnabled:Z

    if-eqz v3, :cond_12f

    .line 620
    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->isFixedOrientationLandscape(I)Z

    move-result v3

    if-nez v3, :cond_104

    iget-boolean v3, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideAnyOrientationEnabled:Z

    if-eqz v3, :cond_12f

    .line 621
    :cond_104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 623
    const/16 v3, 0x8

    invoke-static {v3}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 621
    invoke-static {v9, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 624
    return v3

    .line 627
    :cond_12f
    iget-boolean v3, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideAnyOrientationEnabled:Z

    if-nez v3, :cond_13a

    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->isFixedOrientation(I)Z

    move-result v3

    if-eqz v3, :cond_13a

    .line 628
    return p1

    .line 631
    :cond_13a
    iget-boolean v3, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideToPortraitOrientationEnabled:Z

    if-eqz v3, :cond_167

    .line 632
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 634
    invoke-static {v1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 632
    invoke-static {v9, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    return v1

    .line 638
    :cond_167
    iget-boolean v1, p0, Lcom/android/server/wm/LetterboxUiController;->mIsOverrideToNosensorOrientationEnabled:Z

    if-eqz v1, :cond_195

    .line 639
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 641
    const/4 v3, 0x5

    invoke-static {v3}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 639
    invoke-static {v9, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 642
    return v3

    .line 645
    :cond_195
    return p1
.end method

.method recomputeConfigurationForCameraCompatIfNeeded()V
    .registers 2

    .line 966
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isOverrideOrientationOnlyForCameraEnabled()Z

    move-result v0

    if-nez v0, :cond_12

    .line 967
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isCameraCompatSplitScreenAspectRatioAllowed()Z

    move-result v0

    if-nez v0, :cond_12

    .line 968
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->shouldOverrideMinAspectRatioForCamera()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 969
    :cond_12
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->recomputeConfiguration()V

    .line 971
    :cond_17
    return-void
.end method

.method setFreeformCameraCompatMode(I)V
    .registers 2
    .param p1, "freeformCameraCompatMode"    # I

    .line 738
    iput p1, p0, Lcom/android/server/wm/LetterboxUiController;->mFreeformCameraCompatMode:I

    .line 739
    return-void
.end method

.method setIsRefreshRequested(Z)V
    .registers 2
    .param p1, "isRequested"    # Z

    .line 534
    iput-boolean p1, p0, Lcom/android/server/wm/LetterboxUiController;->mIsRefreshRequested:Z

    .line 535
    return-void
.end method

.method setRelaunchingAfterRequestedOrientationChanged(Z)V
    .registers 2
    .param p1, "isRelaunching"    # Z

    .line 523
    iput-boolean p1, p0, Lcom/android/server/wm/LetterboxUiController;->mIsRelaunchingAfterRequestedOrientationChanged:Z

    .line 524
    return-void
.end method

.method shouldApplyFreeformTreatmentForCameraCompat()Z
    .registers 3

    .line 718
    invoke-static {}, Lcom/android/window/flags/Flags;->cameraCompatForFreeform()Z

    move-result v0

    if-eqz v0, :cond_11

    const-wide/32 v0, 0x12c5ed24

    invoke-direct {p0, v0, v1}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v0

    if-nez v0, :cond_11

    const/4 v0, 0x1

    goto :goto_12

    :cond_11
    const/4 v0, 0x0

    :goto_12
    return v0
.end method

.method shouldApplyUserFullscreenOverride()Z
    .registers 4

    .line 1134
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->isUserFullscreenOverrideEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    .line 1135
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->getUserMinAspectRatioOverrideCode()I

    move-result v0

    iput v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    .line 1137
    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    const/4 v2, 0x6

    if-ne v0, v2, :cond_13

    const/4 v1, 0x1

    :cond_13
    return v1

    .line 1140
    :cond_14
    return v1
.end method

.method shouldApplyUserMinAspectRatioOverride()Z
    .registers 4

    .line 1113
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->shouldEnableUserAspectRatioSettings()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 1114
    return v1

    .line 1117
    :cond_8
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->getUserMinAspectRatioOverrideCode()I

    move-result v0

    iput v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    .line 1119
    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    if-eqz v0, :cond_1d

    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    const/4 v2, 0x7

    if-eq v0, v2, :cond_1d

    iget v0, p0, Lcom/android/server/wm/LetterboxUiController;->mUserAspectRatio:I

    const/4 v2, 0x6

    if-eq v0, v2, :cond_1d

    const/4 v1, 0x1

    :cond_1d
    return v1
.end method

.method shouldEnableUserAspectRatioSettings()Z
    .registers 2

    .line 1102
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowUserAspectRatioOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    invoke-virtual {v0}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->isFalse()Z

    move-result v0

    nop

    if-nez v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterboxConfiguration:Lcom/android/server/wm/LetterboxConfiguration;

    .line 1103
    invoke-virtual {v0}, Lcom/android/server/wm/LetterboxConfiguration;->isUserAppAspectRatioSettingsEnabled()Z

    move-result v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    iget-object v0, v0, Lcom/android/server/wm/WindowContainer;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 1105
    invoke-virtual {v0}, Lcom/android/server/wm/DisplayArea;->getIgnoreOrientationRequest()Z

    move-result v0

    if-eqz v0, :cond_23

    const/4 v0, 0x1

    goto :goto_24

    :cond_23
    const/4 v0, 0x0

    .line 1102
    :goto_24
    return v0
.end method

.method shouldForceRotateForCameraCompat()Z
    .registers 4

    .line 699
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mCameraCompatAllowForceRotationOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 700
    const-wide/32 v1, 0xfbbb1dc

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 699
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOptOutOverrideAndProperty(Z)Z

    move-result v0

    return v0
.end method

.method shouldIgnoreOrientationRequestLoop()Z
    .registers 10

    .line 405
    const-wide/32 v0, 0x104d6bf7

    invoke-direct {p0, v0, v1}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v0

    .line 407
    .local v0, "loopDetectionEnabled":Z
    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowIgnoringOrientationRequestWhenLoopDetectedOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 408
    invoke-virtual {v1, v0}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOptInOverrideAndOptOutProperty(Z)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_11

    .line 409
    return v2

    .line 412
    :cond_11
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 413
    .local v3, "currTimeMs":J
    iget-wide v5, p0, Lcom/android/server/wm/LetterboxUiController;->mTimeMsLastSetOrientationRequest:J

    sub-long v5, v3, v5

    const-wide/16 v7, 0x3e8

    cmp-long v1, v5, v7

    const/4 v5, 0x1

    if-gez v1, :cond_26

    .line 415
    iget v1, p0, Lcom/android/server/wm/LetterboxUiController;->mSetOrientationRequestCounter:I

    add-int/2addr v1, v5

    iput v1, p0, Lcom/android/server/wm/LetterboxUiController;->mSetOrientationRequestCounter:I

    goto :goto_28

    .line 418
    :cond_26
    iput v2, p0, Lcom/android/server/wm/LetterboxUiController;->mSetOrientationRequestCounter:I

    .line 421
    :goto_28
    iput-wide v3, p0, Lcom/android/server/wm/LetterboxUiController;->mTimeMsLastSetOrientationRequest:J

    .line 423
    iget v1, p0, Lcom/android/server/wm/LetterboxUiController;->mSetOrientationRequestCounter:I

    const/4 v6, 0x2

    nop

    if-lt v1, v6, :cond_3a

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 424
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->isLetterboxedForFixedOrientationAndAspectRatio()Z

    move-result v1

    if-nez v1, :cond_3a

    move v2, v5

    goto :goto_3b

    :cond_3a
    nop

    .line 423
    :goto_3b
    return v2
.end method

.method shouldIgnoreRequestedOrientation(I)Z
    .registers 6
    .param p1, "requestedOrientation"    # I

    .line 360
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mIgnoreRequestedOrientationOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 361
    const-wide/32 v1, 0xf2d5f32

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 360
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOverrideAndProperty(Z)Z

    move-result v0

    const/4 v1, 0x1

    const-string v2, "Ignoring orientation update to "

    const-string v3, "ActivityTaskManager"

    if-eqz v0, :cond_60

    .line 362
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mIsRelaunchingAfterRequestedOrientationChanged:Z

    if-eqz v0, :cond_39

    .line 363
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 364
    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " due to relaunching after setRequestedOrientation for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 363
    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    return v1

    .line 369
    :cond_39
    invoke-direct {p0}, Lcom/android/server/wm/LetterboxUiController;->isCameraCompatTreatmentActive()Z

    move-result v0

    if-eqz v0, :cond_60

    .line 370
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 371
    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " due to camera compat treatment for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 370
    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    return v1

    .line 377
    :cond_60
    invoke-virtual {p0}, Lcom/android/server/wm/LetterboxUiController;->shouldIgnoreOrientationRequestLoop()Z

    move-result v0

    if-eqz v0, :cond_87

    .line 378
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    invoke-static {p1}, Landroid/content/pm/ActivityInfo;->screenOrientationToString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " as orientation request loop was detected for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 378
    invoke-static {v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 382
    return v1

    .line 384
    :cond_87
    const/4 v0, 0x0

    return v0
.end method

.method shouldOverrideForceNonResizeApp()Z
    .registers 4

    .line 514
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowForceResizeOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 515
    const-wide/32 v1, 0xacbec0b

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 514
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOptInOverrideAndOptOutProperty(Z)Z

    move-result v0

    return v0
.end method

.method shouldOverrideForceResizeApp()Z
    .registers 4

    .line 499
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowForceResizeOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 500
    const-wide/32 v1, 0xa5faf38

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 499
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOptInOverrideAndOptOutProperty(Z)Z

    move-result v0

    return v0
.end method

.method shouldOverrideMinAspectRatio()Z
    .registers 4

    .line 462
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowMinAspectRatioOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 463
    const-wide/32 v1, 0xa5faf64

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 462
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOptInOverrideAndOptOutProperty(Z)Z

    move-result v0

    return v0
.end method

.method shouldOverrideMinAspectRatioForCamera()Z
    .registers 4

    .line 480
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isCameraActive()Z

    move-result v0

    nop

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowMinAspectRatioOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 483
    const-wide/32 v1, 0x13680faa

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 482
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOptInOverrideAndOptOutProperty(Z)Z

    move-result v0

    if-eqz v0, :cond_1a

    const/4 v0, 0x1

    goto :goto_1b

    :cond_1a
    const/4 v0, 0x0

    .line 480
    :goto_1b
    return v0
.end method

.method shouldRefreshActivityForCameraCompat()Z
    .registers 4

    .line 664
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mCameraCompatAllowRefreshOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 665
    const-wide/32 v1, 0xfc0f74b

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 664
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOptOutOverrideAndProperty(Z)Z

    move-result v0

    return v0
.end method

.method shouldRefreshActivityViaPauseForCameraCompat()Z
    .registers 4

    .line 683
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mCameraCompatEnableRefreshViaPauseOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 684
    const-wide/32 v1, 0xfc0ec12

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 683
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOverrideAndProperty(Z)Z

    move-result v0

    return v0
.end method

.method shouldSendFakeFocus()Z
    .registers 4

    .line 445
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mFakeFocusOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 446
    const-wide/32 v1, 0xfb1048b

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 445
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOverrideAndProperty(Z)Z

    move-result v0

    return v0
.end method

.method shouldShowLetterboxUi(Lcom/android/server/wm/WindowState;)Z
    .registers 4
    .param p1, "mainWindow"    # Lcom/android/server/wm/WindowState;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1378
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mIsRelaunchingAfterRequestedOrientationChanged:Z

    if-eqz v0, :cond_7

    .line 1379
    iget-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLastShouldShowLetterboxUi:Z

    return v0

    .line 1382
    :cond_7
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1383
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isInLetterboxAnimation()Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 1384
    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 1385
    :cond_1f
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->areAppWindowBoundsLetterboxed()Z

    move-result v0

    if-eqz v0, :cond_32

    .line 1389
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getAttrs()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v1, 0x100000

    and-int/2addr v0, v1

    if-nez v0, :cond_32

    const/4 v0, 0x1

    goto :goto_33

    :cond_32
    const/4 v0, 0x0

    :goto_33
    nop

    .line 1391
    .local v0, "shouldShowLetterboxUi":Z
    iput-boolean v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLastShouldShowLetterboxUi:Z

    .line 1393
    return v0
.end method

.method shouldUseDisplayLandscapeNaturalOrientation()Z
    .registers 4

    .line 555
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mAllowDisplayOrientationOverrideOptProp:Lcom/android/server/wm/utils/OptPropFactory$OptProp;

    .line 557
    const-wide/32 v1, 0xf4156bc

    invoke-direct {p0, v1, v2}, Lcom/android/server/wm/LetterboxUiController;->isCompatChangeEnabled(J)Z

    move-result v1

    .line 556
    invoke-virtual {v0, v1}, Lcom/android/server/wm/utils/OptPropFactory$OptProp;->shouldEnableWithOptInOverrideAndOptOutProperty(Z)Z

    move-result v0

    .line 555
    return v0
.end method

.method updateLetterboxSurfaceIfNeeded(Lcom/android/server/wm/WindowState;)V
    .registers 4
    .param p1, "winHint"    # Lcom/android/server/wm/WindowState;

    .line 789
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->getSyncTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v0

    iget-object v1, p0, Lcom/android/server/wm/LetterboxUiController;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 790
    invoke-virtual {v1}, Lcom/android/server/wm/ActivityRecord;->getPendingTransaction()Landroid/view/SurfaceControl$Transaction;

    move-result-object v1

    .line 789
    invoke-virtual {p0, p1, v0, v1}, Lcom/android/server/wm/LetterboxUiController;->updateLetterboxSurfaceIfNeeded(Lcom/android/server/wm/WindowState;Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl$Transaction;)V

    .line 791
    return-void
.end method

.method updateLetterboxSurfaceIfNeeded(Lcom/android/server/wm/WindowState;Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl$Transaction;)V
    .registers 5
    .param p1, "winHint"    # Lcom/android/server/wm/WindowState;
    .param p2, "t"    # Landroid/view/SurfaceControl$Transaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "inputT"    # Landroid/view/SurfaceControl$Transaction;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 795
    invoke-static {p1}, Lcom/android/server/wm/LetterboxUiController;->shouldNotLayoutLetterbox(Lcom/android/server/wm/WindowState;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 796
    return-void

    .line 798
    :cond_7
    invoke-virtual {p0, p1}, Lcom/android/server/wm/LetterboxUiController;->layoutLetterboxIfNeeded(Lcom/android/server/wm/WindowState;)V

    .line 799
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0}, Lcom/android/server/wm/Letterbox;->needsApplySurfaceChanges()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 800
    iget-object v0, p0, Lcom/android/server/wm/LetterboxUiController;->mLetterbox:Lcom/android/server/wm/Letterbox;

    invoke-virtual {v0, p2, p3}, Lcom/android/server/wm/Letterbox;->applySurfaceChanges(Landroid/view/SurfaceControl$Transaction;Landroid/view/SurfaceControl$Transaction;)V

    .line 802
    :cond_1b
    return-void
.end method
