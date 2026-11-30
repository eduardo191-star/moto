.class Lcom/android/server/wm/RefreshRatePolicy;
.super Ljava/lang/Object;
.source "RefreshRatePolicy.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;,
        Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;
    }
.end annotation


# static fields
.field static final LAYER_PRIORITY_FOCUSED_WITHOUT_MODE:I = 0x1

.field static final LAYER_PRIORITY_FOCUSED_WITH_MODE:I = 0x0

.field static final LAYER_PRIORITY_NOT_FOCUSED_WITH_MODE:I = 0x2

.field static final LAYER_PRIORITY_UNSET:I = -0x1


# instance fields
.field private final mDefaultMode:Landroid/view/Display$Mode;

.field private final mDisplayInfo:Landroid/view/DisplayInfo;

.field private final mHighRefreshRateDenylist:Lcom/android/server/wm/HighRefreshRateDenylist;

.field private final mLowRefreshRateMode:Landroid/view/Display$Mode;

.field private mMaxSupportedRefreshRate:F

.field private mMinSupportedRefreshRate:F

.field private final mNonHRRPackagesForTemperaturControl:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

.field private final mNonHighRefreshRatePackages:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

.field private final mWmService:Lcom/android/server/wm/WindowManagerService;


# direct methods
.method static bridge synthetic -$$Nest$fgetmMaxSupportedRefreshRate(Lcom/android/server/wm/RefreshRatePolicy;)F
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mMaxSupportedRefreshRate:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmMinSupportedRefreshRate(Lcom/android/server/wm/RefreshRatePolicy;)F
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mMinSupportedRefreshRate:F

    return p0
.end method

.method constructor <init>(Lcom/android/server/wm/WindowManagerService;Landroid/view/DisplayInfo;Lcom/android/server/wm/HighRefreshRateDenylist;)V
    .registers 11
    .param p1, "wmService"    # Lcom/android/server/wm/WindowManagerService;
    .param p2, "displayInfo"    # Landroid/view/DisplayInfo;
    .param p3, "denylist"    # Lcom/android/server/wm/HighRefreshRateDenylist;

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 70
    new-instance v0, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-direct {v0, p0}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;-><init>(Lcom/android/server/wm/RefreshRatePolicy;)V

    iput-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHighRefreshRatePackages:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    .line 77
    new-instance v0, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-direct {v0, p0}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;-><init>(Lcom/android/server/wm/RefreshRatePolicy;)V

    iput-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHRRPackagesForTemperaturControl:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    .line 102
    iput-object p2, p0, Lcom/android/server/wm/RefreshRatePolicy;->mDisplayInfo:Landroid/view/DisplayInfo;

    .line 103
    invoke-virtual {p2}, Landroid/view/DisplayInfo;->getDefaultMode()Landroid/view/Display$Mode;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mDefaultMode:Landroid/view/Display$Mode;

    .line 104
    iget-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mDefaultMode:Landroid/view/Display$Mode;

    invoke-direct {p0, p2, v0}, Lcom/android/server/wm/RefreshRatePolicy;->findLowRefreshRateMode(Landroid/view/DisplayInfo;Landroid/view/Display$Mode;)Landroid/view/Display$Mode;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mLowRefreshRateMode:Landroid/view/Display$Mode;

    .line 105
    iput-object p3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mHighRefreshRateDenylist:Lcom/android/server/wm/HighRefreshRateDenylist;

    .line 106
    iput-object p1, p0, Lcom/android/server/wm/RefreshRatePolicy;->mWmService:Lcom/android/server/wm/WindowManagerService;

    .line 118
    iget-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mWmService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x10700fe

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 119
    .local v0, "mLowRefreshPkgList":[Ljava/lang/String;
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_37
    const/high16 v4, 0x42700000    # 60.0f

    if-ge v3, v1, :cond_4b

    aget-object v5, v0, v3

    .line 120
    .local v5, "pkgName":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_48

    .line 121
    iget-object v6, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHRRPackagesForTemperaturControl:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-virtual {v6, v5, v4, v4}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;->add(Ljava/lang/String;FF)V

    .line 119
    .end local v5    # "pkgName":Ljava/lang/String;
    :cond_48
    add-int/lit8 v3, v3, 0x1

    goto :goto_37

    .line 126
    :cond_4b
    const-string v1, "retin"

    invoke-static {}, Lcom/moto/feature/Carrier;->getCarrier()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7a

    .line 127
    iget-object v1, p0, Lcom/android/server/wm/RefreshRatePolicy;->mWmService:Lcom/android/server/wm/WindowManagerService;

    iget-object v1, v1, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v3, 0x10700ff

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    .line 129
    .local v1, "mLowRefreshPkgListIndia":[Ljava/lang/String;
    array-length v3, v1

    :goto_67
    nop

    if-ge v2, v3, :cond_7a

    aget-object v5, v1, v2

    .line 130
    .local v5, "pkg":Ljava/lang/String;
    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_77

    .line 131
    iget-object v6, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHRRPackagesForTemperaturControl:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-virtual {v6, v5, v4, v4}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;->add(Ljava/lang/String;FF)V

    .line 129
    .end local v5    # "pkg":Ljava/lang/String;
    :cond_77
    add-int/lit8 v2, v2, 0x1

    goto :goto_67

    .line 136
    .end local v1    # "mLowRefreshPkgListIndia":[Ljava/lang/String;
    :cond_7a
    return-void
.end method

.method private findLowRefreshRateMode(Landroid/view/DisplayInfo;Landroid/view/Display$Mode;)Landroid/view/Display$Mode;
    .registers 8
    .param p1, "displayInfo"    # Landroid/view/DisplayInfo;
    .param p2, "defaultMode"    # Landroid/view/Display$Mode;

    .line 143
    invoke-virtual {p1}, Landroid/view/DisplayInfo;->getDefaultRefreshRates()[F

    move-result-object v0

    .line 144
    .local v0, "refreshRates":[F
    invoke-virtual {p2}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v1

    .line 145
    .local v1, "bestRefreshRate":F
    iput v1, p0, Lcom/android/server/wm/RefreshRatePolicy;->mMinSupportedRefreshRate:F

    .line 146
    iput v1, p0, Lcom/android/server/wm/RefreshRatePolicy;->mMaxSupportedRefreshRate:F

    .line 147
    array-length v2, v0

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_f
    if-ltz v2, :cond_38

    .line 148
    iget v3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mMinSupportedRefreshRate:F

    aget v4, v0, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    iput v3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mMinSupportedRefreshRate:F

    .line 149
    iget v3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mMaxSupportedRefreshRate:F

    aget v4, v0, v2

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mMaxSupportedRefreshRate:F

    .line 151
    aget v3, v0, v2

    const/high16 v4, 0x42700000    # 60.0f

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_35

    aget v3, v0, v2

    cmpg-float v3, v3, v1

    if-gez v3, :cond_35

    .line 152
    aget v1, v0, v2

    .line 147
    :cond_35
    add-int/lit8 v2, v2, -0x1

    goto :goto_f

    :cond_38
    nop

    .line 155
    .end local v2    # "i":I
    invoke-virtual {p1, v1}, Landroid/view/DisplayInfo;->findDefaultModeByRefreshRate(F)Landroid/view/Display$Mode;

    move-result-object v2

    return-object v2
.end method


# virtual methods
.method addRefreshRateRangeForPackage(Ljava/lang/String;FF)V
    .registers 5
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "minRefreshRate"    # F
    .param p3, "maxRefreshRate"    # F

    .line 160
    iget-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHighRefreshRatePackages:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-virtual {v0, p1, p2, p3}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;->add(Ljava/lang/String;FF)V

    .line 161
    iget-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mWmService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowManagerService;->requestTraversal()V

    .line 162
    return-void
.end method

.method calculatePriority(Lcom/android/server/wm/WindowState;)I
    .registers 5
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 214
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isFocused()Z

    move-result v0

    .line 215
    .local v0, "isFocused":Z
    invoke-virtual {p0, p1}, Lcom/android/server/wm/RefreshRatePolicy;->getPreferredModeId(Lcom/android/server/wm/WindowState;)I

    move-result v1

    .line 217
    .local v1, "preferredModeId":I
    if-nez v0, :cond_e

    if-lez v1, :cond_e

    .line 218
    const/4 v2, 0x2

    return v2

    .line 220
    :cond_e
    if-eqz v0, :cond_14

    if-nez v1, :cond_14

    .line 221
    const/4 v2, 0x1

    return v2

    .line 223
    :cond_14
    if-eqz v0, :cond_1a

    if-lez v1, :cond_1a

    .line 224
    const/4 v2, 0x0

    return v2

    .line 226
    :cond_1a
    const/4 v2, -0x1

    return v2
.end method

.method getPreferredMaxRefreshRate(Lcom/android/server/wm/WindowState;)F
    .registers 6
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 379
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isAnimationRunningSelfOrParent()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 380
    return v1

    .line 383
    :cond_8
    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->preferredMaxDisplayRefreshRate:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_15

    .line 384
    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->preferredMaxDisplayRefreshRate:F

    return v0

    .line 387
    :cond_15
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getOwningPackage()Ljava/lang/String;

    move-result-object v0

    .line 389
    .local v0, "packageName":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHighRefreshRatePackages:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-virtual {v2, v0}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;->get(Ljava/lang/String;)Landroid/view/SurfaceControl$RefreshRateRange;

    move-result-object v2

    .line 390
    .local v2, "range":Landroid/view/SurfaceControl$RefreshRateRange;
    if-eqz v2, :cond_24

    .line 391
    iget v1, v2, Landroid/view/SurfaceControl$RefreshRateRange;->max:F

    return v1

    .line 394
    :cond_24
    iget-object v3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHRRPackagesForTemperaturControl:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-virtual {v3, v0}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;->get(Ljava/lang/String;)Landroid/view/SurfaceControl$RefreshRateRange;

    move-result-object v3

    .line 395
    .local v3, "rangeForTemperaturControl":Landroid/view/SurfaceControl$RefreshRateRange;
    if-eqz v3, :cond_2f

    .line 396
    iget v1, v3, Landroid/view/SurfaceControl$RefreshRateRange;->max:F

    return v1

    .line 400
    :cond_2f
    return v1
.end method

.method getPreferredMinRefreshRate(Lcom/android/server/wm/WindowState;)F
    .registers 6
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 350
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isAnimationRunningSelfOrParent()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    .line 351
    return v1

    .line 354
    :cond_8
    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->preferredMinDisplayRefreshRate:F

    cmpl-float v0, v0, v1

    if-lez v0, :cond_15

    .line 355
    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->preferredMinDisplayRefreshRate:F

    return v0

    .line 358
    :cond_15
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getOwningPackage()Ljava/lang/String;

    move-result-object v0

    .line 362
    .local v0, "packageName":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHighRefreshRatePackages:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-virtual {v2, v0}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;->get(Ljava/lang/String;)Landroid/view/SurfaceControl$RefreshRateRange;

    move-result-object v2

    .line 363
    .local v2, "range":Landroid/view/SurfaceControl$RefreshRateRange;
    if-eqz v2, :cond_24

    .line 364
    iget v1, v2, Landroid/view/SurfaceControl$RefreshRateRange;->min:F

    return v1

    .line 367
    :cond_24
    iget-object v3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHRRPackagesForTemperaturControl:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-virtual {v3, v0}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;->get(Ljava/lang/String;)Landroid/view/SurfaceControl$RefreshRateRange;

    move-result-object v3

    .line 368
    .local v3, "rangeForTemperaturControl":Landroid/view/SurfaceControl$RefreshRateRange;
    if-eqz v3, :cond_2f

    .line 369
    iget v1, v3, Landroid/view/SurfaceControl$RefreshRateRange;->max:F

    return v1

    .line 373
    :cond_2f
    return v1
.end method

.method getPreferredModeId(Lcom/android/server/wm/WindowState;)I
    .registers 10
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 170
    iget-object v0, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 171
    .local v0, "preferredDisplayModeId":I
    const/4 v1, 0x0

    if-gtz v0, :cond_8

    .line 173
    return v1

    .line 180
    :cond_8
    invoke-static {}, Lcom/android/window/flags/Flags;->explicitRefreshRateHints()Z

    move-result v2

    if-nez v2, :cond_5a

    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isAnimationRunningSelfOrParent()Z

    move-result v2

    if-eqz v2, :cond_5a

    .line 181
    const/4 v2, 0x0

    .line 182
    .local v2, "preferredMode":Landroid/view/Display$Mode;
    iget-object v3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v3, v3, Landroid/view/DisplayInfo;->supportedModes:[Landroid/view/Display$Mode;

    array-length v4, v3

    move v5, v1

    :goto_1b
    nop

    if-ge v5, v4, :cond_2c

    aget-object v6, v3, v5

    .line 183
    .local v6, "mode":Landroid/view/Display$Mode;
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getModeId()I

    move-result v7

    if-ne v0, v7, :cond_28

    .line 184
    move-object v2, v6

    .line 185
    goto :goto_2c

    .line 183
    :cond_28
    nop

    .line 182
    .end local v6    # "mode":Landroid/view/Display$Mode;
    add-int/lit8 v5, v5, 0x1

    goto :goto_1b

    .line 188
    :cond_2c
    :goto_2c
    if-eqz v2, :cond_59

    .line 189
    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v3

    .line 190
    .local v3, "pW":I
    invoke-virtual {v2}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v4

    .line 191
    .local v4, "pH":I
    iget-object v5, p0, Lcom/android/server/wm/RefreshRatePolicy;->mDefaultMode:Landroid/view/Display$Mode;

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    move-result v5

    nop

    if-ne v3, v5, :cond_47

    iget-object v5, p0, Lcom/android/server/wm/RefreshRatePolicy;->mDefaultMode:Landroid/view/Display$Mode;

    .line 192
    invoke-virtual {v5}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    move-result v5

    if-eq v4, v5, :cond_59

    :cond_47
    iget-object v5, p0, Lcom/android/server/wm/RefreshRatePolicy;->mDisplayInfo:Landroid/view/DisplayInfo;

    .line 193
    invoke-virtual {v5}, Landroid/view/DisplayInfo;->getNaturalWidth()I

    move-result v5

    nop

    if-ne v3, v5, :cond_59

    iget-object v5, p0, Lcom/android/server/wm/RefreshRatePolicy;->mDisplayInfo:Landroid/view/DisplayInfo;

    .line 194
    invoke-virtual {v5}, Landroid/view/DisplayInfo;->getNaturalHeight()I

    move-result v5

    if-ne v4, v5, :cond_59

    .line 196
    return v0

    .line 199
    .end local v3    # "pW":I
    .end local v4    # "pH":I
    :cond_59
    return v1

    .line 202
    .end local v2    # "preferredMode":Landroid/view/Display$Mode;
    :cond_5a
    return v0
.end method

.method removeRefreshRateRangeForPackage(Ljava/lang/String;)V
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 165
    iget-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mNonHighRefreshRatePackages:Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/RefreshRatePolicy$PackageRefreshRate;->remove(Ljava/lang/String;)V

    .line 166
    iget-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mWmService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowManagerService;->requestTraversal()V

    .line 167
    return-void
.end method

.method updateFrameRateVote(Lcom/android/server/wm/WindowState;)Z
    .registers 13
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 294
    iget-object v0, p0, Lcom/android/server/wm/RefreshRatePolicy;->mWmService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mDisplayManagerInternal:Landroid/hardware/display/DisplayManagerInternal;

    .line 295
    invoke-virtual {v0}, Landroid/hardware/display/DisplayManagerInternal;->getRefreshRateSwitchingType()I

    move-result v0

    .line 300
    .local v0, "refreshRateSwitchingType":I
    if-nez v0, :cond_11

    .line 301
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mFrameRateVote:Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;

    invoke-virtual {v1}, Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;->reset()Z

    move-result v1

    return v1

    .line 306
    :cond_11
    invoke-static {}, Lcom/android/window/flags/Flags;->explicitRefreshRateHints()Z

    move-result v1

    if-nez v1, :cond_24

    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isAnimationRunningSelfOrParent()Z

    move-result v1

    if-eqz v1, :cond_24

    .line 307
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mFrameRateVote:Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;

    invoke-virtual {v1}, Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;->reset()Z

    move-result v1

    return v1

    .line 312
    :cond_24
    const/16 v1, 0x64

    const/4 v2, 0x0

    const/4 v3, 0x3

    const/4 v4, 0x1

    if-eq v0, v3, :cond_51

    .line 313
    iget-object v5, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 314
    .local v5, "preferredModeId":I
    if-lez v5, :cond_51

    .line 315
    iget-object v6, p0, Lcom/android/server/wm/RefreshRatePolicy;->mDisplayInfo:Landroid/view/DisplayInfo;

    iget-object v6, v6, Landroid/view/DisplayInfo;->appsSupportedModes:[Landroid/view/Display$Mode;

    array-length v7, v6

    move v8, v2

    :goto_37
    nop

    if-ge v8, v7, :cond_51

    aget-object v9, v6, v8

    .line 316
    .local v9, "mode":Landroid/view/Display$Mode;
    invoke-virtual {v9}, Landroid/view/Display$Mode;->getModeId()I

    move-result v10

    if-ne v5, v10, :cond_4d

    .line 317
    iget-object v2, p1, Lcom/android/server/wm/WindowState;->mFrameRateVote:Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;

    invoke-virtual {v9}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v3

    invoke-virtual {v2, v3, v1, v4}, Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;->update(FII)Z

    move-result v1

    return v1

    .line 316
    :cond_4d
    nop

    .line 315
    .end local v9    # "mode":Landroid/view/Display$Mode;
    add-int/lit8 v8, v8, 0x1

    goto :goto_37

    .line 325
    .end local v5    # "preferredModeId":I
    :cond_51
    iget-object v5, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    const/4 v6, 0x0

    cmpl-float v5, v5, v6

    if-lez v5, :cond_65

    .line 326
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mFrameRateVote:Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;

    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v3, v3, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    invoke-virtual {v1, v3, v2, v4}, Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;->update(FII)Z

    move-result v1

    return v1

    .line 333
    :cond_65
    if-eq v0, v3, :cond_9d

    .line 334
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->getOwningPackage()Ljava/lang/String;

    move-result-object v2

    .line 335
    .local v2, "packageName":Ljava/lang/String;
    iget-object v3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mWmService:Lcom/android/server/wm/WindowManagerService;

    iget-boolean v3, v3, Lcom/android/server/wm/WindowManagerService;->isHighRefreshBlackListOn:Z

    nop

    if-eqz v3, :cond_9d

    iget-object v3, p0, Lcom/android/server/wm/RefreshRatePolicy;->mHighRefreshRateDenylist:Lcom/android/server/wm/HighRefreshRateDenylist;

    .line 336
    invoke-virtual {v3, v2}, Lcom/android/server/wm/HighRefreshRateDenylist;->isDenylisted(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9d

    .line 337
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "low refresh rate:"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "RefreshRatePolicy"

    invoke-static {v5, v3}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    iget-object v3, p1, Lcom/android/server/wm/WindowState;->mFrameRateVote:Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;

    iget-object v5, p0, Lcom/android/server/wm/RefreshRatePolicy;->mLowRefreshRateMode:Landroid/view/Display$Mode;

    invoke-virtual {v5}, Landroid/view/Display$Mode;->getRefreshRate()F

    move-result v5

    invoke-virtual {v3, v5, v1, v4}, Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;->update(FII)Z

    move-result v1

    return v1

    .line 344
    .end local v2    # "packageName":Ljava/lang/String;
    :cond_9d
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mFrameRateVote:Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;

    invoke-virtual {v1}, Lcom/android/server/wm/RefreshRatePolicy$FrameRateVote;->reset()Z

    move-result v1

    return v1
.end method
