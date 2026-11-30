.class Lcom/android/server/wm/WallpaperController;
.super Ljava/lang/Object;
.source "WallpaperController.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "WindowManager"

.field private static final WALLPAPER_DRAW_NORMAL:I = 0x0

.field private static final WALLPAPER_DRAW_PENDING:I = 0x1

.field private static final WALLPAPER_DRAW_PENDING_TIMEOUT_DURATION:J = 0x1f4L

.field private static final WALLPAPER_DRAW_TIMEOUT:I = 0x2

.field private static final WALLPAPER_TIMEOUT:J = 0x96L

.field private static final WALLPAPER_TIMEOUT_RECOVERY:J = 0x2710L


# instance fields
.field private mComputeMaxZoomOutFunction:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Lcom/android/server/wm/WindowState;",
            ">;"
        }
    .end annotation
.end field

.field private mDisplayContent:Lcom/android/server/wm/DisplayContent;

.field private final mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

.field private final mFindWallpaperTargetFunction:Lcom/android/internal/util/ToBooleanFunction;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/internal/util/ToBooleanFunction<",
            "Lcom/android/server/wm/WindowState;",
            ">;"
        }
    .end annotation
.end field

.field private volatile mIsWallpaperNotifiedOnDisplaySwitch:Z

.field private mLargestDisplaySize:Landroid/graphics/Point;
    .annotation build Landroid/annotation/Nullable;
    .end annotation
.end field

.field private mLastFrozen:Z

.field private mLastWallpaperTimeoutTime:J

.field private mLastWallpaperZoomOut:F

.field private mMaxWallpaperScale:F

.field private mMinWallpaperScale:F

.field private mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

.field private mService:Lcom/android/server/wm/WindowManagerService;

.field private mShouldOffsetWallpaperCenter:Z

.field private mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;

.field private mWallpaperCropUtils:Lcom/android/server/wallpaper/WallpaperCropper$WallpaperCropUtils;

.field private mWallpaperDrawState:I

.field private mWallpaperTarget:Lcom/android/server/wm/WindowState;

.field private final mWallpaperTokens:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/android/server/wm/WallpaperWindowToken;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$Foys_2tpRO31MIGZTpXv0yRJ2NM(Lcom/android/server/wm/WallpaperController;Lcom/android/server/wm/WindowState;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wm/WallpaperController;->lambda$new$1(Lcom/android/server/wm/WindowState;)V

    return-void
.end method

.method public static synthetic $r8$lambda$hx8XkBssStE3IyUBABr4kxamAjk(Lcom/android/server/wm/WindowState;Lcom/android/server/wm/WindowState;)Z
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wm/WallpaperController;->lambda$updateWallpaperWindowsTarget$2(Lcom/android/server/wm/WindowState;Lcom/android/server/wm/WindowState;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$mGgSC2tR8xiTbib_tZYb3IIU2Ig(Lcom/android/server/wm/WallpaperController;Lcom/android/server/wm/WindowState;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wm/WallpaperController;->lambda$new$0(Lcom/android/server/wm/WindowState;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/server/wm/WindowManagerService;Lcom/android/server/wm/DisplayContent;)V
    .registers 5
    .param p1, "service"    # Lcom/android/server/wm/WindowManagerService;
    .param p2, "displayContent"    # Lcom/android/server/wm/DisplayContent;

    .line 249
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperCropUtils:Lcom/android/server/wallpaper/WallpaperCropper$WallpaperCropUtils;

    .line 83
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    .line 87
    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 90
    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 92
    const/4 v1, 0x0

    iput v1, p0, Lcom/android/server/wm/WallpaperController;->mLastWallpaperZoomOut:F

    .line 95
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/wm/WallpaperController;->mLastFrozen:Z

    .line 116
    iput v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperDrawState:I

    .line 118
    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mLargestDisplaySize:Landroid/graphics/Point;

    .line 120
    new-instance v1, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-direct {v1, v0}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;-><init>(Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult-IA;)V

    iput-object v1, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    .line 129
    new-instance v0, Lcom/android/server/wm/WallpaperController$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/server/wm/WallpaperController$$ExternalSyntheticLambda0;-><init>(Lcom/android/server/wm/WallpaperController;)V

    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindWallpaperTargetFunction:Lcom/android/internal/util/ToBooleanFunction;

    .line 242
    new-instance v0, Lcom/android/server/wm/WallpaperController$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/android/server/wm/WallpaperController$$ExternalSyntheticLambda1;-><init>(Lcom/android/server/wm/WallpaperController;)V

    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mComputeMaxZoomOutFunction:Ljava/util/function/Consumer;

    .line 250
    iput-object p1, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    .line 251
    iput-object p2, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 252
    iget-object v0, p1, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 253
    .local v0, "resources":Landroid/content/res/Resources;
    nop

    .line 254
    const v1, 0x1050109

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v1

    iput v1, p0, Lcom/android/server/wm/WallpaperController;->mMinWallpaperScale:F

    .line 255
    const v1, 0x1050108

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getFloat(I)F

    move-result v1

    iput v1, p0, Lcom/android/server/wm/WallpaperController;->mMaxWallpaperScale:F

    .line 256
    const v1, 0x11101ee

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/server/wm/WallpaperController;->mShouldOffsetWallpaperCenter:Z

    .line 258
    return-void
.end method

.method private canScreenshotWallpaper(Lcom/android/server/wm/WindowState;)Z
    .registers 5
    .param p1, "wallpaperWindowState"    # Lcom/android/server/wm/WindowState;

    .line 1063
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    invoke-interface {v0}, Lcom/android/server/policy/WindowManagerPolicy;->isScreenOn()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "WindowManager"

    if-nez v0, :cond_17

    .line 1064
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_SCREENSHOT:Z

    if-eqz v0, :cond_16

    .line 1065
    const-string v0, "Attempted to take screenshot while display was off."

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1067
    :cond_16
    return v1

    .line 1070
    :cond_17
    if-nez p1, :cond_23

    .line 1071
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_SCREENSHOT:Z

    if-eqz v0, :cond_22

    .line 1072
    const-string v0, "No visible wallpaper to screenshot"

    invoke-static {v2, v0}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1074
    :cond_22
    return v1

    .line 1076
    :cond_23
    const/4 v0, 0x1

    return v0
.end method

.method private computeLastWallpaperZoomOut()V
    .registers 4

    .line 1184
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/wm/WallpaperController;->mLastWallpaperZoomOut:F

    .line 1185
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mComputeMaxZoomOutFunction:Ljava/util/function/Consumer;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/wm/WindowContainer;->forAllWindows(Ljava/util/function/Consumer;Z)V

    .line 1186
    return-void
.end method

.method private dumpValue(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;F)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;
    .param p3, "valueName"    # Ljava/lang/String;
    .param p4, "value"    # F

    .line 1215
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 1216
    const/4 v0, 0x0

    cmpl-float v0, p4, v0

    if-ltz v0, :cond_26

    invoke-static {p4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    goto :goto_28

    :cond_26
    const-string v0, "NA"

    :goto_28
    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 1217
    return-void
.end method

.method private findLargestDisplaySize()Landroid/graphics/Point;
    .registers 9
    .annotation build Landroid/annotation/Nullable;
    .end annotation

    .line 281
    iget-boolean v0, p0, Lcom/android/server/wm/WallpaperController;->mShouldOffsetWallpaperCenter:Z

    if-eqz v0, :cond_a

    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    goto :goto_41

    .line 284
    :cond_b
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 285
    .local v0, "largestDisplaySize":Landroid/graphics/Point;
    const/4 v1, 0x0

    .line 286
    .local v1, "largestWidth":F
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    .line 287
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/android/server/wm/WindowManagerService;->getPossibleDisplayInfoLocked(I)Ljava/util/List;

    move-result-object v2

    .line 288
    .local v2, "possibleDisplayInfo":Ljava/util/List;, "Ljava/util/List<Landroid/view/DisplayInfo;>;"
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_19
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3f

    .line 289
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/DisplayInfo;

    .line 290
    .local v4, "displayInfo":Landroid/view/DisplayInfo;
    iget v5, v4, Landroid/view/DisplayInfo;->logicalWidth:I

    int-to-float v5, v5

    iget v6, v4, Landroid/view/DisplayInfo;->physicalXDpi:F

    div-float/2addr v5, v6

    .line 291
    .local v5, "width":F
    iget v6, v4, Landroid/view/DisplayInfo;->type:I

    const/4 v7, 0x1

    if-ne v6, v7, :cond_3c

    cmpl-float v6, v5, v1

    if-lez v6, :cond_3c

    .line 292
    move v1, v5

    .line 293
    iget v6, v4, Landroid/view/DisplayInfo;->logicalWidth:I

    iget v7, v4, Landroid/view/DisplayInfo;->logicalHeight:I

    invoke-virtual {v0, v6, v7}, Landroid/graphics/Point;->set(II)V

    .line 288
    .end local v4    # "displayInfo":Landroid/view/DisplayInfo;
    .end local v5    # "width":F
    :cond_3c
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    :cond_3f
    nop

    .line 297
    .end local v3    # "i":I
    return-object v0

    .line 282
    .end local v0    # "largestDisplaySize":Landroid/graphics/Point;
    .end local v1    # "largestWidth":F
    .end local v2    # "possibleDisplayInfo":Ljava/util/List;, "Ljava/util/List<Landroid/view/DisplayInfo;>;"
    :goto_41
    const/4 v0, 0x0

    return-object v0
.end method

.method private findWallpaperTarget()V
    .registers 4

    .line 751
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v0}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->reset()V

    .line 752
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mAtmService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-boolean v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mSupportsFreeformWindowManagement:Z

    const/4 v1, 0x1

    nop

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 753
    invoke-virtual {v0}, Lcom/android/server/wm/DisplayContent;->getDefaultTaskDisplayArea()Lcom/android/server/wm/TaskDisplayArea;

    move-result-object v0

    .line 754
    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Lcom/android/server/wm/TaskDisplayArea;->isRootTaskVisible(I)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 757
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v0, v1}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setUseTopWallpaperAsTarget(Z)V

    .line 760
    :cond_21
    invoke-direct {p0}, Lcom/android/server/wm/WallpaperController;->findWallpapers()V

    .line 761
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mFindWallpaperTargetFunction:Lcom/android/internal/util/ToBooleanFunction;

    invoke-virtual {v0, v2, v1}, Lcom/android/server/wm/WindowContainer;->forAllWindows(Lcom/android/internal/util/ToBooleanFunction;Z)Z

    .line 762
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-boolean v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->mNeedsShowWhenLockedWallpaper:Z

    if-eqz v0, :cond_36

    .line 764
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v0, v1}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setUseTopWallpaperAsTarget(Z)V

    .line 768
    :cond_36
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-boolean v0, v0, Lcom/android/server/wm/DisplayContent;->isDefaultDisplay:Z

    if-eqz v0, :cond_58

    .line 769
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    .line 770
    .local v0, "findResults2":Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;
    iget-boolean v2, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->considerUseTopWallpaperAsTarget:Z

    if-eqz v2, :cond_58

    iget-object v2, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->wallpaperTarget:Lcom/android/server/wm/WindowState;

    if-nez v2, :cond_58

    invoke-virtual {p0}, Lcom/android/server/wm/WallpaperController;->isUserSetupCompleted()Z

    move-result v2

    if-eqz v2, :cond_58

    .line 771
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v2, v1}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setUseTopWallpaperAsTarget(Z)V

    .line 772
    const-string v1, "WindowManager"

    const-string v2, "FindWallpaperTargetResult avoid reboot black"

    invoke-static {v1, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 777
    .end local v0    # "findResults2":Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;
    :cond_58
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-object v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->wallpaperTarget:Lcom/android/server/wm/WindowState;

    if-nez v0, :cond_75

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-boolean v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->useTopWallpaperAsTarget:Z

    if-eqz v0, :cond_75

    .line 778
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 779
    invoke-virtual {v2}, Lcom/android/server/wm/DisplayContent;->isKeyguardLocked()Z

    move-result v2

    invoke-virtual {v1, v2}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->getTopWallpaper(Z)Lcom/android/server/wm/WindowState;

    move-result-object v1

    .line 778
    invoke-virtual {v0, v1}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setWallpaperTarget(Lcom/android/server/wm/WindowState;)V

    .line 781
    :cond_75
    return-void
.end method

.method private findWallpapers()V
    .registers 7

    .line 784
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_4f

    .line 785
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WallpaperWindowToken;

    .line 786
    .local v1, "token":Lcom/android/server/wm/WallpaperWindowToken;
    invoke-virtual {v1}, Lcom/android/server/wm/WallpaperWindowToken;->canShowWhenLocked()Z

    move-result v2

    .line 787
    .local v2, "canShowWhenLocked":Z
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    .local v3, "j":I
    :goto_1c
    if-ltz v3, :cond_4b

    .line 788
    invoke-virtual {v1, v3}, Lcom/android/server/wm/WindowContainer;->getChildAt(I)Lcom/android/server/wm/WindowContainer;

    move-result-object v4

    check-cast v4, Lcom/android/server/wm/WindowState;

    .line 789
    .local v4, "w":Lcom/android/server/wm/WindowState;
    iget-boolean v5, v4, Lcom/android/server/wm/WindowState;->mIsWallpaper:Z

    if-nez v5, :cond_29

    goto :goto_48

    .line 790
    :cond_29
    if-eqz v2, :cond_39

    iget-object v5, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v5}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->hasTopShowWhenLockedWallpaper()Z

    move-result v5

    if-nez v5, :cond_39

    .line 791
    iget-object v5, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v5, v4}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setTopShowWhenLockedWallpaper(Lcom/android/server/wm/WindowState;)V

    goto :goto_48

    .line 792
    :cond_39
    if-nez v2, :cond_48

    iget-object v5, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v5}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->hasTopHideWhenLockedWallpaper()Z

    move-result v5

    if-nez v5, :cond_48

    .line 793
    iget-object v5, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v5, v4}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setTopHideWhenLockedWallpaper(Lcom/android/server/wm/WindowState;)V

    .line 787
    .end local v4    # "w":Lcom/android/server/wm/WindowState;
    :cond_48
    :goto_48
    add-int/lit8 v3, v3, -0x1

    goto :goto_1c

    :cond_4b
    nop

    .line 784
    .end local v1    # "token":Lcom/android/server/wm/WallpaperWindowToken;
    .end local v2    # "canShowWhenLocked":Z
    .end local v3    # "j":I
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_4f
    nop

    .line 797
    .end local v0    # "i":I
    return-void
.end method

.method private getDisplayWidthOffset(ILandroid/graphics/Rect;Z)I
    .registers 8
    .param p1, "availWidth"    # I
    .param p2, "displayFrame"    # Landroid/graphics/Rect;
    .param p3, "isRtl"    # Z

    .line 584
    iget-boolean v0, p0, Lcom/android/server/wm/WallpaperController;->mShouldOffsetWallpaperCenter:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v0

    if-eqz v0, :cond_c

    :cond_b
    goto :goto_57

    .line 587
    :cond_c
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mLargestDisplaySize:Landroid/graphics/Point;

    if-nez v0, :cond_16

    .line 588
    invoke-direct {p0}, Lcom/android/server/wm/WallpaperController;->findLargestDisplaySize()Landroid/graphics/Point;

    move-result-object v0

    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mLargestDisplaySize:Landroid/graphics/Point;

    .line 590
    :cond_16
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mLargestDisplaySize:Landroid/graphics/Point;

    if-nez v0, :cond_1b

    .line 591
    return v1

    .line 594
    :cond_1b
    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v0

    .line 597
    .local v0, "pageWidth":I
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mLargestDisplaySize:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    if-eq v2, v0, :cond_56

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v2

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-ge v2, v3, :cond_56

    .line 601
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mLargestDisplaySize:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->y:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    .line 604
    .local v1, "sizeRatio":F
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mLargestDisplaySize:Landroid/graphics/Point;

    iget v2, v2, Landroid/graphics/Point;->x:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 607
    .local v2, "adjustedLargestWidth":I
    if-eqz p3, :cond_4d

    .line 608
    add-int v3, v2, v0

    div-int/lit8 v3, v3, 0x2

    sub-int v3, v2, v3

    goto :goto_55

    .line 609
    :cond_4d
    sub-int v3, v2, v0

    invoke-static {v3, p1}, Ljava/lang/Math;->min(II)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    .line 607
    :goto_55
    return v3

    .line 611
    .end local v1    # "sizeRatio":F
    .end local v2    # "adjustedLargestWidth":I
    :cond_56
    return v1

    .line 585
    .end local v0    # "pageWidth":I
    :goto_57
    return v1
.end method

.method private getTokenForTarget(Lcom/android/server/wm/WindowState;)Lcom/android/server/wm/WallpaperWindowToken;
    .registers 5
    .param p1, "target"    # Lcom/android/server/wm/WindowState;

    .line 717
    const/4 v0, 0x0

    if-nez p1, :cond_4

    return-object v0

    .line 718
    :cond_4
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    .line 719
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->canShowWhenLocked()Z

    move-result v2

    if-eqz v2, :cond_16

    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v2}, Lcom/android/server/wm/WindowManagerService;->isKeyguardLocked()Z

    move-result v2

    if-eqz v2, :cond_16

    const/4 v2, 0x1

    goto :goto_17

    :cond_16
    const/4 v2, 0x0

    .line 718
    :goto_17
    invoke-virtual {v1, v2}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->getTopWallpaper(Z)Lcom/android/server/wm/WindowState;

    move-result-object v1

    .line 720
    .local v1, "window":Lcom/android/server/wm/WindowState;
    if-nez v1, :cond_1e

    goto :goto_24

    :cond_1e
    iget-object v0, v1, Lcom/android/server/wm/WindowState;->mToken:Lcom/android/server/wm/WindowToken;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->asWallpaperToken()Lcom/android/server/wm/WallpaperWindowToken;

    move-result-object v0

    :goto_24
    return-object v0
.end method

.method private isBackNavigationTarget(Lcom/android/server/wm/WindowState;)Z
    .registers 3
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 236
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mAtmService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mBackNavigationController:Lcom/android/server/wm/BackNavigationController;

    invoke-virtual {v0, p1}, Lcom/android/server/wm/BackNavigationController;->isWallpaperVisible(Lcom/android/server/wm/WindowState;)Z

    move-result v0

    return v0
.end method

.method private isFullscreen(Landroid/view/WindowManager$LayoutParams;)Z
    .registers 4
    .param p1, "attrs"    # Landroid/view/WindowManager$LayoutParams;

    .line 818
    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    if-nez v0, :cond_13

    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    if-nez v0, :cond_13

    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_13

    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    if-ne v0, v1, :cond_13

    const/4 v0, 0x1

    goto :goto_14

    :cond_13
    const/4 v0, 0x0

    :goto_14
    return v0
.end method

.method private isRecentsTransitionTarget(Lcom/android/server/wm/WindowState;)Z
    .registers 5
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 226
    iget-object v0, p1, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v0}, Lcom/android/server/wm/TransitionController;->isShellTransitionsEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 227
    return v1

    .line 230
    :cond_a
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowManagerService;->getRecentsAnimationController()Lcom/android/server/wm/RecentsAnimationController;

    move-result-object v0

    .line 231
    .local v0, "controller":Lcom/android/server/wm/RecentsAnimationController;
    if-eqz v0, :cond_19

    invoke-virtual {v0, p1}, Lcom/android/server/wm/RecentsAnimationController;->isWallpaperVisible(Lcom/android/server/wm/WindowState;)Z

    move-result v2

    if-eqz v2, :cond_19

    const/4 v1, 0x1

    :cond_19
    return v1
.end method

.method private synthetic lambda$new$0(Lcom/android/server/wm/WindowState;)Z
    .registers 13
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 130
    iget-object v0, p1, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    invoke-virtual {v0}, Lcom/android/server/wm/TransitionController;->isShellTransitionsEnabled()Z

    move-result v0

    .line 131
    .local v0, "useShellTransition":Z
    const/4 v1, 0x3

    const-string v2, "WindowManager"

    const/4 v3, 0x0

    if-nez v0, :cond_39

    .line 132
    iget-object v4, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v4, :cond_4a

    iget-object v4, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v4}, Lcom/android/server/wm/ActivityRecord;->isVisible()Z

    move-result v4

    if-nez v4, :cond_4a

    iget-object v4, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 133
    invoke-virtual {v4, v1}, Lcom/android/server/wm/WindowContainer;->isAnimating(I)Z

    move-result v4

    if-nez v4, :cond_4a

    .line 135
    sget-boolean v1, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_WALLPAPER:Z

    if-eqz v1, :cond_38

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Skipping hidden and not animating token: "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    :cond_38
    return v3

    .line 139
    :cond_39
    iget-object v4, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 143
    .local v4, "ar":Lcom/android/server/wm/ActivityRecord;
    if-eqz v4, :cond_4a

    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v5

    if-nez v5, :cond_4a

    invoke-virtual {v4}, Lcom/android/server/wm/ActivityRecord;->isVisible()Z

    move-result v5

    if-nez v5, :cond_4a

    .line 145
    return v3

    .line 149
    .end local v4    # "ar":Lcom/android/server/wm/ActivityRecord;
    :cond_4a
    sget-boolean v4, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_WALLPAPER:Z

    const-string v5, "Win "

    if-eqz v4, :cond_7a

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ": isOnScreen="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isOnScreen()Z

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v6, " mDrawState="

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p1, Lcom/android/server/wm/WindowState;->mWinAnimator:Lcom/android/server/wm/WindowStateAnimator;

    iget v6, v6, Lcom/android/server/wm/WindowStateAnimator;->mDrawState:I

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    :cond_7a
    iget-object v4, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v4, :cond_82

    .line 154
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iput-boolean v3, v4, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->considerUseTopWallpaperAsTarget:Z

    .line 158
    :cond_82
    iget-object v4, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v4, :cond_8d

    .line 159
    iget-object v4, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->getAnimatingContainer()Lcom/android/server/wm/WindowContainer;

    move-result-object v4

    goto :goto_8e

    :cond_8d
    const/4 v4, 0x0

    .line 160
    .local v4, "animatingContainer":Lcom/android/server/wm/WindowContainer;
    :goto_8e
    const/4 v6, 0x1

    if-nez v0, :cond_ad

    if-eqz v4, :cond_ad

    .line 161
    invoke-virtual {v4, v1}, Lcom/android/server/wm/WindowContainer;->isAnimating(I)Z

    move-result v7

    nop

    if-eqz v7, :cond_ad

    iget v7, v4, Lcom/android/server/wm/WindowContainer;->mTransit:I

    .line 162
    invoke-static {v7}, Lcom/android/server/wm/AppTransition;->isKeyguardGoingAwayTransitOld(I)Z

    move-result v7

    if-eqz v7, :cond_ad

    iget v7, v4, Lcom/android/server/wm/WindowContainer;->mTransitFlags:I

    and-int/lit8 v7, v7, 0x4

    if-eqz v7, :cond_ad

    .line 166
    iget-object v7, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v7, v6}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setUseTopWallpaperAsTarget(Z)V

    .line 169
    :cond_ad
    iget-object v7, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v7, v7, Lcom/android/server/wm/WindowManagerService;->mPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    invoke-interface {v7}, Lcom/android/server/policy/WindowManagerPolicy;->isKeyguardLocked()Z

    move-result v7

    if-eqz v7, :cond_135

    .line 170
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->canShowWhenLocked()Z

    move-result v7

    if-eqz v7, :cond_fb

    .line 171
    iget-object v7, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v7, v7, Lcom/android/server/wm/WindowManagerService;->mPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    invoke-interface {v7}, Lcom/android/server/policy/WindowManagerPolicy;->isKeyguardOccluded()Z

    move-result v7

    nop

    if-nez v7, :cond_dc

    if-eqz v0, :cond_d1

    .line 172
    invoke-virtual {p1}, Lcom/android/server/wm/WindowContainer;->inTransition()Z

    move-result v7

    if-eqz v7, :cond_135

    :goto_d0
    goto :goto_dc

    :cond_d1
    iget-object v7, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v7, v7, Lcom/android/server/wm/WindowManagerService;->mPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    invoke-interface {v7}, Lcom/android/server/policy/WindowManagerPolicy;->isKeyguardUnoccluding()Z

    move-result v7

    if-eqz v7, :cond_135

    goto :goto_d0

    .line 174
    :cond_dc
    :goto_dc
    iget-object v7, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-object v8, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    invoke-direct {p0, v8}, Lcom/android/server/wm/WallpaperController;->isFullscreen(Landroid/view/WindowManager$LayoutParams;)Z

    move-result v8

    nop

    if-eqz v8, :cond_f7

    iget-object v8, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    nop

    if-eqz v8, :cond_f5

    iget-object v8, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 175
    invoke-virtual {v8}, Lcom/android/server/wm/ActivityRecord;->fillsParent()Z

    move-result v8

    if-nez v8, :cond_f5

    goto :goto_f7

    :cond_f5
    move v8, v3

    goto :goto_f8

    :cond_f7
    :goto_f7
    move v8, v6

    :goto_f8
    iput-boolean v8, v7, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->mNeedsShowWhenLockedWallpaper:Z

    goto :goto_135

    .line 177
    :cond_fb
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->hasWallpaper()Z

    move-result v7

    if-eqz v7, :cond_135

    iget-object v7, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v7, v7, Lcom/android/server/wm/WindowManagerService;->mPolicy:Lcom/android/server/policy/WindowManagerPolicy;

    iget-object v8, p1, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v7, v8}, Lcom/android/server/policy/WindowManagerPolicy;->isKeyguardHostWindow(Landroid/view/WindowManager$LayoutParams;)Z

    move-result v7

    if-eqz v7, :cond_135

    iget-object v7, p1, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    iget-object v8, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    .line 178
    invoke-virtual {v7, v8}, Lcom/android/server/wm/TransitionController;->hasTransientLaunch(Lcom/android/server/wm/DisplayContent;)Z

    move-result v7

    if-eqz v7, :cond_135

    .line 181
    sget-boolean v1, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_WALLPAPER:Z

    if-eqz v1, :cond_12f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Found keyguard as wallpaper target: "

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 182
    :cond_12f
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v1, p1}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setWallpaperTarget(Lcom/android/server/wm/WindowState;)V

    .line 183
    return v3

    .line 187
    :cond_135
    :goto_135
    if-eqz v4, :cond_149

    .line 188
    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->getAnimation()Lcom/android/server/wm/AnimationAdapter;

    move-result-object v7

    if-eqz v7, :cond_149

    .line 189
    invoke-virtual {v4}, Lcom/android/server/wm/WindowContainer;->getAnimation()Lcom/android/server/wm/AnimationAdapter;

    move-result-object v7

    invoke-interface {v7}, Lcom/android/server/wm/AnimationAdapter;->getShowWallpaper()Z

    move-result v7

    if-eqz v7, :cond_149

    move v7, v6

    goto :goto_14a

    :cond_149
    move v7, v3

    :goto_14a
    nop

    .line 190
    .local v7, "animationWallpaper":Z
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->hasWallpaper()Z

    move-result v8

    if-nez v8, :cond_153

    if-eqz v7, :cond_154

    :cond_153
    goto :goto_156

    :cond_154
    move v8, v3

    goto :goto_157

    :goto_156
    move v8, v6

    .line 191
    .local v8, "hasWallpaper":Z
    :goto_157
    invoke-direct {p0, p1}, Lcom/android/server/wm/WallpaperController;->isRecentsTransitionTarget(Lcom/android/server/wm/WindowState;)Z

    move-result v9

    if-nez v9, :cond_163

    invoke-direct {p0, p1}, Lcom/android/server/wm/WallpaperController;->isBackNavigationTarget(Lcom/android/server/wm/WindowState;)Z

    move-result v9

    if-eqz v9, :cond_165

    :cond_163
    goto/16 :goto_1e5

    .line 195
    :cond_165
    nop

    nop

    if-eqz v8, :cond_1d4

    iget-object v9, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-eqz v9, :cond_174

    .line 196
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isOnScreen()Z

    move-result v9

    if-eqz v9, :cond_1d4

    :goto_173
    goto :goto_17b

    :cond_174
    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->isReadyForDisplay()Z

    move-result v9

    if-eqz v9, :cond_1d4

    goto :goto_173

    .line 197
    :goto_17b
    sget-boolean v9, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_WALLPAPER:Z

    if-eqz v9, :cond_193

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Found wallpaper target: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 198
    :cond_193
    iget-object v9, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v9, p1}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setWallpaperTarget(Lcom/android/server/wm/WindowState;)V

    .line 199
    iget-object v9, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {p1}, Lcom/android/server/wm/WindowState;->hasWallpaperForLetterboxBackground()Z

    move-result v10

    invoke-virtual {v9, v10}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setIsWallpaperTargetForLetterbox(Z)V

    .line 200
    iget-object v9, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-ne p1, v9, :cond_1c6

    invoke-virtual {p1, v1}, Lcom/android/server/wm/WindowContainer;->isAnimating(I)Z

    move-result v1

    if-eqz v1, :cond_1c6

    .line 203
    sget-boolean v1, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_WALLPAPER:Z

    if-eqz v1, :cond_1c6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ": token animating, looking behind."

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    :cond_1c6
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    if-nez v1, :cond_1d3

    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v1}, Lcom/android/server/wm/DisplayContent;->isKeyguardGoingAway()Z

    move-result v1

    if-eqz v1, :cond_1d3

    .line 211
    return v3

    .line 213
    :cond_1d3
    return v6

    .line 216
    :cond_1d4
    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 217
    .local v1, "acr":Lcom/android/server/wm/ActivityRecord;
    if-eqz v8, :cond_1e4

    if-eqz v1, :cond_1e4

    invoke-virtual {v1}, Lcom/android/server/wm/ConfigurationContainer;->isActivityTypeHome()Z

    move-result v2

    if-eqz v2, :cond_1e4

    .line 218
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iput-boolean v6, v2, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->considerUseTopWallpaperAsTarget:Z

    .line 222
    .end local v1    # "acr":Lcom/android/server/wm/ActivityRecord;
    :cond_1e4
    return v3

    .line 192
    :goto_1e5
    sget-boolean v1, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_WALLPAPER:Z

    if-eqz v1, :cond_1fd

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Found recents animation wallpaper target: "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 193
    :cond_1fd
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v1, p1}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setWallpaperTarget(Lcom/android/server/wm/WindowState;)V

    .line 194
    return v6
.end method

.method private synthetic lambda$new$1(Lcom/android/server/wm/WindowState;)V
    .registers 4
    .param p1, "windowState"    # Lcom/android/server/wm/WindowState;

    .line 243
    iget-boolean v0, p1, Lcom/android/server/wm/WindowState;->mIsWallpaper:Z

    nop

    if-nez v0, :cond_13

    iget v0, p1, Lcom/android/server/wm/WindowState;->mWallpaperZoomOut:F

    iget v1, p0, Lcom/android/server/wm/WallpaperController;->mLastWallpaperZoomOut:F

    .line 244
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-lez v0, :cond_13

    .line 245
    iget v0, p1, Lcom/android/server/wm/WindowState;->mWallpaperZoomOut:F

    iput v0, p0, Lcom/android/server/wm/WallpaperController;->mLastWallpaperZoomOut:F

    .line 247
    :cond_13
    return-void
.end method

.method private static synthetic lambda$updateWallpaperWindowsTarget$2(Lcom/android/server/wm/WindowState;Lcom/android/server/wm/WindowState;)Z
    .registers 3
    .param p0, "prevWallpaperTarget"    # Lcom/android/server/wm/WindowState;
    .param p1, "w"    # Lcom/android/server/wm/WindowState;

    .line 869
    if-ne p1, p0, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    return v0
.end method

.method private notifyDisplaySwitch(Z)Z
    .registers 16
    .param p1, "start"    # Z

    .line 1154
    const/4 v0, 0x0

    .line 1155
    .local v0, "notified":Z
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .local v1, "curTokenNdx":I
    :goto_9
    if-ltz v1, :cond_5c

    .line 1156
    iget-object v3, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/WallpaperWindowToken;

    .line 1157
    .local v3, "token":Lcom/android/server/wm/WallpaperWindowToken;
    invoke-virtual {v3}, Lcom/android/server/wm/WindowContainer;->getChildCount()I

    move-result v4

    sub-int/2addr v4, v2

    .local v4, "i":I
    :goto_18
    if-ltz v4, :cond_58

    .line 1158
    invoke-virtual {v3, v4}, Lcom/android/server/wm/WindowContainer;->getChildAt(I)Lcom/android/server/wm/WindowContainer;

    move-result-object v5

    check-cast v5, Lcom/android/server/wm/WindowState;

    .line 1159
    .local v5, "w":Lcom/android/server/wm/WindowState;
    if-eqz p1, :cond_2b

    iget-object v6, v5, Lcom/android/server/wm/WindowState;->mWinAnimator:Lcom/android/server/wm/WindowStateAnimator;

    invoke-virtual {v6}, Lcom/android/server/wm/WindowStateAnimator;->getShown()Z

    move-result v6

    if-nez v6, :cond_2b

    .line 1160
    goto :goto_55

    .line 1163
    :cond_2b
    :try_start_2b
    iget-object v7, v5, Lcom/android/server/wm/WindowState;->mClient:Landroid/view/IWindow;

    const-string v8, "android.wallpaper.displayswitch"

    .line 1164
    if-eqz p1, :cond_33

    move v11, v2

    goto :goto_35

    :cond_33
    const/4 v6, 0x0

    move v11, v6

    .line 1163
    :goto_35
    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-interface/range {v7 .. v13}, Landroid/view/IWindow;->dispatchWallpaperCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)V
    :try_end_3c
    .catch Landroid/os/RemoteException; {:try_start_2b .. :try_end_3c} :catch_3d

    .line 1168
    goto :goto_54

    .line 1166
    :catch_3d
    move-exception v6

    .line 1167
    .local v6, "e":Landroid/os/RemoteException;
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Failed to dispatch COMMAND_DISPLAY_SWITCH "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "WindowManager"

    invoke-static {v8, v7}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1169
    .end local v6    # "e":Landroid/os/RemoteException;
    :goto_54
    const/4 v0, 0x1

    .line 1157
    .end local v5    # "w":Lcom/android/server/wm/WindowState;
    :goto_55
    add-int/lit8 v4, v4, -0x1

    goto :goto_18

    :cond_58
    nop

    .line 1155
    .end local v3    # "token":Lcom/android/server/wm/WallpaperWindowToken;
    .end local v4    # "i":I
    add-int/lit8 v1, v1, -0x1

    goto :goto_9

    :cond_5c
    nop

    .line 1172
    .end local v1    # "curTokenNdx":I
    return v0
.end method

.method private sendWindowWallpaperCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)V
    .registers 18
    .param p1, "action"    # Ljava/lang/String;
    .param p2, "x"    # I
    .param p3, "y"    # I
    .param p4, "z"    # I
    .param p5, "extras"    # Landroid/os/Bundle;
    .param p6, "sync"    # Z

    .line 659
    move-object v0, p0

    move/from16 v1, p6

    .line 660
    .local v1, "doWait":Z
    iget-object v2, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "curTokenNdx":I
    :goto_b
    if-ltz v2, :cond_24

    .line 661
    iget-object v3, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/WallpaperWindowToken;

    .line 662
    .local v3, "token":Lcom/android/server/wm/WallpaperWindowToken;
    move-object v4, v3

    move-object v5, p1

    move v6, p2

    move v7, p3

    move v8, p4

    move-object/from16 v9, p5

    move/from16 v10, p6

    invoke-virtual/range {v4 .. v10}, Lcom/android/server/wm/WallpaperWindowToken;->sendWindowWallpaperCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)V

    .line 660
    .end local v3    # "token":Lcom/android/server/wm/WallpaperWindowToken;
    add-int/lit8 v2, v2, -0x1

    goto :goto_b

    :cond_24
    nop

    .line 665
    .end local v2    # "curTokenNdx":I
    nop

    .line 668
    return-void
.end method

.method private updateWallpaperOffsetLocked(Lcom/android/server/wm/WindowState;Z)V
    .registers 8
    .param p1, "changingTarget"    # Lcom/android/server/wm/WindowState;
    .param p2, "sync"    # Z

    .line 671
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 672
    .local v0, "target":Lcom/android/server/wm/WindowState;
    if-nez v0, :cond_15

    iget-object v1, p1, Lcom/android/server/wm/WindowState;->mToken:Lcom/android/server/wm/WindowToken;

    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->isVisible()Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v1, p1, Lcom/android/server/wm/WindowContainer;->mTransitionController:Lcom/android/server/wm/TransitionController;

    .line 673
    invoke-virtual {v1}, Lcom/android/server/wm/TransitionController;->inTransition()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 677
    move-object v0, p1

    .line 680
    :cond_15
    invoke-direct {p0, v0}, Lcom/android/server/wm/WallpaperController;->getTokenForTarget(Lcom/android/server/wm/WindowState;)Lcom/android/server/wm/WallpaperWindowToken;

    move-result-object v1

    .line 681
    .local v1, "token":Lcom/android/server/wm/WallpaperWindowToken;
    if-nez v1, :cond_1c

    return-void

    .line 683
    :cond_1c
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_28

    .line 684
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperX:F

    goto :goto_32

    .line 685
    :cond_28
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_32

    .line 686
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperX:F

    .line 688
    :cond_32
    :goto_32
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_3d

    .line 689
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperY:F

    goto :goto_47

    .line 690
    :cond_3d
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_47

    .line 691
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperY:F

    .line 693
    :cond_47
    :goto_47
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetX:I

    const/high16 v4, -0x80000000

    if-eq v2, v4, :cond_52

    .line 694
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetX:I

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetX:I

    goto :goto_5a

    .line 695
    :cond_52
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetX:I

    if-eq v2, v4, :cond_5a

    .line 696
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetX:I

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetX:I

    .line 698
    :cond_5a
    :goto_5a
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetY:I

    if-eq v2, v4, :cond_63

    .line 699
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetY:I

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetY:I

    goto :goto_6b

    .line 700
    :cond_63
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetY:I

    if-eq v2, v4, :cond_6b

    .line 701
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetY:I

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetY:I

    .line 703
    :cond_6b
    :goto_6b
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperXStep:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_76

    .line 704
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperXStep:F

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperXStep:F

    goto :goto_80

    .line 705
    :cond_76
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperXStep:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_80

    .line 706
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperXStep:F

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperXStep:F

    .line 708
    :cond_80
    :goto_80
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperYStep:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_8b

    .line 709
    iget v2, v0, Lcom/android/server/wm/WindowState;->mWallpaperYStep:F

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperYStep:F

    goto :goto_95

    .line 710
    :cond_8b
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperYStep:F

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_95

    .line 711
    iget v2, p1, Lcom/android/server/wm/WindowState;->mWallpaperYStep:F

    iput v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperYStep:F

    .line 713
    :cond_95
    :goto_95
    invoke-virtual {v1, p2}, Lcom/android/server/wm/WallpaperWindowToken;->updateWallpaperOffset(Z)V

    .line 714
    return-void
.end method

.method private updateWallpaperTokens(ZZ)V
    .registers 12
    .param p1, "visibility"    # Z
    .param p2, "keyguardLocked"    # Z

    .line 906
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_22

    move v0, p1

    .local v0, "protoLogParam0":Z
    move v2, p2

    .local v2, "protoLogParam1":Z
    sget-object v3, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v8

    const-wide v4, 0x39249a0d81e31e2L

    const/16 v6, 0xf

    const/4 v7, 0x0

    invoke-static/range {v3 .. v8}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 908
    .end local v0    # "protoLogParam0":Z
    .end local v2    # "protoLogParam1":Z
    :cond_22
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v0, p2}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->getTopWallpaper(Z)Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 910
    .local v0, "topWallpaper":Lcom/android/server/wm/WindowState;
    if-nez v0, :cond_2c

    const/4 v2, 0x0

    goto :goto_32

    :cond_2c
    iget-object v2, v0, Lcom/android/server/wm/WindowState;->mToken:Lcom/android/server/wm/WindowToken;

    invoke-virtual {v2}, Lcom/android/server/wm/WindowContainer;->asWallpaperToken()Lcom/android/server/wm/WallpaperWindowToken;

    move-result-object v2

    .line 911
    .local v2, "topWallpaperToken":Lcom/android/server/wm/WallpaperWindowToken;
    :goto_32
    iget-object v3, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    sub-int/2addr v3, v1

    .local v3, "curTokenNdx":I
    :goto_39
    if-ltz v3, :cond_50

    .line 912
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/android/server/wm/WallpaperWindowToken;

    .line 913
    .local v4, "token":Lcom/android/server/wm/WallpaperWindowToken;
    if-eqz p1, :cond_49

    if-ne v4, v2, :cond_49

    move v5, v1

    goto :goto_4a

    :cond_49
    const/4 v5, 0x0

    :goto_4a
    invoke-virtual {v4, v5}, Lcom/android/server/wm/WallpaperWindowToken;->updateWallpaperWindows(Z)V

    .line 911
    .end local v4    # "token":Lcom/android/server/wm/WallpaperWindowToken;
    add-int/lit8 v3, v3, -0x1

    goto :goto_39

    :cond_50
    nop

    .line 915
    .end local v3    # "curTokenNdx":I
    return-void
.end method

.method private updateWallpaperWindowsTarget(Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;)V
    .registers 21
    .param p1, "result"    # Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    .line 825
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v1, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->wallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 827
    .local v2, "wallpaperTarget":Lcom/android/server/wm/WindowState;
    iget-object v3, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-eq v3, v2, :cond_14

    iget-object v3, v0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-eqz v3, :cond_16

    iget-object v3, v0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-ne v3, v2, :cond_16

    :cond_14
    goto/16 :goto_129

    .line 843
    :cond_16
    sget-object v3, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v3, v3, v5

    if-eqz v3, :cond_3f

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .local v3, "protoLogParam0":Ljava/lang/String;
    iget-object v6, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .local v6, "protoLogParam1":Ljava/lang/String;
    const/4 v7, 0x5

    invoke-static {v7}, Landroid/os/Debug;->getCallers(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .local v7, "protoLogParam2":Ljava/lang/String;
    sget-object v8, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v12, 0x0

    filled-new-array {v3, v6, v7}, [Ljava/lang/Object;

    move-result-object v13

    const-wide v9, -0x340f41839ad4cc1aL    # -6.569020556411756E57

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 846
    .end local v3    # "protoLogParam0":Ljava/lang/String;
    .end local v6    # "protoLogParam1":Ljava/lang/String;
    .end local v7    # "protoLogParam2":Ljava/lang/String;
    :cond_3f
    iput-object v4, v0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 848
    iget-object v3, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 849
    .local v3, "prevWallpaperTarget":Lcom/android/server/wm/WindowState;
    iput-object v2, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 851
    const/4 v4, 0x0

    if-nez v3, :cond_4f

    if-eqz v2, :cond_4f

    .line 852
    iget-object v6, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-direct {v0, v6, v4}, Lcom/android/server/wm/WallpaperController;->updateWallpaperOffsetLocked(Lcom/android/server/wm/WindowState;Z)V

    .line 854
    :cond_4f
    if-eqz v2, :cond_53

    if-nez v3, :cond_55

    :cond_53
    goto/16 :goto_128

    .line 860
    :cond_55
    invoke-virtual {v3}, Lcom/android/server/wm/WindowState;->isAnimatingLw()Z

    move-result v6

    .line 861
    .local v6, "oldAnim":Z
    invoke-virtual {v2}, Lcom/android/server/wm/WindowState;->isAnimatingLw()Z

    move-result v7

    .line 862
    .local v7, "foundAnim":Z
    sget-object v8, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v8, v8, v5

    if-eqz v8, :cond_7b

    invoke-static {v7}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v8

    .local v8, "protoLogParam0":Ljava/lang/String;
    invoke-static {v6}, Ljava/lang/String;->valueOf(Z)Ljava/lang/String;

    move-result-object v9

    .local v9, "protoLogParam1":Ljava/lang/String;
    sget-object v10, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v14, 0x0

    filled-new-array {v8, v9}, [Ljava/lang/Object;

    move-result-object v15

    const-wide v11, 0x4e10cf5a90ab34e7L    # 1.132990118440253E68

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 865
    .end local v8    # "protoLogParam0":Ljava/lang/String;
    .end local v9    # "protoLogParam1":Ljava/lang/String;
    :cond_7b
    if-eqz v7, :cond_7f

    if-nez v6, :cond_81

    :cond_7f
    goto/16 :goto_127

    .line 869
    :cond_81
    iget-object v8, v0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    new-instance v9, Lcom/android/server/wm/WallpaperController$$ExternalSyntheticLambda2;

    invoke-direct {v9, v3}, Lcom/android/server/wm/WallpaperController$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wm/WindowState;)V

    invoke-virtual {v8, v9}, Lcom/android/server/wm/WindowContainer;->getWindow(Ljava/util/function/Predicate;)Lcom/android/server/wm/WindowState;

    move-result-object v8

    if-nez v8, :cond_8f

    .line 870
    return-void

    .line 873
    :cond_8f
    iget-object v8, v2, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    nop

    if-eqz v8, :cond_9e

    iget-object v8, v2, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 874
    invoke-virtual {v8}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v8

    if-nez v8, :cond_9e

    move v8, v5

    goto :goto_9f

    :cond_9e
    move v8, v4

    :goto_9f
    nop

    .line 875
    .local v8, "newTargetHidden":Z
    iget-object v9, v3, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    nop

    if-eqz v9, :cond_af

    iget-object v9, v3, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 876
    invoke-virtual {v9}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v9

    if-nez v9, :cond_af

    move v4, v5

    goto :goto_b0

    :cond_af
    nop

    :goto_b0
    nop

    .line 878
    .local v4, "oldTargetHidden":Z
    sget-object v9, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v9, v9, v5

    if-eqz v9, :cond_db

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    .local v9, "protoLogParam0":Ljava/lang/String;
    move v10, v4

    .local v10, "protoLogParam1":Z
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    .local v11, "protoLogParam2":Ljava/lang/String;
    move v12, v8

    .local v12, "protoLogParam3":Z
    sget-object v13, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v15

    filled-new-array {v9, v14, v11, v15}, [Ljava/lang/Object;

    move-result-object v18

    const-wide v14, 0x69f347bd77e2314cL    # 2.3612905130085716E202

    const/16 v16, 0xcc

    const/16 v17, 0x0

    invoke-static/range {v13 .. v18}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 882
    .end local v9    # "protoLogParam0":Ljava/lang/String;
    .end local v10    # "protoLogParam1":Z
    .end local v11    # "protoLogParam2":Ljava/lang/String;
    .end local v12    # "protoLogParam3":Z
    :cond_db
    iput-object v3, v0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 884
    if-eqz v8, :cond_f7

    if-nez v4, :cond_f7

    .line 885
    sget-object v9, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v5, v9, v5

    if-eqz v5, :cond_f4

    sget-object v9, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v13, 0x0

    const/4 v14, 0x0

    const-wide v10, -0x3c4cd0cffd3dc73cL    # -1.38237639903259955E18

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 888
    :cond_f4
    iput-object v3, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    goto :goto_123

    .line 889
    :cond_f7
    nop

    nop

    if-ne v8, v4, :cond_123

    iget-object v5, v0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v5, v5, Lcom/android/server/wm/DisplayContent;->mOpeningApps:Landroid/util/ArraySet;

    iget-object v9, v2, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 890
    invoke-virtual {v5, v9}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v5

    nop

    if-nez v5, :cond_123

    iget-object v5, v0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v5, v5, Lcom/android/server/wm/DisplayContent;->mOpeningApps:Landroid/util/ArraySet;

    iget-object v9, v3, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 891
    invoke-virtual {v5, v9}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v5

    nop

    if-nez v5, :cond_121

    iget-object v5, v0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget-object v5, v5, Lcom/android/server/wm/DisplayContent;->mClosingApps:Landroid/util/ArraySet;

    iget-object v9, v3, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 892
    invoke-virtual {v5, v9}, Landroid/util/ArraySet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_123

    .line 896
    :cond_121
    iput-object v3, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 899
    :cond_123
    :goto_123
    invoke-virtual {v1, v2}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->setWallpaperTarget(Lcom/android/server/wm/WindowState;)V

    .line 900
    return-void

    .line 866
    .end local v4    # "oldTargetHidden":Z
    .end local v8    # "newTargetHidden":Z
    :goto_127
    return-void

    .line 855
    .end local v6    # "oldAnim":Z
    .end local v7    # "foundAnim":Z
    :goto_128
    return-void

    .line 830
    .end local v3    # "prevWallpaperTarget":Lcom/android/server/wm/WindowState;
    :goto_129
    iget-object v3, v0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-nez v3, :cond_12e

    .line 831
    return-void

    .line 835
    :cond_12e
    iget-object v3, v0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-virtual {v3}, Lcom/android/server/wm/WindowState;->isAnimatingLw()Z

    move-result v3

    if-nez v3, :cond_14d

    .line 836
    sget-object v3, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v3, v3, v5

    if-eqz v3, :cond_149

    sget-object v5, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide v6, -0x304118fe7ad8c55bL    # -1.3977537621012356E76

    const/4 v8, 0x0

    invoke-static/range {v5 .. v10}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 837
    :cond_149
    iput-object v4, v0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 838
    iput-object v2, v0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    .line 840
    :cond_14d
    return-void
.end method

.method private zoomOutToScale(F)F
    .registers 5
    .param p1, "zoomOut"    # F

    .line 1190
    iget v0, p0, Lcom/android/server/wm/WallpaperController;->mMinWallpaperScale:F

    iget v1, p0, Lcom/android/server/wm/WallpaperController;->mMaxWallpaperScale:F

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p1

    invoke-static {v0, v1, v2}, Landroid/util/MathUtils;->lerp(FFF)F

    move-result v0

    return v0
.end method


# virtual methods
.method addWallpaperToken(Lcom/android/server/wm/WallpaperWindowToken;)V
    .registers 3
    .param p1, "token"    # Lcom/android/server/wm/WallpaperWindowToken;

    .line 1044
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1045
    return-void
.end method

.method adjustWallpaperWindows()V
    .registers 14

    .line 918
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lcom/android/server/wm/DisplayContent;->mWallpaperMayChange:Z

    .line 922
    invoke-direct {p0}, Lcom/android/server/wm/WallpaperController;->findWallpaperTarget()V

    .line 923
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-direct {p0, v0}, Lcom/android/server/wm/WallpaperController;->updateWallpaperWindowsTarget(Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;)V

    .line 924
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-direct {p0, v0}, Lcom/android/server/wm/WallpaperController;->getTokenForTarget(Lcom/android/server/wm/WindowState;)Lcom/android/server/wm/WallpaperWindowToken;

    move-result-object v0

    .line 928
    .local v0, "token":Lcom/android/server/wm/WallpaperWindowToken;
    const/4 v2, 0x1

    if-eqz v0, :cond_18

    move v3, v2

    goto :goto_19

    :cond_18
    move v3, v1

    .line 930
    .local v3, "visible":Z
    :goto_19
    if-eqz v3, :cond_5e

    .line 931
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_30

    .line 932
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    iput v4, v0, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperX:F

    .line 933
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperXStep:F

    iput v4, v0, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperXStep:F

    .line 935
    :cond_30
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_44

    .line 936
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    iput v4, v0, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperY:F

    .line 937
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperYStep:F

    iput v4, v0, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperYStep:F

    .line 939
    :cond_44
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetX:I

    const/high16 v5, -0x80000000

    if-eq v4, v5, :cond_52

    .line 940
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetX:I

    iput v4, v0, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetX:I

    .line 942
    :cond_52
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetY:I

    if-eq v4, v5, :cond_5e

    .line 943
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v4, v4, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetY:I

    iput v4, v0, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetY:I

    .line 947
    :cond_5e
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v4}, Lcom/android/server/wm/DisplayContent;->isKeyguardLocked()Z

    move-result v4

    invoke-direct {p0, v3, v4}, Lcom/android/server/wm/WallpaperController;->updateWallpaperTokens(ZZ)V

    .line 949
    sget-object v4, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v2, v4, v2

    if-eqz v2, :cond_98

    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v2}, Lcom/android/server/wm/DisplayContent;->getDisplayId()I

    move-result v2

    int-to-long v4, v2

    .local v4, "protoLogParam0":J
    move v2, v3

    .local v2, "protoLogParam1":Z
    iget-object v6, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v6}, Lcom/android/server/wm/DisplayContent;->isKeyguardLocked()Z

    move-result v6

    .local v6, "protoLogParam2":Z
    sget-object v7, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    invoke-static {v6}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    filled-new-array {v8, v9, v10}, [Ljava/lang/Object;

    move-result-object v12

    const-wide v8, 0x66cfee6d654a358fL    # 1.736699569115551E187

    const/16 v10, 0x3d

    const/4 v11, 0x0

    invoke-static/range {v7 .. v12}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 953
    .end local v2    # "protoLogParam1":Z
    .end local v4    # "protoLogParam0":J
    .end local v6    # "protoLogParam2":Z
    :cond_98
    if-eqz v3, :cond_bf

    iget-boolean v2, p0, Lcom/android/server/wm/WallpaperController;->mLastFrozen:Z

    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-boolean v4, v4, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->isWallpaperTargetForLetterbox:Z

    if-eq v2, v4, :cond_bf

    .line 954
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-boolean v2, v2, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->isWallpaperTargetForLetterbox:Z

    iput-boolean v2, p0, Lcom/android/server/wm/WallpaperController;->mLastFrozen:Z

    .line 955
    nop

    .line 956
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-boolean v2, v2, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->isWallpaperTargetForLetterbox:Z

    if-eqz v2, :cond_b3

    const-string v2, "android.wallpaper.freeze"

    :goto_b1
    move-object v5, v2

    goto :goto_b6

    :cond_b3
    const-string v2, "android.wallpaper.unfreeze"

    goto :goto_b1

    .line 955
    :goto_b6
    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    move-object v4, p0

    invoke-direct/range {v4 .. v10}, Lcom/android/server/wm/WallpaperController;->sendWindowWallpaperCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)V

    .line 960
    :cond_bf
    sget-object v2, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v1, v2, v1

    if-eqz v1, :cond_e1

    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .local v1, "protoLogParam0":Ljava/lang/String;
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .local v2, "protoLogParam1":Ljava/lang/String;
    sget-object v4, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v8, 0x0

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v9

    const-wide v5, -0x775400407b09c9a8L    # -6.783856069054106E-267

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 962
    .end local v1    # "protoLogParam0":Ljava/lang/String;
    .end local v2    # "protoLogParam1":Ljava/lang/String;
    :cond_e1
    return-void
.end method

.method adjustWallpaperWindowsForAppTransitionIfNeeded(Landroid/util/ArraySet;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/ArraySet<",
            "Lcom/android/server/wm/ActivityRecord;",
            ">;)V"
        }
    .end annotation

    .line 1025
    .local p1, "openingApps":Landroid/util/ArraySet;, "Landroid/util/ArraySet<Lcom/android/server/wm/ActivityRecord;>;"
    const/4 v0, 0x0

    .line 1026
    .local v0, "adjust":Z
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    iget v1, v1, Lcom/android/server/wm/DisplayContent;->pendingLayoutChanges:I

    and-int/lit8 v1, v1, 0x4

    if-eqz v1, :cond_b

    .line 1027
    const/4 v0, 0x1

    goto :goto_25

    .line 1029
    :cond_b
    invoke-virtual {p1}, Landroid/util/ArraySet;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    .local v1, "i":I
    :goto_11
    if-ltz v1, :cond_25

    .line 1030
    invoke-virtual {p1, v1}, Landroid/util/ArraySet;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/ActivityRecord;

    .line 1031
    .local v2, "activity":Lcom/android/server/wm/ActivityRecord;
    invoke-virtual {v2}, Lcom/android/server/wm/WindowToken;->windowsCanBeWallpaperTarget()Z

    move-result v3

    if-eqz v3, :cond_21

    .line 1032
    const/4 v0, 0x1

    .line 1033
    goto :goto_25

    .line 1031
    :cond_21
    nop

    .line 1029
    .end local v2    # "activity":Lcom/android/server/wm/ActivityRecord;
    add-int/lit8 v1, v1, -0x1

    goto :goto_11

    .line 1038
    .end local v1    # "i":I
    :cond_25
    :goto_25
    if-eqz v0, :cond_2a

    .line 1039
    invoke-virtual {p0}, Lcom/android/server/wm/WallpaperController;->adjustWallpaperWindows()V

    .line 1041
    :cond_2a
    return-void
.end method

.method canScreenshotWallpaper()Z
    .registers 2
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1059
    invoke-virtual {p0}, Lcom/android/server/wm/WallpaperController;->getTopVisibleWallpaper()Lcom/android/server/wm/WindowState;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/server/wm/WallpaperController;->canScreenshotWallpaper(Lcom/android/server/wm/WindowState;)Z

    move-result v0

    return v0
.end method

.method clearLastWallpaperTimeoutTime()V
    .registers 3

    .line 724
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/android/server/wm/WallpaperController;->mLastWallpaperTimeoutTime:J

    .line 725
    return-void
.end method

.method collectTopWallpapers(Lcom/android/server/wm/Transition;)V
    .registers 3
    .param p1, "transition"    # Lcom/android/server/wm/Transition;

    .line 800
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v0}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->hasTopShowWhenLockedWallpaper()Z

    move-result v0

    if-eqz v0, :cond_23

    .line 801
    invoke-static {}, Lcom/android/window/flags/Flags;->ensureWallpaperInTransitions()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 802
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-object v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->mTopWallpaper:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult$TopWallpaper;

    iget-object v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult$TopWallpaper;->mTopShowWhenLockedWallpaper:Lcom/android/server/wm/WindowState;

    iget-object v0, v0, Lcom/android/server/wm/WindowState;->mToken:Lcom/android/server/wm/WindowToken;

    invoke-virtual {p1, v0}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    goto :goto_23

    .line 804
    :cond_1a
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-object v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->mTopWallpaper:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult$TopWallpaper;

    iget-object v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult$TopWallpaper;->mTopShowWhenLockedWallpaper:Lcom/android/server/wm/WindowState;

    invoke-virtual {p1, v0}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 808
    :cond_23
    :goto_23
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    invoke-virtual {v0}, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->hasTopHideWhenLockedWallpaper()Z

    move-result v0

    if-eqz v0, :cond_46

    .line 809
    invoke-static {}, Lcom/android/window/flags/Flags;->ensureWallpaperInTransitions()Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 810
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-object v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->mTopWallpaper:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult$TopWallpaper;

    iget-object v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult$TopWallpaper;->mTopHideWhenLockedWallpaper:Lcom/android/server/wm/WindowState;

    iget-object v0, v0, Lcom/android/server/wm/WindowState;->mToken:Lcom/android/server/wm/WindowToken;

    invoke-virtual {p1, v0}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    goto :goto_46

    .line 812
    :cond_3d
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-object v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->mTopWallpaper:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult$TopWallpaper;

    iget-object v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult$TopWallpaper;->mTopHideWhenLockedWallpaper:Lcom/android/server/wm/WindowState;

    invoke-virtual {p1, v0}, Lcom/android/server/wm/Transition;->collect(Lcom/android/server/wm/WindowContainer;)V

    .line 815
    :cond_46
    :goto_46
    return-void
.end method

.method dump(Ljava/io/PrintWriter;Ljava/lang/String;)V
    .registers 7
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "prefix"    # Ljava/lang/String;

    .line 1194
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "displayId="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mDisplayContent:Lcom/android/server/wm/DisplayContent;

    invoke-virtual {v0}, Lcom/android/server/wm/DisplayContent;->getDisplayId()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 1195
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mWallpaperTarget="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 1196
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mLastWallpaperZoomOut="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p0, Lcom/android/server/wm/WallpaperController;->mLastWallpaperZoomOut:F

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(F)V

    .line 1197
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-eqz v0, :cond_3c

    .line 1198
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v0, "mPrevWallpaperTarget="

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-virtual {p1, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 1201
    :cond_3c
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_44
    if-ltz v0, :cond_a8

    .line 1202
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WallpaperWindowToken;

    .line 1203
    .local v1, "t":Lcom/android/server/wm/WallpaperWindowToken;
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "token "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 1204
    invoke-virtual {p1, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v2, "  canShowWhenLocked="

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/android/server/wm/WallpaperWindowToken;->canShowWhenLocked()Z

    move-result v2

    invoke-virtual {p1, v2}, Ljava/io/PrintWriter;->println(Z)V

    .line 1205
    const-string v2, "mWallpaperX"

    iget v3, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperX:F

    invoke-direct {p0, p1, p2, v2, v3}, Lcom/android/server/wm/WallpaperController;->dumpValue(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;F)V

    .line 1206
    const-string v2, "mWallpaperY"

    iget v3, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperY:F

    invoke-direct {p0, p1, p2, v2, v3}, Lcom/android/server/wm/WallpaperController;->dumpValue(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;F)V

    .line 1207
    const-string v2, "mWallpaperXStep"

    iget v3, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperXStep:F

    invoke-direct {p0, p1, p2, v2, v3}, Lcom/android/server/wm/WallpaperController;->dumpValue(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;F)V

    .line 1208
    const-string v2, "mWallpaperYStep"

    iget v3, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperYStep:F

    invoke-direct {p0, p1, p2, v2, v3}, Lcom/android/server/wm/WallpaperController;->dumpValue(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;F)V

    .line 1209
    iget v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetX:I

    int-to-float v2, v2

    const-string v3, "mWallpaperDisplayOffsetX"

    invoke-direct {p0, p1, p2, v3, v2}, Lcom/android/server/wm/WallpaperController;->dumpValue(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;F)V

    .line 1210
    iget v2, v1, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetY:I

    int-to-float v2, v2

    const-string v3, "mWallpaperDisplayOffsetY"

    invoke-direct {p0, p1, p2, v3, v2}, Lcom/android/server/wm/WallpaperController;->dumpValue(Ljava/io/PrintWriter;Ljava/lang/String;Ljava/lang/String;F)V

    .line 1201
    .end local v1    # "t":Lcom/android/server/wm/WallpaperWindowToken;
    add-int/lit8 v0, v0, -0x1

    goto :goto_44

    :cond_a8
    nop

    .line 1212
    .end local v0    # "i":I
    return-void
.end method

.method getPrevWallpaperTarget()Lcom/android/server/wm/WindowState;
    .registers 2

    .line 309
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    return-object v0
.end method

.method getTopVisibleWallpaper()Lcom/android/server/wm/WindowState;
    .registers 7

    .line 1117
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "curTokenNdx":I
    :goto_8
    if-ltz v0, :cond_39

    .line 1118
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WallpaperWindowToken;

    .line 1119
    .local v1, "token":Lcom/android/server/wm/WallpaperWindowToken;
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->getChildCount()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    .local v2, "i":I
    :goto_18
    if-ltz v2, :cond_35

    .line 1120
    invoke-virtual {v1, v2}, Lcom/android/server/wm/WindowContainer;->getChildAt(I)Lcom/android/server/wm/WindowContainer;

    move-result-object v3

    check-cast v3, Lcom/android/server/wm/WindowState;

    .line 1121
    .local v3, "w":Lcom/android/server/wm/WindowState;
    iget-object v4, v3, Lcom/android/server/wm/WindowState;->mWinAnimator:Lcom/android/server/wm/WindowStateAnimator;

    invoke-virtual {v4}, Lcom/android/server/wm/WindowStateAnimator;->getShown()Z

    move-result v4

    if-eqz v4, :cond_32

    iget-object v4, v3, Lcom/android/server/wm/WindowState;->mWinAnimator:Lcom/android/server/wm/WindowStateAnimator;

    iget v4, v4, Lcom/android/server/wm/WindowStateAnimator;->mLastAlpha:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_32

    .line 1122
    return-object v3

    .line 1119
    .end local v3    # "w":Lcom/android/server/wm/WindowState;
    :cond_32
    add-int/lit8 v2, v2, -0x1

    goto :goto_18

    :cond_35
    nop

    .line 1117
    .end local v1    # "token":Lcom/android/server/wm/WallpaperWindowToken;
    .end local v2    # "i":I
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_39
    nop

    .line 1126
    .end local v0    # "curTokenNdx":I
    const/4 v0, 0x0

    return-object v0
.end method

.method getWallpaperTarget()Lcom/android/server/wm/WindowState;
    .registers 2

    .line 305
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    return-object v0
.end method

.method hideDeferredWallpapersIfNeededLegacy()V
    .registers 4

    .line 334
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_1f

    .line 335
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WallpaperWindowToken;

    .line 336
    .local v1, "token":Lcom/android/server/wm/WallpaperWindowToken;
    invoke-virtual {v1}, Lcom/android/server/wm/WindowContainer;->isVisibleRequested()Z

    move-result v2

    if-nez v2, :cond_1c

    .line 337
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wm/WallpaperWindowToken;->commitVisibility(Z)V

    .line 334
    .end local v1    # "token":Lcom/android/server/wm/WallpaperWindowToken;
    :cond_1c
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_1f
    nop

    .line 340
    .end local v0    # "i":I
    return-void
.end method

.method hideWallpapers(Lcom/android/server/wm/WindowState;)V
    .registers 15
    .param p1, "winGoingAway"    # Lcom/android/server/wm/WindowState;

    .line 343
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-ne v0, p1, :cond_c

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-eqz v0, :cond_d

    .line 345
    :cond_c
    return-void

    .line 347
    :cond_d
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mFindResults:Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;

    iget-boolean v0, v0, Lcom/android/server/wm/WallpaperController$FindWallpaperTargetResult;->useTopWallpaperAsTarget:Z

    if-eqz v0, :cond_14

    .line 350
    return-void

    .line 352
    :cond_14
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_1c
    if-ltz v0, :cond_66

    .line 353
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WallpaperWindowToken;

    .line 354
    .local v1, "token":Lcom/android/server/wm/WallpaperWindowToken;
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wm/WallpaperWindowToken;->setVisibility(Z)V

    .line 355
    invoke-virtual {v1}, Lcom/android/server/wm/WallpaperWindowToken;->isVisible()Z

    move-result v3

    if-eqz v3, :cond_63

    .line 356
    sget-object v3, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v2, v3, v2

    if-eqz v2, :cond_63

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .local v2, "protoLogParam0":Ljava/lang/String;
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    .local v3, "protoLogParam1":Ljava/lang/String;
    iget-object v4, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .local v4, "protoLogParam2":Ljava/lang/String;
    iget-object v5, p0, Lcom/android/server/wm/WallpaperController;->mPrevWallpaperTarget:Lcom/android/server/wm/WindowState;

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    .local v5, "protoLogParam3":Ljava/lang/String;
    const/4 v6, 0x5

    invoke-static {v6}, Landroid/os/Debug;->getCallers(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    .local v6, "protoLogParam4":Ljava/lang/String;
    sget-object v7, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    const/4 v11, 0x0

    filled-new-array {v2, v3, v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v12

    const-wide v8, -0x48eb40cce662c01dL    # -2.3258049552014316E-43

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->d(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 352
    .end local v1    # "token":Lcom/android/server/wm/WallpaperWindowToken;
    .end local v2    # "protoLogParam0":Ljava/lang/String;
    .end local v3    # "protoLogParam1":Ljava/lang/String;
    .end local v4    # "protoLogParam2":Ljava/lang/String;
    .end local v5    # "protoLogParam3":Ljava/lang/String;
    .end local v6    # "protoLogParam4":Ljava/lang/String;
    :cond_63
    add-int/lit8 v0, v0, -0x1

    goto :goto_1c

    :cond_66
    nop

    .line 362
    .end local v0    # "i":I
    return-void
.end method

.method isBelowWallpaperTarget(Lcom/android/server/wm/WindowState;)Z
    .registers 4
    .param p1, "win"    # Lcom/android/server/wm/WindowState;

    .line 317
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget v0, v0, Lcom/android/server/wm/WindowState;->mLayer:I

    iget v1, p1, Lcom/android/server/wm/WindowState;->mBaseLayer:I

    if-lt v0, v1, :cond_e

    const/4 v0, 0x1

    goto :goto_f

    :cond_e
    const/4 v0, 0x0

    :goto_f
    return v0
.end method

.method public isUserSetupCompleted()Z
    .registers 5

    .line 745
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v1, -0x2

    const-string v2, "user_setup_complete"

    const/4 v3, 0x0

    invoke-static {v0, v2, v3, v1}, Landroid/provider/Settings$Secure;->getIntForUser(Landroid/content/ContentResolver;Ljava/lang/String;II)I

    move-result v0

    if-eqz v0, :cond_13

    const/4 v3, 0x1

    :cond_13
    return v3
.end method

.method isWallpaperTarget(Lcom/android/server/wm/WindowState;)Z
    .registers 3
    .param p1, "win"    # Lcom/android/server/wm/WindowState;

    .line 313
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-ne p1, v0, :cond_6

    const/4 v0, 0x1

    goto :goto_7

    :cond_6
    const/4 v0, 0x0

    :goto_7
    return v0
.end method

.method isWallpaperTargetAnimating()Z
    .registers 3

    .line 328
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/android/server/wm/WindowContainer;->isAnimating(I)Z

    move-result v0

    if-eqz v0, :cond_20

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget-object v0, v0, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    nop

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTarget:Lcom/android/server/wm/WindowState;

    iget-object v0, v0, Lcom/android/server/wm/WindowState;->mActivityRecord:Lcom/android/server/wm/ActivityRecord;

    .line 330
    invoke-virtual {v0}, Lcom/android/server/wm/ActivityRecord;->isWaitingForTransitionStart()Z

    move-result v0

    if-nez v0, :cond_20

    :cond_1e
    const/4 v0, 0x1

    goto :goto_21

    :cond_20
    const/4 v0, 0x0

    .line 328
    :goto_21
    return v0
.end method

.method isWallpaperVisible()Z
    .registers 4

    .line 321
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    .local v0, "i":I
    :goto_8
    if-ltz v0, :cond_1c

    .line 322
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wm/WallpaperWindowToken;

    invoke-virtual {v2}, Lcom/android/server/wm/WallpaperWindowToken;->isVisible()Z

    move-result v2

    if-eqz v2, :cond_19

    return v1

    .line 321
    :cond_19
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_1c
    nop

    .line 324
    .end local v0    # "i":I
    const/4 v0, 0x0

    return v0
.end method

.method mirrorWallpaperSurface()Landroid/view/SurfaceControl;
    .registers 3

    .line 1110
    invoke-virtual {p0}, Lcom/android/server/wm/WallpaperController;->getTopVisibleWallpaper()Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 1111
    .local v0, "wallpaperWindowState":Lcom/android/server/wm/WindowState;
    if-eqz v0, :cond_f

    .line 1112
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v1

    invoke-static {v1}, Landroid/view/SurfaceControl;->mirrorSurface(Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl;

    move-result-object v1

    goto :goto_10

    .line 1113
    :cond_f
    const/4 v1, 0x0

    .line 1111
    :goto_10
    return-object v1
.end method

.method onDisplaySwitchFinished()V
    .registers 3

    .line 1145
    iget-boolean v0, p0, Lcom/android/server/wm/WallpaperController;->mIsWallpaperNotifiedOnDisplaySwitch:Z

    if-eqz v0, :cond_1d

    .line 1146
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->boostPriorityForLockedSection()V

    monitor-enter v0

    .line 1147
    const/4 v1, 0x0

    :try_start_d
    iput-boolean v1, p0, Lcom/android/server/wm/WallpaperController;->mIsWallpaperNotifiedOnDisplaySwitch:Z

    .line 1148
    invoke-direct {p0, v1}, Lcom/android/server/wm/WallpaperController;->notifyDisplaySwitch(Z)Z

    .line 1149
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_d .. :try_end_13} :catchall_17

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    goto :goto_1d

    :catchall_17
    move-exception v1

    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    invoke-static {}, Lcom/android/server/wm/WindowManagerService;->resetPriorityAfterLockedSection()V

    throw v1

    .line 1151
    :cond_1d
    :goto_1d
    return-void
.end method

.method onDisplaySwitchStarted()V
    .registers 2

    .line 1135
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/server/wm/WallpaperController;->notifyDisplaySwitch(Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/server/wm/WallpaperController;->mIsWallpaperNotifiedOnDisplaySwitch:Z

    .line 1136
    return-void
.end method

.method onWallpaperTokenReordered()V
    .registers 3

    .line 1052
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_f

    .line 1053
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 1055
    :cond_f
    return-void
.end method

.method processWallpaperDrawPendingTimeout()Z
    .registers 4

    .line 965
    iget v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperDrawState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2e

    .line 966
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperDrawState:I

    .line 967
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_WALLPAPER:Z

    if-eqz v0, :cond_13

    .line 968
    const-string v0, "WindowManager"

    const-string v2, "*** WALLPAPER DRAW TIMEOUT"

    invoke-static {v0, v2}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 973
    :cond_13
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowManagerService;->getRecentsAnimationController()Lcom/android/server/wm/RecentsAnimationController;

    move-result-object v0

    if-eqz v0, :cond_24

    .line 974
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowManagerService;->getRecentsAnimationController()Lcom/android/server/wm/RecentsAnimationController;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/server/wm/RecentsAnimationController;->startAnimation()V

    .line 979
    :cond_24
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mAtmService:Lcom/android/server/wm/ActivityTaskManagerService;

    iget-object v0, v0, Lcom/android/server/wm/ActivityTaskManagerService;->mBackNavigationController:Lcom/android/server/wm/BackNavigationController;

    invoke-virtual {v0}, Lcom/android/server/wm/BackNavigationController;->startAnimation()V

    .line 980
    return v1

    .line 982
    :cond_2e
    const/4 v0, 0x0

    return v0
.end method

.method removeWallpaperToken(Lcom/android/server/wm/WallpaperWindowToken;)V
    .registers 3
    .param p1, "token"    # Lcom/android/server/wm/WallpaperWindowToken;

    .line 1048
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 1049
    return-void
.end method

.method resetLargestDisplay(Landroid/view/Display;)V
    .registers 4
    .param p1, "display"    # Landroid/view/Display;

    .line 261
    if-eqz p1, :cond_c

    invoke-virtual {p1}, Landroid/view/Display;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    .line 262
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mLargestDisplaySize:Landroid/graphics/Point;

    .line 264
    :cond_c
    return-void
.end method

.method screenshotWallpaperLocked()Landroid/graphics/Bitmap;
    .registers 7

    .line 1085
    invoke-virtual {p0}, Lcom/android/server/wm/WallpaperController;->getTopVisibleWallpaper()Lcom/android/server/wm/WindowState;

    move-result-object v0

    .line 1086
    .local v0, "wallpaperWindowState":Lcom/android/server/wm/WindowState;
    invoke-direct {p0, v0}, Lcom/android/server/wm/WallpaperController;->canScreenshotWallpaper(Lcom/android/server/wm/WindowState;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_c

    .line 1087
    return-object v2

    .line 1090
    :cond_c
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    .line 1091
    .local v1, "bounds":Landroid/graphics/Rect;
    const/4 v3, 0x0

    invoke-virtual {v1, v3, v3}, Landroid/graphics/Rect;->offsetTo(II)V

    .line 1093
    nop

    .line 1094
    invoke-virtual {v0}, Lcom/android/server/wm/WindowState;->getSurfaceControl()Landroid/view/SurfaceControl;

    move-result-object v3

    .line 1093
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v1, v4}, Landroid/window/ScreenCapture;->captureLayers(Landroid/view/SurfaceControl;Landroid/graphics/Rect;F)Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;

    move-result-object v3

    .line 1096
    .local v3, "wallpaperBuffer":Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;
    if-nez v3, :cond_29

    .line 1097
    const-string v4, "WindowManager"

    const-string v5, "Failed to screenshot wallpaper"

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1098
    return-object v2

    .line 1100
    :cond_29
    nop

    .line 1101
    invoke-virtual {v3}, Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;->getHardwareBuffer()Landroid/hardware/HardwareBuffer;

    move-result-object v2

    invoke-virtual {v3}, Landroid/window/ScreenCapture$ScreenshotHardwareBuffer;->getColorSpace()Landroid/graphics/ColorSpace;

    move-result-object v4

    .line 1100
    invoke-static {v2, v4}, Landroid/graphics/Bitmap;->wrapHardwareBuffer(Landroid/hardware/HardwareBuffer;Landroid/graphics/ColorSpace;)Landroid/graphics/Bitmap;

    move-result-object v2

    return-object v2
.end method

.method sendWindowWallpaperCommandUnchecked(Lcom/android/server/wm/WindowState;Ljava/lang/String;IIILandroid/os/Bundle;Z)V
    .registers 15
    .param p1, "window"    # Lcom/android/server/wm/WindowState;
    .param p2, "action"    # Ljava/lang/String;
    .param p3, "x"    # I
    .param p4, "y"    # I
    .param p5, "z"    # I
    .param p6, "extras"    # Landroid/os/Bundle;
    .param p7, "sync"    # Z

    .line 654
    move-object v0, p0

    move-object v1, p2

    move v2, p3

    move v3, p4

    move v4, p5

    move-object v5, p6

    move v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wm/WallpaperController;->sendWindowWallpaperCommand(Ljava/lang/String;IIILandroid/os/Bundle;Z)V

    .line 655
    return-void
.end method

.method setMaxWallpaperScale(F)V
    .registers 2
    .param p1, "maxScale"    # F
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 273
    iput p1, p0, Lcom/android/server/wm/WallpaperController;->mMaxWallpaperScale:F

    .line 274
    return-void
.end method

.method setMinWallpaperScale(F)V
    .registers 2
    .param p1, "minScale"    # F
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 268
    iput p1, p0, Lcom/android/server/wm/WallpaperController;->mMinWallpaperScale:F

    .line 269
    return-void
.end method

.method setShouldOffsetWallpaperCenter(Z)V
    .registers 2
    .param p1, "shouldOffset"    # Z
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 277
    iput-boolean p1, p0, Lcom/android/server/wm/WallpaperController;->mShouldOffsetWallpaperCenter:Z

    .line 278
    return-void
.end method

.method setShouldZoomOutWallpaper(Lcom/android/server/wm/WindowState;Z)V
    .registers 4
    .param p1, "window"    # Lcom/android/server/wm/WindowState;
    .param p2, "shouldZoom"    # Z

    .line 637
    iget-boolean v0, p1, Lcom/android/server/wm/WindowState;->mShouldScaleWallpaper:Z

    if-eq p2, v0, :cond_a

    .line 638
    iput-boolean p2, p1, Lcom/android/server/wm/WindowState;->mShouldScaleWallpaper:Z

    .line 639
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/server/wm/WallpaperController;->updateWallpaperOffsetLocked(Lcom/android/server/wm/WindowState;Z)V

    .line 641
    :cond_a
    return-void
.end method

.method setWallpaperCropUtils(Lcom/android/server/wallpaper/WallpaperCropper$WallpaperCropUtils;)V
    .registers 2
    .param p1, "wallpaperCropUtils"    # Lcom/android/server/wallpaper/WallpaperCropper$WallpaperCropUtils;

    .line 301
    iput-object p1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperCropUtils:Lcom/android/server/wallpaper/WallpaperCropper$WallpaperCropUtils;

    .line 302
    return-void
.end method

.method setWallpaperZoomOut(Lcom/android/server/wm/WindowState;F)V
    .registers 6
    .param p1, "window"    # Lcom/android/server/wm/WindowState;
    .param p2, "zoom"    # F

    .line 626
    iget v0, p1, Lcom/android/server/wm/WindowState;->mWallpaperZoomOut:F

    invoke-static {v0, p2}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_26

    .line 627
    iput p2, p1, Lcom/android/server/wm/WindowState;->mWallpaperZoomOut:F

    .line 628
    invoke-direct {p0}, Lcom/android/server/wm/WallpaperController;->computeLastWallpaperZoomOut()V

    .line 629
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    .local v0, "i":I
    :goto_15
    if-ltz v0, :cond_26

    .line 630
    iget-object v1, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wm/WallpaperWindowToken;

    .line 631
    .local v1, "token":Lcom/android/server/wm/WallpaperWindowToken;
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/android/server/wm/WallpaperWindowToken;->updateWallpaperOffset(Z)V

    .line 629
    .end local v1    # "token":Lcom/android/server/wm/WallpaperWindowToken;
    add-int/lit8 v0, v0, -0x1

    goto :goto_15

    .line 634
    .end local v0    # "i":I
    :cond_26
    return-void
.end method

.method setWindowWallpaperDisplayOffset(Lcom/android/server/wm/WindowState;II)V
    .registers 5
    .param p1, "window"    # Lcom/android/server/wm/WindowState;
    .param p2, "x"    # I
    .param p3, "y"    # I

    .line 644
    iget v0, p1, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetX:I

    if-ne v0, p2, :cond_8

    iget v0, p1, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetY:I

    if-eq v0, p3, :cond_17

    .line 645
    :cond_8
    iput p2, p1, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetX:I

    .line 646
    iput p3, p1, Lcom/android/server/wm/WindowState;->mWallpaperDisplayOffsetY:I

    .line 647
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mFlags:Lcom/android/server/wm/WindowManagerFlags;

    iget-boolean v0, v0, Lcom/android/server/wm/WindowManagerFlags;->mWallpaperOffsetAsync:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/android/server/wm/WallpaperController;->updateWallpaperOffsetLocked(Lcom/android/server/wm/WindowState;Z)V

    .line 649
    :cond_17
    return-void
.end method

.method setWindowWallpaperPosition(Lcom/android/server/wm/WindowState;FFFF)V
    .registers 7
    .param p1, "window"    # Lcom/android/server/wm/WindowState;
    .param p2, "x"    # F
    .param p3, "y"    # F
    .param p4, "xStep"    # F
    .param p5, "yStep"    # F

    .line 616
    iget v0, p1, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    cmpl-float v0, v0, p2

    if-nez v0, :cond_c

    iget v0, p1, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    cmpl-float v0, v0, p3

    if-eqz v0, :cond_1f

    .line 617
    :cond_c
    iput p2, p1, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    .line 618
    iput p3, p1, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    .line 619
    iput p4, p1, Lcom/android/server/wm/WindowState;->mWallpaperXStep:F

    .line 620
    iput p5, p1, Lcom/android/server/wm/WindowState;->mWallpaperYStep:F

    .line 621
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mFlags:Lcom/android/server/wm/WindowManagerFlags;

    iget-boolean v0, v0, Lcom/android/server/wm/WindowManagerFlags;->mWallpaperOffsetAsync:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/android/server/wm/WallpaperController;->updateWallpaperOffsetLocked(Lcom/android/server/wm/WindowState;Z)V

    .line 623
    :cond_1f
    return-void
.end method

.method updateWallpaperOffset(Lcom/android/server/wm/WindowState;Z)Z
    .registers 45
    .param p1, "wallpaperWin"    # Lcom/android/server/wm/WindowState;
    .param p2, "sync"    # Z

    .line 366
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getParentFrame()Landroid/graphics/Rect;

    move-result-object v10

    .line 367
    .local v10, "lastWallpaperBounds":Landroid/graphics/Rect;
    invoke-virtual {v10}, Landroid/graphics/Rect;->width()I

    move-result v11

    .line 368
    .local v11, "screenWidth":I
    invoke-virtual {v10}, Landroid/graphics/Rect;->height()I

    move-result v12

    .line 369
    .local v12, "screenHeight":I
    int-to-float v0, v11

    int-to-float v3, v12

    div-float v13, v0, v3

    .line 370
    .local v13, "screenRatio":F
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v11, v12}, Landroid/graphics/Point;-><init>(II)V

    move-object v14, v0

    .line 372
    .local v14, "screenSize":Landroid/graphics/Point;
    iget-object v0, v2, Lcom/android/server/wm/WindowState;->mToken:Lcom/android/server/wm/WindowToken;

    invoke-virtual {v0}, Lcom/android/server/wm/WindowContainer;->asWallpaperToken()Lcom/android/server/wm/WallpaperWindowToken;

    move-result-object v15

    .line 411
    .local v15, "token":Lcom/android/server/wm/WallpaperWindowToken;
    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v0

    const-string v3, "WindowManager"

    const/4 v5, 0x0

    if-eqz v0, :cond_d7

    .line 412
    iget-object v0, v1, Lcom/android/server/wm/WallpaperController;->mWallpaperCropUtils:Lcom/android/server/wallpaper/WallpaperCropper$WallpaperCropUtils;

    if-nez v0, :cond_33

    .line 413
    const-string v0, "Update wallpaper offsets before the system is ready. Aborting"

    invoke-static {v3, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 414
    return v5

    .line 416
    :cond_33
    new-instance v0, Landroid/graphics/Point;

    iget v6, v2, Lcom/android/server/wm/WindowState;->mRequestedWidth:I

    iget v7, v2, Lcom/android/server/wm/WindowState;->mRequestedHeight:I

    invoke-direct {v0, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    .line 418
    .local v0, "bitmapSize":Landroid/graphics/Point;
    invoke-virtual {v15}, Lcom/android/server/wm/WallpaperWindowToken;->getCropHints()Landroid/util/SparseArray;

    move-result-object v6

    .line 419
    .local v6, "cropHints":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    iget v7, v0, Landroid/graphics/Point;->x:I

    if-lez v7, :cond_48

    iget v7, v0, Landroid/graphics/Point;->y:I

    if-gtz v7, :cond_49

    :cond_48
    goto :goto_54

    .line 420
    :cond_49
    iget-object v7, v1, Lcom/android/server/wm/WallpaperController;->mWallpaperCropUtils:Lcom/android/server/wallpaper/WallpaperCropper$WallpaperCropUtils;

    .line 421
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->isRtl()Z

    move-result v8

    .line 420
    invoke-interface {v7, v14, v0, v6, v8}, Lcom/android/server/wallpaper/WallpaperCropper$WallpaperCropUtils;->getCrop(Landroid/graphics/Point;Landroid/graphics/Point;Landroid/util/SparseArray;Z)Landroid/graphics/Rect;

    move-result-object v7

    goto :goto_58

    .line 419
    :goto_54
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getFrame()Landroid/graphics/Rect;

    move-result-object v7

    .line 420
    :goto_58
    nop

    .line 422
    .local v7, "wallpaperFrame":Landroid/graphics/Rect;
    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v8

    .line 423
    .local v8, "frameWidth":I
    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v5

    .line 424
    .local v5, "frameHeight":I
    int-to-float v9, v8

    int-to-float v4, v5

    div-float/2addr v9, v4

    .line 429
    .local v9, "frameRatio":F
    cmpl-float v4, v9, v13

    if-ltz v4, :cond_6a

    const/4 v4, 0x1

    goto :goto_6b

    :cond_6a
    const/4 v4, 0x0

    .line 430
    .local v4, "scaleHeight":Z
    :goto_6b
    invoke-virtual {v7}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v19

    if-eqz v19, :cond_78

    move-object/from16 v19, v0

    move-object/from16 v20, v6

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_8f

    :cond_78
    if-eqz v4, :cond_85

    .line 431
    move-object/from16 v19, v0

    .end local v0    # "bitmapSize":Landroid/graphics/Point;
    .local v19, "bitmapSize":Landroid/graphics/Point;
    int-to-float v0, v12

    move-object/from16 v20, v6

    .end local v6    # "cropHints":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .local v20, "cropHints":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    int-to-float v6, v5

    div-float/2addr v0, v6

    iget v6, v2, Lcom/android/server/wm/WindowState;->mVScale:F

    div-float/2addr v0, v6

    goto :goto_8f

    .line 432
    .end local v19    # "bitmapSize":Landroid/graphics/Point;
    .end local v20    # "cropHints":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .restart local v0    # "bitmapSize":Landroid/graphics/Point;
    .restart local v6    # "cropHints":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    :cond_85
    move-object/from16 v19, v0

    move-object/from16 v20, v6

    .end local v0    # "bitmapSize":Landroid/graphics/Point;
    .end local v6    # "cropHints":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .restart local v19    # "bitmapSize":Landroid/graphics/Point;
    .restart local v20    # "cropHints":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    int-to-float v0, v11

    int-to-float v6, v8

    div-float/2addr v0, v6

    iget v6, v2, Lcom/android/server/wm/WindowState;->mHScale:F

    div-float/2addr v0, v6

    :goto_8f
    nop

    .line 435
    .local v0, "cropZoom":F
    if-eqz v4, :cond_95

    int-to-float v6, v5

    mul-float/2addr v6, v13

    goto :goto_96

    :cond_95
    int-to-float v6, v8

    .line 436
    .local v6, "w":F
    :goto_96
    if-eqz v4, :cond_9c

    move/from16 v21, v4

    .end local v4    # "scaleHeight":Z
    .local v21, "scaleHeight":Z
    int-to-float v4, v5

    goto :goto_a0

    .end local v21    # "scaleHeight":Z
    .restart local v4    # "scaleHeight":Z
    :cond_9c
    move/from16 v21, v4

    .end local v4    # "scaleHeight":Z
    .restart local v21    # "scaleHeight":Z
    int-to-float v4, v8

    div-float/2addr v4, v13

    .line 439
    .local v4, "h":F
    :goto_a0
    move/from16 v22, v9

    .end local v9    # "frameRatio":F
    .local v22, "frameRatio":F
    iget v9, v7, Landroid/graphics/Rect;->left:I

    neg-int v9, v9

    const/high16 v18, 0x3f800000    # 1.0f

    sub-float v23, v0, v18

    mul-float v23, v23, v6

    const/high16 v24, 0x40000000    # 2.0f

    move/from16 v25, v13

    .end local v13    # "screenRatio":F
    .local v25, "screenRatio":F
    div-float v13, v23, v24

    float-to-int v13, v13

    add-int/2addr v9, v13

    .line 440
    .local v9, "cropOffsetX":I
    iget v13, v7, Landroid/graphics/Rect;->top:I

    neg-int v13, v13

    sub-float v23, v0, v18

    mul-float v23, v23, v4

    move/from16 v26, v0

    .end local v0    # "cropZoom":F
    .local v26, "cropZoom":F
    div-float v0, v23, v24

    float-to-int v0, v0

    add-int/2addr v13, v0

    .line 443
    .local v13, "cropOffsetY":I
    int-to-float v0, v8

    sub-float/2addr v0, v6

    move/from16 v23, v6

    .end local v6    # "w":F
    .local v23, "w":F
    iget v6, v2, Lcom/android/server/wm/WindowState;->mHScale:F

    mul-float/2addr v0, v6

    float-to-int v0, v0

    .line 444
    .local v0, "diffWidth":I
    int-to-float v6, v5

    sub-float/2addr v6, v4

    move/from16 v24, v0

    .end local v0    # "diffWidth":I
    .local v24, "diffWidth":I
    iget v0, v2, Lcom/android/server/wm/WindowState;->mVScale:F

    mul-float/2addr v6, v0

    float-to-int v0, v6

    .line 445
    .end local v4    # "h":F
    .end local v5    # "frameHeight":I
    .end local v8    # "frameWidth":I
    .end local v19    # "bitmapSize":Landroid/graphics/Point;
    .end local v20    # "cropHints":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .end local v21    # "scaleHeight":Z
    .end local v22    # "frameRatio":F
    .end local v23    # "w":F
    .local v0, "diffHeight":I
    move-object/from16 v16, v7

    move v7, v13

    const/4 v6, 0x0

    const/4 v8, 0x1

    move v13, v0

    goto :goto_12c

    .line 446
    .end local v0    # "diffHeight":I
    .end local v7    # "wallpaperFrame":Landroid/graphics/Rect;
    .end local v9    # "cropOffsetX":I
    .end local v24    # "diffWidth":I
    .end local v25    # "screenRatio":F
    .end local v26    # "cropZoom":F
    .local v13, "screenRatio":F
    :cond_d7
    move/from16 v25, v13

    const/high16 v18, 0x3f800000    # 1.0f

    .end local v13    # "screenRatio":F
    .restart local v25    # "screenRatio":F
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->getFrame()Landroid/graphics/Rect;

    move-result-object v7

    .line 447
    .restart local v7    # "wallpaperFrame":Landroid/graphics/Rect;
    const/high16 v0, 0x3f800000    # 1.0f

    .line 448
    .local v0, "cropZoom":F
    const/4 v9, 0x0

    .line 449
    .restart local v9    # "cropOffsetX":I
    const/4 v13, 0x0

    .line 450
    .local v13, "cropOffsetY":I
    invoke-virtual {v7}, Landroid/graphics/Rect;->width()I

    move-result v4

    sub-int/2addr v4, v11

    .line 451
    .local v4, "diffWidth":I
    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v5

    sub-int/2addr v5, v12

    .line 453
    .local v5, "diffHeight":I
    iget-object v6, v2, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v6, v6, Landroid/view/WindowManager$LayoutParams;->flags:I

    and-int/lit16 v6, v6, 0x4000

    if-eqz v6, :cond_122

    .line 454
    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v6

    const/4 v8, 0x1

    if-le v6, v8, :cond_120

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v6

    if-le v6, v8, :cond_120

    .line 455
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Skip wallpaper offset with inconsistent orientation, bounds="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " frame="

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Slog;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 461
    const/4 v6, 0x0

    return v6

    .line 454
    :cond_120
    const/4 v6, 0x0

    goto :goto_124

    .line 453
    :cond_122
    const/4 v6, 0x0

    const/4 v8, 0x1

    .line 465
    :goto_124
    move/from16 v26, v0

    move/from16 v24, v4

    move-object/from16 v16, v7

    move v7, v13

    move v13, v5

    .end local v0    # "cropZoom":F
    .end local v4    # "diffWidth":I
    .end local v5    # "diffHeight":I
    .local v7, "cropOffsetY":I
    .local v13, "diffHeight":I
    .local v16, "wallpaperFrame":Landroid/graphics/Rect;
    .restart local v24    # "diffWidth":I
    .restart local v26    # "cropZoom":F
    :goto_12c
    const/4 v0, 0x0

    .line 468
    .local v0, "rawChanged":Z
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->isRtl()Z

    move-result v4

    const/4 v5, 0x0

    if-eqz v4, :cond_137

    move/from16 v4, v18

    goto :goto_138

    :cond_137
    move v4, v5

    :goto_138
    move/from16 v17, v4

    .line 473
    .local v17, "defaultWallpaperX":F
    iget v4, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperX:F

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_143

    iget v4, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperX:F

    goto :goto_145

    :cond_143
    move/from16 v4, v17

    .line 476
    .local v4, "wpx":F
    :goto_145
    iget v6, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperXStep:F

    cmpl-float v6, v6, v5

    const/high16 v20, -0x40800000    # -1.0f

    if-ltz v6, :cond_150

    iget v6, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperXStep:F

    goto :goto_152

    :cond_150
    move/from16 v6, v20

    .line 479
    .local v6, "wpxs":F
    :goto_152
    move/from16 v21, v24

    .line 481
    .local v21, "availw":I
    nop

    .line 482
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->isRtl()Z

    move-result v8

    .line 481
    move/from16 v5, v21

    .end local v21    # "availw":I
    .local v5, "availw":I
    invoke-direct {v1, v5, v10, v8}, Lcom/android/server/wm/WallpaperController;->getDisplayWidthOffset(ILandroid/graphics/Rect;Z)I

    move-result v21

    .line 483
    .local v21, "displayOffset":I
    sub-int v8, v5, v21

    .line 484
    .end local v5    # "availw":I
    .local v8, "availw":I
    const/high16 v5, 0x3f000000    # 0.5f

    if-lez v8, :cond_16d

    move/from16 v27, v0

    .end local v0    # "rawChanged":Z
    .local v27, "rawChanged":Z
    int-to-float v0, v8

    mul-float/2addr v0, v4

    add-float/2addr v0, v5

    float-to-int v0, v0

    neg-int v0, v0

    goto :goto_170

    .end local v27    # "rawChanged":Z
    .restart local v0    # "rawChanged":Z
    :cond_16d
    move/from16 v27, v0

    .end local v0    # "rawChanged":Z
    .restart local v27    # "rawChanged":Z
    const/4 v0, 0x0

    .line 485
    .local v0, "offsetX":I
    :goto_170
    iget v5, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetX:I

    move/from16 v29, v8

    .end local v8    # "availw":I
    .local v29, "availw":I
    const/high16 v8, -0x80000000

    if-eq v5, v8, :cond_17c

    .line 488
    iget v5, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetX:I

    add-int/2addr v0, v5

    goto :goto_184

    .line 489
    :cond_17c
    invoke-virtual/range {p1 .. p1}, Lcom/android/server/wm/WindowState;->isRtl()Z

    move-result v5

    if-nez v5, :cond_184

    .line 492
    sub-int v0, v0, v21

    .line 494
    :cond_184
    :goto_184
    int-to-float v5, v0

    int-to-float v8, v9

    move/from16 v31, v0

    .end local v0    # "offsetX":I
    .local v31, "offsetX":I
    iget v0, v2, Lcom/android/server/wm/WindowState;->mHScale:F

    mul-float/2addr v8, v0

    add-float/2addr v5, v8

    float-to-int v8, v5

    .line 496
    .end local v31    # "offsetX":I
    .local v8, "offsetX":I
    iget v0, v2, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    cmpl-float v0, v0, v4

    if-nez v0, :cond_199

    iget v0, v2, Lcom/android/server/wm/WindowState;->mWallpaperXStep:F

    cmpl-float v0, v0, v6

    if-eqz v0, :cond_19a

    :cond_199
    goto :goto_19d

    :cond_19a
    move/from16 v0, v27

    goto :goto_1a2

    .line 497
    :goto_19d
    iput v4, v2, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    .line 498
    iput v6, v2, Lcom/android/server/wm/WindowState;->mWallpaperXStep:F

    .line 499
    const/4 v0, 0x1

    .line 502
    .end local v27    # "rawChanged":Z
    .local v0, "rawChanged":Z
    :goto_1a2
    iget v5, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperY:F

    const/16 v23, 0x0

    cmpl-float v5, v5, v23

    if-ltz v5, :cond_1ad

    iget v5, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperY:F

    goto :goto_1af

    :cond_1ad
    const/high16 v5, 0x3f000000    # 0.5f

    .line 503
    .local v5, "wpy":F
    :goto_1af
    move/from16 v27, v0

    .end local v0    # "rawChanged":Z
    .restart local v27    # "rawChanged":Z
    iget v0, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperYStep:F

    cmpl-float v0, v0, v23

    if-ltz v0, :cond_1bb

    iget v0, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperYStep:F

    move/from16 v20, v0

    :cond_1bb
    move/from16 v23, v20

    .line 504
    .local v23, "wpys":F
    if-lez v13, :cond_1c8

    int-to-float v0, v13

    mul-float/2addr v0, v5

    const/high16 v19, 0x3f000000    # 0.5f

    add-float v0, v0, v19

    float-to-int v0, v0

    neg-int v0, v0

    goto :goto_1c9

    :cond_1c8
    const/4 v0, 0x0

    .line 505
    .local v0, "offsetY":I
    :goto_1c9
    move/from16 v19, v4

    .end local v4    # "wpx":F
    .local v19, "wpx":F
    iget v4, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetY:I

    move/from16 v20, v6

    const/high16 v6, -0x80000000

    .end local v6    # "wpxs":F
    .local v20, "wpxs":F
    if-eq v4, v6, :cond_1d6

    .line 506
    iget v4, v15, Lcom/android/server/wm/WallpaperWindowToken;->mWallpaperDisplayOffsetY:I

    add-int/2addr v0, v4

    .line 508
    :cond_1d6
    int-to-float v4, v0

    int-to-float v6, v7

    move/from16 v28, v0

    .end local v0    # "offsetY":I
    .local v28, "offsetY":I
    iget v0, v2, Lcom/android/server/wm/WindowState;->mVScale:F

    mul-float/2addr v6, v0

    add-float/2addr v4, v6

    float-to-int v6, v4

    .line 510
    .end local v28    # "offsetY":I
    .local v6, "offsetY":I
    iget v0, v2, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    cmpl-float v0, v0, v5

    if-nez v0, :cond_1f1

    iget v0, v2, Lcom/android/server/wm/WindowState;->mWallpaperYStep:F

    move/from16 v4, v23

    .end local v23    # "wpys":F
    .local v4, "wpys":F
    cmpl-float v0, v0, v4

    if-eqz v0, :cond_1ee

    goto :goto_1f3

    :cond_1ee
    move/from16 v0, v27

    goto :goto_1f8

    .end local v4    # "wpys":F
    .restart local v23    # "wpys":F
    :cond_1f1
    move/from16 v4, v23

    .line 511
    .end local v23    # "wpys":F
    .restart local v4    # "wpys":F
    :goto_1f3
    iput v5, v2, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    .line 512
    iput v4, v2, Lcom/android/server/wm/WindowState;->mWallpaperYStep:F

    .line 513
    const/4 v0, 0x1

    .line 516
    .end local v27    # "rawChanged":Z
    .local v0, "rawChanged":Z
    :goto_1f8
    move/from16 v23, v0

    .end local v0    # "rawChanged":Z
    .local v23, "rawChanged":Z
    iget v0, v2, Lcom/android/server/wm/WindowState;->mWallpaperZoomOut:F

    move/from16 v27, v4

    .end local v4    # "wpys":F
    .local v27, "wpys":F
    iget v4, v1, Lcom/android/server/wm/WallpaperController;->mLastWallpaperZoomOut:F

    invoke-static {v0, v4}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_20d

    .line 517
    iget v0, v1, Lcom/android/server/wm/WallpaperController;->mLastWallpaperZoomOut:F

    iput v0, v2, Lcom/android/server/wm/WindowState;->mWallpaperZoomOut:F

    .line 518
    const/4 v0, 0x1

    move/from16 v23, v0

    .line 520
    :cond_20d
    iget-boolean v0, v2, Lcom/android/server/wm/WindowState;->mShouldScaleWallpaper:Z

    if-eqz v0, :cond_218

    .line 521
    iget v0, v2, Lcom/android/server/wm/WindowState;->mWallpaperZoomOut:F

    invoke-direct {v1, v0}, Lcom/android/server/wm/WallpaperController;->zoomOutToScale(F)F

    move-result v4

    goto :goto_21a

    :cond_218
    move/from16 v4, v18

    :goto_21a
    move/from16 v18, v4

    .line 522
    .local v18, "zoom":F
    mul-float v4, v18, v26

    .line 523
    .local v4, "totalZoom":F
    invoke-virtual {v2, v8, v6, v4}, Lcom/android/server/wm/WindowState;->setWallpaperOffset(IIF)Z

    move-result v28

    .line 525
    .local v28, "changed":Z
    if-eqz v23, :cond_351

    iget-object v0, v2, Lcom/android/server/wm/WindowState;->mAttrs:Landroid/view/WindowManager$LayoutParams;

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->privateFlags:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_351

    .line 528
    :try_start_22c
    sget-boolean v0, Lcom/android/server/wm/WindowManagerDebugConfig;->DEBUG_WALLPAPER:Z
    :try_end_22e
    .catch Landroid/os/RemoteException; {:try_start_22c .. :try_end_22e} :catch_343

    if-eqz v0, :cond_281

    :try_start_230
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_235
    .catch Landroid/os/RemoteException; {:try_start_230 .. :try_end_235} :catch_272

    move/from16 v30, v4

    .end local v4    # "totalZoom":F
    .local v30, "totalZoom":F
    :try_start_237
    const-string v4, "Report new wp offset "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, " x="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v2, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " y="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v2, Lcom/android/server/wm/WindowState;->mWallpaperY:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v4, " zoom="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, v2, Lcom/android/server/wm/WindowState;->mWallpaperZoomOut:F

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_283

    .line 561
    :catch_265
    move-exception v0

    move/from16 v34, v5

    move/from16 v31, v6

    move/from16 v32, v7

    move/from16 v33, v8

    move/from16 v35, v9

    goto/16 :goto_35d

    .end local v30    # "totalZoom":F
    .restart local v4    # "totalZoom":F
    :catch_272
    move-exception v0

    move/from16 v30, v4

    move/from16 v34, v5

    move/from16 v31, v6

    move/from16 v32, v7

    move/from16 v33, v8

    move/from16 v35, v9

    .end local v4    # "totalZoom":F
    .restart local v30    # "totalZoom":F
    goto/16 :goto_35d

    .line 528
    .end local v30    # "totalZoom":F
    .restart local v4    # "totalZoom":F
    :cond_281
    move/from16 v30, v4

    .line 532
    .end local v4    # "totalZoom":F
    .restart local v30    # "totalZoom":F
    :goto_283
    if-eqz p2, :cond_287

    .line 533
    iput-object v2, v1, Lcom/android/server/wm/WallpaperController;->mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;
    :try_end_287
    .catch Landroid/os/RemoteException; {:try_start_237 .. :try_end_287} :catch_265

    .line 535
    :cond_287
    :try_start_287
    iget-object v3, v2, Lcom/android/server/wm/WindowState;->mClient:Landroid/view/IWindow;

    iget v4, v2, Lcom/android/server/wm/WindowState;->mWallpaperX:F

    iget v0, v2, Lcom/android/server/wm/WindowState;->mWallpaperY:F
    :try_end_28d
    .catch Landroid/os/RemoteException; {:try_start_287 .. :try_end_28d} :catch_337

    move/from16 v31, v6

    .end local v6    # "offsetY":I
    .local v31, "offsetY":I
    :try_start_28f
    iget v6, v2, Lcom/android/server/wm/WindowState;->mWallpaperXStep:F
    :try_end_291
    .catch Landroid/os/RemoteException; {:try_start_28f .. :try_end_291} :catch_32d

    move/from16 v32, v7

    .end local v7    # "cropOffsetY":I
    .local v32, "cropOffsetY":I
    :try_start_293
    iget v7, v2, Lcom/android/server/wm/WindowState;->mWallpaperYStep:F
    :try_end_295
    .catch Landroid/os/RemoteException; {:try_start_293 .. :try_end_295} :catch_325

    move/from16 v33, v8

    .end local v8    # "offsetX":I
    .local v33, "offsetX":I
    :try_start_297
    iget v8, v2, Lcom/android/server/wm/WindowState;->mWallpaperZoomOut:F
    :try_end_299
    .catch Landroid/os/RemoteException; {:try_start_297 .. :try_end_299} :catch_31f

    move/from16 v34, v5

    .end local v5    # "wpy":F
    .local v34, "wpy":F
    move v5, v0

    const/16 v22, 0x1

    move/from16 v35, v9

    .end local v9    # "cropOffsetX":I
    .local v35, "cropOffsetX":I
    move/from16 v9, p2

    :try_start_2a2
    invoke-interface/range {v3 .. v9}, Landroid/view/IWindow;->dispatchWallpaperOffsets(FFFFFZ)V

    .line 540
    if-eqz p2, :cond_31e

    .line 541
    iget-object v0, v1, Lcom/android/server/wm/WallpaperController;->mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;

    if-eqz v0, :cond_31e

    .line 542
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    .line 543
    .local v3, "start":J
    iget-wide v5, v1, Lcom/android/server/wm/WallpaperController;->mLastWallpaperTimeoutTime:J
    :try_end_2b1
    .catch Landroid/os/RemoteException; {:try_start_2a2 .. :try_end_2b1} :catch_2d1

    const-wide/16 v7, 0x2710

    add-long/2addr v5, v7

    cmp-long v0, v5, v3

    if-gez v0, :cond_31b

    .line 546
    const-wide/16 v5, 0x96

    :try_start_2ba
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v0, v0, v22

    if-eqz v0, :cond_2d6

    sget-object v36, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    const-wide v37, -0x5f25f808633bc7f4L    # -1.988085530651E-150

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    invoke-static/range {v36 .. v41}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    goto :goto_2d6

    .line 561
    .end local v3    # "start":J
    :catch_2d1
    move-exception v0

    goto/16 :goto_35d

    .line 548
    .restart local v3    # "start":J
    :catch_2d4
    move-exception v0

    goto :goto_2de

    .line 547
    :cond_2d6
    :goto_2d6
    iget-object v0, v1, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-virtual {v0, v5, v6}, Ljava/lang/Object;->wait(J)V
    :try_end_2dd
    .catch Ljava/lang/InterruptedException; {:try_start_2ba .. :try_end_2dd} :catch_2d4
    .catch Landroid/os/RemoteException; {:try_start_2ba .. :try_end_2dd} :catch_2d1

    .line 549
    nop

    .line 550
    :goto_2de
    :try_start_2de
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v0, v0, v22

    if-eqz v0, :cond_2f4

    sget-object v36, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    const-wide v37, -0x52cdf6d55098c638L    # -5.533716568926851E-91

    const/16 v39, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    invoke-static/range {v36 .. v41}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 551
    :cond_2f4
    add-long/2addr v5, v3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    cmp-long v0, v5, v7

    if-gez v0, :cond_31b

    .line 552
    sget-object v0, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v0, v0, v22

    if-eqz v0, :cond_319

    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .local v0, "protoLogParam0":Ljava/lang/String;
    sget-object v36, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v41

    const-wide v37, 0x3a45415bfc1334bdL    # 5.365594543687691E-28

    const/16 v39, 0x0

    const/16 v40, 0x0

    invoke-static/range {v36 .. v41}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 555
    .end local v0    # "protoLogParam0":Ljava/lang/String;
    :cond_319
    iput-wide v3, v1, Lcom/android/server/wm/WallpaperController;->mLastWallpaperTimeoutTime:J

    .line 558
    :cond_31b
    const/4 v0, 0x0

    iput-object v0, v1, Lcom/android/server/wm/WallpaperController;->mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;
    :try_end_31e
    .catch Landroid/os/RemoteException; {:try_start_2de .. :try_end_31e} :catch_2d1

    .line 562
    .end local v3    # "start":J
    :cond_31e
    goto :goto_35d

    .line 561
    .end local v34    # "wpy":F
    .end local v35    # "cropOffsetX":I
    .restart local v5    # "wpy":F
    .restart local v9    # "cropOffsetX":I
    :catch_31f
    move-exception v0

    move/from16 v34, v5

    move/from16 v35, v9

    .end local v5    # "wpy":F
    .end local v9    # "cropOffsetX":I
    .restart local v34    # "wpy":F
    .restart local v35    # "cropOffsetX":I
    goto :goto_35d

    .end local v33    # "offsetX":I
    .end local v34    # "wpy":F
    .end local v35    # "cropOffsetX":I
    .restart local v5    # "wpy":F
    .restart local v8    # "offsetX":I
    .restart local v9    # "cropOffsetX":I
    :catch_325
    move-exception v0

    move/from16 v34, v5

    move/from16 v33, v8

    move/from16 v35, v9

    .end local v5    # "wpy":F
    .end local v8    # "offsetX":I
    .end local v9    # "cropOffsetX":I
    .restart local v33    # "offsetX":I
    .restart local v34    # "wpy":F
    .restart local v35    # "cropOffsetX":I
    goto :goto_35d

    .end local v32    # "cropOffsetY":I
    .end local v33    # "offsetX":I
    .end local v34    # "wpy":F
    .end local v35    # "cropOffsetX":I
    .restart local v5    # "wpy":F
    .restart local v7    # "cropOffsetY":I
    .restart local v8    # "offsetX":I
    .restart local v9    # "cropOffsetX":I
    :catch_32d
    move-exception v0

    move/from16 v34, v5

    move/from16 v32, v7

    move/from16 v33, v8

    move/from16 v35, v9

    .end local v5    # "wpy":F
    .end local v7    # "cropOffsetY":I
    .end local v8    # "offsetX":I
    .end local v9    # "cropOffsetX":I
    .restart local v32    # "cropOffsetY":I
    .restart local v33    # "offsetX":I
    .restart local v34    # "wpy":F
    .restart local v35    # "cropOffsetX":I
    goto :goto_35d

    .end local v31    # "offsetY":I
    .end local v32    # "cropOffsetY":I
    .end local v33    # "offsetX":I
    .end local v34    # "wpy":F
    .end local v35    # "cropOffsetX":I
    .restart local v5    # "wpy":F
    .restart local v6    # "offsetY":I
    .restart local v7    # "cropOffsetY":I
    .restart local v8    # "offsetX":I
    .restart local v9    # "cropOffsetX":I
    :catch_337
    move-exception v0

    move/from16 v34, v5

    move/from16 v31, v6

    move/from16 v32, v7

    move/from16 v33, v8

    move/from16 v35, v9

    .end local v5    # "wpy":F
    .end local v6    # "offsetY":I
    .end local v7    # "cropOffsetY":I
    .end local v8    # "offsetX":I
    .end local v9    # "cropOffsetX":I
    .restart local v31    # "offsetY":I
    .restart local v32    # "cropOffsetY":I
    .restart local v33    # "offsetX":I
    .restart local v34    # "wpy":F
    .restart local v35    # "cropOffsetX":I
    goto :goto_35d

    .end local v30    # "totalZoom":F
    .end local v31    # "offsetY":I
    .end local v32    # "cropOffsetY":I
    .end local v33    # "offsetX":I
    .end local v34    # "wpy":F
    .end local v35    # "cropOffsetX":I
    .restart local v4    # "totalZoom":F
    .restart local v5    # "wpy":F
    .restart local v6    # "offsetY":I
    .restart local v7    # "cropOffsetY":I
    .restart local v8    # "offsetX":I
    .restart local v9    # "cropOffsetX":I
    :catch_343
    move-exception v0

    move/from16 v30, v4

    move/from16 v34, v5

    move/from16 v31, v6

    move/from16 v32, v7

    move/from16 v33, v8

    move/from16 v35, v9

    .end local v4    # "totalZoom":F
    .end local v5    # "wpy":F
    .end local v6    # "offsetY":I
    .end local v7    # "cropOffsetY":I
    .end local v8    # "offsetX":I
    .end local v9    # "cropOffsetX":I
    .restart local v30    # "totalZoom":F
    .restart local v31    # "offsetY":I
    .restart local v32    # "cropOffsetY":I
    .restart local v33    # "offsetX":I
    .restart local v34    # "wpy":F
    .restart local v35    # "cropOffsetX":I
    goto :goto_35d

    .line 525
    .end local v30    # "totalZoom":F
    .end local v31    # "offsetY":I
    .end local v32    # "cropOffsetY":I
    .end local v33    # "offsetX":I
    .end local v34    # "wpy":F
    .end local v35    # "cropOffsetX":I
    .restart local v4    # "totalZoom":F
    .restart local v5    # "wpy":F
    .restart local v6    # "offsetY":I
    .restart local v7    # "cropOffsetY":I
    .restart local v8    # "offsetX":I
    .restart local v9    # "cropOffsetX":I
    :cond_351
    move/from16 v30, v4

    move/from16 v34, v5

    move/from16 v31, v6

    move/from16 v32, v7

    move/from16 v33, v8

    move/from16 v35, v9

    .line 565
    .end local v4    # "totalZoom":F
    .end local v5    # "wpy":F
    .end local v6    # "offsetY":I
    .end local v7    # "cropOffsetY":I
    .end local v8    # "offsetX":I
    .end local v9    # "cropOffsetX":I
    .restart local v30    # "totalZoom":F
    .restart local v31    # "offsetY":I
    .restart local v32    # "cropOffsetY":I
    .restart local v33    # "offsetX":I
    .restart local v34    # "wpy":F
    .restart local v35    # "cropOffsetX":I
    :goto_35d
    return v28
.end method

.method wallpaperCommandComplete(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "window"    # Landroid/os/IBinder;

    .line 728
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;

    nop

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;

    iget-object v0, v0, Lcom/android/server/wm/WindowState;->mClient:Landroid/view/IWindow;

    .line 729
    invoke-interface {v0}, Landroid/view/IWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    if-ne v0, p1, :cond_19

    .line 730
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;

    .line 731
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 733
    :cond_19
    return-void
.end method

.method wallpaperOffsetsComplete(Landroid/os/IBinder;)V
    .registers 3
    .param p1, "window"    # Landroid/os/IBinder;

    .line 736
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;

    nop

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;

    iget-object v0, v0, Lcom/android/server/wm/WindowState;->mClient:Landroid/view/IWindow;

    .line 737
    invoke-interface {v0}, Landroid/view/IWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v0

    if-ne v0, p1, :cond_19

    .line 738
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/wm/WallpaperController;->mWaitingOnWallpaper:Lcom/android/server/wm/WindowState;

    .line 739
    iget-object v0, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v0, v0, Lcom/android/server/wm/WindowManagerService;->mGlobalLock:Lcom/android/server/wm/WindowManagerGlobalLock;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 741
    :cond_19
    return-void
.end method

.method wallpaperTransitionReady()Z
    .registers 15

    .line 986
    const/4 v0, 0x1

    .line 987
    .local v0, "transitionReady":Z
    const/4 v1, 0x1

    .line 988
    .local v1, "wallpaperReady":Z
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    .line 989
    .local v2, "curTokenIndex":I
    :goto_a
    const/16 v4, 0x27

    if-ltz v2, :cond_66

    if-eqz v1, :cond_66

    .line 990
    iget-object v5, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperTokens:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wm/WallpaperWindowToken;

    .line 991
    .local v5, "token":Lcom/android/server/wm/WallpaperWindowToken;
    invoke-virtual {v5}, Lcom/android/server/wm/WallpaperWindowToken;->hasVisibleNotDrawnWallpaper()Z

    move-result v6

    if-eqz v6, :cond_62

    .line 993
    const/4 v1, 0x0

    .line 994
    iget v6, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperDrawState:I

    const/4 v7, 0x2

    if-eq v6, v7, :cond_25

    .line 996
    const/4 v0, 0x0

    .line 998
    :cond_25
    iget v6, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperDrawState:I

    if-nez v6, :cond_43

    .line 999
    iput v3, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperDrawState:I

    .line 1000
    iget-object v6, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v6, v6, Lcom/android/server/wm/WindowManagerService;->mH:Lcom/android/server/wm/WindowManagerService$H;

    invoke-virtual {v6, v4, p0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1001
    iget-object v6, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v6, v6, Lcom/android/server/wm/WindowManagerService;->mH:Lcom/android/server/wm/WindowManagerService$H;

    iget-object v7, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v7, v7, Lcom/android/server/wm/WindowManagerService;->mH:Lcom/android/server/wm/WindowManagerService$H;

    .line 1002
    invoke-virtual {v7, v4, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v7

    .line 1001
    const-wide/16 v8, 0x1f4

    invoke-virtual {v6, v7, v8, v9}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1006
    :cond_43
    sget-object v6, Lcom/android/internal/protolog/ProtoLogImpl_1331362693$Cache;->WM_DEBUG_WALLPAPER_enabled:[Z

    aget-boolean v3, v6, v3

    nop

    if-eqz v3, :cond_66

    iget v3, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperDrawState:I

    int-to-long v6, v3

    .local v6, "protoLogParam0":J
    sget-object v8, Lcom/android/internal/protolog/ProtoLogGroup;->WM_DEBUG_WALLPAPER:Lcom/android/internal/protolog/ProtoLogGroup;

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v13

    const-wide v9, -0x4af7cbdd60b2c42bL    # -3.158724139617855E-53

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-static/range {v8 .. v13}, Lcom/android/internal/protolog/ProtoLogImpl_1331362693;->v(Lcom/android/internal/protolog/common/IProtoLogGroup;JILjava/lang/String;[Ljava/lang/Object;)V

    .line 1008
    .end local v6    # "protoLogParam0":J
    goto :goto_66

    .line 991
    :cond_62
    nop

    .line 989
    .end local v5    # "token":Lcom/android/server/wm/WallpaperWindowToken;
    add-int/lit8 v2, v2, -0x1

    goto :goto_a

    .line 1012
    .end local v2    # "curTokenIndex":I
    :cond_66
    :goto_66
    if-eqz v1, :cond_72

    .line 1013
    const/4 v2, 0x0

    iput v2, p0, Lcom/android/server/wm/WallpaperController;->mWallpaperDrawState:I

    .line 1014
    iget-object v2, p0, Lcom/android/server/wm/WallpaperController;->mService:Lcom/android/server/wm/WindowManagerService;

    iget-object v2, v2, Lcom/android/server/wm/WindowManagerService;->mH:Lcom/android/server/wm/WindowManagerService$H;

    invoke-virtual {v2, v4, p0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 1017
    :cond_72
    return v0
.end method
