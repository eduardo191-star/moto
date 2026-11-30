.class public Lcom/android/server/wallpaper/WallpaperManagerService;
.super Landroid/app/IWallpaperManager$Stub;
.source "WallpaperManagerService.java"

# interfaces
.implements Lcom/android/server/wallpaper/IWallpaperManagerService;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;,
        Lcom/android/server/wallpaper/WallpaperManagerService$MyPackageMonitor;,
        Lcom/android/server/wallpaper/WallpaperManagerService$LocalService;,
        Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;,
        Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;,
        Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;,
        Lcom/android/server/wallpaper/WallpaperManagerService$Lifecycle;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final DEBUG_LIVE:Z = true

.field private static final LMK_LOW_THRESHOLD_MEMORY_PERCENTAGE:D = 10.0

.field private static final LMK_RECONNECT_DELAY_MS:J = 0x1388L

.field private static final LMK_RECONNECT_REBIND_RETRIES:I = 0x3

.field private static final LOCAL_COLOR_BOUNDS:Landroid/graphics/RectF;
    .annotation build Landroid/annotation/NonNull;
    .end annotation
.end field

.field private static final MAX_WALLPAPER_COMPONENT_LOG_LENGTH:I = 0x80

.field private static final MIN_WALLPAPER_CRASH_TIME:J = 0x2710L

.field private static final TAG:Ljava/lang/String; = "WallpaperManagerService"

.field private static final sWallpaperType:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final mActivityManager:Landroid/app/ActivityManager;

.field private final mAppOpsManager:Landroid/app/AppOpsManager;

.field private mCacheDefaultImageWallpaperColors:Landroid/app/WallpaperColors;

.field private final mColorsChangedListeners:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/util/SparseArray<",
            "Landroid/os/RemoteCallbackList<",
            "Landroid/app/IWallpaperManagerCallback;",
            ">;>;>;"
        }
    .end annotation
.end field

.field private final mContext:Landroid/content/Context;

.field private mCurrentUserId:I

.field private final mDefaultWallpaperComponent:Landroid/content/ComponentName;

.field private final mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

.field protected mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

.field private mHandlerThread:Lcom/android/server/ServiceThread;

.field private mHomeWallpaperWaitingForUnlock:Z

.field private final mIPackageManager:Landroid/content/pm/IPackageManager;

.field private final mImageWallpaper:Landroid/content/ComponentName;

.field private mInAmbientMode:Z

.field private mInitialUserSwitch:Z

.field protected mLastLockWallpaper:Lcom/android/server/wallpaper/WallpaperData;

.field protected mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

.field private mLocalColorRepo:Lcom/android/server/wallpaper/LocalColorRepository;

.field private final mLock:Ljava/lang/Object;

.field private final mLockWallpaperMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/wallpaper/WallpaperData;",
            ">;"
        }
    .end annotation
.end field

.field private mLockWallpaperWaitingForUnlock:Z

.field private final mMonitor:Lcom/android/server/wallpaper/WallpaperManagerService$MyPackageMonitor;

.field private final mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

.field mPendingMigrationViaStatic:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;

.field private mShuttingDown:Z

.field private final mUserRestorecon:Landroid/util/SparseBooleanArray;

.field final mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

.field final mWallpaperDataParser:Lcom/android/server/wallpaper/WallpaperDataParser;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field final mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation
.end field

.field private final mWallpaperMap:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lcom/android/server/wallpaper/WallpaperData;",
            ">;"
        }
    .end annotation
.end field

.field private final mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;


# direct methods
.method public static synthetic $r8$lambda$336rVHiEXaawkKb_lZRyLU6Qq-k(Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$detachWallpaperLocked$15(Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$5ErvDQXwaddOkf73QSp6u6kkQ9Y(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Landroid/view/Display;)Z
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$updateFallbackConnection$2(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Landroid/view/Display;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$65MLafwxSApsfySKQeGrpCaEeRY(Ljava/io/PrintWriter;Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$dumpWallpaper$19(Ljava/io/PrintWriter;Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;)V

    return-void
.end method

.method public static synthetic $r8$lambda$70f6O3WniAL1EPYwIwKjPj9UKTo(IILandroid/os/Bundle;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$notifyWakingUp$10(IILandroid/os/Bundle;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$AxSP2bbUXi8JfCgd9oyGWK9DtNU(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$clearWallpaperLocked$8(Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method public static synthetic $r8$lambda$HPV0skZunkb71zseMl_vk0jUzZ8(I)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$onUnlockUser$5(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$Klm5b07ADsYSKveShfQLaSU4BJU(Lcom/android/server/wallpaper/WallpaperManagerService;ILjava/lang/Integer;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$errorCheck$4(ILjava/lang/Integer;Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic $r8$lambda$MtJzR9Tfzpn1ib32AAJG680ugdY(Lcom/android/server/wallpaper/WallpaperManagerService;Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$isFromForegroundApp$18(Ljava/lang/String;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$NZufi7t-APbcRooDKxjzjfXjTj8(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 3

    .line 0
    invoke-static {p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$attachServiceLocked$17(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$S4jgCqwuOI416eRiQyNOsDygOVs(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$switchUser$6(Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method public static synthetic $r8$lambda$TH6A5xD571b5BzgW-pWMrxaktvI(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$updateFallbackConnection$3(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$e-QEqN2mGcHn2wPucQ7FQ-RPqHU(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;ILcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$notifyWallpaperColorsChanged$0(Lcom/android/server/wallpaper/WallpaperData;ILcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$ij-5NlUtl8WbpKydSrx6s7wM7hQ(Ljava/io/PrintWriter;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$dumpWallpaper$20(Ljava/io/PrintWriter;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mkcPPqQQi9_GWMzWCHYLmW8Mmmo(Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$setWallpaperComponentInternal$14(Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mlB_rjGLntQj9CTMGh4p_aeRbPU(ZLcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$pauseOrResumeRenderingImmediately$9(ZLcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$mllyXVkEgi1qJFVoumq_VprzxNo(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$updateEngineFlags$16(Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$nBh497WgBpwBnjQyPTkhPEDewuQ(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$updateFallbackConnection$1(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sKxgy7l6w0OYxSUGGJYr7ryEemw(Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 1

    .line 0
    invoke-static {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$notifyKeyguardGoingAway$12(Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$sq-y2vvpAakl2kBJQy-aJcXKjz0(FLcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$setWallpaperDimAmountForUid$13(FLcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method public static synthetic $r8$lambda$uZXl9HEAeqTF6v1c6EfLkzCbDKE(Lcom/android/server/wallpaper/WallpaperManagerService;Landroid/content/ComponentName;IIZZLandroid/os/IRemoteCallback;)Ljava/lang/Boolean;
    .registers 7

    .line 0
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$clearWallpaperLocked$7(Landroid/content/ComponentName;IIZZLandroid/os/IRemoteCallback;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$zo19b0HUnMBMXSHcuskY3kXUa1M(IILandroid/os/Bundle;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 4

    .line 0
    invoke-static {p0, p1, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService;->lambda$notifyGoingToSleep$11(IILandroid/os/Bundle;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetmActivityManager(Lcom/android/server/wallpaper/WallpaperManagerService;)Landroid/app/ActivityManager;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mActivityManager:Landroid/app/ActivityManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmColorsChangedListeners(Lcom/android/server/wallpaper/WallpaperManagerService;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mColorsChangedListeners:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmContext(Lcom/android/server/wallpaper/WallpaperManagerService;)Landroid/content/Context;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmCurrentUserId(Lcom/android/server/wallpaper/WallpaperManagerService;)I
    .registers 1

    .line 0
    iget p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmDefaultWallpaperComponent(Lcom/android/server/wallpaper/WallpaperManagerService;)Landroid/content/ComponentName;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mDefaultWallpaperComponent:Landroid/content/ComponentName;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmImageWallpaper(Lcom/android/server/wallpaper/WallpaperManagerService;)Landroid/content/ComponentName;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmInAmbientMode(Lcom/android/server/wallpaper/WallpaperManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mInAmbientMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmLocalColorRepo(Lcom/android/server/wallpaper/WallpaperManagerService;)Lcom/android/server/wallpaper/LocalColorRepository;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLocalColorRepo:Lcom/android/server/wallpaper/LocalColorRepository;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLock(Lcom/android/server/wallpaper/WallpaperManagerService;)Ljava/lang/Object;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmLockWallpaperMap(Lcom/android/server/wallpaper/WallpaperManagerService;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmShuttingDown(Lcom/android/server/wallpaper/WallpaperManagerService;)Z
    .registers 1

    .line 0
    iget-boolean p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mShuttingDown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmWallpaperMap(Lcom/android/server/wallpaper/WallpaperManagerService;)Landroid/util/SparseArray;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmWindowManagerInternal(Lcom/android/server/wallpaper/WallpaperManagerService;)Lcom/android/server/wm/WindowManagerInternal;
    .registers 1

    .line 0
    iget-object p0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmShuttingDown(Lcom/android/server/wallpaper/WallpaperManagerService;Z)V
    .registers 2

    .line 0
    iput-boolean p1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mShuttingDown:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mattachServiceLocked(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->attachServiceLocked(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearWallpaperBitmaps(Lcom/android/server/wallpaper/WallpaperManagerService;II)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperBitmaps(II)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearWallpaperComponentLocked(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperComponentLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclearWallpaperLocked(Lcom/android/server/wallpaper/WallpaperManagerService;IIZLandroid/os/IRemoteCallback;)V
    .registers 5

    .line 0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperLocked(IIZLandroid/os/IRemoteCallback;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdetachWallpaperLocked(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->detachWallpaperLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$merrorCheck(Lcom/android/server/wallpaper/WallpaperManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->errorCheck(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgetWallpapers(Lcom/android/server/wallpaper/WallpaperManagerService;)[Lcom/android/server/wallpaper/WallpaperData;
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpapers()[Lcom/android/server/wallpaper/WallpaperData;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mloadSettingsLocked(Lcom/android/server/wallpaper/WallpaperManagerService;IZI)V
    .registers 4

    .line 0
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService;->loadSettingsLocked(IZI)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyCallbacksLocked(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyCallbacksLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyKeyguardGoingAway(Lcom/android/server/wallpaper/WallpaperManagerService;)V
    .registers 1

    .line 0
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyKeyguardGoingAway()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyScreenTurnedOn(Lcom/android/server/wallpaper/WallpaperManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyScreenTurnedOn(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyScreenTurningOn(Lcom/android/server/wallpaper/WallpaperManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyScreenTurningOn(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyWallpaperChanged(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperChanged(Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnotifyWallpaperColorsChangedOnDisplay(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;I)V
    .registers 3

    .line 0
    invoke-direct {p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChangedOnDisplay(Lcom/android/server/wallpaper/WallpaperData;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$monDisplayReadyInternal(Lcom/android/server/wallpaper/WallpaperManagerService;I)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->onDisplayReadyInternal(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpauseOrResumeRenderingImmediately(Lcom/android/server/wallpaper/WallpaperManagerService;Z)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->pauseOrResumeRenderingImmediately(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msupportsMultiDisplay(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Z
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->supportsMultiDisplay(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateEngineFlags(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 2

    .line 0
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->updateEngineFlags(Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 163
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    sput-object v0, Lcom/android/server/wallpaper/WallpaperManagerService;->LOCAL_COLOR_BOUNDS:Landroid/graphics/RectF;

    .line 1721
    nop

    .line 1722
    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 1723
    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    .line 1721
    const-string v2, "decode_record"

    const-string v3, "decode_lock_record"

    invoke-static {v0, v2, v1, v3}, Ljava/util/Map;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/android/server/wallpaper/WallpaperManagerService;->sWallpaperType:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 22
    .param p1, "context"    # Landroid/content/Context;

    .line 1503
    move-object/from16 v1, p0

    invoke-direct/range {p0 .. p0}, Landroid/app/IWallpaperManager$Stub;-><init>()V

    .line 209
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    .line 633
    const/4 v0, 0x1

    iput-boolean v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mInitialUserSwitch:Z

    .line 642
    new-instance v2, Lcom/android/server/wallpaper/WallpaperManagerService$1;

    invoke-direct {v2, v1}, Lcom/android/server/wallpaper/WallpaperManagerService$1;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;)V

    iput-object v2, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    .line 725
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    .line 726
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    iput-object v2, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    .line 730
    new-instance v2, Landroid/util/SparseBooleanArray;

    invoke-direct {v2}, Landroid/util/SparseBooleanArray;-><init>()V

    iput-object v2, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mUserRestorecon:Landroid/util/SparseBooleanArray;

    .line 731
    const/16 v2, -0x2710

    iput v2, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    .line 733
    new-instance v2, Lcom/android/server/wallpaper/LocalColorRepository;

    invoke-direct {v2}, Lcom/android/server/wallpaper/LocalColorRepository;-><init>()V

    iput-object v2, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mLocalColorRepo:Lcom/android/server/wallpaper/LocalColorRepository;

    .line 1505
    move-object/from16 v2, p1

    iput-object v2, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    .line 1506
    const/4 v3, 0x0

    iput-boolean v3, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mShuttingDown:Z

    .line 1507
    nop

    .line 1508
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x104049b

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 1507
    invoke-static {v4}, Landroid/content/ComponentName;->unflattenFromString(Ljava/lang/String;)Landroid/content/ComponentName;

    move-result-object v4

    iput-object v4, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    .line 1509
    invoke-static/range {p1 .. p1}, Landroid/app/WallpaperManager;->getCmfDefaultWallpaperComponent(Landroid/content/Context;)Landroid/content/ComponentName;

    move-result-object v4

    .line 1510
    .local v4, "defaultComponent":Landroid/content/ComponentName;
    if-nez v4, :cond_58

    iget-object v5, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    goto :goto_59

    :cond_58
    move-object v5, v4

    :goto_59
    iput-object v5, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mDefaultWallpaperComponent:Landroid/content/ComponentName;

    .line 1511
    const-class v5, Lcom/android/server/wm/WindowManagerInternal;

    invoke-static {v5}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wm/WindowManagerInternal;

    iput-object v5, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    .line 1512
    const-class v5, Landroid/content/pm/PackageManagerInternal;

    invoke-static {v5}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/content/pm/PackageManagerInternal;

    iput-object v5, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    .line 1513
    invoke-static {}, Landroid/app/AppGlobals;->getPackageManager()Landroid/content/pm/IPackageManager;

    move-result-object v5

    iput-object v5, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mIPackageManager:Landroid/content/pm/IPackageManager;

    .line 1514
    iget-object v5, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const-string v6, "appops"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/AppOpsManager;

    iput-object v5, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mAppOpsManager:Landroid/app/AppOpsManager;

    .line 1515
    iget-object v5, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const-class v6, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/hardware/display/DisplayManager;

    .line 1516
    .local v5, "displayManager":Landroid/hardware/display/DisplayManager;
    iget-object v6, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mDisplayListener:Landroid/hardware/display/DisplayManager$DisplayListener;

    const/4 v7, 0x0

    invoke-virtual {v5, v6, v7}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 1517
    iget-object v6, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const-class v8, Landroid/view/WindowManager;

    invoke-virtual {v6, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/view/WindowManager;

    .line 1518
    .local v6, "windowManager":Landroid/view/WindowManager;
    iget-object v8, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v8}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    .line 1519
    const v9, 0x1070079

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v8

    array-length v8, v8

    if-lez v8, :cond_ac

    goto :goto_ad

    :cond_ac
    move v0, v3

    :goto_ad
    move v8, v0

    .line 1520
    .local v8, "isFoldable":Z
    new-instance v0, Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    iget-object v9, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    invoke-direct {v0, v5, v6, v9, v8}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;-><init>(Landroid/hardware/display/DisplayManager;Landroid/view/WindowManager;Lcom/android/server/wm/WindowManagerInternal;Z)V

    iput-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    .line 1522
    new-instance v0, Lcom/android/server/wallpaper/WallpaperCropper;

    iget-object v9, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    invoke-direct {v0, v9}, Lcom/android/server/wallpaper/WallpaperCropper;-><init>(Lcom/android/server/wallpaper/WallpaperDisplayHelper;)V

    iput-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    .line 1523
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    iget-object v9, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    invoke-static {v9}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v10, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda6;

    invoke-direct {v10, v9}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda6;-><init>(Lcom/android/server/wallpaper/WallpaperCropper;)V

    invoke-virtual {v0, v10}, Lcom/android/server/wm/WindowManagerInternal;->setWallpaperCropUtils(Lcom/android/server/wallpaper/WallpaperCropper$WallpaperCropUtils;)V

    .line 1524
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const-class v9, Landroid/app/ActivityManager;

    invoke-virtual {v0, v9}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    iput-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mActivityManager:Landroid/app/ActivityManager;

    .line 1526
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v9, 0x11101f2

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_145

    .line 1529
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v9, 0x1070106

    invoke-virtual {v0, v9}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v9

    .line 1531
    .local v9, "pauseRenderList":[Ljava/lang/String;
    new-instance v0, Landroid/util/IntArray;

    invoke-direct {v0}, Landroid/util/IntArray;-><init>()V

    move-object v10, v0

    .line 1532
    .local v10, "pauseRenderUids":Landroid/util/IntArray;
    array-length v11, v9

    move v12, v3

    :goto_ff
    const-string v13, "WallpaperManagerService"

    if-ge v12, v11, :cond_120

    aget-object v14, v9, v12

    .line 1534
    .local v14, "pauseRenderApp":Ljava/lang/String;
    :try_start_105
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, v14, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 1536
    .local v0, "uid":I
    invoke-virtual {v10, v0}, Landroid/util/IntArray;->add(I)V
    :try_end_114
    .catch Ljava/lang/Exception; {:try_start_105 .. :try_end_114} :catch_115

    .line 1539
    .end local v0    # "uid":I
    goto :goto_11d

    .line 1537
    :catch_115
    move-exception v0

    .line 1538
    .local v0, "e":Ljava/lang/Exception;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v15}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1532
    .end local v0    # "e":Ljava/lang/Exception;
    .end local v14    # "pauseRenderApp":Ljava/lang/String;
    :goto_11d
    add-int/lit8 v12, v12, 0x1

    goto :goto_ff

    .line 1541
    :cond_120
    invoke-virtual {v10}, Landroid/util/IntArray;->size()I

    move-result v0

    if-lez v0, :cond_145

    .line 1543
    :try_start_126
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v14

    new-instance v15, Lcom/android/server/wallpaper/WallpaperManagerService$2;

    invoke-direct {v15, v1}, Lcom/android/server/wallpaper/WallpaperManagerService$2;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;)V

    const-string v18, "android"

    .line 1552
    invoke-virtual {v10}, Landroid/util/IntArray;->toArray()[I

    move-result-object v19

    .line 1543
    const/16 v16, 0x1

    const/16 v17, 0x2

    invoke-interface/range {v14 .. v19}, Landroid/app/IActivityManager;->registerUidObserverForUids(Landroid/app/IUidObserver;IILjava/lang/String;[I)Landroid/os/IBinder;
    :try_end_13c
    .catch Landroid/os/RemoteException; {:try_start_126 .. :try_end_13c} :catch_13d

    .line 1555
    goto :goto_145

    .line 1553
    :catch_13d
    move-exception v0

    .line 1554
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v13, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1559
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v9    # "pauseRenderList":[Ljava/lang/String;
    .end local v10    # "pauseRenderUids":Landroid/util/IntArray;
    :cond_145
    :goto_145
    new-instance v0, Lcom/android/server/wallpaper/WallpaperManagerService$MyPackageMonitor;

    invoke-direct {v0, v1, v7}, Lcom/android/server/wallpaper/WallpaperManagerService$MyPackageMonitor;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperManagerService$MyPackageMonitor-IA;)V

    iput-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mMonitor:Lcom/android/server/wallpaper/WallpaperManagerService$MyPackageMonitor;

    .line 1560
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mColorsChangedListeners:Landroid/util/SparseArray;

    .line 1561
    new-instance v0, Lcom/android/server/wallpaper/WallpaperDataParser;

    iget-object v3, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    iget-object v9, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    iget-object v10, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    invoke-direct {v0, v3, v9, v10}, Lcom/android/server/wallpaper/WallpaperDataParser;-><init>(Landroid/content/Context;Lcom/android/server/wallpaper/WallpaperDisplayHelper;Lcom/android/server/wallpaper/WallpaperCropper;)V

    iput-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDataParser:Lcom/android/server/wallpaper/WallpaperDataParser;

    .line 1563
    new-instance v0, Lcom/android/server/wallpaper/WallpaperManagerService$LocalService;

    invoke-direct {v0, v1, v7}, Lcom/android/server/wallpaper/WallpaperManagerService$LocalService;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperManagerService$LocalService-IA;)V

    const-class v3, Lcom/android/server/wallpaper/WallpaperManagerInternal;

    invoke-static {v3, v0}, Lcom/android/server/LocalServices;->addService(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 1564
    return-void
.end method

.method private attachServiceLocked(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 5
    .param p1, "conn"    # Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    .param p2, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 3532
    new-instance v0, Lcom/android/server/utils/TimingsTraceAndSlog;

    const-string v1, "WallpaperManagerService"

    invoke-direct {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>(Ljava/lang/String;)V

    .line 3533
    .local v0, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    const-string v1, "WPMS.attachServiceLocked"

    invoke-virtual {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 3534
    new-instance v1, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda12;

    invoke-direct {v1, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda12;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;)V

    invoke-virtual {p1, v1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 3535
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3536
    return-void
.end method

.method private changingToSame(Landroid/content/ComponentName;Lcom/android/server/wallpaper/WallpaperData;)Z
    .registers 6
    .param p1, "componentName"    # Landroid/content/ComponentName;
    .param p2, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 3244
    iget-object v0, p2, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v0, :cond_1d

    .line 3245
    iget-object v0, p2, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    .line 3246
    .local v0, "wallpaperName":Landroid/content/ComponentName;
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->isDefaultComponent(Landroid/content/ComponentName;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_14

    invoke-direct {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->isDefaultComponent(Landroid/content/ComponentName;)Z

    move-result v1

    if-eqz v1, :cond_14

    .line 3249
    return v2

    .line 3250
    :cond_14
    if-eqz v0, :cond_1d

    invoke-virtual {v0, p1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 3253
    return v2

    .line 3256
    .end local v0    # "wallpaperName":Landroid/content/ComponentName;
    :cond_1d
    const/4 v0, 0x0

    return v0
.end method

.method private checkCallerIsSystemOrSystemUi()V
    .registers 3

    .line 3591
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v1

    if-eq v0, v1, :cond_14

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const-string v1, "android.permission.STATUS_BAR_SERVICE"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_15

    :cond_14
    goto :goto_1d

    .line 3593
    :cond_15
    new-instance v0, Ljava/lang/SecurityException;

    const-string v1, "Access denied: only system processes can call this"

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3595
    :goto_1d
    return-void
.end method

.method private checkPermission(Ljava/lang/String;)V
    .registers 5
    .param p1, "permission"    # Ljava/lang/String;

    .line 3558
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->hasPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3562
    return-void

    .line 3559
    :cond_7
    new-instance v0, Ljava/lang/SecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Access denied to process: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", must have permission "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private clearWallpaperBitmaps(II)V
    .registers 4
    .param p1, "userID"    # I
    .param p2, "wallpaperType"    # I

    .line 1738
    new-instance v0, Lcom/android/server/wallpaper/WallpaperData;

    invoke-direct {v0, p1, p2}, Lcom/android/server/wallpaper/WallpaperData;-><init>(II)V

    .line 1739
    .local v0, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    invoke-direct {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperBitmaps(Lcom/android/server/wallpaper/WallpaperData;)Z

    .line 1740
    return-void
.end method

.method private clearWallpaperBitmaps(Lcom/android/server/wallpaper/WallpaperData;)Z
    .registers 5
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 1743
    invoke-virtual {p1}, Lcom/android/server/wallpaper/WallpaperData;->sourceExists()Z

    move-result v0

    .line 1744
    .local v0, "sourceExists":Z
    invoke-virtual {p1}, Lcom/android/server/wallpaper/WallpaperData;->cropExists()Z

    move-result v1

    .line 1745
    .local v1, "cropExists":Z
    if-eqz v0, :cond_11

    invoke-virtual {p1}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 1746
    :cond_11
    if-eqz v1, :cond_1a

    invoke-virtual {p1}, Lcom/android/server/wallpaper/WallpaperData;->getCropFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 1747
    :cond_1a
    if-nez v0, :cond_1e

    if-eqz v1, :cond_1f

    :cond_1e
    goto :goto_21

    :cond_1f
    const/4 v2, 0x0

    goto :goto_22

    :goto_21
    const/4 v2, 0x1

    :goto_22
    return v2
.end method

.method private clearWallpaperComponentLocked(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 3
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 3527
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    .line 3528
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->detachWallpaperLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3529
    return-void
.end method

.method private clearWallpaperLocked(IIZLandroid/os/IRemoteCallback;)V
    .registers 24
    .param p1, "which"    # I
    .param p2, "userId"    # I
    .param p3, "fromForeground"    # Z
    .param p4, "reply"    # Landroid/os/IRemoteCallback;

    .line 1935
    move-object/from16 v9, p0

    move/from16 v10, p1

    move/from16 v11, p2

    move-object/from16 v12, p4

    iget-object v0, v9, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, v11}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_15

    .line 1936
    const/4 v0, 0x3

    invoke-direct {v9, v11, v1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->loadSettingsLocked(IZI)V

    .line 1938
    :cond_15
    iget-object v0, v9, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v13, v0

    check-cast v13, Lcom/android/server/wallpaper/WallpaperData;

    .line 1939
    .local v13, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v0, v9, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, v11}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v14, v0

    check-cast v14, Lcom/android/server/wallpaper/WallpaperData;

    .line 1940
    .local v14, "lockWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v0, 0x2

    if-ne v10, v0, :cond_2d

    if-nez v14, :cond_2d

    .line 1945
    return-void

    .line 1948
    :cond_2d
    const/4 v15, 0x0

    .line 1950
    .local v15, "e":Ljava/lang/RuntimeException;
    :try_start_2e
    iget v2, v9, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    if-eq v11, v2, :cond_3c

    invoke-direct/range {p0 .. p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->hasCrossUserPermission()Z

    move-result v2

    if-nez v2, :cond_3c

    return-void

    .line 1982
    :catch_39
    move-exception v0

    goto/16 :goto_b3

    .line 1956
    :cond_3c
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move-object v8, v2

    .line 1957
    .local v8, "toClear":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    and-int/lit8 v2, v10, 0x2

    if-lez v2, :cond_4b

    if-eqz v14, :cond_4b

    invoke-interface {v8, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1958
    :cond_4b
    and-int/lit8 v2, v10, 0x1

    if-lez v2, :cond_52

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1959
    :cond_52
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_56
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wallpaper/WallpaperData;

    .line 1960
    .local v3, "wallpaperToClear":Lcom/android/server/wallpaper/WallpaperData;
    invoke-direct {v9, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperBitmaps(Lcom/android/server/wallpaper/WallpaperData;)Z

    .line 1961
    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v4

    if-eqz v4, :cond_79

    .line 1962
    iget-object v4, v3, Lcom/android/server/wallpaper/WallpaperData;->mCropHints:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->clear()V

    .line 1963
    iget-object v4, v3, Lcom/android/server/wallpaper/WallpaperData;->cropHint:Landroid/graphics/Rect;

    invoke-virtual {v4, v1, v1, v1, v1}, Landroid/graphics/Rect;->set(IIII)V

    .line 1964
    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, v3, Lcom/android/server/wallpaper/WallpaperData;->mSampleSize:F

    .line 1966
    .end local v3    # "wallpaperToClear":Lcom/android/server/wallpaper/WallpaperData;
    :cond_79
    goto :goto_56

    .line 1969
    :cond_7a
    if-ne v10, v0, :cond_84

    .line 1970
    iget-object v2, v13, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    .line 1971
    .local v2, "component":Landroid/content/ComponentName;
    const/4 v3, 0x3

    move-object/from16 v16, v2

    move/from16 v17, v3

    .local v3, "finalWhich":I
    goto :goto_8b

    .line 1973
    .end local v2    # "component":Landroid/content/ComponentName;
    .end local v3    # "finalWhich":I
    :cond_84
    const/4 v2, 0x0

    .line 1974
    .restart local v2    # "component":Landroid/content/ComponentName;
    move/from16 v3, p1

    move-object/from16 v16, v2

    move/from16 v17, v3

    .line 1978
    .end local v2    # "component":Landroid/content/ComponentName;
    .local v16, "component":Landroid/content/ComponentName;
    .local v17, "finalWhich":I
    :goto_8b
    if-eq v10, v0, :cond_90

    const/4 v0, 0x1

    move v6, v0

    goto :goto_91

    :cond_90
    move v6, v1

    .line 1979
    .local v6, "force":Z
    :goto_91
    new-instance v0, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda14;

    move-object v1, v0

    move-object/from16 v2, p0

    move-object/from16 v3, v16

    move/from16 v4, v17

    move/from16 v5, p2

    move/from16 v7, p3

    move-object/from16 v18, v8

    .end local v8    # "toClear":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    .local v18, "toClear":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    move-object/from16 v8, p4

    invoke-direct/range {v1 .. v8}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda14;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Landroid/content/ComponentName;IIZZLandroid/os/IRemoteCallback;)V

    invoke-static {v0}, Landroid/app/IWallpaperManager$Stub;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0
    :try_end_af
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2e .. :try_end_af} :catch_39

    .line 1981
    .local v0, "success":Z
    if-eqz v0, :cond_b2

    return-void

    .line 1984
    .end local v0    # "success":Z
    .end local v6    # "force":Z
    .end local v16    # "component":Landroid/content/ComponentName;
    .end local v17    # "finalWhich":I
    .end local v18    # "toClear":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    :cond_b2
    goto :goto_b5

    .line 1982
    :goto_b3
    nop

    .line 1983
    .local v0, "e1":Ljava/lang/IllegalArgumentException;
    move-object v15, v0

    .line 1990
    .end local v0    # "e1":Ljava/lang/IllegalArgumentException;
    :goto_b5
    const-string v0, "Default wallpaper component not found!"

    const-string v1, "WallpaperManagerService"

    invoke-static {v1, v0, v15}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1991
    new-instance v0, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda15;

    invoke-direct {v0, v9, v13}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda15;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V

    invoke-static {v0}, Landroid/app/IWallpaperManager$Stub;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingRunnable;)V

    .line 1992
    if-eqz v12, :cond_d3

    .line 1994
    const/4 v0, 0x0

    :try_start_c7
    invoke-interface {v12, v0}, Landroid/os/IRemoteCallback;->sendResult(Landroid/os/Bundle;)V
    :try_end_ca
    .catch Landroid/os/RemoteException; {:try_start_c7 .. :try_end_ca} :catch_cb

    .line 1997
    goto :goto_d3

    .line 1995
    :catch_cb
    move-exception v0

    move-object v2, v0

    move-object v0, v2

    .line 1996
    .local v0, "e1":Landroid/os/RemoteException;
    const-string v2, "Failed to notify callback after wallpaper clear"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1999
    .end local v0    # "e1":Landroid/os/RemoteException;
    :cond_d3
    :goto_d3
    return-void
.end method

.method private detachWallpaperLocked(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 6
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 3467
    if-eqz p1, :cond_7f

    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v0, :cond_7f

    .line 3471
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v0, v0, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mReply:Landroid/os/IRemoteCallback;

    const-string v1, "WallpaperManagerService"

    const/4 v2, 0x0

    if-eqz v0, :cond_21

    .line 3473
    :try_start_f
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v0, v0, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mReply:Landroid/os/IRemoteCallback;

    invoke-interface {v0, v2}, Landroid/os/IRemoteCallback;->sendResult(Landroid/os/Bundle;)V
    :try_end_16
    .catch Landroid/os/RemoteException; {:try_start_f .. :try_end_16} :catch_17

    .line 3476
    goto :goto_1d

    .line 3474
    :catch_17
    move-exception v0

    .line 3475
    .local v0, "e":Landroid/os/RemoteException;
    const-string v3, "Error sending reply to wallpaper before disconnect"

    invoke-static {v1, v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3477
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1d
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iput-object v2, v0, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mReply:Landroid/os/IRemoteCallback;

    .line 3479
    :cond_21
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    new-instance v3, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda22;

    invoke-direct {v3, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda22;-><init>(Lcom/android/server/wallpaper/WallpaperData;)V

    invoke-virtual {v0, v3}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 3481
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iput-object v2, v0, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mService:Landroid/service/wallpaper/IWallpaperService;

    .line 3482
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-static {v0}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmDisplayConnector(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Landroid/util/SparseArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    .line 3484
    invoke-static {}, Lcom/android/server/FgThread;->getHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v3, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-static {v3}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmResetRunnable(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3485
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainThreadHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v3, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-static {v3}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmDisconnectRunnable(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3487
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainThreadHandler()Landroid/os/Handler;

    move-result-object v0

    iget-object v3, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-static {v3}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmTryToRebindRunnable(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Ljava/lang/Runnable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 3491
    :try_start_63
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    iget-object v3, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-virtual {v0, v3}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_6a
    .catch Ljava/lang/IllegalArgumentException; {:try_start_63 .. :try_end_6a} :catch_6b

    .line 3494
    goto :goto_71

    .line 3492
    :catch_6b
    move-exception v0

    .line 3493
    .local v0, "e":Ljava/lang/IllegalArgumentException;
    const-string v3, "Error unbinding wallpaper when detaching"

    invoke-static {v1, v3, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3495
    .end local v0    # "e":Ljava/lang/IllegalArgumentException;
    :goto_71
    iput-object v2, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 3496
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    if-ne p1, v0, :cond_79

    .line 3497
    iput-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    .line 3499
    :cond_79
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastLockWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    if-ne p1, v0, :cond_7f

    .line 3500
    iput-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastLockWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    .line 3503
    :cond_7f
    return-void
.end method

.method private dumpWallpaper(Lcom/android/server/wallpaper/WallpaperData;Ljava/io/PrintWriter;)V
    .registers 8
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p2, "pw"    # Ljava/io/PrintWriter;

    .line 3824
    if-nez p1, :cond_8

    .line 3825
    const-string v0, " (null entry)"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3826
    return-void

    .line 3828
    :cond_8
    const-string v0, " User "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 3829
    const-string v0, ": id="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 3830
    const-string v0, ": mWhich="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 3831
    const-string v0, ": mSystemWasBoth="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mSystemWasBoth:Z

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Z)V

    .line 3832
    const-string v0, ": mBindSource="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mBindSource:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3833
    const-string v0, " Display state:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3834
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    new-instance v1, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda19;

    invoke-direct {v1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda19;-><init>(Ljava/io/PrintWriter;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->forEachDisplayData(Ljava/util/function/Consumer;)V

    .line 3843
    const-string v0, "  mCropHint="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->cropHint:Landroid/graphics/Rect;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3844
    const-string v0, "  mName="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->name:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3845
    const-string v0, "  mAllowBackup="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p1, Lcom/android/server/wallpaper/WallpaperData;->allowBackup:Z

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 3846
    const-string v0, "  mWallpaperComponent="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3847
    const-string v0, "  mWallpaperDimAmount="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(F)V

    .line 3848
    const-string v0, "  isColorExtracted="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mIsColorExtractedFromDim:Z

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Z)V

    .line 3849
    const-string v0, "  mUidToDimAmount:"

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3850
    const/4 v0, 0x0

    .local v0, "j":I
    :goto_8f
    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperData;->mUidToDimAmount:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_b6

    .line 3851
    const-string v1, "    UID="

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperData;->mUidToDimAmount:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(I)V

    .line 3852
    const-string v1, " dimAmount="

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperData;->mUidToDimAmount:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3850
    add-int/lit8 v0, v0, 0x1

    goto :goto_8f

    :cond_b6
    nop

    .line 3854
    .end local v0    # "j":I
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v0, :cond_fd

    .line 3855
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 3856
    .local v0, "conn":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    const-string v1, "  Wallpaper connection "

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3857
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 3858
    const-string v1, ":"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3859
    iget-object v1, v0, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    if-eqz v1, :cond_dc

    .line 3860
    const-string v1, "    mInfo.component="

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3861
    iget-object v1, v0, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    invoke-virtual {v1}, Landroid/app/WallpaperInfo;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3863
    :cond_dc
    new-instance v1, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda20;

    invoke-direct {v1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda20;-><init>(Ljava/io/PrintWriter;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 3871
    const-string v1, "    mService="

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3872
    iget-object v1, v0, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mService:Landroid/service/wallpaper/IWallpaperService;

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3873
    const-string v1, "    mLastDiedTime="

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3874
    iget-wide v1, p1, Lcom/android/server/wallpaper/WallpaperData;->lastDiedTime:J

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-virtual {p2, v1, v2}, Ljava/io/PrintWriter;->println(J)V

    .line 3876
    .end local v0    # "conn":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    :cond_fd
    return-void
.end method

.method private static emptyCallbackList(Landroid/os/RemoteCallbackList;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T::",
            "Landroid/os/IInterface;",
            ">(",
            "Landroid/os/RemoteCallbackList<",
            "TT;>;)Z"
        }
    .end annotation

    .line 479
    .local p0, "list":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<TT;>;"
    if-eqz p0, :cond_8

    invoke-virtual {p0}, Landroid/os/RemoteCallbackList;->getRegisteredCallbackCount()I

    move-result v0

    if-nez v0, :cond_9

    :cond_8
    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :goto_b
    const/4 v0, 0x1

    :goto_c
    return v0
.end method

.method private enforcePackageBelongsToUid(Ljava/lang/String;I)V
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 3577
    invoke-direct {p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->packageBelongsToUid(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 3582
    return-void

    .line 3578
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid package or package does not belong to uid:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private errorCheck(I)V
    .registers 4
    .param p1, "userID"    # I

    .line 1726
    sget-object v0, Lcom/android/server/wallpaper/WallpaperManagerService;->sWallpaperType:Ljava/util/Map;

    new-instance v1, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda16;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;I)V

    invoke-interface {v0, v1}, Ljava/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    .line 1735
    return-void
.end method

.method private extractColors(Lcom/android/server/wallpaper/WallpaperData;)Z
    .registers 11
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 528
    invoke-static {}, Lcom/android/window/flags/Flags;->offloadColorExtraction()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    iget-object v2, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {v0, v2}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v1

    return v0

    .line 529
    :cond_11
    const/4 v0, 0x0

    .line 530
    .local v0, "cropFile":Ljava/lang/String;
    const/4 v2, 0x0

    .line 534
    .local v2, "defaultImageWallpaper":Z
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 535
    const/4 v4, 0x0

    :try_start_17
    iput-boolean v4, p1, Lcom/android/server/wallpaper/WallpaperData;->mIsColorExtractedFromDim:Z

    .line 536
    monitor-exit v3
    :try_end_1a
    .catchall {:try_start_17 .. :try_end_1a} :catchall_c8

    .line 538
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_42

    .line 539
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 540
    :try_start_25
    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v4, v4, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    if-eqz v4, :cond_2f

    monitor-exit v3

    return v1

    .line 541
    :catchall_2d
    move-exception v1

    goto :goto_40

    :cond_2f
    monitor-exit v3
    :try_end_30
    .catchall {:try_start_25 .. :try_end_30} :catchall_2d

    .line 542
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->extractDefaultImageWallpaperColors(Lcom/android/server/wallpaper/WallpaperData;)Landroid/app/WallpaperColors;

    move-result-object v4

    .line 543
    .local v4, "colors":Landroid/app/WallpaperColors;
    iget-object v5, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 544
    :try_start_37
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iput-object v4, v3, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    .line 545
    monitor-exit v5

    .line 546
    return v1

    .line 545
    :catchall_3d
    move-exception v1

    monitor-exit v5
    :try_end_3f
    .catchall {:try_start_37 .. :try_end_3f} :catchall_3d

    throw v1

    .line 541
    .end local v4    # "colors":Landroid/app/WallpaperColors;
    :goto_40
    :try_start_40
    monitor-exit v3
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_2d

    throw v1

    .line 549
    :cond_42
    iget-object v5, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 551
    :try_start_45
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    iget-object v6, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {v3, v6}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_53

    iget-object v3, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    if-nez v3, :cond_54

    :cond_53
    goto :goto_59

    :cond_54
    move v3, v4

    goto :goto_5a

    .line 560
    :catchall_56
    move-exception v1

    goto/16 :goto_c6

    .line 551
    :goto_59
    move v3, v1

    :goto_5a
    nop

    .line 553
    .local v3, "imageWallpaper":Z
    if-eqz v3, :cond_71

    invoke-virtual {p1}, Lcom/android/server/wallpaper/WallpaperData;->getCropFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_71

    .line 554
    invoke-virtual {p1}, Lcom/android/server/wallpaper/WallpaperData;->getCropFile()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    move-object v0, v6

    goto :goto_80

    .line 555
    :cond_71
    if-eqz v3, :cond_80

    invoke-virtual {p1}, Lcom/android/server/wallpaper/WallpaperData;->cropExists()Z

    move-result v6

    if-nez v6, :cond_80

    invoke-virtual {p1}, Lcom/android/server/wallpaper/WallpaperData;->sourceExists()Z

    move-result v6

    if-nez v6, :cond_80

    .line 556
    const/4 v2, 0x1

    .line 558
    :cond_80
    :goto_80
    iget v6, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    .line 559
    .local v6, "wallpaperId":I
    iget v7, p1, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    move v3, v7

    .line 560
    .local v3, "dimAmount":F
    monitor-exit v5
    :try_end_86
    .catchall {:try_start_45 .. :try_end_86} :catchall_56

    .line 562
    const/4 v5, 0x0

    .line 563
    .local v5, "colors":Landroid/app/WallpaperColors;
    if-eqz v0, :cond_98

    .line 564
    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 565
    .local v7, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v7, :cond_96

    .line 566
    invoke-static {v7, v3}, Landroid/app/WallpaperColors;->fromBitmap(Landroid/graphics/Bitmap;F)Landroid/app/WallpaperColors;

    move-result-object v5

    .line 567
    invoke-virtual {v7}, Landroid/graphics/Bitmap;->recycle()V

    .line 569
    .end local v7    # "bitmap":Landroid/graphics/Bitmap;
    :cond_96
    move-object v7, v5

    goto :goto_9f

    :cond_98
    if-eqz v2, :cond_96

    .line 571
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->extractDefaultImageWallpaperColors(Lcom/android/server/wallpaper/WallpaperData;)Landroid/app/WallpaperColors;

    move-result-object v5

    move-object v7, v5

    .line 574
    .end local v5    # "colors":Landroid/app/WallpaperColors;
    .local v7, "colors":Landroid/app/WallpaperColors;
    :goto_9f
    if-nez v7, :cond_a9

    .line 575
    const-string v4, "WallpaperManagerService"

    const-string v5, "Cannot extract colors because wallpaper could not be read."

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 576
    return v1

    .line 579
    :cond_a9
    iget-object v8, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v8

    .line 580
    :try_start_ac
    iget v5, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    if-ne v5, v6, :cond_bb

    .line 581
    iput-object v7, p1, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    .line 584
    iget v4, p1, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    invoke-virtual {p0, v4}, Lcom/android/server/wallpaper/WallpaperManagerService;->saveSettingsLocked(I)V

    .line 585
    monitor-exit v8

    return v1

    .line 590
    :catchall_b9
    move-exception v1

    goto :goto_c4

    .line 587
    :cond_bb
    const-string v1, "WallpaperManagerService"

    const-string v5, "Not setting primary colors since wallpaper changed"

    invoke-static {v1, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 588
    monitor-exit v8

    return v4

    .line 590
    :goto_c4
    monitor-exit v8
    :try_end_c5
    .catchall {:try_start_ac .. :try_end_c5} :catchall_b9

    throw v1

    .line 560
    .end local v3    # "dimAmount":F
    .end local v6    # "wallpaperId":I
    .end local v7    # "colors":Landroid/app/WallpaperColors;
    :goto_c6
    :try_start_c6
    monitor-exit v5
    :try_end_c7
    .catchall {:try_start_c6 .. :try_end_c7} :catchall_56

    throw v1

    .line 536
    :catchall_c8
    move-exception v1

    :try_start_c9
    monitor-exit v3
    :try_end_ca
    .catchall {:try_start_c9 .. :try_end_ca} :catchall_c8

    throw v1
.end method

.method private extractDefaultImageWallpaperColors(Lcom/android/server/wallpaper/WallpaperData;)Landroid/app/WallpaperColors;
    .registers 8
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 597
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 598
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCacheDefaultImageWallpaperColors:Landroid/app/WallpaperColors;

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCacheDefaultImageWallpaperColors:Landroid/app/WallpaperColors;

    monitor-exit v0

    return-object v1

    .line 600
    :catchall_b
    move-exception v1

    goto/16 :goto_7c

    .line 599
    :cond_e
    iget v1, p1, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    .line 600
    .local v1, "dimAmount":F
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_3 .. :try_end_11} :catchall_b

    .line 602
    const/4 v0, 0x0

    .line 603
    .local v0, "colors":Landroid/app/WallpaperColors;
    :try_start_12
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/app/WallpaperManager;->openDefaultWallpaper(Landroid/content/Context;I)Ljava/io/InputStream;

    move-result-object v2
    :try_end_19
    .catch Ljava/lang/OutOfMemoryError; {:try_start_12 .. :try_end_19} :catch_2c
    .catch Ljava/io/IOException; {:try_start_12 .. :try_end_19} :catch_2a

    .line 604
    .local v2, "is":Ljava/io/InputStream;
    const/4 v3, 0x0

    if-nez v2, :cond_31

    .line 605
    :try_start_1c
    const-string v4, "WallpaperManagerService"

    const-string v5, "Can\'t open default wallpaper stream"

    invoke-static {v4, v5}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_23
    .catchall {:try_start_1c .. :try_end_23} :catchall_2f

    .line 606
    nop

    .line 615
    if-eqz v2, :cond_2e

    :try_start_26
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_29
    .catch Ljava/lang/OutOfMemoryError; {:try_start_26 .. :try_end_29} :catch_2c
    .catch Ljava/io/IOException; {:try_start_26 .. :try_end_29} :catch_2a

    goto :goto_2e

    .line 617
    .end local v2    # "is":Ljava/io/InputStream;
    :catch_2a
    move-exception v2

    goto :goto_55

    .line 615
    :catch_2c
    move-exception v2

    goto :goto_5f

    .line 606
    .restart local v2    # "is":Ljava/io/InputStream;
    :cond_2e
    :goto_2e
    return-object v3

    .line 603
    :catchall_2f
    move-exception v3

    goto :goto_49

    .line 609
    :cond_31
    :try_start_31
    new-instance v4, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v4}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 610
    .local v4, "options":Landroid/graphics/BitmapFactory$Options;
    invoke-static {v2, v3, v4}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 611
    .local v3, "bitmap":Landroid/graphics/Bitmap;
    if-eqz v3, :cond_44

    .line 612
    invoke-static {v3, v1}, Landroid/app/WallpaperColors;->fromBitmap(Landroid/graphics/Bitmap;F)Landroid/app/WallpaperColors;

    move-result-object v5

    move-object v0, v5

    .line 613
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_44
    .catchall {:try_start_31 .. :try_end_44} :catchall_2f

    .line 615
    .end local v3    # "bitmap":Landroid/graphics/Bitmap;
    .end local v4    # "options":Landroid/graphics/BitmapFactory$Options;
    :cond_44
    :try_start_44
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_47
    .catch Ljava/lang/OutOfMemoryError; {:try_start_44 .. :try_end_47} :catch_2c
    .catch Ljava/io/IOException; {:try_start_44 .. :try_end_47} :catch_2a

    .line 619
    .end local v2    # "is":Ljava/io/InputStream;
    :goto_47
    move-object v2, v0

    goto :goto_68

    .line 603
    .restart local v2    # "is":Ljava/io/InputStream;
    :goto_49
    if-eqz v2, :cond_53

    :try_start_4b
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_4e
    .catchall {:try_start_4b .. :try_end_4e} :catchall_4f

    goto :goto_53

    :catchall_4f
    move-exception v4

    :try_start_50
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_53
    :goto_53
    nop

    .end local v0    # "colors":Landroid/app/WallpaperColors;
    .end local v1    # "dimAmount":F
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    throw v3
    :try_end_55
    .catch Ljava/lang/OutOfMemoryError; {:try_start_50 .. :try_end_55} :catch_2c
    .catch Ljava/io/IOException; {:try_start_50 .. :try_end_55} :catch_2a

    .line 617
    .end local v2    # "is":Ljava/io/InputStream;
    .restart local v0    # "colors":Landroid/app/WallpaperColors;
    .restart local v1    # "dimAmount":F
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :goto_55
    nop

    .line 618
    .local v2, "e":Ljava/io/IOException;
    const-string v3, "WallpaperManagerService"

    const-string v4, "Can\'t close default wallpaper stream"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v2, v0

    goto :goto_68

    .line 615
    .end local v2    # "e":Ljava/io/IOException;
    :goto_5f
    nop

    .line 616
    .local v2, "e":Ljava/lang/OutOfMemoryError;
    const-string v3, "WallpaperManagerService"

    const-string v4, "Can\'t decode default wallpaper stream"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .end local v2    # "e":Ljava/lang/OutOfMemoryError;
    goto :goto_47

    .line 621
    .end local v0    # "colors":Landroid/app/WallpaperColors;
    .local v2, "colors":Landroid/app/WallpaperColors;
    :goto_68
    if-nez v2, :cond_72

    .line 622
    const-string v0, "WallpaperManagerService"

    const-string v3, "Extract default image wallpaper colors failed"

    invoke-static {v0, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_78

    .line 624
    :cond_72
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 625
    :try_start_75
    iput-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCacheDefaultImageWallpaperColors:Landroid/app/WallpaperColors;

    .line 626
    monitor-exit v3

    .line 629
    :goto_78
    return-object v2

    .line 626
    :catchall_79
    move-exception v0

    monitor-exit v3
    :try_end_7b
    .catchall {:try_start_75 .. :try_end_7b} :catchall_79

    throw v0

    .line 600
    .end local v1    # "dimAmount":F
    .end local v2    # "colors":Landroid/app/WallpaperColors;
    :goto_7c
    :try_start_7c
    monitor-exit v0
    :try_end_7d
    .catchall {:try_start_7c .. :try_end_7d} :catchall_b

    throw v1
.end method

.method private findWallpaperAtDisplay(II)Lcom/android/server/wallpaper/WallpaperData;
    .registers 4
    .param p1, "userId"    # I
    .param p2, "displayId"    # I

    .line 2882
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v0, v0, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v0, :cond_17

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v0, v0, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 2883
    invoke-virtual {v0, p2}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->containsDisplay(I)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 2884
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    return-object v0

    .line 2886
    :cond_17
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    return-object v0
.end method

.method private getActiveWallpapers()[Lcom/android/server/wallpaper/WallpaperData;
    .registers 8

    .line 2603
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    iget v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    .line 2604
    .local v0, "systemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    iget v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    .line 2605
    .local v1, "lockWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1e

    iget-object v4, v0, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v4, :cond_1e

    move v4, v2

    goto :goto_1f

    :cond_1e
    move v4, v3

    .line 2606
    .local v4, "systemValid":Z
    :goto_1f
    if-eqz v1, :cond_27

    iget-object v5, v1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v5, :cond_27

    move v5, v2

    goto :goto_28

    :cond_27
    move v5, v3

    .line 2607
    .local v5, "lockValid":Z
    :goto_28
    if-eqz v4, :cond_34

    if-eqz v5, :cond_34

    const/4 v6, 0x2

    new-array v6, v6, [Lcom/android/server/wallpaper/WallpaperData;

    aput-object v0, v6, v3

    aput-object v1, v6, v2

    goto :goto_44

    .line 2608
    :cond_34
    if-eqz v4, :cond_3b

    new-array v6, v2, [Lcom/android/server/wallpaper/WallpaperData;

    aput-object v0, v6, v3

    goto :goto_44

    .line 2609
    :cond_3b
    if-eqz v5, :cond_42

    new-array v6, v2, [Lcom/android/server/wallpaper/WallpaperData;

    aput-object v1, v6, v3

    goto :goto_44

    .line 2610
    :cond_42
    new-array v6, v3, [Lcom/android/server/wallpaper/WallpaperData;

    .line 2607
    :goto_44
    return-object v6
.end method

.method private getCropMap([ILjava/util/List;)Landroid/util/SparseArray;
    .registers 11
    .param p1, "screenOrientations"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([I",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)",
            "Landroid/util/SparseArray<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 2987
    .local p2, "crops":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_6

    move v2, v1

    goto :goto_7

    :cond_6
    move v2, v0

    :goto_7
    if-nez p1, :cond_a

    move v0, v1

    :cond_a
    xor-int/2addr v0, v2

    nop

    if-nez v0, :cond_77

    if-eqz p2, :cond_17

    .line 2988
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    array-length v2, p1

    if-ne v0, v2, :cond_77

    .line 2992
    :cond_17
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 2993
    .local v0, "cropMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    if-eqz p2, :cond_76

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_76

    .line 2994
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_25
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_76

    .line 2995
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/Rect;

    .line 2996
    .local v3, "crop":Landroid/graphics/Rect;
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result v4

    .local v4, "width":I
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result v5

    .line 2997
    .local v5, "height":I
    if-ltz v4, :cond_5f

    if-ltz v5, :cond_5f

    iget v6, v3, Landroid/graphics/Rect;->left:I

    if-ltz v6, :cond_5f

    iget v6, v3, Landroid/graphics/Rect;->top:I

    if-ltz v6, :cond_5f

    .line 3000
    aget v6, p1, v2

    .line 3001
    .local v6, "orientation":I
    const/4 v7, -0x1

    if-ne v6, v7, :cond_50

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v7

    if-gt v7, v1, :cond_51

    :cond_50
    goto :goto_59

    .line 3002
    :cond_51
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v7, "Invalid crops supplied: the UNKNOWNscreen orientation should only be used in a singleton map"

    invoke-direct {v1, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3005
    :goto_59
    invoke-virtual {v0, v6, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2994
    .end local v3    # "crop":Landroid/graphics/Rect;
    .end local v4    # "width":I
    .end local v5    # "height":I
    .end local v6    # "orientation":I
    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 2998
    .restart local v3    # "crop":Landroid/graphics/Rect;
    .restart local v4    # "width":I
    .restart local v5    # "height":I
    :cond_5f
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Invalid crop rect supplied: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 3008
    .end local v2    # "i":I
    .end local v3    # "crop":Landroid/graphics/Rect;
    .end local v4    # "width":I
    .end local v5    # "height":I
    :cond_76
    return-object v0

    .line 2989
    .end local v0    # "cropMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    :cond_77
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Illegal crops/orientations lists: must both be null, or both the same size"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private getEngine(III)Landroid/service/wallpaper/IWallpaperEngine;
    .registers 12
    .param p1, "which"    # I
    .param p2, "userId"    # I
    .param p3, "displayId"    # I

    .line 2625
    invoke-direct {p0, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService;->findWallpaperAtDisplay(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v0

    .line 2626
    .local v0, "wallpaperData":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    .line 2627
    :cond_8
    iget-object v2, v0, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 2628
    .local v2, "connection":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    if-nez v2, :cond_d

    return-object v1

    .line 2629
    :cond_d
    const/4 v1, 0x0

    .line 2630
    .local v1, "engine":Landroid/service/wallpaper/IWallpaperEngine;
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 2631
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_12
    :try_start_12
    invoke-static {v2}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmDisplayConnector(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Landroid/util/SparseArray;

    move-result-object v5

    invoke-virtual {v5}, Landroid/util/SparseArray;->size()I

    move-result v5

    if-ge v4, v5, :cond_4b

    .line 2632
    invoke-static {v2}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmDisplayConnector(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Landroid/util/SparseArray;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    iget v5, v5, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mDisplayId:I

    .line 2633
    .local v5, "id":I
    invoke-static {v2}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmDisplayConnector(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Landroid/util/SparseArray;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    iget v6, v6, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mDisplayId:I

    .line 2634
    .local v6, "currentWhich":I
    if-eq v5, p3, :cond_3b

    if-eq v6, p1, :cond_3b

    .line 2631
    .end local v5    # "id":I
    .end local v6    # "currentWhich":I
    add-int/lit8 v4, v4, 0x1

    goto :goto_12

    .line 2635
    .restart local v5    # "id":I
    .restart local v6    # "currentWhich":I
    :cond_3b
    invoke-static {v2}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmDisplayConnector(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Landroid/util/SparseArray;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    iget-object v7, v7, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    move-object v1, v7

    .line 2636
    goto :goto_4b

    .line 2638
    .end local v4    # "i":I
    .end local v5    # "id":I
    .end local v6    # "currentWhich":I
    :catchall_49
    move-exception v4

    goto :goto_4d

    :cond_4b
    :goto_4b
    monitor-exit v3

    .line 2639
    return-object v1

    .line 2638
    :goto_4d
    monitor-exit v3
    :try_end_4e
    .catchall {:try_start_12 .. :try_end_4e} :catchall_49

    throw v4
.end method

.method private getHandlerForBindingWallpaperLocked()Landroid/os/Handler;
    .registers 5

    .line 3421
    invoke-static {}, Landroid/multiuser/Flags;->bindWallpaperServiceOnItsOwnThreadDuringAUserSwitch()Z

    move-result v0

    if-nez v0, :cond_d

    .line 3422
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainThreadHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0

    .line 3424
    :cond_d
    iget-boolean v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mInitialUserSwitch:Z

    if-eqz v0, :cond_18

    .line 3425
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getMainThreadHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0

    .line 3427
    :cond_18
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mHandlerThread:Lcom/android/server/ServiceThread;

    if-nez v0, :cond_2c

    .line 3428
    new-instance v0, Lcom/android/server/ServiceThread;

    const/4 v1, -0x2

    const/4 v2, 0x1

    const-string v3, "WallpaperManagerService"

    invoke-direct {v0, v3, v1, v2}, Lcom/android/server/ServiceThread;-><init>(Ljava/lang/String;IZ)V

    iput-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mHandlerThread:Lcom/android/server/ServiceThread;

    .line 3429
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mHandlerThread:Lcom/android/server/ServiceThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 3431
    :cond_2c
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mHandlerThread:Lcom/android/server/ServiceThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getThreadHandler()Landroid/os/Handler;

    move-result-object v0

    return-object v0
.end method

.method private getHighestDimAmountFromMap(Landroid/util/SparseArray;)F
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;)F"
        }
    .end annotation

    .line 2812
    .local p1, "uidToDimAmountMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Float;>;"
    const/4 v0, 0x0

    .line 2813
    .local v0, "maxDimAmount":F
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_2
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_19

    .line 2814
    invoke-virtual {p1, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 2813
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_19
    nop

    .line 2816
    .end local v1    # "i":I
    return v0
.end method

.method private getWallpaperCallbacks(II)Landroid/os/RemoteCallbackList;
    .registers 6
    .param p1, "userId"    # I
    .param p2, "displayId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Landroid/os/RemoteCallbackList<",
            "Landroid/app/IWallpaperManagerCallback;",
            ">;"
        }
    .end annotation

    .line 433
    const/4 v0, 0x0

    .line 434
    .local v0, "listeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mColorsChangedListeners:Landroid/util/SparseArray;

    .line 435
    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseArray;

    .line 436
    .local v1, "displayListeners":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;>;"
    if-eqz v1, :cond_12

    .line 437
    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    move-object v0, v2

    check-cast v0, Landroid/os/RemoteCallbackList;

    .line 439
    :cond_12
    return-object v0
.end method

.method private getWallpapers()[Lcom/android/server/wallpaper/WallpaperData;
    .registers 8

    .line 2614
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    iget v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    .line 2615
    .local v0, "systemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    iget v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    .line 2616
    .local v1, "lockWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1a

    move v4, v2

    goto :goto_1b

    :cond_1a
    move v4, v3

    .line 2617
    .local v4, "systemValid":Z
    :goto_1b
    if-eqz v1, :cond_1f

    move v5, v2

    goto :goto_20

    :cond_1f
    move v5, v3

    .line 2618
    .local v5, "lockValid":Z
    :goto_20
    if-eqz v4, :cond_2c

    if-eqz v5, :cond_2c

    const/4 v6, 0x2

    new-array v6, v6, [Lcom/android/server/wallpaper/WallpaperData;

    aput-object v0, v6, v3

    aput-object v1, v6, v2

    goto :goto_3c

    .line 2619
    :cond_2c
    if-eqz v4, :cond_33

    new-array v6, v2, [Lcom/android/server/wallpaper/WallpaperData;

    aput-object v0, v6, v3

    goto :goto_3c

    .line 2620
    :cond_33
    if-eqz v5, :cond_3a

    new-array v6, v2, [Lcom/android/server/wallpaper/WallpaperData;

    aput-object v1, v6, v3

    goto :goto_3c

    .line 2621
    :cond_3a
    new-array v6, v3, [Lcom/android/server/wallpaper/WallpaperData;

    .line 2618
    :goto_3c
    return-object v6
.end method

.method private hasCrossUserPermission()Z
    .registers 3

    .line 2002
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    .line 2003
    const-string v1, "android.permission.INTERACT_ACROSS_USERS_FULL"

    invoke-virtual {v0, v1}, Landroid/content/Context;->checkCallingPermission(Ljava/lang/String;)I

    move-result v0

    .line 2004
    .local v0, "interactPermission":I
    if-nez v0, :cond_c

    const/4 v1, 0x1

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    return v1
.end method

.method private hasPermission(Ljava/lang/String;)Z
    .registers 3
    .param p1, "permission"    # Ljava/lang/String;

    .line 2331
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    return v0
.end method

.method private initializeFallbackWallpaper()V
    .registers 10

    .line 3743
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    if-nez v0, :cond_2b

    .line 3745
    const/4 v0, 0x0

    .line 3746
    .local v0, "systemUserId":I
    new-instance v1, Lcom/android/server/wallpaper/WallpaperData;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v1, v3, v2}, Lcom/android/server/wallpaper/WallpaperData;-><init>(II)V

    iput-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    .line 3747
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iput-boolean v3, v1, Lcom/android/server/wallpaper/WallpaperData;->allowBackup:Z

    .line 3748
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-static {}, Lcom/android/server/wallpaper/WallpaperUtils;->makeWallpaperIdLocked()I

    move-result v2

    iput v2, v1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    .line 3749
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    sget-object v2, Lcom/android/server/wallpaper/WallpaperData$BindSource;->INITIALIZE_FALLBACK:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    iput-object v2, v1, Lcom/android/server/wallpaper/WallpaperData;->mBindSource:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    .line 3750
    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mDefaultWallpaperComponent:Landroid/content/ComponentName;

    iget-object v7, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    const/4 v8, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v3, p0

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wallpaper/WallpaperManagerService;->bindWallpaperComponentLocked(Landroid/content/ComponentName;ZZLcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)Z

    .line 3753
    .end local v0    # "systemUserId":I
    :cond_2b
    return-void
.end method

.method private isDefaultComponent(Landroid/content/ComponentName;)Z
    .registers 3
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 3240
    if-eqz p1, :cond_a

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mDefaultWallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {p1, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    goto :goto_d

    :cond_b
    const/4 v0, 0x0

    goto :goto_e

    :goto_d
    const/4 v0, 0x1

    :goto_e
    return v0
.end method

.method private isFromForegroundApp(Ljava/lang/String;)Z
    .registers 3
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 3585
    new-instance v0, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda17;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Ljava/lang/String;)V

    invoke-static {v0}, Landroid/os/Binder;->withCleanCallingIdentity(Lcom/android/internal/util/FunctionalUtils$ThrowingSupplier;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method private static synthetic lambda$attachServiceLocked$17(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 3
    .param p0, "conn"    # Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p2, "connector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 3534
    invoke-virtual {p2, p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->connectLocked(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method private synthetic lambda$clearWallpaperLocked$7(Landroid/content/ComponentName;IIZZLandroid/os/IRemoteCallback;)Ljava/lang/Boolean;
    .registers 8
    .param p1, "component"    # Landroid/content/ComponentName;
    .param p2, "finalWhich"    # I
    .param p3, "userId"    # I
    .param p4, "force"    # Z
    .param p5, "fromForeground"    # Z
    .param p6, "reply"    # Landroid/os/IRemoteCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1979
    invoke-direct/range {p0 .. p6}, Lcom/android/server/wallpaper/WallpaperManagerService;->setWallpaperComponentInternal(Landroid/content/ComponentName;IIZZLandroid/os/IRemoteCallback;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private synthetic lambda$clearWallpaperLocked$8(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 2
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1991
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperComponentLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    return-void
.end method

.method private static synthetic lambda$detachWallpaperLocked$15(Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 3
    .param p0, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p1, "connector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 3480
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-virtual {p1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->disconnectLocked(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)V

    return-void
.end method

.method private static synthetic lambda$dumpWallpaper$19(Ljava/io/PrintWriter;Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;)V
    .registers 3
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "wpSize"    # Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;

    .line 3835
    const-string v0, "  displayId="

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3836
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mDisplayId:I

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 3837
    const-string v0, "  mWidth="

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3838
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mWidth:I

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(I)V

    .line 3839
    const-string v0, "  mHeight="

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3840
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mHeight:I

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 3841
    const-string v0, "  mPadding="

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mPadding:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3842
    return-void
.end method

.method private static synthetic lambda$dumpWallpaper$20(Ljava/io/PrintWriter;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 3
    .param p0, "pw"    # Ljava/io/PrintWriter;
    .param p1, "connector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 3864
    const-string v0, "     mDisplayId="

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3865
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mDisplayId:I

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(I)V

    .line 3866
    const-string v0, "     mToken="

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3867
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mToken:Landroid/os/Binder;

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3868
    const-string v0, "     mEngine="

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 3869
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    invoke-virtual {p0, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3870
    return-void
.end method

.method private synthetic lambda$errorCheck$4(ILjava/lang/Integer;Ljava/lang/String;)V
    .registers 7
    .param p1, "userID"    # I
    .param p2, "type"    # Ljava/lang/Integer;
    .param p3, "filename"    # Ljava/lang/String;

    .line 1727
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lcom/android/server/wallpaper/WallpaperUtils;->getWallpaperDir(I)Ljava/io/File;

    move-result-object v1

    invoke-direct {v0, v1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1728
    .local v0, "record":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_3c

    .line 1729
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", wallpaper type = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", wallpaper fail detect!! reset to default wallpaper"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "WallpaperManagerService"

    invoke-static {v2, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1731
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-direct {p0, p1, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperBitmaps(II)V

    .line 1732
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 1734
    :cond_3c
    return-void
.end method

.method private synthetic lambda$isFromForegroundApp$18(Ljava/lang/String;)Ljava/lang/Boolean;
    .registers 4
    .param p1, "callingPackage"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3586
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mActivityManager:Landroid/app/ActivityManager;

    invoke-virtual {v0, p1}, Landroid/app/ActivityManager;->getPackageImportance(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x64

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method private static synthetic lambda$notifyGoingToSleep$11(IILandroid/os/Bundle;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 11
    .param p0, "x"    # I
    .param p1, "y"    # I
    .param p2, "extras"    # Landroid/os/Bundle;
    .param p3, "displayConnector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 2525
    iget-object v0, p3, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-eqz v0, :cond_18

    .line 2527
    :try_start_4
    iget-object v1, p3, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    const-string v2, "android.wallpaper.goingtosleep"

    const/4 v5, -0x1

    move v3, p0

    move v4, p1

    move-object v6, p2

    invoke-interface/range {v1 .. v6}, Landroid/service/wallpaper/IWallpaperEngine;->dispatchWallpaperCommand(Ljava/lang/String;IIILandroid/os/Bundle;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_f} :catch_10

    .line 2532
    goto :goto_18

    .line 2530
    :catch_10
    move-exception v0

    .line 2531
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "WallpaperManagerService"

    const-string v2, "Failed to dispatch COMMAND_GOING_TO_SLEEP"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2534
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_18
    :goto_18
    return-void
.end method

.method private static synthetic lambda$notifyKeyguardGoingAway$12(Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 8
    .param p0, "displayConnector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 2588
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-eqz v0, :cond_1c

    .line 2590
    :try_start_4
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    const-string v2, "android.wallpaper.keyguardgoingaway"

    new-instance v6, Landroid/os/Bundle;

    invoke-direct {v6}, Landroid/os/Bundle;-><init>()V

    const/4 v3, -0x1

    const/4 v4, -0x1

    const/4 v5, -0x1

    invoke-interface/range {v1 .. v6}, Landroid/service/wallpaper/IWallpaperEngine;->dispatchWallpaperCommand(Ljava/lang/String;IIILandroid/os/Bundle;)V
    :try_end_13
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_13} :catch_14

    .line 2595
    goto :goto_1c

    .line 2593
    :catch_14
    move-exception v0

    .line 2594
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "WallpaperManagerService"

    const-string v2, "Failed to notify that the keyguard is going away"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2597
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_1c
    :goto_1c
    return-void
.end method

.method private static synthetic lambda$notifyWakingUp$10(IILandroid/os/Bundle;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 11
    .param p0, "x"    # I
    .param p1, "y"    # I
    .param p2, "extras"    # Landroid/os/Bundle;
    .param p3, "displayConnector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 2504
    iget-object v0, p3, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-eqz v0, :cond_18

    .line 2506
    :try_start_4
    iget-object v1, p3, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    const-string v2, "android.wallpaper.wakingup"

    const/4 v5, -0x1

    move v3, p0

    move v4, p1

    move-object v6, p2

    invoke-interface/range {v1 .. v6}, Landroid/service/wallpaper/IWallpaperEngine;->dispatchWallpaperCommand(Ljava/lang/String;IIILandroid/os/Bundle;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_f} :catch_10

    .line 2510
    goto :goto_18

    .line 2508
    :catch_10
    move-exception v0

    .line 2509
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "WallpaperManagerService"

    const-string v2, "Failed to dispatch COMMAND_WAKING_UP"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2512
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_18
    :goto_18
    return-void
.end method

.method private synthetic lambda$notifyWallpaperColorsChanged$0(Lcom/android/server/wallpaper/WallpaperData;ILcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 5
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p2, "which"    # I
    .param p3, "connector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 427
    iget v0, p3, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mDisplayId:I

    invoke-direct {p0, p1, v0, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChangedOnDisplay(Lcom/android/server/wallpaper/WallpaperData;II)V

    return-void
.end method

.method private static synthetic lambda$onUnlockUser$5(I)V
    .registers 5
    .param p0, "userId"    # I

    .line 1777
    new-instance v0, Lcom/android/server/utils/TimingsTraceAndSlog;

    const-string v1, "WallpaperManagerService"

    invoke-direct {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>(Ljava/lang/String;)V

    .line 1778
    .local v0, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wallpaper_selinux_restorecon-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1780
    :try_start_1b
    invoke-static {p0}, Lcom/android/server/wallpaper/WallpaperUtils;->getWallpaperFiles(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 1781
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_3b

    .line 1782
    invoke-static {v2}, Landroid/os/SELinux;->restorecon(Ljava/io/File;)Z
    :try_end_38
    .catchall {:try_start_1b .. :try_end_38} :catchall_39

    goto :goto_3b

    .line 1786
    .end local v2    # "file":Ljava/io/File;
    :catchall_39
    move-exception v1

    goto :goto_41

    .line 1784
    :cond_3b
    :goto_3b
    goto :goto_23

    .line 1786
    :cond_3c
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 1787
    nop

    .line 1788
    return-void

    .line 1786
    :goto_41
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 1787
    throw v1
.end method

.method private static synthetic lambda$pauseOrResumeRenderingImmediately$9(ZLcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 5
    .param p0, "pause"    # Z
    .param p1, "displayConnector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 2482
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-eqz v0, :cond_17

    .line 2484
    :try_start_4
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-nez p0, :cond_a

    const/4 v1, 0x1

    goto :goto_b

    :cond_a
    const/4 v1, 0x0

    :goto_b
    invoke-interface {v0, v1}, Landroid/service/wallpaper/IWallpaperEngine;->setVisibility(Z)V
    :try_end_e
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_e} :catch_f

    .line 2487
    goto :goto_17

    .line 2485
    :catch_f
    move-exception v0

    .line 2486
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "WallpaperManagerService"

    const-string v2, "Failed to set visibility"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2489
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_17
    :goto_17
    return-void
.end method

.method private static synthetic lambda$setWallpaperComponentInternal$14(Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 8
    .param p0, "displayConnector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 3175
    :try_start_0
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-eqz v0, :cond_12

    .line 3176
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    const-string v2, "android.wallpaper.reapply"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-interface/range {v1 .. v6}, Landroid/service/wallpaper/IWallpaperEngine;->dispatchWallpaperCommand(Ljava/lang/String;IIILandroid/os/Bundle;)V
    :try_end_f
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_f} :catch_10

    goto :goto_12

    .line 3179
    :catch_10
    move-exception v0

    goto :goto_13

    .line 3181
    :cond_12
    :goto_12
    goto :goto_1b

    .line 3179
    :goto_13
    nop

    .line 3180
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "WallpaperManagerService"

    const-string v2, "Error sending apply message to wallpaper"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3182
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1b
    return-void
.end method

.method private static synthetic lambda$setWallpaperDimAmountForUid$13(FLcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 5
    .param p0, "maxDimAmount"    # F
    .param p1, "connector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 2759
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-eqz v0, :cond_12

    .line 2761
    :try_start_4
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    invoke-interface {v0, p0}, Landroid/service/wallpaper/IWallpaperEngine;->applyDimming(F)V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_a

    .line 2765
    goto :goto_12

    .line 2762
    :catch_a
    move-exception v0

    .line 2763
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "WallpaperManagerService"

    const-string v2, "Can\'t apply dimming on wallpaper display connector"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2767
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_12
    :goto_12
    return-void
.end method

.method private synthetic lambda$switchUser$6(Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 4
    .param p1, "systemWallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p2, "lockWallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 1848
    invoke-static {}, Lcom/android/window/flags/Flags;->offloadColorExtraction()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 1849
    :cond_7
    invoke-virtual {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChanged(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 1850
    if-eq p2, p1, :cond_f

    invoke-virtual {p0, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChanged(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 1851
    :cond_f
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-virtual {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChanged(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 1852
    return-void
.end method

.method private synthetic lambda$updateEngineFlags$16(Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 6
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p2, "connector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 3515
    :try_start_0
    iget-object v0, p2, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-eqz v0, :cond_1e

    .line 3516
    iget-object v0, p2, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    iget v1, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    invoke-interface {v0, v1}, Landroid/service/wallpaper/IWallpaperEngine;->setWallpaperFlags(I)V

    .line 3517
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    iget-object v1, p2, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mToken:Landroid/os/Binder;

    iget v2, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    and-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_17

    const/4 v2, 0x1

    goto :goto_18

    :cond_17
    const/4 v2, 0x0

    :goto_18
    invoke-virtual {v0, v1, v2}, Lcom/android/server/wm/WindowManagerInternal;->setWallpaperShowWhenLocked(Landroid/os/IBinder;Z)V
    :try_end_1b
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_1b} :catch_1c

    goto :goto_1e

    .line 3520
    :catch_1c
    move-exception v0

    goto :goto_1f

    .line 3522
    :cond_1e
    :goto_1e
    goto :goto_27

    .line 3520
    :goto_1f
    nop

    .line 3521
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "WallpaperManagerService"

    const-string v2, "Failed to update wallpaper engine flags"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3523
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_27
    return-void
.end method

.method private static synthetic lambda$updateFallbackConnection$1(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 3
    .param p0, "fallbackConnection"    # Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    .param p1, "connector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 761
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-eqz v0, :cond_7

    .line 762
    invoke-virtual {p1, p0}, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->disconnectLocked(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)V

    .line 764
    :cond_7
    return-void
.end method

.method private synthetic lambda$updateFallbackConnection$2(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Landroid/view/Display;)Z
    .registers 5
    .param p1, "fallbackConnection"    # Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    .param p2, "display"    # Landroid/view/Display;

    .line 769
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    iget v1, p1, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mClientUid:I

    invoke-virtual {v0, p2, v1}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->isUsableDisplay(Landroid/view/Display;I)Z

    move-result v0

    if-eqz v0, :cond_1c

    .line 770
    invoke-virtual {p2}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    if-eqz v0, :cond_1c

    .line 771
    invoke-virtual {p2}, Landroid/view/Display;->getDisplayId()I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->containsDisplay(I)Z

    move-result v0

    if-nez v0, :cond_1c

    const/4 v0, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v0, 0x0

    .line 769
    :goto_1d
    return v0
.end method

.method private synthetic lambda$updateFallbackConnection$3(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;)V
    .registers 4
    .param p1, "fallbackConnection"    # Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    .param p2, "connector"    # Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    .line 773
    iget-object v0, p2, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    if-nez v0, :cond_9

    .line 774
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-virtual {p2, p1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->connectLocked(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;)V

    .line 776
    :cond_9
    return-void
.end method

.method private loadSettingsLocked(IZI)V
    .registers 10
    .param p1, "userId"    # I
    .param p2, "keepDimensionHints"    # Z
    .param p3, "which"    # I

    .line 3724
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->initializeFallbackWallpaper()V

    .line 3725
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->contains(I)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    .line 3726
    .local v0, "restoreFromOld":Z
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDataParser:Lcom/android/server/wallpaper/WallpaperDataParser;

    invoke-virtual {v2, p1, p2, v0, p3}, Lcom/android/server/wallpaper/WallpaperDataParser;->loadSettingsLocked(IZZI)Lcom/android/server/wallpaper/WallpaperDataParser$WallpaperLoadingResult;

    move-result-object v2

    .line 3729
    .local v2, "result":Lcom/android/server/wallpaper/WallpaperDataParser$WallpaperLoadingResult;
    and-int/lit8 v3, p3, 0x1

    const/4 v4, 0x0

    if-eqz v3, :cond_18

    move v3, v1

    goto :goto_19

    :cond_18
    move v3, v4

    .line 3730
    .local v3, "updateSystem":Z
    :goto_19
    and-int/lit8 v5, p3, 0x2

    if-eqz v5, :cond_1e

    goto :goto_1f

    :cond_1e
    move v1, v4

    .line 3732
    .local v1, "updateLock":Z
    :goto_1f
    if-eqz v3, :cond_2a

    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v2}, Lcom/android/server/wallpaper/WallpaperDataParser$WallpaperLoadingResult;->getSystemWallpaperData()Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v5

    invoke-virtual {v4, p1, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3733
    :cond_2a
    if-eqz v1, :cond_41

    .line 3734
    invoke-virtual {v2}, Lcom/android/server/wallpaper/WallpaperDataParser$WallpaperLoadingResult;->success()Z

    move-result v4

    if-eqz v4, :cond_3c

    .line 3735
    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v2}, Lcom/android/server/wallpaper/WallpaperDataParser$WallpaperLoadingResult;->getLockWallpaperData()Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v5

    invoke-virtual {v4, p1, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_41

    .line 3737
    :cond_3c
    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v4, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 3740
    :cond_41
    :goto_41
    return-void
.end method

.method private maybeDetachLastWallpapers(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 7
    .param p1, "newWallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 3450
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    iget v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_e
    goto :goto_3b

    .line 3453
    :cond_f
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    const/4 v1, 0x1

    and-int/2addr v0, v1

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    move v0, v1

    goto :goto_19

    :cond_18
    move v0, v2

    .line 3454
    .local v0, "homeUpdated":Z
    :goto_19
    iget v3, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_21

    move v3, v1

    goto :goto_22

    :cond_21
    move v3, v2

    .line 3455
    .local v3, "lockUpdated":Z
    :goto_22
    iget-boolean v4, p1, Lcom/android/server/wallpaper/WallpaperData;->mSystemWasBoth:Z

    if-eqz v4, :cond_29

    if-nez v3, :cond_29

    goto :goto_2a

    :cond_29
    move v1, v2

    .line 3456
    .local v1, "systemWillBecomeLock":Z
    :goto_2a
    if-eqz v0, :cond_33

    if-nez v1, :cond_33

    .line 3457
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-direct {p0, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->detachWallpaperLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3459
    :cond_33
    if-eqz v3, :cond_3a

    .line 3460
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastLockWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-direct {p0, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->detachWallpaperLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3462
    :cond_3a
    return-void

    .line 3451
    .end local v0    # "homeUpdated":Z
    .end local v1    # "systemWillBecomeLock":Z
    .end local v3    # "lockUpdated":Z
    :goto_3b
    return-void
.end method

.method private migrateStaticSystemToLockWallpaperLocked(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 3012
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    .line 3013
    .local v0, "sysWP":Lcom/android/server/wallpaper/WallpaperData;
    if-nez v0, :cond_b

    .line 3017
    return-void

    .line 3021
    :cond_b
    new-instance v1, Lcom/android/server/wallpaper/WallpaperData;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2}, Lcom/android/server/wallpaper/WallpaperData;-><init>(II)V

    .line 3022
    .local v1, "lockWP":Lcom/android/server/wallpaper/WallpaperData;
    iget v3, v0, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    iput v3, v1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    .line 3023
    iget-object v3, v1, Lcom/android/server/wallpaper/WallpaperData;->cropHint:Landroid/graphics/Rect;

    iget-object v4, v0, Lcom/android/server/wallpaper/WallpaperData;->cropHint:Landroid/graphics/Rect;

    invoke-virtual {v3, v4}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 3024
    iget-object v3, v0, Lcom/android/server/wallpaper/WallpaperData;->mCropHints:Landroid/util/SparseArray;

    if-eqz v3, :cond_28

    .line 3025
    iget-object v3, v0, Lcom/android/server/wallpaper/WallpaperData;->mCropHints:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object v3

    iput-object v3, v1, Lcom/android/server/wallpaper/WallpaperData;->mCropHints:Landroid/util/SparseArray;

    .line 3027
    :cond_28
    iget-boolean v3, v0, Lcom/android/server/wallpaper/WallpaperData;->allowBackup:Z

    iput-boolean v3, v1, Lcom/android/server/wallpaper/WallpaperData;->allowBackup:Z

    .line 3028
    iget-object v3, v0, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    iput-object v3, v1, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    .line 3029
    iget v3, v0, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    iput v3, v1, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    .line 3030
    iput v2, v1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    .line 3034
    :try_start_36
    invoke-virtual {v0}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_56

    .line 3035
    invoke-virtual {v0}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 3036
    invoke-virtual {v1}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 3035
    invoke-static {v2, v3}, Landroid/system/Os;->rename(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_56

    .line 3045
    :catch_54
    move-exception v2

    goto :goto_82

    .line 3038
    :cond_56
    :goto_56
    invoke-virtual {v0}, Lcom/android/server/wallpaper/WallpaperData;->getCropFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_73

    .line 3039
    invoke-virtual {v0}, Lcom/android/server/wallpaper/WallpaperData;->getCropFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    .line 3040
    invoke-virtual {v1}, Lcom/android/server/wallpaper/WallpaperData;->getCropFile()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 3039
    invoke-static {v2, v3}, Landroid/system/Os;->rename(Ljava/lang/String;Ljava/lang/String;)V

    .line 3042
    :cond_73
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v2, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3043
    invoke-virtual {v1}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v2

    invoke-static {v2}, Landroid/os/SELinux;->restorecon(Ljava/io/File;)Z

    .line 3044
    iput-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastLockWallpaper:Lcom/android/server/wallpaper/WallpaperData;
    :try_end_81
    .catch Landroid/system/ErrnoException; {:try_start_36 .. :try_end_81} :catch_54

    .line 3049
    goto :goto_a0

    .line 3045
    :goto_82
    nop

    .line 3047
    .local v2, "e":Landroid/system/ErrnoException;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Couldn\'t migrate system wallpaper: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/system/ErrnoException;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "WallpaperManagerService"

    invoke-static {v4, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3048
    invoke-direct {p0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperBitmaps(Lcom/android/server/wallpaper/WallpaperData;)Z

    .line 3050
    .end local v2    # "e":Landroid/system/ErrnoException;
    :goto_a0
    return-void
.end method

.method private notifyCallbacksLocked(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 7
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 3539
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->callbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v0

    .line 3540
    .local v0, "n":I
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_7
    if-ge v1, v0, :cond_20

    .line 3542
    :try_start_9
    iget-object v2, p1, Lcom/android/server/wallpaper/WallpaperData;->callbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v2, v1}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v2

    check-cast v2, Landroid/app/IWallpaperManagerCallback;

    invoke-interface {v2}, Landroid/app/IWallpaperManagerCallback;->onWallpaperChanged()V
    :try_end_14
    .catch Landroid/os/RemoteException; {:try_start_9 .. :try_end_14} :catch_15

    .line 3548
    goto :goto_1d

    .line 3543
    :catch_15
    move-exception v2

    .line 3547
    .local v2, "e":Landroid/os/RemoteException;
    const-string v3, "WallpaperManagerService"

    const-string v4, "Failed to notify callbacks about wallpaper changes"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3540
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_20
    nop

    .line 3550
    .end local v1    # "i":I
    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperData;->callbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v1}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 3552
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.WALLPAPER_CHANGED"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 3553
    .local v1, "intent":Landroid/content/Intent;
    const-string v2, "android.service.wallpaper.extra.FROM_FOREGROUND_APP"

    iget-boolean v3, p1, Lcom/android/server/wallpaper/WallpaperData;->fromForegroundApp:Z

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3554
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    new-instance v3, Landroid/os/UserHandle;

    iget v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    invoke-direct {v3, v4}, Landroid/os/UserHandle;-><init>(I)V

    invoke-virtual {v2, v1, v3}, Landroid/content/Context;->sendBroadcastAsUser(Landroid/content/Intent;Landroid/os/UserHandle;)V

    .line 3555
    return-void
.end method

.method private notifyColorListeners(Landroid/app/WallpaperColors;III)V
    .registers 12
    .param p1, "wallpaperColors"    # Landroid/app/WallpaperColors;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "which"    # I
    .param p3, "userId"    # I
    .param p4, "displayId"    # I

    .line 484
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 485
    .local v0, "colorListeners":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/app/IWallpaperManagerCallback;>;"
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 486
    nop

    .line 487
    :try_start_9
    invoke-direct {p0, p3, p4}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperCallbacks(II)Landroid/os/RemoteCallbackList;

    move-result-object v2

    .line 488
    .local v2, "currentUserColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    nop

    .line 489
    const/4 v3, -0x1

    invoke-direct {p0, v3, p4}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperCallbacks(II)Landroid/os/RemoteCallbackList;

    move-result-object v3

    .line 491
    .local v3, "userAllColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    if-eqz v2, :cond_2e

    .line 492
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v4

    .line 493
    .local v4, "count":I
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_1a
    if-ge v5, v4, :cond_2a

    .line 494
    invoke-virtual {v2, v5}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v6

    check-cast v6, Landroid/app/IWallpaperManagerCallback;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 493
    add-int/lit8 v5, v5, 0x1

    goto :goto_1a

    .line 506
    .end local v2    # "currentUserColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    .end local v3    # "userAllColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    .end local v4    # "count":I
    .end local v5    # "i":I
    :catchall_28
    move-exception v2

    goto :goto_66

    .line 493
    .restart local v2    # "currentUserColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    .restart local v3    # "userAllColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    .restart local v4    # "count":I
    .restart local v5    # "i":I
    :cond_2a
    nop

    .line 496
    .end local v5    # "i":I
    invoke-virtual {v2}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 499
    .end local v4    # "count":I
    :cond_2e
    if-eqz v3, :cond_47

    .line 500
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->beginBroadcast()I

    move-result v4

    .line 501
    .restart local v4    # "count":I
    const/4 v5, 0x0

    .restart local v5    # "i":I
    :goto_35
    if-ge v5, v4, :cond_43

    .line 502
    invoke-virtual {v3, v5}, Landroid/os/RemoteCallbackList;->getBroadcastItem(I)Landroid/os/IInterface;

    move-result-object v6

    check-cast v6, Landroid/app/IWallpaperManagerCallback;

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 501
    add-int/lit8 v5, v5, 0x1

    goto :goto_35

    :cond_43
    nop

    .line 504
    .end local v5    # "i":I
    invoke-virtual {v3}, Landroid/os/RemoteCallbackList;->finishBroadcast()V

    .line 506
    .end local v2    # "currentUserColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    .end local v3    # "userAllColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    .end local v4    # "count":I
    :cond_47
    monitor-exit v1
    :try_end_48
    .catchall {:try_start_9 .. :try_end_48} :catchall_28

    .line 508
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    .line 509
    .local v1, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_4d
    if-ge v2, v1, :cond_64

    .line 511
    :try_start_4f
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/IWallpaperManagerCallback;

    invoke-interface {v3, p1, p2, p3}, Landroid/app/IWallpaperManagerCallback;->onWallpaperColorsChanged(Landroid/app/WallpaperColors;II)V
    :try_end_58
    .catch Landroid/os/RemoteException; {:try_start_4f .. :try_end_58} :catch_59

    .line 516
    goto :goto_61

    .line 512
    :catch_59
    move-exception v3

    .line 515
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, "WallpaperManagerService"

    const-string v5, "onWallpaperColorsChanged() threw an exception"

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 509
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_61
    add-int/lit8 v2, v2, 0x1

    goto :goto_4d

    :cond_64
    nop

    .line 518
    .end local v2    # "i":I
    return-void

    .line 506
    .end local v1    # "count":I
    :goto_66
    :try_start_66
    monitor-exit v1
    :try_end_67
    .catchall {:try_start_66 .. :try_end_67} :catchall_28

    throw v2
.end method

.method private notifyKeyguardGoingAway()V
    .registers 8

    .line 2585
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2586
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getActiveWallpapers()[Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_1c

    aget-object v4, v1, v3

    .line 2587
    .local v4, "data":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    new-instance v6, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda10;

    invoke-direct {v6}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda10;-><init>()V

    invoke-virtual {v5, v6}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 2586
    .end local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 2599
    :catchall_1a
    move-exception v1

    goto :goto_1e

    :cond_1c
    monitor-exit v0

    .line 2600
    return-void

    .line 2599
    :goto_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_3 .. :try_end_1f} :catchall_1a

    throw v1
.end method

.method private notifyScreenTurnedOn(I)V
    .registers 11
    .param p1, "displayId"    # I

    .line 2543
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2544
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getActiveWallpapers()[Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_30

    aget-object v4, v1, v3

    .line 2545
    .local v4, "data":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-virtual {v5, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->containsDisplay(I)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 2546
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 2547
    invoke-virtual {v5, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->getDisplayConnectorOrCreate(I)Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    move-result-object v5

    iget-object v5, v5, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_23

    .line 2548
    .local v5, "engine":Landroid/service/wallpaper/IWallpaperEngine;
    if-eqz v5, :cond_2d

    .line 2550
    :try_start_1f
    invoke-interface {v5}, Landroid/service/wallpaper/IWallpaperEngine;->onScreenTurnedOn()V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_22} :catch_25
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    .line 2553
    goto :goto_2d

    .line 2557
    .end local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    .end local v5    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :catchall_23
    move-exception v1

    goto :goto_32

    .line 2551
    .restart local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v5    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :catch_25
    move-exception v6

    .line 2552
    .local v6, "e":Landroid/os/RemoteException;
    :try_start_26
    const-string v7, "WallpaperManagerService"

    const-string v8, "Failed to notify that the screen turned on"

    invoke-static {v7, v8, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2544
    .end local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    .end local v5    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    .end local v6    # "e":Landroid/os/RemoteException;
    :cond_2d
    :goto_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 2557
    :cond_30
    monitor-exit v0

    .line 2558
    return-void

    .line 2557
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_26 .. :try_end_33} :catchall_23

    throw v1
.end method

.method private notifyScreenTurningOn(I)V
    .registers 11
    .param p1, "displayId"    # I

    .line 2564
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2565
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getActiveWallpapers()[Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_30

    aget-object v4, v1, v3

    .line 2566
    .local v4, "data":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-virtual {v5, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->containsDisplay(I)Z

    move-result v5

    if-eqz v5, :cond_2d

    .line 2567
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 2568
    invoke-virtual {v5, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->getDisplayConnectorOrCreate(I)Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    move-result-object v5

    iget-object v5, v5, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;
    :try_end_1d
    .catchall {:try_start_3 .. :try_end_1d} :catchall_23

    .line 2569
    .local v5, "engine":Landroid/service/wallpaper/IWallpaperEngine;
    if-eqz v5, :cond_2d

    .line 2571
    :try_start_1f
    invoke-interface {v5}, Landroid/service/wallpaper/IWallpaperEngine;->onScreenTurningOn()V
    :try_end_22
    .catch Landroid/os/RemoteException; {:try_start_1f .. :try_end_22} :catch_25
    .catchall {:try_start_1f .. :try_end_22} :catchall_23

    .line 2574
    goto :goto_2d

    .line 2578
    .end local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    .end local v5    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :catchall_23
    move-exception v1

    goto :goto_32

    .line 2572
    .restart local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v5    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :catch_25
    move-exception v6

    .line 2573
    .local v6, "e":Landroid/os/RemoteException;
    :try_start_26
    const-string v7, "WallpaperManagerService"

    const-string v8, "Failed to notify that the screen is turning on"

    invoke-static {v7, v8, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2565
    .end local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    .end local v5    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    .end local v6    # "e":Landroid/os/RemoteException;
    :cond_2d
    :goto_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 2578
    :cond_30
    monitor-exit v0

    .line 2579
    return-void

    .line 2578
    :goto_32
    monitor-exit v0
    :try_end_33
    .catchall {:try_start_26 .. :try_end_33} :catchall_23

    throw v1
.end method

.method private notifyWallpaperChanged(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 5
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 406
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->setComplete:Landroid/app/IWallpaperManagerCallback;

    if-eqz v0, :cond_12

    .line 408
    :try_start_4
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->setComplete:Landroid/app/IWallpaperManagerCallback;

    invoke-interface {v0}, Landroid/app/IWallpaperManagerCallback;->onWallpaperChanged()V
    :try_end_9
    .catch Landroid/os/RemoteException; {:try_start_4 .. :try_end_9} :catch_a

    .line 413
    goto :goto_12

    .line 409
    :catch_a
    move-exception v0

    .line 412
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "WallpaperManagerService"

    const-string v2, "onWallpaperChanged threw an exception"

    invoke-static {v1, v2, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 415
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_12
    :goto_12
    return-void
.end method

.method private notifyWallpaperColorsChanged(Lcom/android/server/wallpaper/WallpaperData;I)V
    .registers 5
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "which"    # I

    .line 425
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v0, :cond_e

    .line 426
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    new-instance v1, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda18;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;I)V

    invoke-virtual {v0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 429
    :cond_e
    return-void
.end method

.method private notifyWallpaperColorsChangedOnDisplay(Lcom/android/server/wallpaper/WallpaperData;I)V
    .registers 4
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "displayId"    # I

    .line 444
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    invoke-direct {p0, p1, p2, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChangedOnDisplay(Lcom/android/server/wallpaper/WallpaperData;II)V

    .line 445
    return-void
.end method

.method private notifyWallpaperColorsChangedOnDisplay(Lcom/android/server/wallpaper/WallpaperData;II)V
    .registers 8
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2, "displayId"    # I
    .param p3, "which"    # I

    .line 450
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 451
    :try_start_3
    iget v1, p1, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    .line 452
    invoke-direct {p0, v1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperCallbacks(II)Landroid/os/RemoteCallbackList;

    move-result-object v1

    .line 453
    .local v1, "currentUserColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    nop

    .line 454
    const/4 v2, -0x1

    invoke-direct {p0, v2, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperCallbacks(II)Landroid/os/RemoteCallbackList;

    move-result-object v2

    .line 456
    .local v2, "userAllColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    invoke-static {v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->emptyCallbackList(Landroid/os/RemoteCallbackList;)Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 457
    invoke-static {v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->emptyCallbackList(Landroid/os/RemoteCallbackList;)Z

    move-result v3

    if-eqz v3, :cond_1f

    .line 458
    monitor-exit v0

    return-void

    .line 466
    .end local v1    # "currentUserColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    .end local v2    # "userAllColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    :catchall_1d
    move-exception v1

    goto :goto_40

    .line 465
    .restart local v1    # "currentUserColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    .restart local v2    # "userAllColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    :cond_1f
    iget-object v3, p1, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    if-eqz v3, :cond_27

    iget-boolean v3, p1, Lcom/android/server/wallpaper/WallpaperData;->mIsColorExtractedFromDim:Z

    if-eqz v3, :cond_28

    :cond_27
    goto :goto_2a

    :cond_28
    const/4 v3, 0x0

    goto :goto_2b

    :goto_2a
    const/4 v3, 0x1

    :goto_2b
    move v1, v3

    .line 466
    .end local v2    # "userAllColorListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    .local v1, "needsExtraction":Z
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_3 .. :try_end_2d} :catchall_1d

    .line 468
    const/4 v0, 0x1

    .line 469
    .local v0, "notify":Z
    if-eqz v1, :cond_34

    .line 470
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->extractColors(Lcom/android/server/wallpaper/WallpaperData;)Z

    move-result v0

    .line 472
    :cond_34
    if-eqz v0, :cond_3f

    .line 473
    invoke-virtual {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->getAdjustedWallpaperColorsOnDimming(Lcom/android/server/wallpaper/WallpaperData;)Landroid/app/WallpaperColors;

    move-result-object v2

    iget v3, p1, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    invoke-direct {p0, v2, p3, v3, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyColorListeners(Landroid/app/WallpaperColors;III)V

    .line 476
    :cond_3f
    return-void

    .line 466
    .end local v0    # "notify":Z
    .end local v1    # "needsExtraction":Z
    :goto_40
    :try_start_40
    monitor-exit v0
    :try_end_41
    .catchall {:try_start_40 .. :try_end_41} :catchall_1d

    throw v1
.end method

.method private onDisplayReadyInternal(I)V
    .registers 6
    .param p1, "displayId"    # I

    .line 3641
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3642
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    if-nez v1, :cond_b

    .line 3643
    monitor-exit v0

    return-void

    .line 3663
    :catchall_9
    move-exception v1

    goto :goto_55

    .line 3645
    :cond_b
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v1, v1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-direct {p0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->supportsMultiDisplay(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 3646
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v1, v1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 3647
    invoke-virtual {v1, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->getDisplayConnectorOrCreate(I)Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    move-result-object v1

    .line 3648
    .local v1, "connector":Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;
    if-nez v1, :cond_21

    monitor-exit v0

    return-void

    .line 3649
    :cond_21
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v2, v2, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->connectLocked(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3650
    monitor-exit v0

    return-void

    .line 3654
    .end local v1    # "connector":Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;
    :cond_2c
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    if-eqz v1, :cond_4c

    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v1, v1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v1, :cond_4c

    .line 3656
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v1, v1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 3657
    invoke-virtual {v1, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->getDisplayConnectorOrCreate(I)Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    move-result-object v1

    .line 3658
    .restart local v1    # "connector":Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;
    if-nez v1, :cond_42

    monitor-exit v0

    return-void

    .line 3659
    :cond_42
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v2, v2, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-virtual {v1, v2, v3}, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->connectLocked(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3660
    .end local v1    # "connector":Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;
    goto :goto_53

    .line 3661
    :cond_4c
    const-string v1, "WallpaperManagerService"

    const-string v2, "No wallpaper can be added to the new display"

    invoke-static {v1, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3663
    :goto_53
    monitor-exit v0

    .line 3664
    return-void

    .line 3663
    :goto_55
    monitor-exit v0
    :try_end_56
    .catchall {:try_start_3 .. :try_end_56} :catchall_9

    throw v1
.end method

.method private onSwitchWallpaperFailLocked(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;Landroid/content/pm/ServiceInfo;)V
    .registers 13
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p2, "reply"    # Landroid/os/IRemoteCallback;
    .param p3, "serviceInfo"    # Landroid/content/pm/ServiceInfo;

    .line 1886
    if-nez p3, :cond_b

    .line 1887
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    iget v1, p1, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperLocked(IIZLandroid/os/IRemoteCallback;)V

    .line 1888
    return-void

    .line 1890
    :cond_b
    const-string v0, "WallpaperManagerService"

    const-string v1, "Wallpaper isn\'t direct boot aware; using fallback until unlocked"

    invoke-static {v0, v1}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1894
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->nextWallpaperComponent:Landroid/content/ComponentName;

    iput-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    .line 1895
    new-instance v0, Lcom/android/server/wallpaper/WallpaperData;

    iget v1, p1, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    iget v2, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    invoke-direct {v0, v1, v2}, Lcom/android/server/wallpaper/WallpaperData;-><init>(II)V

    .line 1899
    .local v0, "fallback":Lcom/android/server/wallpaper/WallpaperData;
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperBitmaps(Lcom/android/server/wallpaper/WallpaperData;)Z

    .line 1901
    sget-object v1, Lcom/android/server/wallpaper/WallpaperData$BindSource;->SWITCH_WALLPAPER_FAILURE:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    iput-object v1, v0, Lcom/android/server/wallpaper/WallpaperData;->mBindSource:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    .line 1902
    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object v3, p0

    move-object v7, v0

    move-object v8, p2

    invoke-virtual/range {v3 .. v8}, Lcom/android/server/wallpaper/WallpaperManagerService;->bindWallpaperComponentLocked(Landroid/content/ComponentName;ZZLcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)Z

    .line 1903
    iget v1, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    const/4 v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_38

    iput-boolean v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mHomeWallpaperWaitingForUnlock:Z

    .line 1904
    :cond_38
    iget v1, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_40

    iput-boolean v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperWaitingForUnlock:Z

    .line 1905
    :cond_40
    return-void
.end method

.method private packageBelongsToUid(Ljava/lang/String;I)Z
    .registers 6
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "uid"    # I

    .line 3565
    invoke-static {p2}, Landroid/os/UserHandle;->getUserId(I)I

    move-result v0

    .line 3568
    .local v0, "userId":I
    const/4 v1, 0x0

    :try_start_5
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2, p1, v0}, Landroid/content/pm/PackageManager;->getPackageUidAsUser(Ljava/lang/String;I)I

    move-result v2
    :try_end_f
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_f} :catch_14

    .line 3572
    .local v2, "packageUid":I
    nop

    .line 3573
    if-ne v2, p2, :cond_13

    const/4 v1, 0x1

    :cond_13
    return v1

    .line 3570
    .end local v2    # "packageUid":I
    :catch_14
    move-exception v2

    .line 3571
    .local v2, "e":Landroid/content/pm/PackageManager$NameNotFoundException;
    return v1
.end method

.method private pauseOrResumeRenderingImmediately(Z)V
    .registers 9
    .param p1, "pause"    # Z

    .line 2471
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2472
    :try_start_3
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getActiveWallpapers()[Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_9
    if-ge v3, v2, :cond_4e

    aget-object v4, v1, v3

    .line 2473
    .local v4, "data":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v5, v5, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    if-nez v5, :cond_14

    .line 2474
    goto :goto_4b

    .line 2476
    :cond_14
    if-nez p1, :cond_33

    const-class v5, Lcom/android/server/wm/ActivityTaskManagerInternal;

    invoke-static {v5}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wm/ActivityTaskManagerInternal;

    iget-object v6, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v6, v6, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    .line 2477
    invoke-virtual {v6}, Landroid/app/WallpaperInfo;->getServiceInfo()Landroid/content/pm/ServiceInfo;

    move-result-object v6

    iget-object v6, v6, Landroid/content/pm/ServiceInfo;->applicationInfo:Landroid/content/pm/ApplicationInfo;

    iget v6, v6, Landroid/content/pm/ApplicationInfo;->uid:I

    invoke-virtual {v5, v6}, Lcom/android/server/wm/ActivityTaskManagerInternal;->isUidForeground(I)Z

    move-result v5

    if-eqz v5, :cond_4b

    goto :goto_33

    .line 2493
    .end local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    :catchall_31
    move-exception v1

    goto :goto_50

    .line 2479
    .restart local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    :cond_33
    :goto_33
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v6, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWindowManagerInternal:Lcom/android/server/wm/WindowManagerInternal;

    .line 2480
    invoke-virtual {v6}, Lcom/android/server/wm/WindowManagerInternal;->getTopFocusedDisplayId()I

    move-result v6

    .line 2479
    invoke-virtual {v5, v6}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->containsDisplay(I)Z

    move-result v5

    if-eqz v5, :cond_4b

    .line 2481
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    new-instance v6, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda1;

    invoke-direct {v6, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda1;-><init>(Z)V

    invoke-virtual {v5, v6}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 2472
    .end local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    :cond_4b
    :goto_4b
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    .line 2493
    :cond_4e
    monitor-exit v0

    .line 2494
    return-void

    .line 2493
    :goto_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_3 .. :try_end_51} :catchall_31

    throw v1
.end method

.method private setWallpaperComponentInternal(Landroid/content/ComponentName;IIZZLandroid/os/IRemoteCallback;)Z
    .registers 31
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "which"    # I
    .param p3, "userIdIn"    # I
    .param p4, "force"    # Z
    .param p5, "fromForeground"    # Z
    .param p6, "reply"    # Landroid/os/IRemoteCallback;

    .line 3114
    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v9, p2

    invoke-static {}, Landroid/app/IWallpaperManager$Stub;->getCallingPid()I

    move-result v10

    invoke-static {}, Landroid/app/IWallpaperManager$Stub;->getCallingUid()I

    move-result v11

    const-string v15, "changing live wallpaper"

    const/16 v16, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x1

    move/from16 v12, p3

    invoke-static/range {v10 .. v16}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result v10

    .line 3117
    .local v10, "userId":I
    const-string v0, "android.permission.SET_WALLPAPER_COMPONENT"

    invoke-direct {v7, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkPermission(Ljava/lang/String;)V

    .line 3119
    const/4 v11, 0x0

    .line 3123
    .local v11, "shouldNotifyColors":Z
    const/4 v12, 0x0

    .line 3127
    .local v12, "shouldNotifyLockscreenColors":Z
    iget-object v13, v7, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v13

    .line 3128
    :try_start_24
    const-string v0, "WallpaperManagerService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setWallpaperComponent name="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", which = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3129
    iget-object v0, v7, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    move-object v14, v0

    .line 3130
    .local v14, "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    if-eqz v14, :cond_178

    .line 3133
    iget-object v0, v7, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    iget-object v1, v14, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    move v15, v0

    .line 3135
    .local v15, "systemIsStatic":Z
    iget-object v0, v7, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    const/4 v6, 0x0

    const/4 v5, 0x1

    if-nez v0, :cond_62

    move v0, v5

    goto :goto_63

    :cond_62
    move v0, v6

    :goto_63
    move v4, v0

    .line 3137
    .local v4, "systemIsBoth":Z
    if-ne v9, v5, :cond_78

    if-eqz v4, :cond_78

    if-eqz v15, :cond_78

    .line 3139
    const-string v0, "WallpaperManagerService"

    const-string v1, "Migrating current wallpaper to be lock-only beforeupdating system wallpaper"

    invoke-static {v0, v1}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 3141
    invoke-direct {v7, v10}, Lcom/android/server/wallpaper/WallpaperManagerService;->migrateStaticSystemToLockWallpaperLocked(I)V

    goto :goto_78

    .line 3221
    .end local v4    # "systemIsBoth":Z
    .end local v14    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v15    # "systemIsStatic":Z
    :catchall_75
    move-exception v0

    goto/16 :goto_18f

    .line 3144
    .restart local v4    # "systemIsBoth":Z
    .restart local v14    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v15    # "systemIsStatic":Z
    :cond_78
    :goto_78
    invoke-virtual {v7, v10, v9}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v0

    move-object v3, v0

    .line 3145
    .local v3, "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0
    :try_end_81
    .catchall {:try_start_24 .. :try_end_81} :catchall_75

    move-wide/from16 v16, v0

    .line 3148
    .local v16, "ident":J
    :try_start_83
    iput-boolean v6, v3, Lcom/android/server/wallpaper/WallpaperData;->imageWallpaperPending:Z

    .line 3149
    iput v9, v3, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    .line 3150
    iput-boolean v4, v3, Lcom/android/server/wallpaper/WallpaperData;->mSystemWasBoth:Z

    .line 3151
    move/from16 v2, p5

    iput-boolean v2, v3, Lcom/android/server/wallpaper/WallpaperData;->fromForegroundApp:Z

    .line 3153
    new-instance v0, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;

    invoke-direct {v0, v7, v3}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3155
    .local v0, "liveSync":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;
    invoke-direct {v7, v8, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->changingToSame(Landroid/content/ComponentName;Lcom/android/server/wallpaper/WallpaperData;)Z

    move-result v1
    :try_end_96
    .catchall {:try_start_83 .. :try_end_96} :catchall_170

    move/from16 v18, v1

    .line 3162
    .local v18, "same":Z
    if-nez p4, :cond_a0

    if-eqz v18, :cond_a1

    if-eqz v4, :cond_a1

    if-ne v9, v5, :cond_a1

    :cond_a0
    goto :goto_a3

    :cond_a1
    move v1, v6

    goto :goto_a4

    :goto_a3
    move v1, v5

    :goto_a4
    move/from16 v19, v1

    .line 3164
    .local v19, "forceRebind":Z
    nop

    .line 3165
    if-nez v8, :cond_b1

    :try_start_a9
    sget-object v1, Lcom/android/server/wallpaper/WallpaperData$BindSource;->SET_LIVE_TO_CLEAR:Lcom/android/server/wallpaper/WallpaperData$BindSource;
    :try_end_ab
    .catchall {:try_start_a9 .. :try_end_ab} :catchall_ac

    goto :goto_b3

    .line 3219
    .end local v0    # "liveSync":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;
    .end local v18    # "same":Z
    .end local v19    # "forceRebind":Z
    :catchall_ac
    move-exception v0

    move/from16 v22, v4

    goto/16 :goto_173

    .line 3165
    .restart local v0    # "liveSync":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;
    .restart local v18    # "same":Z
    .restart local v19    # "forceRebind":Z
    :cond_b1
    :try_start_b1
    sget-object v1, Lcom/android/server/wallpaper/WallpaperData$BindSource;->SET_LIVE:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    :goto_b3
    iput-object v1, v3, Lcom/android/server/wallpaper/WallpaperData;->mBindSource:Lcom/android/server/wallpaper/WallpaperData$BindSource;
    :try_end_b5
    .catchall {:try_start_b1 .. :try_end_b5} :catchall_170

    .line 3166
    const/16 v20, 0x1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v21, v3

    .end local v3    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .local v21, "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    move/from16 v3, v19

    move/from16 v22, v4

    .end local v4    # "systemIsBoth":Z
    .local v22, "systemIsBoth":Z
    move/from16 v4, v20

    move/from16 v20, v5

    move-object/from16 v5, v21

    move/from16 v23, v6

    move-object/from16 v6, p6

    :try_start_cb
    invoke-virtual/range {v1 .. v6}, Lcom/android/server/wallpaper/WallpaperManagerService;->bindWallpaperComponentLocked(Landroid/content/ComponentName;ZZLcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)Z

    move-result v1

    .line 3168
    .local v1, "bindSuccess":Z
    const/4 v2, 0x2

    if-eqz v1, :cond_15d

    .line 3169
    if-eqz v18, :cond_f8

    invoke-static {}, Lcom/android/window/flags/Flags;->offloadColorExtraction()Z

    move-result v3
    :try_end_d8
    .catchall {:try_start_cb .. :try_end_d8} :catchall_f3

    if-eqz v3, :cond_df

    if-eqz v19, :cond_df

    move-object/from16 v3, v21

    goto :goto_fa

    .line 3172
    :cond_df
    move-object/from16 v3, v21

    .end local v21    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v3    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :try_start_e1
    iget-object v4, v3, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v4, :cond_fd

    .line 3173
    iget-object v4, v3, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    new-instance v5, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda0;

    invoke-direct {v5}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v4, v5}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    goto :goto_fd

    .line 3219
    .end local v0    # "liveSync":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;
    .end local v1    # "bindSuccess":Z
    .end local v18    # "same":Z
    .end local v19    # "forceRebind":Z
    :catchall_f0
    move-exception v0

    goto/16 :goto_173

    .end local v3    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v21    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :catchall_f3
    move-exception v0

    move-object/from16 v3, v21

    .end local v21    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v3    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    goto/16 :goto_173

    .line 3169
    .end local v3    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v0    # "liveSync":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;
    .restart local v1    # "bindSuccess":Z
    .restart local v18    # "same":Z
    .restart local v19    # "forceRebind":Z
    .restart local v21    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_f8
    move-object/from16 v3, v21

    .line 3170
    .end local v21    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v3    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :goto_fa
    const/4 v4, 0x0

    iput-object v4, v3, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    .line 3185
    :cond_fd
    :goto_fd
    const/4 v4, 0x0

    .line 3186
    .local v4, "lockBitmapCleared":Z
    iget-object v5, v7, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    iget-object v6, v3, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {v5, v6}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_115

    .line 3187
    invoke-direct {v7, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperBitmaps(Lcom/android/server/wallpaper/WallpaperData;)Z

    .line 3188
    iget v5, v3, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    if-ne v5, v2, :cond_112

    move/from16 v6, v20

    goto :goto_114

    :cond_112
    move/from16 v6, v23

    :goto_114
    move v4, v6

    .line 3190
    :cond_115
    invoke-static {}, Lcom/android/server/wallpaper/WallpaperUtils;->makeWallpaperIdLocked()I

    move-result v5

    iput v5, v3, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    .line 3191
    invoke-direct {v7, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyCallbacksLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3192
    const/4 v11, 0x1

    .line 3193
    invoke-static {}, Lcom/android/window/flags/Flags;->offloadColorExtraction()Z

    move-result v5

    const/4 v6, 0x3

    if-eqz v5, :cond_135

    .line 3194
    const/4 v5, 0x0

    .line 3195
    .end local v11    # "shouldNotifyColors":Z
    .local v5, "shouldNotifyColors":Z
    if-nez p4, :cond_130

    if-eqz v18, :cond_130

    if-nez v22, :cond_130

    if-ne v9, v6, :cond_130

    goto :goto_132

    :cond_130
    move/from16 v20, v23

    :goto_132
    move/from16 v12, v20

    move v11, v5

    .line 3199
    .end local v5    # "shouldNotifyColors":Z
    .restart local v11    # "shouldNotifyColors":Z
    :cond_135
    if-ne v9, v6, :cond_159

    .line 3203
    iget-object v5, v7, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    iget v6, v3, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    invoke-virtual {v5, v6}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/android/server/wallpaper/WallpaperData;

    .line 3205
    .local v5, "lockedWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    if-eqz v5, :cond_14b

    .line 3206
    invoke-direct {v7, v5}, Lcom/android/server/wallpaper/WallpaperManagerService;->detachWallpaperLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3207
    if-eqz v18, :cond_14b

    .line 3208
    invoke-direct {v7, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->updateEngineFlags(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3211
    :cond_14b
    if-nez v4, :cond_152

    .line 3212
    iget v6, v3, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    invoke-direct {v7, v6, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperBitmaps(II)V

    .line 3214
    :cond_152
    iget-object v6, v7, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    iget v2, v3, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    invoke-virtual {v6, v2}, Landroid/util/SparseArray;->remove(I)V

    .line 3216
    .end local v5    # "lockedWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_159
    invoke-virtual {v0}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;->complete()V
    :try_end_15c
    .catchall {:try_start_e1 .. :try_end_15c} :catchall_f0

    goto :goto_15f

    .line 3168
    .end local v3    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v4    # "lockBitmapCleared":Z
    .restart local v21    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_15d
    move-object/from16 v3, v21

    .line 3219
    .end local v0    # "liveSync":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;
    .end local v18    # "same":Z
    .end local v19    # "forceRebind":Z
    .end local v21    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v3    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :goto_15f
    :try_start_15f
    invoke-static/range {v16 .. v17}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3220
    nop

    .line 3221
    .end local v14    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v15    # "systemIsStatic":Z
    .end local v16    # "ident":J
    .end local v22    # "systemIsBoth":Z
    monitor-exit v13
    :try_end_164
    .catchall {:try_start_15f .. :try_end_164} :catchall_75

    .line 3223
    if-eqz v11, :cond_169

    .line 3224
    invoke-virtual {v7, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChanged(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3226
    :cond_169
    if-eqz v12, :cond_16f

    .line 3227
    const/4 v0, 0x2

    invoke-direct {v7, v3, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChanged(Lcom/android/server/wallpaper/WallpaperData;I)V

    .line 3230
    :cond_16f
    return v1

    .line 3219
    .end local v1    # "bindSuccess":Z
    .local v4, "systemIsBoth":Z
    .restart local v14    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v15    # "systemIsStatic":Z
    .restart local v16    # "ident":J
    :catchall_170
    move-exception v0

    move/from16 v22, v4

    .end local v4    # "systemIsBoth":Z
    .restart local v22    # "systemIsBoth":Z
    :goto_173
    :try_start_173
    invoke-static/range {v16 .. v17}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3220
    nop

    .end local v10    # "userId":I
    .end local v11    # "shouldNotifyColors":Z
    .end local v12    # "shouldNotifyLockscreenColors":Z
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "name":Landroid/content/ComponentName;
    .end local p2    # "which":I
    .end local p3    # "userIdIn":I
    .end local p4    # "force":Z
    .end local p5    # "fromForeground":Z
    .end local p6    # "reply":Landroid/os/IRemoteCallback;
    throw v0

    .line 3131
    .end local v3    # "newWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v15    # "systemIsStatic":Z
    .end local v16    # "ident":J
    .end local v22    # "systemIsBoth":Z
    .restart local v10    # "userId":I
    .restart local v11    # "shouldNotifyColors":Z
    .restart local v12    # "shouldNotifyLockscreenColors":Z
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "name":Landroid/content/ComponentName;
    .restart local p2    # "which":I
    .restart local p3    # "userIdIn":I
    .restart local p4    # "force":Z
    .restart local p5    # "fromForeground":Z
    .restart local p6    # "reply":Landroid/os/IRemoteCallback;
    :cond_178
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wallpaper not yet initialized for user "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v10    # "userId":I
    .end local v11    # "shouldNotifyColors":Z
    .end local v12    # "shouldNotifyLockscreenColors":Z
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "name":Landroid/content/ComponentName;
    .end local p2    # "which":I
    .end local p3    # "userIdIn":I
    .end local p4    # "force":Z
    .end local p5    # "fromForeground":Z
    .end local p6    # "reply":Landroid/os/IRemoteCallback;
    throw v0

    .line 3221
    .end local v14    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v10    # "userId":I
    .restart local v11    # "shouldNotifyColors":Z
    .restart local v12    # "shouldNotifyLockscreenColors":Z
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "name":Landroid/content/ComponentName;
    .restart local p2    # "which":I
    .restart local p3    # "userIdIn":I
    .restart local p4    # "force":Z
    .restart local p5    # "fromForeground":Z
    .restart local p6    # "reply":Landroid/os/IRemoteCallback;
    :goto_18f
    monitor-exit v13
    :try_end_190
    .catchall {:try_start_173 .. :try_end_190} :catchall_75

    throw v0
.end method

.method private supportsMultiDisplay(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Z
    .registers 4
    .param p1, "connection"    # Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 743
    const/4 v0, 0x0

    if-eqz p1, :cond_12

    .line 744
    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    nop

    if-eqz v1, :cond_10

    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    .line 745
    invoke-virtual {v1}, Landroid/app/WallpaperInfo;->supportsMultipleDisplays()Z

    move-result v1

    if-eqz v1, :cond_11

    :cond_10
    const/4 v0, 0x1

    .line 744
    :cond_11
    return v0

    .line 747
    :cond_12
    return v0
.end method

.method private updateCurrentWallpapers(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 4
    .param p1, "newWallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 3436
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    iget v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    if-ne v0, v1, :cond_e

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_e
    goto :goto_27

    .line 3439
    :cond_f
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_17

    .line 3440
    iput-object p1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    goto :goto_26

    .line 3441
    :cond_17
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1f

    .line 3442
    iput-object p1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    goto :goto_26

    .line 3443
    :cond_1f
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_26

    .line 3444
    iput-object p1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastLockWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    .line 3446
    :cond_26
    :goto_26
    return-void

    .line 3437
    :goto_27
    return-void
.end method

.method private updateEngineFlags(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 4
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 3509
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-nez v0, :cond_5

    .line 3510
    return-void

    .line 3512
    :cond_5
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    new-instance v1, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda8;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V

    invoke-virtual {v0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 3524
    return-void
.end method

.method private updateFallbackConnection()V
    .registers 5

    .line 751
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    if-nez v0, :cond_9

    :cond_8
    goto :goto_4c

    .line 752
    :cond_9
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v0, v0, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 753
    .local v0, "systemConnection":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    iget-object v1, v1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 754
    .local v1, "fallbackConnection":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    if-nez v1, :cond_1b

    .line 755
    const-string v2, "WallpaperManagerService"

    const-string v3, "Fallback wallpaper connection has not been created yet!!"

    invoke-static {v2, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 756
    return-void

    .line 758
    :cond_1b
    invoke-direct {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->supportsMultiDisplay(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 759
    invoke-static {v1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmDisplayConnector(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-eqz v2, :cond_4b

    .line 760
    new-instance v2, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda2;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 765
    invoke-static {v1}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$fgetmDisplayConnector(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)Landroid/util/SparseArray;

    move-result-object v2

    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    goto :goto_4b

    .line 768
    :cond_3b
    new-instance v2, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda3;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)V

    invoke-static {v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->-$$Nest$mappendConnectorWithCondition(Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;Ljava/util/function/Predicate;)V

    .line 772
    new-instance v2, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda4;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;)V

    invoke-virtual {v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 778
    :cond_4b
    :goto_4b
    return-void

    .line 751
    .end local v0    # "systemConnection":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    .end local v1    # "fallbackConnection":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    :goto_4c
    return-void
.end method


# virtual methods
.method public addOnLocalColorsChangedListener(Landroid/app/ILocalWallpaperColorConsumer;Ljava/util/List;III)V
    .registers 9
    .param p1, "callback"    # Landroid/app/ILocalWallpaperColorConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p2    # Ljava/util/List;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "which"    # I
    .param p4, "userId"    # I
    .param p5, "displayId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/ILocalWallpaperColorConsumer;",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;III)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2646
    .local p2, "regions":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/RectF;>;"
    const/4 v0, 0x2

    if-eq p3, v0, :cond_6

    const/4 v0, 0x1

    if-ne p3, v0, :cond_7

    :cond_6
    goto :goto_f

    .line 2647
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "which should be either FLAG_LOCK or FLAG_SYSTEM"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2649
    :goto_f
    invoke-direct {p0, p3, p4, p5}, Lcom/android/server/wallpaper/WallpaperManagerService;->getEngine(III)Landroid/service/wallpaper/IWallpaperEngine;

    move-result-object v0

    .line 2650
    .local v0, "engine":Landroid/service/wallpaper/IWallpaperEngine;
    if-nez v0, :cond_16

    return-void

    .line 2651
    :cond_16
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2652
    :try_start_19
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLocalColorRepo:Lcom/android/server/wallpaper/LocalColorRepository;

    invoke-virtual {v2, p1, p2, p5}, Lcom/android/server/wallpaper/LocalColorRepository;->addAreas(Landroid/app/ILocalWallpaperColorConsumer;Ljava/util/List;I)V

    .line 2653
    monitor-exit v1
    :try_end_1f
    .catchall {:try_start_19 .. :try_end_1f} :catchall_23

    .line 2654
    invoke-interface {v0, p2}, Landroid/service/wallpaper/IWallpaperEngine;->addLocalColorsAreas(Ljava/util/List;)V

    .line 2655
    return-void

    .line 2653
    :catchall_23
    move-exception v2

    :try_start_24
    monitor-exit v1
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw v2
.end method

.method bindWallpaperComponentLocked(Landroid/content/ComponentName;ZZLcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)Z
    .registers 29
    .param p1, "componentName"    # Landroid/content/ComponentName;
    .param p2, "force"    # Z
    .param p3, "fromUser"    # Z
    .param p4, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p5, "reply"    # Landroid/os/IRemoteCallback;

    .line 3262
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bindWallpaperComponentLocked: componentName="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v5, "WallpaperManagerService"

    invoke-static {v5, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3265
    const/4 v6, 0x1

    if-nez p2, :cond_3d

    invoke-direct {v1, v2, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->changingToSame(Landroid/content/ComponentName;Lcom/android/server/wallpaper/WallpaperData;)Z

    move-result v0

    if-eqz v0, :cond_3d

    .line 3268
    :try_start_27
    const-string v0, "Changing to the same component, ignoring"

    invoke-static {v5, v0}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3270
    if-eqz v4, :cond_35

    const/4 v0, 0x0

    invoke-interface {v4, v0}, Landroid/os/IRemoteCallback;->sendResult(Landroid/os/Bundle;)V
    :try_end_32
    .catch Landroid/os/RemoteException; {:try_start_27 .. :try_end_32} :catch_33

    goto :goto_35

    .line 3271
    :catch_33
    move-exception v0

    goto :goto_36

    .line 3273
    :cond_35
    :goto_35
    goto :goto_3c

    .line 3271
    :goto_36
    nop

    .line 3272
    .local v0, "e":Landroid/os/RemoteException;
    const-string v7, "Failed to send callback"

    invoke-static {v5, v7, v0}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3274
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_3c
    return v6

    .line 3277
    :cond_3d
    new-instance v0, Lcom/android/server/utils/TimingsTraceAndSlog;

    invoke-direct {v0, v5}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>(Ljava/lang/String;)V

    move-object v7, v0

    .line 3278
    .local v7, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "WPMS.bindWallpaperComponentLocked-"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 3280
    const/4 v8, 0x0

    if-nez v2, :cond_64

    .line 3281
    :try_start_5a
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mDefaultWallpaperComponent:Landroid/content/ComponentName;
    :try_end_5c
    .catch Landroid/os/RemoteException; {:try_start_5a .. :try_end_5c} :catch_61
    .catchall {:try_start_5a .. :try_end_5c} :catchall_5e

    move-object v2, v0

    .end local p1    # "componentName":Landroid/content/ComponentName;
    .local v0, "componentName":Landroid/content/ComponentName;
    goto :goto_64

    .line 3415
    .end local v0    # "componentName":Landroid/content/ComponentName;
    .restart local p1    # "componentName":Landroid/content/ComponentName;
    :catchall_5e
    move-exception v0

    goto/16 :goto_2ae

    .line 3407
    :catch_61
    move-exception v0

    goto/16 :goto_283

    .line 3283
    .end local p1    # "componentName":Landroid/content/ComponentName;
    .local v2, "componentName":Landroid/content/ComponentName;
    :cond_64
    :goto_64
    :try_start_64
    iget v0, v3, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    move v15, v0

    .line 3284
    .local v15, "serviceUserId":I
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mIPackageManager:Landroid/content/pm/IPackageManager;

    const-wide/16 v9, 0x1080

    invoke-interface {v0, v2, v9, v10, v15}, Landroid/content/pm/IPackageManager;->getServiceInfo(Landroid/content/ComponentName;JI)Landroid/content/pm/ServiceInfo;

    move-result-object v0

    move-object v14, v0

    .line 3286
    .local v14, "si":Landroid/content/pm/ServiceInfo;
    if-nez v14, :cond_96

    .line 3288
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Attempted wallpaper "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " is unavailable"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8b
    .catch Landroid/os/RemoteException; {:try_start_64 .. :try_end_8b} :catch_93
    .catchall {:try_start_64 .. :try_end_8b} :catchall_90

    .line 3289
    nop

    .line 3415
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3289
    return v8

    .line 3415
    .end local v14    # "si":Landroid/content/pm/ServiceInfo;
    .end local v15    # "serviceUserId":I
    :catchall_90
    move-exception v0

    goto/16 :goto_2ae

    .line 3407
    :catch_93
    move-exception v0

    goto/16 :goto_283

    .line 3291
    .restart local v14    # "si":Landroid/content/pm/ServiceInfo;
    .restart local v15    # "serviceUserId":I
    :cond_96
    :try_start_96
    const-string v0, "android.permission.BIND_WALLPAPER"

    iget-object v9, v14, Landroid/content/pm/ServiceInfo;->permission:Ljava/lang/String;

    invoke-virtual {v0, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c1

    .line 3292
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Selected service does not have android.permission.BIND_WALLPAPER: "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3295
    .local v0, "msg":Ljava/lang/String;
    if-nez p3, :cond_bb

    .line 3298
    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b6
    .catch Landroid/os/RemoteException; {:try_start_96 .. :try_end_b6} :catch_93
    .catchall {:try_start_96 .. :try_end_b6} :catchall_90

    .line 3299
    nop

    .line 3415
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3299
    return v8

    .line 3296
    :cond_bb
    :try_start_bb
    new-instance v6, Ljava/lang/SecurityException;

    invoke-direct {v6, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v2    # "componentName":Landroid/content/ComponentName;
    .end local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p2    # "force":Z
    .end local p3    # "fromUser":Z
    .end local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local p5    # "reply":Landroid/os/IRemoteCallback;
    throw v6

    .line 3303
    .end local v0    # "msg":Ljava/lang/String;
    .restart local v2    # "componentName":Landroid/content/ComponentName;
    .restart local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p2    # "force":Z
    .restart local p3    # "fromUser":Z
    .restart local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local p5    # "reply":Landroid/os/IRemoteCallback;
    :cond_c1
    const/16 v16, 0x0

    .line 3305
    .local v16, "wi":Landroid/app/WallpaperInfo;
    new-instance v0, Landroid/content/Intent;

    const-string v9, "android.service.wallpaper.WallpaperService"

    invoke-direct {v0, v9}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    move-object v12, v0

    .line 3306
    .local v12, "intent":Landroid/content/Intent;
    if-eqz v2, :cond_179

    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    invoke-virtual {v2, v0}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_179

    .line 3309
    iget-object v9, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mIPackageManager:Landroid/content/pm/IPackageManager;

    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    .line 3311
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/content/Intent;->resolveTypeIfNeeded(Landroid/content/ContentResolver;)Ljava/lang/String;

    move-result-object v11

    .line 3310
    const-wide/16 v17, 0x80

    move-object v10, v12

    move-object v6, v12

    .end local v12    # "intent":Landroid/content/Intent;
    .local v6, "intent":Landroid/content/Intent;
    move-wide/from16 v12, v17

    move-object v8, v14

    .end local v14    # "si":Landroid/content/pm/ServiceInfo;
    .local v8, "si":Landroid/content/pm/ServiceInfo;
    move v14, v15

    invoke-interface/range {v9 .. v14}, Landroid/content/pm/IPackageManager;->queryIntentServices(Landroid/content/Intent;Ljava/lang/String;JI)Landroid/content/pm/ParceledListSlice;

    move-result-object v0

    .line 3312
    invoke-virtual {v0}, Landroid/content/pm/ParceledListSlice;->getList()Ljava/util/List;

    move-result-object v0

    move-object v9, v0

    .line 3313
    .local v9, "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    const/4 v0, 0x0

    move v10, v0

    .local v10, "i":I
    :goto_f4
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_152

    .line 3314
    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ResolveInfo;

    iget-object v0, v0, Landroid/content/pm/ResolveInfo;->serviceInfo:Landroid/content/pm/ServiceInfo;

    move-object v11, v0

    .line 3315
    .local v11, "rsi":Landroid/content/pm/ServiceInfo;
    iget-object v0, v11, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    iget-object v12, v8, Landroid/content/pm/ServiceInfo;->name:Ljava/lang/String;

    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14f

    iget-object v0, v11, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    iget-object v12, v8, Landroid/content/pm/ServiceInfo;->packageName:Ljava/lang/String;

    .line 3316
    invoke-virtual {v0, v12}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_115
    .catch Landroid/os/RemoteException; {:try_start_bb .. :try_end_115} :catch_93
    .catchall {:try_start_bb .. :try_end_115} :catchall_90

    if-eqz v0, :cond_14f

    .line 3318
    :try_start_117
    new-instance v0, Landroid/app/WallpaperInfo;

    iget-object v12, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/content/pm/ResolveInfo;

    invoke-direct {v0, v12, v13}, Landroid/app/WallpaperInfo;-><init>(Landroid/content/Context;Landroid/content/pm/ResolveInfo;)V
    :try_end_124
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_117 .. :try_end_124} :catch_129
    .catch Ljava/io/IOException; {:try_start_117 .. :try_end_124} :catch_127
    .catch Landroid/os/RemoteException; {:try_start_117 .. :try_end_124} :catch_93
    .catchall {:try_start_117 .. :try_end_124} :catchall_90

    move-object/from16 v16, v0

    .line 3331
    goto :goto_152

    .line 3325
    :catch_127
    move-exception v0

    goto :goto_12b

    .line 3319
    :catch_129
    move-exception v0

    goto :goto_13d

    .line 3325
    :goto_12b
    nop

    .line 3326
    .local v0, "e":Ljava/io/IOException;
    if-nez p3, :cond_137

    .line 3329
    :try_start_12e
    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_131
    .catch Landroid/os/RemoteException; {:try_start_12e .. :try_end_131} :catch_93
    .catchall {:try_start_12e .. :try_end_131} :catchall_90

    .line 3330
    nop

    .line 3415
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3330
    const/4 v5, 0x0

    return v5

    .line 3327
    :cond_137
    :try_start_137
    new-instance v12, Ljava/lang/IllegalArgumentException;

    invoke-direct {v12, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .end local v2    # "componentName":Landroid/content/ComponentName;
    .end local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p2    # "force":Z
    .end local p3    # "fromUser":Z
    .end local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local p5    # "reply":Landroid/os/IRemoteCallback;
    throw v12

    .line 3319
    .end local v0    # "e":Ljava/io/IOException;
    .restart local v2    # "componentName":Landroid/content/ComponentName;
    .restart local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p2    # "force":Z
    .restart local p3    # "fromUser":Z
    .restart local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local p5    # "reply":Landroid/os/IRemoteCallback;
    :goto_13d
    nop

    .line 3320
    .local v0, "e":Lorg/xmlpull/v1/XmlPullParserException;
    if-nez p3, :cond_149

    .line 3323
    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_143
    .catch Landroid/os/RemoteException; {:try_start_137 .. :try_end_143} :catch_93
    .catchall {:try_start_137 .. :try_end_143} :catchall_90

    .line 3324
    nop

    .line 3415
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3324
    const/4 v5, 0x0

    return v5

    .line 3321
    :cond_149
    :try_start_149
    new-instance v12, Ljava/lang/IllegalArgumentException;

    invoke-direct {v12, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .end local v2    # "componentName":Landroid/content/ComponentName;
    .end local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p2    # "force":Z
    .end local p3    # "fromUser":Z
    .end local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local p5    # "reply":Landroid/os/IRemoteCallback;
    throw v12

    .line 3313
    .end local v0    # "e":Lorg/xmlpull/v1/XmlPullParserException;
    .end local v11    # "rsi":Landroid/content/pm/ServiceInfo;
    .restart local v2    # "componentName":Landroid/content/ComponentName;
    .restart local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p2    # "force":Z
    .restart local p3    # "fromUser":Z
    .restart local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local p5    # "reply":Landroid/os/IRemoteCallback;
    :cond_14f
    add-int/lit8 v10, v10, 0x1

    goto :goto_f4

    .line 3335
    .end local v10    # "i":I
    :cond_152
    :goto_152
    if-nez v16, :cond_176

    .line 3336
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Selected service is not a wallpaper: "

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3338
    .local v0, "msg":Ljava/lang/String;
    if-nez p3, :cond_170

    .line 3341
    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_16a
    .catch Landroid/os/RemoteException; {:try_start_149 .. :try_end_16a} :catch_93
    .catchall {:try_start_149 .. :try_end_16a} :catchall_90

    .line 3342
    nop

    .line 3415
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3342
    const/4 v5, 0x0

    return v5

    .line 3339
    :cond_170
    :try_start_170
    new-instance v10, Ljava/lang/SecurityException;

    invoke-direct {v10, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v2    # "componentName":Landroid/content/ComponentName;
    .end local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p2    # "force":Z
    .end local p3    # "fromUser":Z
    .end local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local p5    # "reply":Landroid/os/IRemoteCallback;
    throw v10

    .line 3335
    .end local v0    # "msg":Ljava/lang/String;
    .restart local v2    # "componentName":Landroid/content/ComponentName;
    .restart local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p2    # "force":Z
    .restart local p3    # "fromUser":Z
    .restart local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local p5    # "reply":Landroid/os/IRemoteCallback;
    :cond_176
    move-object/from16 v0, v16

    goto :goto_17d

    .line 3306
    .end local v6    # "intent":Landroid/content/Intent;
    .end local v8    # "si":Landroid/content/pm/ServiceInfo;
    .end local v9    # "ris":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .restart local v12    # "intent":Landroid/content/Intent;
    .restart local v14    # "si":Landroid/content/pm/ServiceInfo;
    :cond_179
    move-object v6, v12

    move-object v8, v14

    .line 3346
    .end local v12    # "intent":Landroid/content/Intent;
    .end local v14    # "si":Landroid/content/pm/ServiceInfo;
    .restart local v6    # "intent":Landroid/content/Intent;
    .restart local v8    # "si":Landroid/content/pm/ServiceInfo;
    move-object/from16 v0, v16

    .end local v16    # "wi":Landroid/app/WallpaperInfo;
    .local v0, "wi":Landroid/app/WallpaperInfo;
    :goto_17d
    if-eqz v0, :cond_1c0

    invoke-virtual {v0}, Landroid/app/WallpaperInfo;->supportsAmbientMode()Z

    move-result v9

    if-eqz v9, :cond_1c0

    .line 3347
    iget-object v9, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mIPackageManager:Landroid/content/pm/IPackageManager;

    const-string v10, "android.permission.AMBIENT_WALLPAPER"

    .line 3348
    invoke-virtual {v0}, Landroid/app/WallpaperInfo;->getPackageName()Ljava/lang/String;

    move-result-object v11

    .line 3347
    invoke-interface {v9, v10, v11, v15}, Landroid/content/pm/IPackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v9

    .line 3351
    .local v9, "hasPrivilege":I
    if-eqz v9, :cond_1c0

    iget-object v10, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mIPackageManager:Landroid/content/pm/IPackageManager;

    const-string v11, "android.hardware.type.watch"

    .line 3352
    const/4 v12, 0x0

    invoke-interface {v10, v11, v12}, Landroid/content/pm/IPackageManager;->hasSystemFeature(Ljava/lang/String;I)Z

    move-result v10

    if-nez v10, :cond_1c0

    .line 3353
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Selected service does not have android.permission.AMBIENT_WALLPAPER: "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 3356
    .local v10, "msg":Ljava/lang/String;
    if-nez p3, :cond_1ba

    .line 3359
    invoke-static {v5, v10}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1b4
    .catch Landroid/os/RemoteException; {:try_start_170 .. :try_end_1b4} :catch_93
    .catchall {:try_start_170 .. :try_end_1b4} :catchall_90

    .line 3360
    nop

    .line 3415
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3360
    const/4 v5, 0x0

    return v5

    .line 3357
    :cond_1ba
    :try_start_1ba
    new-instance v11, Ljava/lang/SecurityException;

    invoke-direct {v11, v10}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .end local v2    # "componentName":Landroid/content/ComponentName;
    .end local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p2    # "force":Z
    .end local p3    # "fromUser":Z
    .end local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local p5    # "reply":Landroid/os/IRemoteCallback;
    throw v11

    .line 3364
    .end local v9    # "hasPrivilege":I
    .end local v10    # "msg":Ljava/lang/String;
    .restart local v2    # "componentName":Landroid/content/ComponentName;
    .restart local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p2    # "force":Z
    .restart local p3    # "fromUser":Z
    .restart local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local p5    # "reply":Landroid/os/IRemoteCallback;
    :cond_1c0
    invoke-static {}, Landroid/app/ActivityOptions;->makeBasic()Landroid/app/ActivityOptions;

    move-result-object v9

    .line 3365
    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Landroid/app/ActivityOptions;->setPendingIntentCreatorBackgroundActivityStartMode(I)Landroid/app/ActivityOptions;

    move-result-object v9

    .line 3367
    .local v9, "clientOptions":Landroid/app/ActivityOptions;
    iget-object v10, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    new-instance v11, Landroid/content/Intent;

    const-string v12, "android.intent.action.SET_WALLPAPER"

    invoke-direct {v11, v12}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v12, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    .line 3370
    const v13, 0x10401d4

    invoke-virtual {v12, v13}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v12

    .line 3368
    invoke-static {v11, v12}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v18

    .line 3371
    invoke-virtual {v9}, Landroid/app/ActivityOptions;->toBundle()Landroid/os/Bundle;

    move-result-object v20

    .line 3372
    invoke-static {v15}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v21

    .line 3367
    const/16 v17, 0x0

    const/high16 v19, 0x4000000

    move-object/from16 v16, v10

    invoke-static/range {v16 .. v21}, Landroid/app/PendingIntent;->getActivityAsUser(Landroid/content/Context;ILandroid/content/Intent;ILandroid/os/Bundle;Landroid/os/UserHandle;)Landroid/app/PendingIntent;

    move-result-object v10

    .line 3376
    .local v10, "clientIntent":Landroid/app/PendingIntent;
    iget-object v11, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mIPackageManager:Landroid/content/pm/IPackageManager;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v12

    iget v13, v3, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    move-object v14, v8

    move-object/from16 p1, v9

    .end local v8    # "si":Landroid/content/pm/ServiceInfo;
    .end local v9    # "clientOptions":Landroid/app/ActivityOptions;
    .restart local v14    # "si":Landroid/content/pm/ServiceInfo;
    .local p1, "clientOptions":Landroid/app/ActivityOptions;
    const-wide/32 v8, 0x10000000

    invoke-interface {v11, v12, v8, v9, v13}, Landroid/content/pm/IPackageManager;->getPackageUid(Ljava/lang/String;JI)I

    move-result v8

    .line 3378
    .local v8, "componentUid":I
    new-instance v9, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    invoke-direct {v9, v1, v0, v3, v8}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Landroid/app/WallpaperInfo;Lcom/android/server/wallpaper/WallpaperData;I)V

    .line 3379
    .local v9, "newConn":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    invoke-virtual {v6, v2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 3380
    const-string v11, "android.intent.extra.client_label"

    const v12, 0x1040a30

    invoke-virtual {v6, v11, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3382
    const-string v11, "android.intent.extra.client_intent"

    invoke-virtual {v6, v11, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 3383
    const v11, 0x22001001

    .line 3387
    .local v11, "bindFlags":I
    iget-object v12, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v12}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x111028b

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v12

    if-eqz v12, :cond_22d

    .line 3389
    const/high16 v12, 0x80000

    or-int/2addr v11, v12

    .line 3391
    :cond_22d
    iget-object v12, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    .line 3392
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getHandlerForBindingWallpaperLocked()Landroid/os/Handler;

    move-result-object v21

    new-instance v13, Landroid/os/UserHandle;

    invoke-direct {v13, v15}, Landroid/os/UserHandle;-><init>(I)V

    .line 3391
    move-object/from16 v17, v12

    move-object/from16 v18, v6

    move-object/from16 v19, v9

    move/from16 v20, v11

    move-object/from16 v22, v13

    invoke-virtual/range {v17 .. v22}, Landroid/content/Context;->bindServiceAsUser(Landroid/content/Intent;Landroid/content/ServiceConnection;ILandroid/os/Handler;Landroid/os/UserHandle;)Z

    move-result v12

    .line 3393
    .local v12, "bindSuccess":Z
    if-nez v12, :cond_26c

    .line 3394
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v0

    .end local v0    # "wi":Landroid/app/WallpaperInfo;
    .restart local v16    # "wi":Landroid/app/WallpaperInfo;
    const-string v0, "Unable to bind service: "

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3395
    .local v0, "msg":Ljava/lang/String;
    if-nez p3, :cond_266

    .line 3398
    invoke-static {v5, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_260
    .catch Landroid/os/RemoteException; {:try_start_1ba .. :try_end_260} :catch_93
    .catchall {:try_start_1ba .. :try_end_260} :catchall_90

    .line 3399
    nop

    .line 3415
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3399
    const/4 v5, 0x0

    return v5

    .line 3396
    :cond_266
    :try_start_266
    new-instance v13, Ljava/lang/IllegalArgumentException;

    invoke-direct {v13, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v2    # "componentName":Landroid/content/ComponentName;
    .end local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p2    # "force":Z
    .end local p3    # "fromUser":Z
    .end local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local p5    # "reply":Landroid/os/IRemoteCallback;
    throw v13

    .line 3401
    .end local v16    # "wi":Landroid/app/WallpaperInfo;
    .local v0, "wi":Landroid/app/WallpaperInfo;
    .restart local v2    # "componentName":Landroid/content/ComponentName;
    .restart local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p2    # "force":Z
    .restart local p3    # "fromUser":Z
    .restart local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local p5    # "reply":Landroid/os/IRemoteCallback;
    :cond_26c
    move-object/from16 v16, v0

    .end local v0    # "wi":Landroid/app/WallpaperInfo;
    .restart local v16    # "wi":Landroid/app/WallpaperInfo;
    invoke-direct {v1, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->maybeDetachLastWallpapers(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3402
    iput-object v2, v3, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    .line 3403
    iput-object v9, v3, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 3404
    iput-object v4, v9, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mReply:Landroid/os/IRemoteCallback;

    .line 3405
    invoke-direct {v1, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->updateCurrentWallpapers(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3406
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->updateFallbackConnection()V
    :try_end_27d
    .catch Landroid/os/RemoteException; {:try_start_266 .. :try_end_27d} :catch_93
    .catchall {:try_start_266 .. :try_end_27d} :catchall_90

    .line 3415
    .end local v6    # "intent":Landroid/content/Intent;
    .end local v8    # "componentUid":I
    .end local v9    # "newConn":Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;
    .end local v10    # "clientIntent":Landroid/app/PendingIntent;
    .end local v11    # "bindFlags":I
    .end local v12    # "bindSuccess":Z
    .end local v14    # "si":Landroid/content/pm/ServiceInfo;
    .end local v15    # "serviceUserId":I
    .end local v16    # "wi":Landroid/app/WallpaperInfo;
    .end local p1    # "clientOptions":Landroid/app/ActivityOptions;
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3416
    nop

    .line 3417
    const/4 v5, 0x1

    return v5

    .line 3407
    :goto_283
    nop

    .line 3408
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_284
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Remote exception for "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, "\n"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 3409
    .local v6, "msg":Ljava/lang/String;
    if-nez p3, :cond_2a8

    .line 3412
    invoke-static {v5, v6}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2a2
    .catchall {:try_start_284 .. :try_end_2a2} :catchall_90

    .line 3413
    nop

    .line 3415
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3413
    const/4 v5, 0x0

    return v5

    .line 3410
    :cond_2a8
    :try_start_2a8
    new-instance v5, Ljava/lang/IllegalArgumentException;

    invoke-direct {v5, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local v2    # "componentName":Landroid/content/ComponentName;
    .end local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p2    # "force":Z
    .end local p3    # "fromUser":Z
    .end local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local p5    # "reply":Landroid/os/IRemoteCallback;
    throw v5
    :try_end_2ae
    .catchall {:try_start_2a8 .. :try_end_2ae} :catchall_90

    .line 3415
    .end local v0    # "e":Landroid/os/RemoteException;
    .end local v6    # "msg":Ljava/lang/String;
    .restart local v2    # "componentName":Landroid/content/ComponentName;
    .restart local v7    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p2    # "force":Z
    .restart local p3    # "fromUser":Z
    .restart local p4    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local p5    # "reply":Landroid/os/IRemoteCallback;
    :goto_2ae
    invoke-virtual {v7}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3416
    throw v0
.end method

.method public clearWallpaper(Ljava/lang/String;II)V
    .registers 12
    .param p1, "callingPackage"    # Ljava/lang/String;
    .param p2, "which"    # I
    .param p3, "userId"    # I

    .line 1910
    const-string v0, "android.permission.SET_WALLPAPER"

    invoke-direct {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkPermission(Ljava/lang/String;)V

    .line 1911
    invoke-virtual {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->isWallpaperSupported(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-virtual {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->isSetWallpaperAllowed(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    :cond_11
    goto :goto_51

    .line 1914
    :cond_12
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    .line 1915
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v2

    const-string v6, "clearWallpaper"

    .line 1914
    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v7, 0x0

    move v3, p3

    invoke-static/range {v1 .. v7}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1917
    .end local p3    # "userId":I
    .local v0, "userId":I
    const/4 p3, 0x0

    .line 1918
    .local p3, "data":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 1919
    :try_start_28
    invoke-direct {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->isFromForegroundApp(Ljava/lang/String;)Z

    move-result v2

    .line 1920
    .local v2, "fromForeground":Z
    const/4 v3, 0x0

    invoke-direct {p0, p2, v0, v2, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperLocked(IIZLandroid/os/IRemoteCallback;)V

    .line 1922
    const/4 v3, 0x2

    if-ne p2, v3, :cond_3f

    .line 1923
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wallpaper/WallpaperData;

    move-object p3, v3

    goto :goto_3f

    .line 1928
    .end local v2    # "fromForeground":Z
    :catchall_3d
    move-exception v2

    goto :goto_4f

    .line 1925
    .restart local v2    # "fromForeground":Z
    :cond_3f
    :goto_3f
    const/4 v3, 0x1

    if-eq p2, v3, :cond_44

    if-nez p3, :cond_4d

    .line 1926
    :cond_44
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wallpaper/WallpaperData;

    move-object p3, v3

    .line 1928
    .end local v2    # "fromForeground":Z
    :cond_4d
    monitor-exit v1

    .line 1929
    return-void

    .line 1928
    :goto_4f
    monitor-exit v1
    :try_end_50
    .catchall {:try_start_28 .. :try_end_50} :catchall_3d

    throw v2

    .line 1912
    .end local v0    # "userId":I
    .local p3, "userId":I
    :goto_51
    return-void
.end method

.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 7
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 3880
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const-string v1, "WallpaperManagerService"

    invoke-static {v0, v1, p2}, Lcom/android/internal/util/DumpUtils;->checkDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    if-nez v0, :cond_b

    return-void

    .line 3882
    :cond_b
    const-string v0, "mDefaultWallpaperComponent="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mDefaultWallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3883
    const-string v0, "mImageWallpaper="

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 3885
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 3886
    :try_start_22
    const-string v1, "System wallpaper state:"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3887
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_28
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_40

    .line 3888
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wallpaper/WallpaperData;

    invoke-direct {p0, v2, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->dumpWallpaper(Lcom/android/server/wallpaper/WallpaperData;Ljava/io/PrintWriter;)V

    .line 3887
    add-int/lit8 v1, v1, 0x1

    goto :goto_28

    .line 3898
    .end local v1    # "i":I
    :catchall_3e
    move-exception v1

    goto :goto_6e

    .line 3887
    .restart local v1    # "i":I
    :cond_40
    nop

    .line 3890
    .end local v1    # "i":I
    const-string v1, "Lock wallpaper state:"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3891
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_47
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_5d

    .line 3892
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wallpaper/WallpaperData;

    invoke-direct {p0, v2, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->dumpWallpaper(Lcom/android/server/wallpaper/WallpaperData;Ljava/io/PrintWriter;)V

    .line 3891
    add-int/lit8 v1, v1, 0x1

    goto :goto_47

    :cond_5d
    nop

    .line 3894
    .end local v1    # "i":I
    const-string v1, "Fallback wallpaper state:"

    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 3895
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    if-eqz v1, :cond_6c

    .line 3896
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mFallbackWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-direct {p0, v1, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->dumpWallpaper(Lcom/android/server/wallpaper/WallpaperData;Ljava/io/PrintWriter;)V

    .line 3898
    :cond_6c
    monitor-exit v0

    .line 3899
    return-void

    .line 3898
    :goto_6e
    monitor-exit v0
    :try_end_6f
    .catchall {:try_start_22 .. :try_end_6f} :catchall_3e

    throw v1
.end method

.method protected finalize()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 1600
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 1601
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_4
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 1602
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    .line 1603
    .local v1, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v2, v1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperObserver:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;

    invoke-virtual {v2}, Landroid/os/FileObserver;->stopWatching()V

    .line 1601
    .end local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_1c
    nop

    .line 1605
    .end local v0    # "i":I
    return-void
.end method

.method getAdjustedWallpaperColorsOnDimming(Lcom/android/server/wallpaper/WallpaperData;)Landroid/app/WallpaperColors;
    .registers 9
    .param p1, "wallpaperData"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 2864
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2865
    :try_start_3
    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    .line 2867
    .local v1, "wallpaperColors":Landroid/app/WallpaperColors;
    if-eqz v1, :cond_33

    .line 2868
    invoke-virtual {v1}, Landroid/app/WallpaperColors;->getColorHints()I

    move-result v2

    and-int/lit8 v2, v2, 0x4

    if-nez v2, :cond_33

    iget v2, p1, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_33

    .line 2870
    invoke-virtual {v1}, Landroid/app/WallpaperColors;->getColorHints()I

    move-result v2

    and-int/lit8 v2, v2, -0x2

    and-int/lit8 v2, v2, -0x3

    .line 2873
    .local v2, "adjustedColorHints":I
    new-instance v3, Landroid/app/WallpaperColors;

    .line 2874
    invoke-virtual {v1}, Landroid/app/WallpaperColors;->getPrimaryColor()Landroid/graphics/Color;

    move-result-object v4

    invoke-virtual {v1}, Landroid/app/WallpaperColors;->getSecondaryColor()Landroid/graphics/Color;

    move-result-object v5

    .line 2875
    invoke-virtual {v1}, Landroid/app/WallpaperColors;->getTertiaryColor()Landroid/graphics/Color;

    move-result-object v6

    invoke-direct {v3, v4, v5, v6, v2}, Landroid/app/WallpaperColors;-><init>(Landroid/graphics/Color;Landroid/graphics/Color;Landroid/graphics/Color;I)V

    monitor-exit v0

    .line 2873
    return-object v3

    .line 2878
    .end local v1    # "wallpaperColors":Landroid/app/WallpaperColors;
    .end local v2    # "adjustedColorHints":I
    :catchall_31
    move-exception v1

    goto :goto_35

    .line 2877
    .restart local v1    # "wallpaperColors":Landroid/app/WallpaperColors;
    :cond_33
    monitor-exit v0

    return-object v1

    .line 2878
    .end local v1    # "wallpaperColors":Landroid/app/WallpaperColors;
    :goto_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_3 .. :try_end_36} :catchall_31

    throw v1
.end method

.method public getBitmapCrop(Landroid/graphics/Point;[ILjava/util/List;)Landroid/graphics/Rect;
    .registers 7
    .param p1, "bitmapSize"    # Landroid/graphics/Point;
    .param p2, "screenOrientations"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Point;",
            "[I",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)",
            "Landroid/graphics/Rect;"
        }
    .end annotation

    .line 2321
    .local p3, "crops":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v0

    if-eqz v0, :cond_15

    .line 2325
    invoke-direct {p0, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService;->getCropMap([ILjava/util/List;)Landroid/util/SparseArray;

    move-result-object v0

    .line 2326
    .local v0, "cropMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wallpaper/WallpaperCropper;->getDefaultCrops(Landroid/util/SparseArray;Landroid/graphics/Point;)Landroid/util/SparseArray;

    move-result-object v1

    .line 2327
    .local v1, "defaultCrops":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    invoke-static {v1}, Lcom/android/server/wallpaper/WallpaperCropper;->getTotalCrop(Landroid/util/SparseArray;)Landroid/graphics/Rect;

    move-result-object v2

    return-object v2

    .line 2322
    .end local v0    # "cropMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .end local v1    # "defaultCrops":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    :cond_15
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method should only be called with the multi crop flag enabled"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getBitmapCrops(Ljava/util/List;IZI)Ljava/util/List;
    .registers 16
    .param p2, "which"    # I
    .param p3, "originalBitmap"    # Z
    .param p4, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;IZI)",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 2264
    .local p1, "displaySizes":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Point;>;"
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    .line 2265
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const-string v5, "getBitmapCrop"

    .line 2264
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x0

    move v2, p4

    invoke-static/range {v0 .. v6}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result p4

    .line 2266
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2267
    :try_start_15
    const-string v1, "android.permission.READ_WALLPAPER_INTERNAL"

    invoke-direct {p0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkPermission(Ljava/lang/String;)V

    .line 2268
    const/4 v1, 0x2

    if-ne p2, v1, :cond_29

    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    goto :goto_31

    .line 2302
    :catchall_26
    move-exception v1

    goto/16 :goto_cf

    .line 2269
    :cond_29
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    :goto_31
    nop

    .line 2270
    .local v1, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v2, 0x0

    if-eqz v1, :cond_3f

    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    iget-object v4, v1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {v3, v4}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_41

    :cond_3f
    goto/16 :goto_cd

    .line 2273
    :cond_41
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    .line 2274
    invoke-virtual {v3, v1}, Lcom/android/server/wallpaper/WallpaperCropper;->getRelativeCropHints(Lcom/android/server/wallpaper/WallpaperData;)Landroid/util/SparseArray;

    move-result-object v3

    .line 2275
    .local v3, "relativeSuggestedCrops":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    new-instance v4, Landroid/graphics/Point;

    iget-object v5, v1, Lcom/android/server/wallpaper/WallpaperData;->cropHint:Landroid/graphics/Rect;

    .line 2276
    invoke-virtual {v5}, Landroid/graphics/Rect;->width()I

    move-result v5

    int-to-float v5, v5

    iget v6, v1, Lcom/android/server/wallpaper/WallpaperData;->mSampleSize:F

    div-float/2addr v5, v6

    const/high16 v6, 0x3f000000    # 0.5f

    add-float/2addr v5, v6

    float-to-int v5, v5

    iget-object v7, v1, Lcom/android/server/wallpaper/WallpaperData;->cropHint:Landroid/graphics/Rect;

    .line 2277
    invoke-virtual {v7}, Landroid/graphics/Rect;->height()I

    move-result v7

    int-to-float v7, v7

    iget v8, v1, Lcom/android/server/wallpaper/WallpaperData;->mSampleSize:F

    div-float/2addr v7, v8

    add-float/2addr v7, v6

    float-to-int v6, v7

    invoke-direct {v4, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    .line 2278
    .local v4, "croppedBitmapSize":Landroid/graphics/Point;
    const/4 v5, 0x0

    invoke-virtual {v4, v5, v5}, Landroid/graphics/Point;->equals(II)Z

    move-result v6

    if-eqz v6, :cond_6f

    .line 2282
    monitor-exit v0

    return-object v2

    .line 2284
    :cond_6f
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    .line 2285
    invoke-virtual {v2, v3, v4}, Lcom/android/server/wallpaper/WallpaperCropper;->getDefaultCrops(Landroid/util/SparseArray;Landroid/graphics/Point;)Landroid/util/SparseArray;

    move-result-object v2

    .line 2286
    .local v2, "relativeDefaultCrops":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    new-instance v6, Landroid/util/SparseArray;

    invoke-direct {v6}, Landroid/util/SparseArray;-><init>()V

    .line 2287
    .local v6, "adjustedRelativeSuggestedCrops":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    const/4 v7, 0x0

    .local v7, "i":I
    :goto_7b
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v8

    if-ge v7, v8, :cond_97

    .line 2288
    invoke-virtual {v2, v7}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v8

    .line 2289
    .local v8, "key":I
    invoke-virtual {v3, v8}, Landroid/util/SparseArray;->contains(I)Z

    move-result v9

    if-eqz v9, :cond_94

    .line 2290
    invoke-virtual {v2, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Rect;

    invoke-virtual {v6, v8, v9}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2287
    .end local v8    # "key":I
    :cond_94
    add-int/lit8 v7, v7, 0x1

    goto :goto_7b

    :cond_97
    nop

    .line 2293
    .end local v7    # "i":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 2294
    .local v7, "result":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-static {v8}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v8

    const/4 v9, 0x1

    if-ne v8, v9, :cond_a9

    move v5, v9

    .line 2296
    .local v5, "rtl":Z
    :cond_a9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_ad
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_c4

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/graphics/Point;

    .line 2297
    .local v9, "displaySize":Landroid/graphics/Point;
    iget-object v10, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    invoke-virtual {v10, v9, v4, v6, v5}, Lcom/android/server/wallpaper/WallpaperCropper;->getCrop(Landroid/graphics/Point;Landroid/graphics/Point;Landroid/util/SparseArray;Z)Landroid/graphics/Rect;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2299
    nop

    .end local v9    # "displaySize":Landroid/graphics/Point;
    goto :goto_ad

    .line 2300
    :cond_c4
    if-eqz p3, :cond_cb

    invoke-static {v1, v7}, Lcom/android/server/wallpaper/WallpaperCropper;->getOriginalCropHints(Lcom/android/server/wallpaper/WallpaperData;Ljava/util/List;)Ljava/util/List;

    move-result-object v8

    move-object v7, v8

    .line 2301
    :cond_cb
    monitor-exit v0

    return-object v7

    .line 2271
    .end local v2    # "relativeDefaultCrops":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .end local v3    # "relativeSuggestedCrops":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .end local v4    # "croppedBitmapSize":Landroid/graphics/Point;
    .end local v5    # "rtl":Z
    .end local v6    # "adjustedRelativeSuggestedCrops":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .end local v7    # "result":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    :goto_cd
    monitor-exit v0

    return-object v2

    .line 2302
    .end local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :goto_cf
    monitor-exit v0
    :try_end_d0
    .catchall {:try_start_15 .. :try_end_d0} :catchall_26

    throw v1
.end method

.method getCurrentWallpaperData(II)Lcom/android/server/wallpaper/WallpaperData;
    .registers 6
    .param p1, "which"    # I
    .param p2, "userId"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 1496
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1498
    const/4 v1, 0x1

    nop

    if-ne p1, v1, :cond_c

    :try_start_7
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    goto :goto_e

    .line 1500
    :catchall_a
    move-exception v1

    goto :goto_17

    .line 1498
    :cond_c
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    :goto_e
    nop

    .line 1499
    .local v1, "wallpaperDataMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/wallpaper/WallpaperData;>;"
    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wallpaper/WallpaperData;

    monitor-exit v0

    return-object v2

    .line 1500
    .end local v1    # "wallpaperDataMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/wallpaper/WallpaperData;>;"
    :goto_17
    monitor-exit v0
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_a

    throw v1
.end method

.method public getFutureBitmapCrops(Landroid/graphics/Point;Ljava/util/List;[ILjava/util/List;)Ljava/util/List;
    .registers 12
    .param p1, "bitmapSize"    # Landroid/graphics/Point;
    .param p3, "screenOrientations"    # [I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Point;",
            "Ljava/util/List<",
            "Landroid/graphics/Point;",
            ">;[I",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;"
        }
    .end annotation

    .line 2308
    .local p2, "displaySizes":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Point;>;"
    .local p4, "crops":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    invoke-direct {p0, p3, p4}, Lcom/android/server/wallpaper/WallpaperManagerService;->getCropMap([ILjava/util/List;)Landroid/util/SparseArray;

    move-result-object v0

    .line 2309
    .local v0, "cropMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    invoke-virtual {v1, v0, p1}, Lcom/android/server/wallpaper/WallpaperCropper;->getDefaultCrops(Landroid/util/SparseArray;Landroid/graphics/Point;)Landroid/util/SparseArray;

    move-result-object v1

    .line 2310
    .local v1, "defaultCrops":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2311
    .local v2, "result":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1b

    goto :goto_1c

    :cond_1b
    const/4 v4, 0x0

    :goto_1c
    move v3, v4

    .line 2313
    .local v3, "rtl":Z
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_21
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_37

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/graphics/Point;

    .line 2314
    .local v5, "displaySize":Landroid/graphics/Point;
    iget-object v6, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    invoke-virtual {v6, v5, p1, v1, v3}, Lcom/android/server/wallpaper/WallpaperCropper;->getCrop(Landroid/graphics/Point;Landroid/graphics/Point;Landroid/util/SparseArray;Z)Landroid/graphics/Rect;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2315
    .end local v5    # "displaySize":Landroid/graphics/Point;
    goto :goto_21

    .line 2316
    :cond_37
    return-object v2
.end method

.method public getHeightHint(I)I
    .registers 6
    .param p1, "displayId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2125
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2126
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    invoke-virtual {v1, p1}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->isValidDisplay(I)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 2129
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    .line 2130
    .local v1, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    if-eqz v1, :cond_25

    .line 2131
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    .line 2132
    invoke-virtual {v2, p1}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->getDisplayDataOrCreate(I)Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;

    move-result-object v2

    .line 2133
    .local v2, "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    iget v3, v2, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mHeight:I

    monitor-exit v0

    return v3

    .line 2137
    .end local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v2    # "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    :catchall_23
    move-exception v1

    goto :goto_3f

    .line 2135
    .restart local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_25
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 2127
    .end local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_28
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot find display with id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "displayId":I
    throw v1

    .line 2137
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "displayId":I
    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_23

    throw v1
.end method

.method public getName()Ljava/lang/String;
    .registers 4

    .line 1680
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_1b

    .line 1683
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1684
    :try_start_b
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    iget-object v1, v1, Lcom/android/server/wallpaper/WallpaperData;->name:Ljava/lang/String;

    monitor-exit v0

    return-object v1

    .line 1685
    :catchall_18
    move-exception v1

    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_b .. :try_end_1a} :catchall_18

    throw v1

    .line 1681
    :cond_1b
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "getName() can only be called from the system process"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getWallpaper(Ljava/lang/String;Landroid/app/IWallpaperManagerCallback;ILandroid/os/Bundle;I)Landroid/os/ParcelFileDescriptor;
    .registers 14
    .param p1, "callingPkg"    # Ljava/lang/String;
    .param p2, "cb"    # Landroid/app/IWallpaperManagerCallback;
    .param p3, "which"    # I
    .param p4, "outParams"    # Landroid/os/Bundle;
    .param p5, "wallpaperUserId"    # I
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 2202
    const/4 v2, 0x0

    const/4 v7, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    move v6, p5

    invoke-virtual/range {v0 .. v7}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperWithFeature(Ljava/lang/String;Ljava/lang/String;Landroid/app/IWallpaperManagerCallback;ILandroid/os/Bundle;IZ)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    return-object v0
.end method

.method public getWallpaperColors(III)Landroid/app/WallpaperColors;
    .registers 13
    .param p1, "which"    # I
    .param p2, "userId"    # I
    .param p3, "displayId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2822
    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eq p1, v1, :cond_6

    if-ne p1, v0, :cond_7

    :cond_6
    goto :goto_f

    .line 2823
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "which should be either FLAG_LOCK or FLAG_SYSTEM"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2825
    :goto_f
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v2

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v3

    const-string v7, "getWallpaperColors"

    const/4 v8, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    move v4, p2

    invoke-static/range {v2 .. v8}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 2828
    const/4 v2, 0x0

    .line 2831
    .local v2, "wallpaperData":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 2832
    if-ne p1, v1, :cond_33

    .line 2833
    :try_start_27
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    move-object v2, v1

    goto :goto_33

    .line 2847
    :catchall_31
    move-exception v0

    goto :goto_55

    .line 2838
    :cond_33
    :goto_33
    if-nez v2, :cond_3a

    .line 2839
    invoke-direct {p0, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService;->findWallpaperAtDisplay(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v1

    move-object v2, v1

    .line 2842
    :cond_3a
    if-nez v2, :cond_3f

    .line 2843
    monitor-exit v3

    const/4 v0, 0x0

    return-object v0

    .line 2845
    :cond_3f
    iget-object v1, v2, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    if-eqz v1, :cond_47

    iget-boolean v1, v2, Lcom/android/server/wallpaper/WallpaperData;->mIsColorExtractedFromDim:Z

    if-eqz v1, :cond_48

    :cond_47
    goto :goto_49

    :cond_48
    const/4 v0, 0x0

    :goto_49
    nop

    .line 2847
    .local v0, "shouldExtract":Z
    monitor-exit v3
    :try_end_4b
    .catchall {:try_start_27 .. :try_end_4b} :catchall_31

    .line 2849
    if-eqz v0, :cond_50

    .line 2850
    invoke-direct {p0, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->extractColors(Lcom/android/server/wallpaper/WallpaperData;)Z

    .line 2853
    :cond_50
    invoke-virtual {p0, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->getAdjustedWallpaperColorsOnDimming(Lcom/android/server/wallpaper/WallpaperData;)Landroid/app/WallpaperColors;

    move-result-object v1

    return-object v1

    .line 2847
    .end local v0    # "shouldExtract":Z
    :goto_55
    :try_start_55
    monitor-exit v3
    :try_end_56
    .catchall {:try_start_55 .. :try_end_56} :catchall_31

    throw v0
.end method

.method public getWallpaperDimAmount()F
    .registers 5

    .line 2791
    const-string v0, "android.permission.SET_WALLPAPER_DIM_AMOUNT"

    invoke-direct {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkPermission(Ljava/lang/String;)V

    .line 2792
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2793
    :try_start_8
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    iget v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    .line 2794
    .local v1, "data":Lcom/android/server/wallpaper/WallpaperData;
    if-nez v1, :cond_2c

    .line 2795
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wallpaper/WallpaperData;

    move-object v1, v2

    .line 2796
    if-nez v1, :cond_2c

    .line 2797
    const-string v2, "WallpaperManagerService"

    const-string v3, "getWallpaperDimAmount: wallpaperData is null"

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2798
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 2802
    .end local v1    # "data":Lcom/android/server/wallpaper/WallpaperData;
    :catchall_2a
    move-exception v1

    goto :goto_30

    .line 2801
    .restart local v1    # "data":Lcom/android/server/wallpaper/WallpaperData;
    :cond_2c
    iget v2, v1, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    monitor-exit v0

    return v2

    .line 2802
    .end local v1    # "data":Lcom/android/server/wallpaper/WallpaperData;
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_8 .. :try_end_31} :catchall_2a

    throw v1
.end method

.method public getWallpaperIdForUser(II)I
    .registers 10
    .param p1, "which"    # I
    .param p2, "userId"    # I

    .line 2382
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    .line 2383
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const-string v5, "getWallpaperIdForUser"

    .line 2382
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x0

    move v2, p2

    invoke-static/range {v0 .. v6}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 2385
    const/4 v0, 0x1

    const/4 v1, 0x2

    if-eq p1, v0, :cond_18

    if-ne p1, v1, :cond_19

    :cond_18
    goto :goto_21

    .line 2386
    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Must specify exactly one kind of wallpaper"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2390
    :goto_21
    if-ne p1, v1, :cond_26

    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    goto :goto_28

    :cond_26
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    .line 2391
    .local v0, "map":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/wallpaper/WallpaperData;>;"
    :goto_28
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2392
    :try_start_2b
    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wallpaper/WallpaperData;

    .line 2393
    .local v2, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    if-eqz v2, :cond_39

    .line 2394
    iget v3, v2, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    monitor-exit v1

    return v3

    .line 2396
    .end local v2    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :catchall_37
    move-exception v2

    goto :goto_3d

    .line 2393
    .restart local v2    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_39
    nop

    .line 2396
    .end local v2    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    monitor-exit v1

    .line 2397
    const/4 v1, -0x1

    return v1

    .line 2396
    :goto_3d
    monitor-exit v1
    :try_end_3e
    .catchall {:try_start_2b .. :try_end_3e} :catchall_37

    throw v2
.end method

.method public getWallpaperInfo(I)Landroid/app/WallpaperInfo;
    .registers 3
    .param p1, "userId"    # I

    .line 2336
    const/4 v0, 0x1

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperInfoWithFlags(II)Landroid/app/WallpaperInfo;

    move-result-object v0

    return-object v0
.end method

.method public getWallpaperInfoFile(I)Landroid/os/ParcelFileDescriptor;
    .registers 7
    .param p1, "userId"    # I

    .line 2363
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2365
    const/4 v1, 0x0

    :try_start_4
    new-instance v2, Ljava/io/File;

    invoke-static {p1}, Lcom/android/server/wallpaper/WallpaperUtils;->getWallpaperDir(I)Ljava/io/File;

    move-result-object v3

    const-string v4, "wallpaper_info.xml"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2367
    .local v2, "file":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3
    :try_end_13
    .catch Ljava/io/FileNotFoundException; {:try_start_4 .. :try_end_13} :catch_21
    .catchall {:try_start_4 .. :try_end_13} :catchall_17

    if-nez v3, :cond_19

    .line 2368
    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_17

    return-object v1

    .line 2377
    .end local v2    # "file":Ljava/io/File;
    :catchall_17
    move-exception v1

    goto :goto_2d

    .line 2371
    .restart local v2    # "file":Ljava/io/File;
    :cond_19
    const/high16 v3, 0x10000000

    :try_start_1b
    invoke-static {v2, v3}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v1
    :try_end_1f
    .catch Ljava/io/FileNotFoundException; {:try_start_1b .. :try_end_1f} :catch_21
    .catchall {:try_start_1b .. :try_end_1f} :catchall_17

    :try_start_1f
    monitor-exit v0

    return-object v1

    .line 2372
    .end local v2    # "file":Ljava/io/File;
    :catch_21
    move-exception v2

    nop

    .line 2374
    .local v2, "e":Ljava/io/FileNotFoundException;
    const-string v3, "WallpaperManagerService"

    const-string v4, "Error getting wallpaper info file"

    invoke-static {v3, v4, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2376
    nop

    .end local v2    # "e":Ljava/io/FileNotFoundException;
    monitor-exit v0

    return-object v1

    .line 2377
    :goto_2d
    monitor-exit v0
    :try_end_2e
    .catchall {:try_start_1f .. :try_end_2e} :catchall_17

    throw v1
.end method

.method public getWallpaperInfoWithFlags(II)Landroid/app/WallpaperInfo;
    .registers 10
    .param p1, "which"    # I
    .param p2, "userId"    # I

    .line 2342
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    .line 2343
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const-string v5, "getWallpaperInfo"

    .line 2342
    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x0

    move v2, p2

    invoke-static/range {v0 .. v6}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 2344
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2345
    const/4 v1, 0x2

    if-ne p1, v1, :cond_23

    :try_start_18
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    goto :goto_2b

    .line 2357
    :catchall_21
    move-exception v1

    goto :goto_61

    .line 2346
    :cond_23
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    :goto_2b
    nop

    .line 2347
    .local v1, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v2, 0x0

    if-eqz v1, :cond_39

    iget-object v3, v1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v3, :cond_39

    iget-object v3, v1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v3, v3, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    if-nez v3, :cond_3a

    :cond_39
    goto :goto_5f

    .line 2351
    :cond_3a
    iget-object v3, v1, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v3, v3, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    .line 2352
    .local v3, "info":Landroid/app/WallpaperInfo;
    const-string v4, "android.permission.READ_WALLPAPER_INTERNAL"

    invoke-direct {p0, v4}, Lcom/android/server/wallpaper/WallpaperManagerService;->hasPermission(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5d

    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mPackageManagerInternal:Landroid/content/pm/PackageManagerInternal;

    .line 2354
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v5

    invoke-virtual {v3}, Landroid/app/WallpaperInfo;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    .line 2353
    invoke-virtual {v4, v5, v6}, Landroid/content/pm/PackageManagerInternal;->canQueryPackage(ILjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5b

    goto :goto_5d

    .line 2357
    .end local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v3    # "info":Landroid/app/WallpaperInfo;
    :cond_5b
    monitor-exit v0

    .line 2358
    return-object v2

    .line 2355
    .restart local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v3    # "info":Landroid/app/WallpaperInfo;
    :cond_5d
    :goto_5d
    monitor-exit v0

    return-object v3

    .line 2349
    .end local v3    # "info":Landroid/app/WallpaperInfo;
    :goto_5f
    monitor-exit v0

    return-object v2

    .line 2357
    .end local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :goto_61
    monitor-exit v0
    :try_end_62
    .catchall {:try_start_18 .. :try_end_62} :catchall_21

    throw v1
.end method

.method getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;
    .registers 8
    .param p1, "userId"    # I
    .param p2, "which"    # I

    .line 3694
    const/4 v0, 0x2

    if-ne p2, v0, :cond_6

    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    goto :goto_8

    :cond_6
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    .line 3695
    .local v1, "whichSet":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/wallpaper/WallpaperData;>;"
    :goto_8
    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wallpaper/WallpaperData;

    .line 3696
    .local v2, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    if-nez v2, :cond_43

    .line 3701
    if-ne p2, v0, :cond_14

    move v3, v0

    goto :goto_15

    :cond_14
    const/4 v3, 0x3

    .line 3702
    .local v3, "whichLoad":I
    :goto_15
    const/4 v4, 0x0

    invoke-direct {p0, p1, v4, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->loadSettingsLocked(IZI)V

    .line 3703
    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v2, v4

    check-cast v2, Lcom/android/server/wallpaper/WallpaperData;

    .line 3704
    if-nez v2, :cond_43

    .line 3708
    if-ne p2, v0, :cond_30

    .line 3709
    new-instance v4, Lcom/android/server/wallpaper/WallpaperData;

    invoke-direct {v4, p1, v0}, Lcom/android/server/wallpaper/WallpaperData;-><init>(II)V

    move-object v2, v4

    .line 3710
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_43

    .line 3714
    :cond_30
    const-string v0, "WallpaperManagerService"

    const-string v4, "Didn\'t find wallpaper in non-lock case!"

    invoke-static {v0, v4}, Landroid/util/Slog;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 3715
    new-instance v0, Lcom/android/server/wallpaper/WallpaperData;

    const/4 v4, 0x1

    invoke-direct {v0, p1, v4}, Lcom/android/server/wallpaper/WallpaperData;-><init>(II)V

    move-object v2, v0

    .line 3716
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 3720
    .end local v3    # "whichLoad":I
    :cond_43
    :goto_43
    return-object v2
.end method

.method public getWallpaperWithFeature(Ljava/lang/String;Ljava/lang/String;Landroid/app/IWallpaperManagerCallback;ILandroid/os/Bundle;IZ)Landroid/os/ParcelFileDescriptor;
    .registers 27
    .param p1, "callingPkg"    # Ljava/lang/String;
    .param p2, "callingFeatureId"    # Ljava/lang/String;
    .param p3, "cb"    # Landroid/app/IWallpaperManagerCallback;
    .param p4, "which"    # I
    .param p5, "outParams"    # Landroid/os/Bundle;
    .param p6, "wallpaperUserId"    # I
    .param p7, "getCropped"    # Z

    .line 2210
    move-object/from16 v1, p0

    move-object/from16 v2, p3

    move/from16 v3, p4

    move-object/from16 v4, p5

    const-string v0, "android.permission.READ_WALLPAPER_INTERNAL"

    invoke-direct {v1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->hasPermission(Ljava/lang/String;)Z

    move-result v0

    const/4 v5, 0x1

    const/4 v6, 0x0

    nop

    if-nez v0, :cond_1e

    const-string v0, "android.permission.MANAGE_EXTERNAL_STORAGE"

    .line 2211
    invoke-direct {v1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->hasPermission(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_1e

    :cond_1c
    move v0, v6

    goto :goto_1f

    :cond_1e
    :goto_1e
    move v0, v5

    :goto_1f
    move v7, v0

    .line 2212
    .local v7, "hasPrivilege":Z
    if-nez v7, :cond_3d

    .line 2213
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const-class v8, Landroid/os/storage/StorageManager;

    invoke-virtual {v0, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Landroid/os/storage/StorageManager;

    .line 2214
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v10

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v11

    .line 2213
    const/4 v9, 0x1

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    invoke-virtual/range {v8 .. v13}, Landroid/os/storage/StorageManager;->checkPermissionReadImages(ZIILjava/lang/String;Ljava/lang/String;)Z

    .line 2217
    :cond_3d
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v12

    .line 2218
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v13

    const-string v17, "getWallpaper"

    .line 2217
    const/4 v15, 0x0

    const/16 v16, 0x1

    const/16 v18, 0x0

    move/from16 v14, p6

    invoke-static/range {v12 .. v18}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result v8

    .line 2220
    .end local p6    # "wallpaperUserId":I
    .local v8, "wallpaperUserId":I
    const/4 v0, 0x2

    if-eq v3, v5, :cond_57

    if-ne v3, v0, :cond_58

    :cond_57
    goto :goto_60

    .line 2221
    :cond_58
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v5, "Must specify exactly one kind of wallpaper to read"

    invoke-direct {v0, v5}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2224
    :goto_60
    iget-object v5, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v5

    .line 2226
    nop

    nop

    if-ne v3, v0, :cond_6c

    :try_start_67
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    goto :goto_6e

    .line 2258
    :catchall_6a
    move-exception v0

    goto :goto_c5

    .line 2226
    :cond_6c
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    :goto_6e
    move-object v9, v0

    .line 2227
    .local v9, "whichSet":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/wallpaper/WallpaperData;>;"
    invoke-virtual {v9, v8}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    move-object v10, v0

    .line 2228
    .local v10, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v11, 0x0

    if-nez v10, :cond_7b

    .line 2232
    monitor-exit v5

    return-object v11

    .line 2235
    :cond_7b
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    .line 2236
    invoke-virtual {v0, v6}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->getDisplayDataOrCreate(I)Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;

    move-result-object v0
    :try_end_81
    .catchall {:try_start_67 .. :try_end_81} :catchall_6a

    move-object v6, v0

    .line 2238
    .local v6, "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    if-eqz v4, :cond_95

    .line 2239
    :try_start_84
    const-string v0, "width"

    iget v12, v6, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mWidth:I

    invoke-virtual {v4, v0, v12}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 2240
    const-string v0, "height"

    iget v12, v6, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mHeight:I

    invoke-virtual {v4, v0, v12}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    goto :goto_95

    .line 2253
    :catch_93
    move-exception v0

    goto :goto_ba

    .line 2242
    :cond_95
    :goto_95
    if-eqz v2, :cond_9c

    .line 2243
    iget-object v0, v10, Lcom/android/server/wallpaper/WallpaperData;->callbacks:Landroid/os/RemoteCallbackList;

    invoke-virtual {v0, v2}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 2246
    :cond_9c
    nop

    nop

    if-eqz p7, :cond_a5

    invoke-virtual {v10}, Lcom/android/server/wallpaper/WallpaperData;->getCropFile()Ljava/io/File;

    move-result-object v0

    goto :goto_a9

    :cond_a5
    invoke-virtual {v10}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v0

    :goto_a9
    nop

    .line 2248
    .local v0, "result":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v12
    :try_end_ae
    .catch Ljava/io/FileNotFoundException; {:try_start_84 .. :try_end_ae} :catch_93
    .catchall {:try_start_84 .. :try_end_ae} :catchall_6a

    if-nez v12, :cond_b2

    .line 2249
    :try_start_b0
    monitor-exit v5
    :try_end_b1
    .catchall {:try_start_b0 .. :try_end_b1} :catchall_6a

    return-object v11

    .line 2252
    :cond_b2
    const/high16 v12, 0x10000000

    :try_start_b4
    invoke-static {v0, v12}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v11
    :try_end_b8
    .catch Ljava/io/FileNotFoundException; {:try_start_b4 .. :try_end_b8} :catch_93
    .catchall {:try_start_b4 .. :try_end_b8} :catchall_6a

    :try_start_b8
    monitor-exit v5

    return-object v11

    .line 2253
    .end local v0    # "result":Ljava/io/File;
    :goto_ba
    nop

    .line 2255
    .local v0, "e":Ljava/io/FileNotFoundException;
    const-string v12, "WallpaperManagerService"

    const-string v13, "Error getting wallpaper"

    invoke-static {v12, v13, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2257
    nop

    .end local v0    # "e":Ljava/io/FileNotFoundException;
    monitor-exit v5

    return-object v11

    .line 2258
    .end local v6    # "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    .end local v9    # "whichSet":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Lcom/android/server/wallpaper/WallpaperData;>;"
    .end local v10    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :goto_c5
    monitor-exit v5
    :try_end_c6
    .catchall {:try_start_b8 .. :try_end_c6} :catchall_6a

    throw v0
.end method

.method public getWidthHint(I)I
    .registers 6
    .param p1, "displayId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2106
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2107
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    invoke-virtual {v1, p1}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->isValidDisplay(I)Z

    move-result v1

    if-eqz v1, :cond_28

    .line 2110
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    .line 2111
    .local v1, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    if-eqz v1, :cond_25

    .line 2112
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    .line 2113
    invoke-virtual {v2, p1}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->getDisplayDataOrCreate(I)Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;

    move-result-object v2

    .line 2114
    .local v2, "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    iget v3, v2, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mWidth:I

    monitor-exit v0

    return v3

    .line 2118
    .end local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v2    # "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    :catchall_23
    move-exception v1

    goto :goto_3f

    .line 2116
    .restart local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_25
    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 2108
    .end local v1    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_28
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot find display with id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "displayId":I
    throw v1

    .line 2118
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "displayId":I
    :goto_3f
    monitor-exit v0
    :try_end_40
    .catchall {:try_start_3 .. :try_end_40} :catchall_23

    throw v1
.end method

.method public hasNamedWallpaper(Ljava/lang/String;)Z
    .registers 14
    .param p1, "name"    # Ljava/lang/String;

    .line 2009
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    .line 2010
    .local v0, "callingUser":I
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->hasCrossUserPermission()Z

    move-result v1

    .line 2016
    .local v1, "allowCrossUser":Z
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 2018
    :try_start_b
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3
    :try_end_f
    .catchall {:try_start_b .. :try_end_f} :catchall_3a

    .line 2020
    .local v3, "ident":J
    :try_start_f
    iget-object v5, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const-string v6, "user"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/UserManager;

    invoke-virtual {v5}, Landroid/os/UserManager;->getUsers()Ljava/util/List;

    move-result-object v5
    :try_end_1d
    .catchall {:try_start_f .. :try_end_1d} :catchall_70

    .line 2022
    .local v5, "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    :try_start_1d
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2023
    nop

    .line 2024
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_25
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    nop

    if-eqz v7, :cond_6e

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/content/pm/UserInfo;

    .line 2025
    .local v7, "user":Landroid/content/pm/UserInfo;
    if-nez v1, :cond_3c

    iget v9, v7, Landroid/content/pm/UserInfo;->id:I

    if-eq v0, v9, :cond_3c

    .line 2027
    goto :goto_25

    .line 2044
    .end local v3    # "ident":J
    .end local v5    # "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    .end local v7    # "user":Landroid/content/pm/UserInfo;
    :catchall_3a
    move-exception v3

    goto :goto_76

    .line 2031
    .restart local v3    # "ident":J
    .restart local v5    # "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    .restart local v7    # "user":Landroid/content/pm/UserInfo;
    :cond_3c
    invoke-virtual {v7}, Landroid/content/pm/UserInfo;->isProfile()Z

    move-result v9

    if-eqz v9, :cond_43

    .line 2032
    goto :goto_25

    .line 2034
    :cond_43
    iget-object v9, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    iget v10, v7, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v9, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/wallpaper/WallpaperData;

    .line 2035
    .local v9, "wd":Lcom/android/server/wallpaper/WallpaperData;
    if-nez v9, :cond_60

    .line 2037
    iget v10, v7, Landroid/content/pm/UserInfo;->id:I

    const/4 v11, 0x3

    invoke-direct {p0, v10, v8, v11}, Lcom/android/server/wallpaper/WallpaperManagerService;->loadSettingsLocked(IZI)V

    .line 2038
    iget-object v8, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    iget v10, v7, Landroid/content/pm/UserInfo;->id:I

    invoke-virtual {v8, v10}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/wallpaper/WallpaperData;

    move-object v9, v8

    .line 2040
    :cond_60
    if-eqz v9, :cond_6d

    iget-object v8, v9, Lcom/android/server/wallpaper/WallpaperData;->name:Ljava/lang/String;

    invoke-virtual {p1, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_6d

    .line 2041
    monitor-exit v2

    const/4 v2, 0x1

    return v2

    .line 2043
    .end local v7    # "user":Landroid/content/pm/UserInfo;
    .end local v9    # "wd":Lcom/android/server/wallpaper/WallpaperData;
    :cond_6d
    goto :goto_25

    .line 2044
    .end local v3    # "ident":J
    .end local v5    # "users":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    :cond_6e
    monitor-exit v2

    .line 2045
    return v8

    .line 2022
    .restart local v3    # "ident":J
    :catchall_70
    move-exception v5

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2023
    nop

    .end local v0    # "callingUser":I
    .end local v1    # "allowCrossUser":Z
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "name":Ljava/lang/String;
    throw v5

    .line 2044
    .end local v3    # "ident":J
    .restart local v0    # "callingUser":I
    .restart local v1    # "allowCrossUser":Z
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "name":Ljava/lang/String;
    :goto_76
    monitor-exit v2
    :try_end_77
    .catchall {:try_start_1d .. :try_end_77} :catchall_3a

    throw v3
.end method

.method initialize()V
    .registers 6

    .line 1588
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mMonitor:Lcom/android/server/wallpaper/WallpaperManagerService$MyPackageMonitor;

    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    sget-object v2, Landroid/os/UserHandle;->ALL:Landroid/os/UserHandle;

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v3, v2, v4}, Lcom/android/internal/content/PackageMonitor;->register(Landroid/content/Context;Landroid/os/Looper;Landroid/os/UserHandle;Z)V

    .line 1589
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/server/wallpaper/WallpaperUtils;->getWallpaperDir(I)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 1594
    const/4 v1, 0x3

    invoke-direct {p0, v0, v0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->loadSettingsLocked(IZI)V

    .line 1595
    invoke-virtual {p0, v0, v4}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;

    .line 1596
    return-void
.end method

.method public isSetWallpaperAllowed(Ljava/lang/String;)Z
    .registers 12
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 3611
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    .line 3612
    .local v0, "pm":Landroid/content/pm/PackageManager;
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object v1

    .line 3613
    .local v1, "uidPackages":[Ljava/lang/String;
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    .line 3614
    .local v2, "uidMatchPackage":Z
    if-nez v2, :cond_1a

    .line 3615
    const/4 v3, 0x0

    return v3

    .line 3617
    :cond_1a
    const-class v3, Landroid/app/admin/DevicePolicyManagerInternal;

    .line 3618
    invoke-static {v3}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/admin/DevicePolicyManagerInternal;

    .line 3619
    .local v3, "dpmi":Landroid/app/admin/DevicePolicyManagerInternal;
    const/4 v4, 0x1

    if-eqz v3, :cond_2c

    invoke-virtual {v3, p1}, Landroid/app/admin/DevicePolicyManagerInternal;->isDeviceOrProfileOwnerInCallingUser(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2c

    .line 3620
    return v4

    .line 3622
    :cond_2c
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v5

    .line 3623
    .local v5, "callingUserId":I
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v6

    .line 3625
    .local v6, "ident":J
    :try_start_34
    const-class v8, Lcom/android/server/pm/UserManagerInternal;

    invoke-static {v8}, Lcom/android/server/LocalServices;->getService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/android/server/pm/UserManagerInternal;

    .line 3626
    .local v8, "umi":Lcom/android/server/pm/UserManagerInternal;
    const-string v9, "no_set_wallpaper"

    invoke-virtual {v8, v9, v5}, Lcom/android/server/pm/UserManagerInternal;->hasUserRestriction(Ljava/lang/String;I)Z

    move-result v9
    :try_end_42
    .catchall {:try_start_34 .. :try_end_42} :catchall_47

    .line 3628
    xor-int/2addr v4, v9

    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3626
    return v4

    .line 3628
    .end local v8    # "umi":Lcom/android/server/pm/UserManagerInternal;
    :catchall_47
    move-exception v4

    invoke-static {v6, v7}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 3629
    throw v4
.end method

.method public isStaticWallpaper(I)Z
    .registers 6
    .param p1, "which"    # I

    .line 2700
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2701
    const/4 v1, 0x2

    nop

    if-ne p1, v1, :cond_c

    :try_start_7
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    goto :goto_e

    .line 2705
    :catchall_a
    move-exception v1

    goto :goto_25

    .line 2701
    :cond_c
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    :goto_e
    iget v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    .line 2702
    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/wallpaper/WallpaperData;

    .line 2703
    .local v1, "wallpaperData":Lcom/android/server/wallpaper/WallpaperData;
    if-nez v1, :cond_1b

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    .line 2704
    :cond_1b
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    iget-object v3, v1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {v2, v3}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v2

    monitor-exit v0

    return v2

    .line 2705
    .end local v1    # "wallpaperData":Lcom/android/server/wallpaper/WallpaperData;
    :goto_25
    monitor-exit v0
    :try_end_26
    .catchall {:try_start_7 .. :try_end_26} :catchall_a

    throw v1
.end method

.method public isWallpaperBackupEligible(II)Z
    .registers 5
    .param p1, "which"    # I
    .param p2, "userId"    # I

    .line 3634
    const/4 v0, 0x2

    if-ne p1, v0, :cond_c

    .line 3635
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    goto :goto_14

    .line 3636
    :cond_c
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    :goto_14
    nop

    .line 3637
    .local v0, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    if-eqz v0, :cond_1a

    iget-boolean v1, v0, Lcom/android/server/wallpaper/WallpaperData;->allowBackup:Z

    goto :goto_1b

    :cond_1a
    const/4 v1, 0x0

    :goto_1b
    return v1
.end method

.method public isWallpaperSupported(Ljava/lang/String;)Z
    .registers 5
    .param p1, "callingPackage"    # Ljava/lang/String;

    .line 3602
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    .line 3603
    .local v0, "callingUid":I
    invoke-direct {p0, p1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->enforcePackageBelongsToUid(Ljava/lang/String;I)V

    .line 3605
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mAppOpsManager:Landroid/app/AppOpsManager;

    const/16 v2, 0x30

    invoke-virtual {v1, v2, v0, p1}, Landroid/app/AppOpsManager;->checkOpNoThrow(IILjava/lang/String;)I

    move-result v1

    if-nez v1, :cond_13

    const/4 v1, 0x1

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    :goto_14
    return v1
.end method

.method public lockScreenWallpaperExists()Z
    .registers 4

    .line 2689
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2690
    :try_start_3
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    iget v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    invoke-virtual {v1, v2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :cond_f
    const/4 v1, 0x0

    :goto_10
    monitor-exit v0

    return v1

    .line 2691
    :catchall_12
    move-exception v1

    monitor-exit v0
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_12

    throw v1
.end method

.method public notifyGoingToSleep(IILandroid/os/Bundle;)V
    .registers 11
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "extras"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2521
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkCallerIsSystemOrSystemUi()V

    .line 2522
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2523
    :try_start_6
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getActiveWallpapers()[Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1f

    aget-object v4, v1, v3

    .line 2524
    .local v4, "data":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    new-instance v6, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda21;

    invoke-direct {v6, p1, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda21;-><init>(IILandroid/os/Bundle;)V

    invoke-virtual {v5, v6}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 2523
    .end local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 2536
    :catchall_1d
    move-exception v1

    goto :goto_21

    :cond_1f
    monitor-exit v0

    .line 2537
    return-void

    .line 2536
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_6 .. :try_end_22} :catchall_1d

    throw v1
.end method

.method public notifyWakingUp(IILandroid/os/Bundle;)V
    .registers 11
    .param p1, "x"    # I
    .param p2, "y"    # I
    .param p3, "extras"    # Landroid/os/Bundle;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 2500
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkCallerIsSystemOrSystemUi()V

    .line 2501
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2502
    :try_start_6
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getActiveWallpapers()[Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_1f

    aget-object v4, v1, v3

    .line 2503
    .local v4, "data":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v5, v4, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    new-instance v6, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda11;

    invoke-direct {v6, p1, p2, p3}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda11;-><init>(IILandroid/os/Bundle;)V

    invoke-virtual {v5, v6}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 2502
    .end local v4    # "data":Lcom/android/server/wallpaper/WallpaperData;
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    .line 2514
    :catchall_1d
    move-exception v1

    goto :goto_21

    :cond_1f
    monitor-exit v0

    .line 2515
    return-void

    .line 2514
    :goto_21
    monitor-exit v0
    :try_end_22
    .catchall {:try_start_6 .. :try_end_22} :catchall_1d

    throw v1
.end method

.method notifyWallpaperColorsChanged(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 3
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param

    .line 418
    iget v0, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    invoke-direct {p0, p1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChanged(Lcom/android/server/wallpaper/WallpaperData;I)V

    .line 419
    return-void
.end method

.method public onBootPhase(I)V
    .registers 4
    .param p1, "phase"    # I

    .line 1712
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->errorCheck(I)V

    .line 1714
    const/16 v1, 0x226

    if-ne p1, v1, :cond_c

    .line 1715
    invoke-virtual {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->systemReady()V

    goto :goto_14

    .line 1716
    :cond_c
    const/16 v1, 0x258

    if-ne p1, v1, :cond_14

    .line 1717
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->switchUser(ILandroid/os/IRemoteCallback;)V

    .line 1719
    :cond_14
    :goto_14
    return-void
.end method

.method onRemoveUser(I)V
    .registers 5
    .param p1, "userId"    # I

    .line 1796
    const/4 v0, 0x1

    if-ge p1, v0, :cond_4

    return-void

    .line 1798
    :cond_4
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1799
    :try_start_7
    invoke-virtual {p0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->stopObserversLocked(I)V

    .line 1800
    invoke-static {p1}, Lcom/android/server/wallpaper/WallpaperUtils;->getWallpaperFiles(I)Ljava/util/List;

    move-result-object v1

    new-instance v2, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda13;

    invoke-direct {v2}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda13;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->forEach(Ljava/util/function/Consumer;)V

    .line 1801
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mUserRestorecon:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseBooleanArray;->delete(I)V

    .line 1802
    monitor-exit v0

    .line 1803
    return-void

    .line 1802
    :catchall_1d
    move-exception v1

    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_7 .. :try_end_1f} :catchall_1d

    throw v1
.end method

.method public onShellCommand(Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)V
    .registers 15
    .param p1, "in"    # Ljava/io/FileDescriptor;
    .param p2, "out"    # Ljava/io/FileDescriptor;
    .param p3, "err"    # Ljava/io/FileDescriptor;
    .param p4, "args"    # [Ljava/lang/String;
    .param p5, "callback"    # Landroid/os/ShellCallback;
    .param p6, "resultReceiver"    # Landroid/os/ResultReceiver;

    .line 3819
    new-instance v0, Lcom/android/server/wallpaper/WallpaperManagerShellCommand;

    invoke-direct {v0, p0}, Lcom/android/server/wallpaper/WallpaperManagerShellCommand;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;)V

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v7}, Landroid/os/ShellCommand;->exec(Landroid/os/Binder;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;[Ljava/lang/String;Landroid/os/ShellCallback;Landroid/os/ResultReceiver;)I

    .line 3821
    return-void
.end method

.method public onUnlockUser(I)V
    .registers 7
    .param p1, "userId"    # I

    .line 1752
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1753
    :try_start_3
    iget v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    if-ne v1, p1, :cond_4c

    .line 1754
    iget-boolean v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mHomeWallpaperWaitingForUnlock:Z

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_1f

    .line 1755
    nop

    .line 1756
    invoke-virtual {p0, p1, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v1

    .line 1757
    .local v1, "systemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    sget-object v4, Lcom/android/server/wallpaper/WallpaperData$BindSource;->SWITCH_WALLPAPER_UNLOCK_USER:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    iput-object v4, v1, Lcom/android/server/wallpaper/WallpaperData;->mBindSource:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    .line 1758
    invoke-virtual {p0, v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->switchWallpaper(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)V

    .line 1760
    invoke-direct {p0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyCallbacksLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    goto :goto_1f

    .line 1792
    .end local v1    # "systemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :catchall_1d
    move-exception v1

    goto :goto_4e

    .line 1762
    :cond_1f
    :goto_1f
    iget-boolean v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperWaitingForUnlock:Z

    if-eqz v1, :cond_33

    .line 1763
    nop

    .line 1764
    const/4 v1, 0x2

    invoke-virtual {p0, p1, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v1

    .line 1765
    .local v1, "lockWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    sget-object v4, Lcom/android/server/wallpaper/WallpaperData$BindSource;->SWITCH_WALLPAPER_UNLOCK_USER:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    iput-object v4, v1, Lcom/android/server/wallpaper/WallpaperData;->mBindSource:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    .line 1766
    invoke-virtual {p0, v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->switchWallpaper(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)V

    .line 1767
    invoke-direct {p0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyCallbacksLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 1774
    .end local v1    # "lockWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_33
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mUserRestorecon:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v1

    if-nez v1, :cond_4c

    .line 1775
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mUserRestorecon:Landroid/util/SparseBooleanArray;

    invoke-virtual {v1, p1, v3}, Landroid/util/SparseBooleanArray;->put(IZ)V

    .line 1776
    new-instance v1, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda7;

    invoke-direct {v1, p1}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda7;-><init>(I)V

    .line 1789
    .local v1, "relabeler":Ljava/lang/Runnable;
    invoke-static {}, Lcom/android/internal/os/BackgroundThread;->getHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1792
    .end local v1    # "relabeler":Ljava/lang/Runnable;
    :cond_4c
    monitor-exit v0

    .line 1793
    return-void

    .line 1792
    :goto_4e
    monitor-exit v0
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_1d

    throw v1
.end method

.method public registerWallpaperColorsCallback(Landroid/app/IWallpaperManagerCallback;II)V
    .registers 11
    .param p1, "cb"    # Landroid/app/IWallpaperManagerCallback;
    .param p2, "userId"    # I
    .param p3, "displayId"    # I

    .line 2403
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const-string v5, "registerWallpaperColorsCallback"

    const/4 v6, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    move v2, p2

    invoke-static/range {v0 .. v6}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 2405
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2407
    :try_start_15
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mColorsChangedListeners:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseArray;

    .line 2408
    .local v1, "userDisplayColorsChangedListeners":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;>;"
    if-nez v1, :cond_2d

    .line 2409
    new-instance v2, Landroid/util/SparseArray;

    invoke-direct {v2}, Landroid/util/SparseArray;-><init>()V

    move-object v1, v2

    .line 2410
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mColorsChangedListeners:Landroid/util/SparseArray;

    invoke-virtual {v2, p2, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    goto :goto_2d

    .line 2419
    .end local v1    # "userDisplayColorsChangedListeners":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;>;"
    :catchall_2b
    move-exception v1

    goto :goto_45

    .line 2412
    .restart local v1    # "userDisplayColorsChangedListeners":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;>;"
    :cond_2d
    :goto_2d
    nop

    .line 2413
    invoke-virtual {v1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallbackList;

    .line 2414
    .local v2, "displayChangedListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    if-nez v2, :cond_3f

    .line 2415
    new-instance v3, Landroid/os/RemoteCallbackList;

    invoke-direct {v3}, Landroid/os/RemoteCallbackList;-><init>()V

    move-object v2, v3

    .line 2416
    invoke-virtual {v1, p3, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2418
    :cond_3f
    invoke-virtual {v2, p1}, Landroid/os/RemoteCallbackList;->register(Landroid/os/IInterface;)Z

    .line 2419
    nop

    .end local v1    # "userDisplayColorsChangedListeners":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;>;"
    .end local v2    # "displayChangedListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    monitor-exit v0

    .line 2420
    return-void

    .line 2419
    :goto_45
    monitor-exit v0
    :try_end_46
    .catchall {:try_start_15 .. :try_end_46} :catchall_2b

    throw v1
.end method

.method public removeOnLocalColorsChangedListener(Landroid/app/ILocalWallpaperColorConsumer;Ljava/util/List;III)V
    .registers 12
    .param p1, "callback"    # Landroid/app/ILocalWallpaperColorConsumer;
        .annotation build Landroid/annotation/NonNull;
        .end annotation
    .end param
    .param p3, "which"    # I
    .param p4, "userId"    # I
    .param p5, "displayId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/ILocalWallpaperColorConsumer;",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;III)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2661
    .local p2, "removeAreas":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/RectF;>;"
    const/4 v0, 0x2

    if-eq p3, v0, :cond_6

    const/4 v0, 0x1

    if-ne p3, v0, :cond_7

    :cond_6
    goto :goto_f

    .line 2662
    :cond_7
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "which should be either FLAG_LOCK or FLAG_SYSTEM"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2664
    :goto_f
    invoke-static {}, Landroid/os/Binder;->getCallingUserHandle()Landroid/os/UserHandle;

    move-result-object v0

    .line 2665
    .local v0, "callingUser":Landroid/os/UserHandle;
    invoke-virtual {v0}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v1

    if-ne v1, p4, :cond_4c

    .line 2668
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v1

    .line 2669
    .local v1, "identity":J
    const/4 v3, 0x0

    .line 2671
    .local v3, "purgeAreas":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/RectF;>;"
    :try_start_1e
    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v4
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_21} :catch_32
    .catchall {:try_start_1e .. :try_end_21} :catchall_30

    .line 2672
    :try_start_21
    iget-object v5, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLocalColorRepo:Lcom/android/server/wallpaper/LocalColorRepository;

    invoke-virtual {v5, p1, p2, p5}, Lcom/android/server/wallpaper/LocalColorRepository;->removeAreas(Landroid/app/ILocalWallpaperColorConsumer;Ljava/util/List;I)Ljava/util/List;

    move-result-object v5

    move-object v3, v5

    .line 2673
    monitor-exit v4
    :try_end_29
    .catchall {:try_start_21 .. :try_end_29} :catchall_2d

    .line 2677
    :goto_29
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2678
    goto :goto_38

    .line 2673
    :catchall_2d
    move-exception v5

    :try_start_2e
    monitor-exit v4
    :try_end_2f
    .catchall {:try_start_2e .. :try_end_2f} :catchall_2d

    .end local v0    # "callingUser":Landroid/os/UserHandle;
    .end local v1    # "identity":J
    .end local v3    # "purgeAreas":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/RectF;>;"
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "callback":Landroid/app/ILocalWallpaperColorConsumer;
    .end local p2    # "removeAreas":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/RectF;>;"
    .end local p3    # "which":I
    .end local p4    # "userId":I
    .end local p5    # "displayId":I
    :try_start_2f
    throw v5
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_30} :catch_32
    .catchall {:try_start_2f .. :try_end_30} :catchall_30

    .line 2677
    .restart local v0    # "callingUser":Landroid/os/UserHandle;
    .restart local v1    # "identity":J
    .restart local v3    # "purgeAreas":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/RectF;>;"
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "callback":Landroid/app/ILocalWallpaperColorConsumer;
    .restart local p2    # "removeAreas":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/RectF;>;"
    .restart local p3    # "which":I
    .restart local p4    # "userId":I
    .restart local p5    # "displayId":I
    :catchall_30
    move-exception v4

    goto :goto_34

    .line 2674
    :catch_32
    move-exception v4

    goto :goto_29

    .line 2677
    :goto_34
    invoke-static {v1, v2}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2678
    throw v4

    .line 2679
    :goto_38
    invoke-direct {p0, p3, p4, p5}, Lcom/android/server/wallpaper/WallpaperManagerService;->getEngine(III)Landroid/service/wallpaper/IWallpaperEngine;

    move-result-object v4

    .line 2680
    .local v4, "engine":Landroid/service/wallpaper/IWallpaperEngine;
    if-eqz v4, :cond_40

    if-nez v3, :cond_41

    :cond_40
    goto :goto_4b

    .line 2681
    :cond_41
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-lez v5, :cond_4a

    invoke-interface {v4, v3}, Landroid/service/wallpaper/IWallpaperEngine;->removeLocalColorsAreas(Ljava/util/List;)V

    .line 2682
    :cond_4a
    return-void

    .line 2680
    :goto_4b
    return-void

    .line 2666
    .end local v1    # "identity":J
    .end local v3    # "purgeAreas":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/RectF;>;"
    .end local v4    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :cond_4c
    new-instance v1, Ljava/lang/SecurityException;

    const-string v2, "calling user id does not match"

    invoke-direct {v1, v2}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method saveSettingsLocked(I)V
    .registers 6
    .param p1, "userId"    # I

    .line 3667
    new-instance v0, Lcom/android/server/utils/TimingsTraceAndSlog;

    const-string v1, "WallpaperManagerService"

    invoke-direct {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>(Ljava/lang/String;)V

    .line 3668
    .local v0, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "WPMS.saveSettingsLocked-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 3669
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDataParser:Lcom/android/server/wallpaper/WallpaperDataParser;

    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    .line 3670
    invoke-virtual {v2, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/server/wallpaper/WallpaperData;

    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v3, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wallpaper/WallpaperData;

    .line 3669
    invoke-virtual {v1, p1, v2, v3}, Lcom/android/server/wallpaper/WallpaperDataParser;->saveSettingsLocked(ILcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3671
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 3672
    return-void
.end method

.method public setDimensionHints(IILjava/lang/String;I)V
    .registers 14
    .param p1, "width"    # I
    .param p2, "height"    # I
    .param p3, "callingPackage"    # Ljava/lang/String;
    .param p4, "displayId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2054
    const-string v0, "android.permission.SET_WALLPAPER_HINTS"

    invoke-direct {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkPermission(Ljava/lang/String;)V

    .line 2055
    invoke-virtual {p0, p3}, Lcom/android/server/wallpaper/WallpaperManagerService;->isWallpaperSupported(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 2056
    return-void

    .line 2060
    :cond_c
    invoke-static {}, Lcom/android/server/wallpaper/GLHelper;->getMaxTextureSize()I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 2061
    invoke-static {}, Lcom/android/server/wallpaper/GLHelper;->getMaxTextureSize()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result p2

    .line 2063
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2064
    :try_start_1f
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v1

    .line 2065
    .local v1, "userId":I
    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v3

    .line 2066
    .local v3, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    if-lez p1, :cond_99

    if-lez p2, :cond_99

    .line 2070
    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    invoke-virtual {v4, p4}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->isValidDisplay(I)Z

    move-result v4

    if-eqz v4, :cond_82

    .line 2074
    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    invoke-virtual {v4, p4}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->getDisplayDataOrCreate(I)Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;

    move-result-object v4

    .line 2075
    .local v4, "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    iget v5, v4, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mWidth:I

    if-ne p1, v5, :cond_42

    iget v5, v4, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mHeight:I

    if-eq p2, v5, :cond_80

    :cond_42
    goto :goto_45

    .line 2099
    .end local v1    # "userId":I
    .end local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v4    # "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    :catchall_43
    move-exception v1

    goto :goto_a1

    .line 2076
    .restart local v1    # "userId":I
    .restart local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v4    # "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    :goto_45
    iput p1, v4, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mWidth:I

    .line 2077
    iput p2, v4, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mHeight:I

    .line 2078
    if-nez p4, :cond_4e

    invoke-virtual {p0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->saveSettingsLocked(I)V

    .line 2079
    :cond_4e
    iget v5, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    if-eq v5, v1, :cond_54

    monitor-exit v0

    return-void

    .line 2080
    :cond_54
    iget-object v5, v3, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v5, :cond_80

    .line 2081
    iget-object v5, v3, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 2082
    invoke-virtual {v5, p4}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->getDisplayConnectorOrCreate(I)Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    move-result-object v5

    .line 2083
    .local v5, "connector":Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;
    if-eqz v5, :cond_63

    iget-object v6, v5, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;
    :try_end_62
    .catchall {:try_start_1f .. :try_end_62} :catchall_43

    goto :goto_64

    :cond_63
    const/4 v6, 0x0

    .line 2084
    .local v6, "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :goto_64
    if-eqz v6, :cond_76

    .line 2086
    :try_start_66
    invoke-interface {v6, p1, p2}, Landroid/service/wallpaper/IWallpaperEngine;->setDesiredSize(II)V
    :try_end_69
    .catch Landroid/os/RemoteException; {:try_start_66 .. :try_end_69} :catch_6a
    .catchall {:try_start_66 .. :try_end_69} :catchall_43

    .line 2089
    goto :goto_72

    .line 2087
    :catch_6a
    move-exception v2

    .line 2088
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_6b
    const-string v7, "WallpaperManagerService"

    const-string v8, "Failed to set desired size"

    invoke-static {v7, v8, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2090
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_72
    invoke-direct {p0, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyCallbacksLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    goto :goto_80

    .line 2091
    :cond_76
    iget-object v7, v3, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v7, v7, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mService:Landroid/service/wallpaper/IWallpaperService;

    if-eqz v7, :cond_80

    if-eqz v5, :cond_80

    .line 2095
    iput-boolean v2, v5, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mDimensionsChanged:Z

    .line 2099
    .end local v1    # "userId":I
    .end local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v4    # "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    .end local v5    # "connector":Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;
    .end local v6    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :cond_80
    :goto_80
    monitor-exit v0

    .line 2100
    return-void

    .line 2071
    .restart local v1    # "userId":I
    .restart local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_82
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Cannot find display with id="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "width":I
    .end local p2    # "height":I
    .end local p3    # "callingPackage":Ljava/lang/String;
    .end local p4    # "displayId":I
    throw v2

    .line 2067
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "width":I
    .restart local p2    # "height":I
    .restart local p3    # "callingPackage":Ljava/lang/String;
    .restart local p4    # "displayId":I
    :cond_99
    new-instance v2, Ljava/lang/IllegalArgumentException;

    const-string v4, "width and height must be > 0"

    invoke-direct {v2, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "width":I
    .end local p2    # "height":I
    .end local p3    # "callingPackage":Ljava/lang/String;
    .end local p4    # "displayId":I
    throw v2

    .line 2099
    .end local v1    # "userId":I
    .end local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "width":I
    .restart local p2    # "height":I
    .restart local p3    # "callingPackage":Ljava/lang/String;
    .restart local p4    # "displayId":I
    :goto_a1
    monitor-exit v0
    :try_end_a2
    .catchall {:try_start_6b .. :try_end_a2} :catchall_43

    throw v1
.end method

.method public setDisplayPadding(Landroid/graphics/Rect;Ljava/lang/String;I)V
    .registers 16
    .param p1, "padding"    # Landroid/graphics/Rect;
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "displayId"    # I

    .line 2144
    const-string v0, "android.permission.SET_WALLPAPER_HINTS"

    invoke-direct {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkPermission(Ljava/lang/String;)V

    .line 2145
    invoke-virtual {p0, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->isWallpaperSupported(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 2146
    return-void

    .line 2148
    :cond_c
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2149
    :try_start_f
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    invoke-virtual {v1, p3}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->isValidDisplay(I)Z

    move-result v1

    if-eqz v1, :cond_e9

    .line 2152
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v1

    .line 2153
    .local v1, "userId":I
    const/4 v2, 0x1

    invoke-virtual {p0, v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v3

    .line 2154
    .local v3, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    iget v4, p1, Landroid/graphics/Rect;->left:I

    if-ltz v4, :cond_d2

    iget v4, p1, Landroid/graphics/Rect;->top:I

    if-ltz v4, :cond_d2

    iget v4, p1, Landroid/graphics/Rect;->right:I

    if-ltz v4, :cond_d2

    iget v4, p1, Landroid/graphics/Rect;->bottom:I

    if-ltz v4, :cond_d2

    .line 2158
    iget-object v4, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    invoke-virtual {v4, p3}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->getMaximumSizeDimension(I)I

    move-result v4

    .line 2160
    .local v4, "maxSize":I
    iget v5, p1, Landroid/graphics/Rect;->left:I

    iget v6, p1, Landroid/graphics/Rect;->right:I

    add-int/2addr v5, v6

    .line 2161
    .local v5, "paddingWidth":I
    iget v6, p1, Landroid/graphics/Rect;->top:I

    iget v7, p1, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v6, v7

    .line 2162
    .local v6, "paddingHeight":I
    if-gt v5, v4, :cond_b3

    .line 2166
    if-gt v6, v4, :cond_94

    .line 2171
    iget-object v7, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    invoke-virtual {v7, p3}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->getDisplayDataOrCreate(I)Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;

    move-result-object v7

    .line 2172
    .local v7, "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    iget-object v8, v7, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mPadding:Landroid/graphics/Rect;

    invoke-virtual {p1, v8}, Landroid/graphics/Rect;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_92

    .line 2173
    iget-object v8, v7, Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;->mPadding:Landroid/graphics/Rect;

    invoke-virtual {v8, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 2174
    if-nez p3, :cond_60

    invoke-virtual {p0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->saveSettingsLocked(I)V

    goto :goto_60

    .line 2195
    .end local v1    # "userId":I
    .end local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v4    # "maxSize":I
    .end local v5    # "paddingWidth":I
    .end local v6    # "paddingHeight":I
    .end local v7    # "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    :catchall_5d
    move-exception v1

    goto/16 :goto_100

    .line 2175
    .restart local v1    # "userId":I
    .restart local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v4    # "maxSize":I
    .restart local v5    # "paddingWidth":I
    .restart local v6    # "paddingHeight":I
    .restart local v7    # "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    :cond_60
    :goto_60
    iget v8, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    if-eq v8, v1, :cond_66

    monitor-exit v0

    return-void

    .line 2176
    :cond_66
    iget-object v8, v3, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v8, :cond_92

    .line 2177
    iget-object v8, v3, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 2178
    invoke-virtual {v8, p3}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->getDisplayConnectorOrCreate(I)Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    move-result-object v8

    .line 2179
    .local v8, "connector":Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;
    if-eqz v8, :cond_75

    iget-object v9, v8, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;
    :try_end_74
    .catchall {:try_start_f .. :try_end_74} :catchall_5d

    goto :goto_76

    :cond_75
    const/4 v9, 0x0

    .line 2180
    .local v9, "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :goto_76
    if-eqz v9, :cond_88

    .line 2182
    :try_start_78
    invoke-interface {v9, p1}, Landroid/service/wallpaper/IWallpaperEngine;->setDisplayPadding(Landroid/graphics/Rect;)V
    :try_end_7b
    .catch Landroid/os/RemoteException; {:try_start_78 .. :try_end_7b} :catch_7c
    .catchall {:try_start_78 .. :try_end_7b} :catchall_5d

    .line 2185
    goto :goto_84

    .line 2183
    :catch_7c
    move-exception v2

    .line 2184
    .local v2, "e":Landroid/os/RemoteException;
    :try_start_7d
    const-string v10, "WallpaperManagerService"

    const-string v11, "Failed to set display padding"

    invoke-static {v10, v11, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2186
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_84
    invoke-direct {p0, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyCallbacksLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    goto :goto_92

    .line 2187
    :cond_88
    iget-object v10, v3, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v10, v10, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mService:Landroid/service/wallpaper/IWallpaperService;

    if-eqz v10, :cond_92

    if-eqz v8, :cond_92

    .line 2191
    iput-boolean v2, v8, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mPaddingChanged:Z

    .line 2195
    .end local v1    # "userId":I
    .end local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v4    # "maxSize":I
    .end local v5    # "paddingWidth":I
    .end local v6    # "paddingHeight":I
    .end local v7    # "wpdData":Lcom/android/server/wallpaper/WallpaperDisplayHelper$DisplayData;
    .end local v8    # "connector":Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;
    .end local v9    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :cond_92
    :goto_92
    monitor-exit v0

    .line 2196
    return-void

    .line 2167
    .restart local v1    # "userId":I
    .restart local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v4    # "maxSize":I
    .restart local v5    # "paddingWidth":I
    .restart local v6    # "paddingHeight":I
    :cond_94
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "padding height "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " exceeds max height "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "padding":Landroid/graphics/Rect;
    .end local p2    # "callingPackage":Ljava/lang/String;
    .end local p3    # "displayId":I
    throw v2

    .line 2163
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "padding":Landroid/graphics/Rect;
    .restart local p2    # "callingPackage":Ljava/lang/String;
    .restart local p3    # "displayId":I
    :cond_b3
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "padding width "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " exceeds max width "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "padding":Landroid/graphics/Rect;
    .end local p2    # "callingPackage":Ljava/lang/String;
    .end local p3    # "displayId":I
    throw v2

    .line 2155
    .end local v4    # "maxSize":I
    .end local v5    # "paddingWidth":I
    .end local v6    # "paddingHeight":I
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "padding":Landroid/graphics/Rect;
    .restart local p2    # "callingPackage":Ljava/lang/String;
    .restart local p3    # "displayId":I
    :cond_d2
    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "padding must be positive: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "padding":Landroid/graphics/Rect;
    .end local p2    # "callingPackage":Ljava/lang/String;
    .end local p3    # "displayId":I
    throw v2

    .line 2150
    .end local v1    # "userId":I
    .end local v3    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "padding":Landroid/graphics/Rect;
    .restart local p2    # "callingPackage":Ljava/lang/String;
    .restart local p3    # "displayId":I
    :cond_e9
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Cannot find display with id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "padding":Landroid/graphics/Rect;
    .end local p2    # "callingPackage":Ljava/lang/String;
    .end local p3    # "displayId":I
    throw v1

    .line 2195
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "padding":Landroid/graphics/Rect;
    .restart local p2    # "callingPackage":Ljava/lang/String;
    .restart local p3    # "displayId":I
    :goto_100
    monitor-exit v0
    :try_end_101
    .catchall {:try_start_7d .. :try_end_101} :catchall_5d

    throw v1
.end method

.method public setInAmbientMode(ZJ)V
    .registers 12
    .param p1, "inAmbientMode"    # Z
    .param p2, "animationDuration"    # J

    .line 2448
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2449
    .local v0, "engines":Ljava/util/List;, "Ljava/util/List<Landroid/service/wallpaper/IWallpaperEngine;>;"
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 2450
    :try_start_8
    iput-boolean p1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mInAmbientMode:Z

    .line 2451
    invoke-direct {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getActiveWallpapers()[Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_11
    if-ge v5, v3, :cond_38

    aget-object v6, v2, v5

    .line 2452
    .local v6, "data":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v7, v6, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v7, v7, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    if-eqz v7, :cond_28

    iget-object v7, v6, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    iget-object v7, v7, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->mInfo:Landroid/app/WallpaperInfo;

    .line 2453
    invoke-virtual {v7}, Landroid/app/WallpaperInfo;->supportsAmbientMode()Z

    move-result v7

    if-eqz v7, :cond_35

    goto :goto_28

    .line 2460
    .end local v6    # "data":Lcom/android/server/wallpaper/WallpaperData;
    :catchall_26
    move-exception v2

    goto :goto_57

    .line 2455
    .restart local v6    # "data":Lcom/android/server/wallpaper/WallpaperData;
    :cond_28
    :goto_28
    iget-object v7, v6, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    .line 2456
    invoke-virtual {v7, v4}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->getDisplayConnectorOrCreate(I)Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;

    move-result-object v7

    iget-object v7, v7, Lcom/android/server/wallpaper/WallpaperManagerService$DisplayConnector;->mEngine:Landroid/service/wallpaper/IWallpaperEngine;

    .line 2457
    .local v7, "engine":Landroid/service/wallpaper/IWallpaperEngine;
    if-eqz v7, :cond_35

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2451
    .end local v6    # "data":Lcom/android/server/wallpaper/WallpaperData;
    .end local v7    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :cond_35
    add-int/lit8 v5, v5, 0x1

    goto :goto_11

    .line 2460
    :cond_38
    monitor-exit v1
    :try_end_39
    .catchall {:try_start_8 .. :try_end_39} :catchall_26

    .line 2461
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/service/wallpaper/IWallpaperEngine;

    .line 2463
    .local v2, "engine":Landroid/service/wallpaper/IWallpaperEngine;
    :try_start_49
    invoke-interface {v2, p1, p2, p3}, Landroid/service/wallpaper/IWallpaperEngine;->setInAmbientMode(ZJ)V
    :try_end_4c
    .catch Landroid/os/RemoteException; {:try_start_49 .. :try_end_4c} :catch_4d

    .line 2466
    goto :goto_55

    .line 2464
    :catch_4d
    move-exception v3

    .line 2465
    .local v3, "e":Landroid/os/RemoteException;
    const-string v4, "WallpaperManagerService"

    const-string v5, "Failed to set ambient mode"

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2467
    .end local v2    # "engine":Landroid/service/wallpaper/IWallpaperEngine;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_55
    goto :goto_3d

    .line 2468
    :cond_56
    return-void

    .line 2460
    :goto_57
    :try_start_57
    monitor-exit v1
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_26

    throw v2
.end method

.method public setWallpaper(Ljava/lang/String;Ljava/lang/String;[ILjava/util/List;ZLandroid/os/Bundle;ILandroid/app/IWallpaperManagerCallback;I)Landroid/os/ParcelFileDescriptor;
    .registers 29
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "screenOrientations"    # [I
    .param p5, "allowBackup"    # Z
    .param p6, "extras"    # Landroid/os/Bundle;
    .param p7, "which"    # I
    .param p8, "completion"    # Landroid/app/IWallpaperManagerCallback;
    .param p9, "userId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[I",
            "Ljava/util/List<",
            "Landroid/graphics/Rect;",
            ">;Z",
            "Landroid/os/Bundle;",
            "I",
            "Landroid/app/IWallpaperManagerCallback;",
            "I)",
            "Landroid/os/ParcelFileDescriptor;"
        }
    .end annotation

    .line 2904
    .local p4, "crops":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move/from16 v4, p7

    invoke-static {}, Landroid/app/IWallpaperManager$Stub;->getCallingPid()I

    move-result v5

    invoke-static {}, Landroid/app/IWallpaperManager$Stub;->getCallingUid()I

    move-result v6

    const-string v10, "changing wallpaper"

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x1

    move/from16 v7, p9

    invoke-static/range {v5 .. v11}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 2906
    .end local p9    # "userId":I
    .local v5, "userId":I
    const-string v0, "android.permission.SET_WALLPAPER"

    invoke-direct {v1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkPermission(Ljava/lang/String;)V

    .line 2908
    and-int/lit8 v0, v4, 0x3

    if-eqz v0, :cond_189

    .line 2914
    invoke-virtual {v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->isWallpaperSupported(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17f

    invoke-virtual {v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->isSetWallpaperAllowed(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3a

    move-object/from16 v15, p1

    move-object/from16 v7, p3

    move/from16 v2, p5

    move-object/from16 v3, p8

    goto/16 :goto_187

    .line 2918
    :cond_3a
    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v0

    move-object/from16 v7, p3

    if-nez v0, :cond_44

    const/4 v0, 0x0

    goto :goto_48

    :cond_44
    invoke-direct {v1, v7, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->getCropMap([ILjava/util/List;)Landroid/util/SparseArray;

    move-result-object v0

    :goto_48
    move-object v8, v0

    .line 2919
    .local v8, "cropMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v0

    const/4 v9, 0x0

    if-nez v0, :cond_58

    if-eqz v3, :cond_58

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_59

    :cond_58
    goto :goto_60

    :cond_59
    invoke-interface {v3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Rect;

    goto :goto_65

    :goto_60
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 2920
    .local v0, "cropHint":Landroid/graphics/Rect;
    :goto_65
    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v10

    if-nez v10, :cond_6d

    move v10, v9

    goto :goto_71

    .line 2921
    :cond_6d
    invoke-direct {v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->isFromForegroundApp(Ljava/lang/String;)Z

    move-result v10

    :goto_71
    nop

    .line 2924
    .local v10, "fromForegroundApp":Z
    if-nez v0, :cond_81

    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v11

    if-nez v11, :cond_81

    .line 2925
    new-instance v11, Landroid/graphics/Rect;

    invoke-direct {v11, v9, v9, v9, v9}, Landroid/graphics/Rect;-><init>(IIII)V

    move-object v0, v11

    goto :goto_b4

    .line 2926
    :cond_81
    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v11

    if-nez v11, :cond_b3

    .line 2927
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v11

    if-ltz v11, :cond_9c

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v11

    if-ltz v11, :cond_9c

    iget v11, v0, Landroid/graphics/Rect;->left:I

    if-ltz v11, :cond_9c

    iget v11, v0, Landroid/graphics/Rect;->top:I

    if-ltz v11, :cond_9c

    goto :goto_b3

    .line 2930
    :cond_9c
    new-instance v6, Ljava/lang/IllegalArgumentException;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Invalid crop rect supplied: "

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v9}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v6

    .line 2934
    :cond_b3
    :goto_b3
    move-object v11, v0

    .end local v0    # "cropHint":Landroid/graphics/Rect;
    .local v11, "cropHint":Landroid/graphics/Rect;
    :goto_b4
    iget-object v12, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v12

    .line 2937
    :try_start_b7
    iget-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    move-object v13, v0

    .line 2938
    .local v13, "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v0, 0x1

    if-eqz v13, :cond_d8

    iget-object v14, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    iget-object v15, v13, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    .line 2939
    invoke-virtual {v14, v15}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_d8

    move v14, v0

    goto :goto_d9

    .line 2983
    .end local v13    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :catchall_cf
    move-exception v0

    move-object/from16 v15, p1

    move/from16 v2, p5

    move-object/from16 v3, p8

    goto/16 :goto_17d

    .line 2939
    .restart local v13    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :cond_d8
    move v14, v9

    :goto_d9
    nop

    .line 2941
    .local v14, "systemIsStatic":Z
    iget-object v15, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v15, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v15

    if-nez v15, :cond_e3

    move v9, v0

    .line 2947
    .local v9, "systemIsBoth":Z
    :cond_e3
    if-ne v4, v0, :cond_f3

    if-eqz v14, :cond_f3

    if-eqz v9, :cond_f3

    .line 2948
    const-string v15, "WallpaperManagerService"

    const-string v6, "Migrating current wallpaper to be lock-only before updating system wallpaper"

    invoke-static {v15, v6}, Landroid/util/Slog;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2950
    invoke-direct {v1, v5}, Lcom/android/server/wallpaper/WallpaperManagerService;->migrateStaticSystemToLockWallpaperLocked(I)V

    .line 2953
    :cond_f3
    invoke-virtual {v1, v5, v4}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v6

    .line 2954
    .local v6, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v15, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mPendingMigrationViaStatic:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;

    if-eqz v15, :cond_102

    .line 2955
    const-string v15, "WallpaperManagerService"

    const-string v0, "Starting new static wp migration before previous migration finished"

    invoke-static {v15, v0}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2957
    :cond_102
    new-instance v0, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;

    invoke-direct {v0, v1, v6}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V

    iput-object v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mPendingMigrationViaStatic:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperDestinationChangeHandler;

    .line 2958
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v17
    :try_end_10d
    .catchall {:try_start_b7 .. :try_end_10d} :catchall_cf

    .line 2960
    .local v17, "ident":J
    move-object/from16 v15, p1

    move-object/from16 v3, p6

    :try_start_111
    invoke-virtual {v1, v15, v6, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->updateWallpaperBitmapLocked(Ljava/lang/String;Lcom/android/server/wallpaper/WallpaperData;Landroid/os/Bundle;)Landroid/os/ParcelFileDescriptor;

    move-result-object v0

    .line 2961
    .local v0, "pfd":Landroid/os/ParcelFileDescriptor;
    if-eqz v0, :cond_16c

    .line 2962
    const/4 v3, 0x1

    iput-boolean v3, v6, Lcom/android/server/wallpaper/WallpaperData;->imageWallpaperPending:Z

    .line 2963
    iput-boolean v9, v6, Lcom/android/server/wallpaper/WallpaperData;->mSystemWasBoth:Z

    .line 2964
    iput v4, v6, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I
    :try_end_11e
    .catchall {:try_start_111 .. :try_end_11e} :catchall_166

    .line 2965
    move-object/from16 v3, p8

    :try_start_120
    iput-object v3, v6, Lcom/android/server/wallpaper/WallpaperData;->setComplete:Landroid/app/IWallpaperManagerCallback;

    .line 2966
    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v16

    if-eqz v16, :cond_12a

    move v2, v10

    goto :goto_130

    .line 2967
    :cond_12a
    invoke-direct {v1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->isFromForegroundApp(Ljava/lang/String;)Z

    move-result v16

    move/from16 v2, v16

    :goto_130
    iput-boolean v2, v6, Lcom/android/server/wallpaper/WallpaperData;->fromForegroundApp:Z

    .line 2968
    iget-object v2, v6, Lcom/android/server/wallpaper/WallpaperData;->cropHint:Landroid/graphics/Rect;

    invoke-virtual {v2, v11}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 2969
    invoke-static {}, Lcom/android/window/flags/Flags;->multiCrop()Z

    move-result v2

    if-eqz v2, :cond_150

    .line 2970
    iput-object v8, v6, Lcom/android/server/wallpaper/WallpaperData;->mCropHints:Landroid/util/SparseArray;

    .line 2971
    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, v6, Lcom/android/server/wallpaper/WallpaperData;->mSampleSize:F

    .line 2972
    iget-object v2, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDisplayHelper:Lcom/android/server/wallpaper/WallpaperDisplayHelper;

    .line 2973
    invoke-virtual {v2}, Lcom/android/server/wallpaper/WallpaperDisplayHelper;->getDefaultDisplayCurrentOrientation()I

    move-result v2

    iput v2, v6, Lcom/android/server/wallpaper/WallpaperData;->mOrientationWhenSet:I
    :try_end_14b
    .catchall {:try_start_120 .. :try_end_14b} :catchall_14c

    goto :goto_150

    .line 2981
    .end local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    :catchall_14c
    move-exception v0

    move/from16 v2, p5

    goto :goto_178

    .line 2975
    .restart local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    :cond_150
    :goto_150
    move/from16 v2, p5

    :try_start_152
    iput-boolean v2, v6, Lcom/android/server/wallpaper/WallpaperData;->allowBackup:Z

    .line 2976
    invoke-virtual/range {p0 .. p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperDimAmount()F

    move-result v1

    iput v1, v6, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    .line 2977
    invoke-static {}, Lcom/android/window/flags/Flags;->offloadColorExtraction()Z

    move-result v1

    if-eqz v1, :cond_170

    const/4 v1, 0x0

    iput-object v1, v6, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;
    :try_end_163
    .catchall {:try_start_152 .. :try_end_163} :catchall_164

    goto :goto_170

    .line 2981
    .end local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    :catchall_164
    move-exception v0

    goto :goto_178

    :catchall_166
    move-exception v0

    move/from16 v2, p5

    move-object/from16 v3, p8

    goto :goto_178

    .line 2961
    .restart local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    :cond_16c
    move/from16 v2, p5

    move-object/from16 v3, p8

    .line 2979
    :cond_170
    :goto_170
    nop

    .line 2981
    :try_start_171
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    monitor-exit v12

    .line 2979
    return-object v0

    .line 2983
    .end local v0    # "pfd":Landroid/os/ParcelFileDescriptor;
    .end local v6    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v9    # "systemIsBoth":Z
    .end local v13    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v14    # "systemIsStatic":Z
    .end local v17    # "ident":J
    :catchall_176
    move-exception v0

    goto :goto_17d

    .line 2981
    .restart local v6    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v9    # "systemIsBoth":Z
    .restart local v13    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v14    # "systemIsStatic":Z
    .restart local v17    # "ident":J
    :goto_178
    invoke-static/range {v17 .. v18}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2982
    nop

    .end local v5    # "userId":I
    .end local v8    # "cropMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .end local v10    # "fromForegroundApp":Z
    .end local v11    # "cropHint":Landroid/graphics/Rect;
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "callingPackage":Ljava/lang/String;
    .end local p3    # "screenOrientations":[I
    .end local p4    # "crops":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    .end local p5    # "allowBackup":Z
    .end local p6    # "extras":Landroid/os/Bundle;
    .end local p7    # "which":I
    .end local p8    # "completion":Landroid/app/IWallpaperManagerCallback;
    throw v0

    .line 2983
    .end local v6    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v9    # "systemIsBoth":Z
    .end local v13    # "originalSystemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v14    # "systemIsStatic":Z
    .end local v17    # "ident":J
    .restart local v5    # "userId":I
    .restart local v8    # "cropMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .restart local v10    # "fromForegroundApp":Z
    .restart local v11    # "cropHint":Landroid/graphics/Rect;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "callingPackage":Ljava/lang/String;
    .restart local p3    # "screenOrientations":[I
    .restart local p4    # "crops":Ljava/util/List;, "Ljava/util/List<Landroid/graphics/Rect;>;"
    .restart local p5    # "allowBackup":Z
    .restart local p6    # "extras":Landroid/os/Bundle;
    .restart local p7    # "which":I
    .restart local p8    # "completion":Landroid/app/IWallpaperManagerCallback;
    :goto_17d
    monitor-exit v12
    :try_end_17e
    .catchall {:try_start_171 .. :try_end_17e} :catchall_176

    throw v0

    .line 2914
    .end local v8    # "cropMap":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/graphics/Rect;>;"
    .end local v10    # "fromForegroundApp":Z
    .end local v11    # "cropHint":Landroid/graphics/Rect;
    :cond_17f
    move-object/from16 v15, p1

    move-object/from16 v7, p3

    move/from16 v2, p5

    move-object/from16 v3, p8

    .line 2915
    :goto_187
    const/4 v0, 0x0

    return-object v0

    .line 2909
    :cond_189
    move-object/from16 v15, p1

    move-object/from16 v7, p3

    move/from16 v2, p5

    move-object/from16 v3, p8

    const-string v0, "Must specify a valid wallpaper category to set"

    .line 2910
    .local v0, "msg":Ljava/lang/String;
    const-string v1, "WallpaperManagerService"

    const-string v6, "Must specify a valid wallpaper category to set"

    invoke-static {v1, v6}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2911
    new-instance v1, Ljava/lang/IllegalArgumentException;

    const-string v6, "Must specify a valid wallpaper category to set"

    invoke-direct {v1, v6}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method public setWallpaperComponent(Landroid/content/ComponentName;)V
    .registers 5
    .param p1, "name"    # Landroid/content/ComponentName;

    .line 3099
    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I

    move-result v0

    const/4 v1, 0x1

    const-string v2, ""

    invoke-virtual {p0, p1, v2, v0, v1}, Lcom/android/server/wallpaper/WallpaperManagerService;->setWallpaperComponent(Landroid/content/ComponentName;Ljava/lang/String;II)Z

    .line 3100
    return-void
.end method

.method setWallpaperComponent(Landroid/content/ComponentName;Ljava/lang/String;II)Z
    .registers 13
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "which"    # I
    .param p4, "userId"    # I
    .annotation build Lcom/android/internal/annotations/VisibleForTesting;
    .end annotation

    .line 3105
    invoke-direct {p0, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->isFromForegroundApp(Ljava/lang/String;)Z

    move-result v7

    .line 3106
    .local v7, "fromForeground":Z
    const/4 v4, 0x0

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p3

    move v3, p4

    move v5, v7

    invoke-direct/range {v0 .. v6}, Lcom/android/server/wallpaper/WallpaperManagerService;->setWallpaperComponentInternal(Landroid/content/ComponentName;IIZZLandroid/os/IRemoteCallback;)Z

    move-result v0

    return v0
.end method

.method public setWallpaperComponentChecked(Landroid/content/ComponentName;Ljava/lang/String;II)V
    .registers 6
    .param p1, "name"    # Landroid/content/ComponentName;
    .param p2, "callingPackage"    # Ljava/lang/String;
    .param p3, "which"    # I
    .param p4, "userId"    # I

    .line 3091
    invoke-virtual {p0, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->isWallpaperSupported(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p0, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->isSetWallpaperAllowed(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 3092
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/android/server/wallpaper/WallpaperManagerService;->setWallpaperComponent(Landroid/content/ComponentName;Ljava/lang/String;II)Z

    .line 3094
    :cond_f
    return-void
.end method

.method public setWallpaperDimAmount(F)V
    .registers 3
    .param p1, "dimAmount"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 2716
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lcom/android/server/wallpaper/WallpaperManagerService;->setWallpaperDimAmountForUid(IF)V

    .line 2717
    return-void
.end method

.method public setWallpaperDimAmountForUid(IF)V
    .registers 20
    .param p1, "uid"    # I
    .param p2, "dimAmount"    # F

    .line 2729
    move-object/from16 v1, p0

    move/from16 v2, p1

    const-string v0, "android.permission.SET_WALLPAPER_DIM_AMOUNT"

    invoke-direct {v1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->checkPermission(Ljava/lang/String;)V

    .line 2730
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 2732
    .local v3, "ident":J
    :try_start_d
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v5, v0

    .line 2733
    .local v5, "pendingColorExtraction":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    iget-object v6, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v6
    :try_end_16
    .catchall {:try_start_d .. :try_end_16} :catchall_b5

    .line 2735
    :try_start_16
    iget v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    const/16 v7, -0x2710

    const/4 v8, 0x0

    if-eq v0, v7, :cond_23

    .line 2736
    iget v0, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    goto :goto_24

    .line 2780
    :catchall_20
    move-exception v0

    goto/16 :goto_be

    .line 2736
    :cond_23
    move v0, v8

    .line 2737
    .local v0, "userId":I
    :goto_24
    iget-object v7, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v7, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/android/server/wallpaper/WallpaperData;

    .line 2738
    .local v7, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v9, v1, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v9, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/android/server/wallpaper/WallpaperData;

    .line 2740
    .local v9, "lockWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v10, 0x0

    cmpl-float v10, p2, v10

    if-nez v10, :cond_3f

    .line 2741
    iget-object v10, v7, Lcom/android/server/wallpaper/WallpaperData;->mUidToDimAmount:Landroid/util/SparseArray;

    invoke-virtual {v10, v2}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_48

    .line 2743
    :cond_3f
    iget-object v10, v7, Lcom/android/server/wallpaper/WallpaperData;->mUidToDimAmount:Landroid/util/SparseArray;

    invoke-static/range {p2 .. p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    invoke-virtual {v10, v2, v11}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 2746
    :goto_48
    iget-object v10, v7, Lcom/android/server/wallpaper/WallpaperData;->mUidToDimAmount:Landroid/util/SparseArray;

    invoke-direct {v1, v10}, Lcom/android/server/wallpaper/WallpaperManagerService;->getHighestDimAmountFromMap(Landroid/util/SparseArray;)F

    move-result v10

    .line 2747
    .local v10, "maxDimAmount":F
    iget v11, v7, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    cmpl-float v11, v11, v10

    if-nez v11, :cond_59

    monitor-exit v6
    :try_end_55
    .catchall {:try_start_16 .. :try_end_55} :catchall_20

    .line 2785
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2747
    return-void

    .line 2748
    :cond_59
    :try_start_59
    iput v10, v7, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    .line 2751
    if-eqz v9, :cond_5f

    .line 2752
    iput v10, v9, Lcom/android/server/wallpaper/WallpaperData;->mWallpaperDimAmount:F

    .line 2755
    :cond_5f
    const/4 v11, 0x0

    .line 2756
    .local v11, "changed":Z
    invoke-direct/range {p0 .. p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->getActiveWallpapers()[Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v12

    array-length v13, v12

    :goto_65
    if-ge v8, v13, :cond_91

    aget-object v14, v12, v8

    .line 2757
    .local v14, "wp":Lcom/android/server/wallpaper/WallpaperData;
    if-eqz v14, :cond_8a

    iget-object v15, v14, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    if-eqz v15, :cond_8a

    .line 2758
    iget-object v15, v14, Lcom/android/server/wallpaper/WallpaperData;->connection:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;

    move/from16 v16, v0

    .end local v0    # "userId":I
    .local v16, "userId":I
    new-instance v0, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda5;

    invoke-direct {v0, v10}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda5;-><init>(F)V

    invoke-virtual {v15, v0}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperConnection;->forEachDisplayConnector(Ljava/util/function/Consumer;)V

    .line 2770
    invoke-static {}, Lcom/android/window/flags/Flags;->offloadColorExtraction()Z

    move-result v0

    if-nez v0, :cond_87

    .line 2771
    const/4 v0, 0x1

    iput-boolean v0, v14, Lcom/android/server/wallpaper/WallpaperData;->mIsColorExtractedFromDim:Z

    .line 2772
    invoke-interface {v5, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2774
    :cond_87
    const/4 v0, 0x1

    move v11, v0

    .end local v11    # "changed":Z
    .local v0, "changed":Z
    goto :goto_8c

    .line 2757
    .end local v16    # "userId":I
    .local v0, "userId":I
    .restart local v11    # "changed":Z
    :cond_8a
    move/from16 v16, v0

    .line 2756
    .end local v0    # "userId":I
    .end local v14    # "wp":Lcom/android/server/wallpaper/WallpaperData;
    .restart local v16    # "userId":I
    :goto_8c
    add-int/lit8 v8, v8, 0x1

    move/from16 v0, v16

    goto :goto_65

    .line 2777
    .end local v16    # "userId":I
    .restart local v0    # "userId":I
    :cond_91
    move/from16 v16, v0

    .end local v0    # "userId":I
    .restart local v16    # "userId":I
    if-eqz v11, :cond_9a

    .line 2778
    iget v0, v7, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    invoke-virtual {v1, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->saveSettingsLocked(I)V

    .line 2780
    .end local v7    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v9    # "lockWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v10    # "maxDimAmount":F
    .end local v11    # "changed":Z
    .end local v16    # "userId":I
    :cond_9a
    monitor-exit v6
    :try_end_9b
    .catchall {:try_start_59 .. :try_end_9b} :catchall_20

    .line 2781
    :try_start_9b
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/android/server/wallpaper/WallpaperData;

    .line 2782
    .local v6, "wp":Lcom/android/server/wallpaper/WallpaperData;
    invoke-static {}, Lcom/android/window/flags/Flags;->offloadColorExtraction()Z

    move-result v7

    if-nez v7, :cond_b7

    invoke-virtual {v1, v6}, Lcom/android/server/wallpaper/WallpaperManagerService;->notifyWallpaperColorsChanged(Lcom/android/server/wallpaper/WallpaperData;)V
    :try_end_b4
    .catchall {:try_start_9b .. :try_end_b4} :catchall_b5

    goto :goto_b7

    .line 2785
    .end local v5    # "pendingColorExtraction":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    .end local v6    # "wp":Lcom/android/server/wallpaper/WallpaperData;
    :catchall_b5
    move-exception v0

    goto :goto_c0

    .line 2783
    .restart local v5    # "pendingColorExtraction":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    :cond_b7
    :goto_b7
    goto :goto_9f

    .line 2781
    :cond_b8
    nop

    .line 2785
    .end local v5    # "pendingColorExtraction":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2786
    nop

    .line 2787
    return-void

    .line 2780
    .restart local v5    # "pendingColorExtraction":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    :goto_be
    :try_start_be
    monitor-exit v6
    :try_end_bf
    .catchall {:try_start_be .. :try_end_bf} :catchall_20

    .end local v3    # "ident":J
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "uid":I
    .end local p2    # "dimAmount":F
    :try_start_bf
    throw v0
    :try_end_c0
    .catchall {:try_start_bf .. :try_end_c0} :catchall_b5

    .line 2785
    .end local v5    # "pendingColorExtraction":Ljava/util/List;, "Ljava/util/List<Lcom/android/server/wallpaper/WallpaperData;>;"
    .restart local v3    # "ident":J
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "uid":I
    .restart local p2    # "dimAmount":F
    :goto_c0
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 2786
    throw v0
.end method

.method public settingsRestored()V
    .registers 12

    .line 3758
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    const/16 v1, 0x3e8

    if-ne v0, v1, :cond_b5

    .line 3764
    const/4 v0, 0x0

    .line 3765
    .local v0, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    const/4 v1, 0x0

    .line 3766
    .local v1, "success":Z
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 3767
    const/4 v3, 0x3

    const/4 v4, 0x0

    :try_start_f
    invoke-direct {p0, v4, v4, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->loadSettingsLocked(IZI)V

    .line 3768
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v3, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/server/wallpaper/WallpaperData;

    move-object v0, v3

    .line 3769
    invoke-static {}, Lcom/android/server/wallpaper/WallpaperUtils;->makeWallpaperIdLocked()I

    move-result v3

    iput v3, v0, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    .line 3770
    const/4 v3, 0x1

    iput-boolean v3, v0, Lcom/android/server/wallpaper/WallpaperData;->allowBackup:Z

    .line 3771
    iget-object v3, v0, Lcom/android/server/wallpaper/WallpaperData;->nextWallpaperComponent:Landroid/content/ComponentName;

    if-eqz v3, :cond_55

    iget-object v3, v0, Lcom/android/server/wallpaper/WallpaperData;->nextWallpaperComponent:Landroid/content/ComponentName;

    iget-object v5, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    .line 3772
    invoke-virtual {v3, v5}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_55

    .line 3773
    sget-object v3, Lcom/android/server/wallpaper/WallpaperData$BindSource;->RESTORE_SETTINGS_LIVE_SUCCESS:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    iput-object v3, v0, Lcom/android/server/wallpaper/WallpaperData;->mBindSource:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    .line 3774
    iget-object v6, v0, Lcom/android/server/wallpaper/WallpaperData;->nextWallpaperComponent:Landroid/content/ComponentName;

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x0

    move-object v5, p0

    move-object v9, v0

    invoke-virtual/range {v5 .. v10}, Lcom/android/server/wallpaper/WallpaperManagerService;->bindWallpaperComponentLocked(Landroid/content/ComponentName;ZZLcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)Z

    move-result v3

    if-nez v3, :cond_53

    .line 3779
    sget-object v3, Lcom/android/server/wallpaper/WallpaperData$BindSource;->RESTORE_SETTINGS_LIVE_FAILURE:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    iput-object v3, v0, Lcom/android/server/wallpaper/WallpaperData;->mBindSource:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    .line 3780
    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v5, p0

    move-object v9, v0

    invoke-virtual/range {v5 .. v10}, Lcom/android/server/wallpaper/WallpaperManagerService;->bindWallpaperComponentLocked(Landroid/content/ComponentName;ZZLcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)Z

    goto :goto_53

    .line 3802
    :catchall_51
    move-exception v3

    goto :goto_b3

    .line 3782
    :cond_53
    :goto_53
    const/4 v1, 0x1

    goto :goto_7d

    .line 3786
    :cond_55
    const-string v3, ""

    iget-object v5, v0, Lcom/android/server/wallpaper/WallpaperData;->name:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_61

    .line 3788
    const/4 v1, 0x1

    goto :goto_68

    .line 3791
    :cond_61
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperDataParser:Lcom/android/server/wallpaper/WallpaperDataParser;

    invoke-virtual {v3, v0}, Lcom/android/server/wallpaper/WallpaperDataParser;->restoreNamedResourceLocked(Lcom/android/server/wallpaper/WallpaperData;)Z

    move-result v3

    move v1, v3

    .line 3795
    :goto_68
    if-eqz v1, :cond_7d

    .line 3796
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    invoke-virtual {v3, v0}, Lcom/android/server/wallpaper/WallpaperCropper;->generateCrop(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 3797
    sget-object v3, Lcom/android/server/wallpaper/WallpaperData$BindSource;->RESTORE_SETTINGS_STATIC:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    iput-object v3, v0, Lcom/android/server/wallpaper/WallpaperData;->mBindSource:Lcom/android/server/wallpaper/WallpaperData$BindSource;

    .line 3798
    iget-object v6, v0, Lcom/android/server/wallpaper/WallpaperData;->nextWallpaperComponent:Landroid/content/ComponentName;

    const/4 v8, 0x0

    const/4 v10, 0x0

    const/4 v7, 0x1

    move-object v5, p0

    move-object v9, v0

    invoke-virtual/range {v5 .. v10}, Lcom/android/server/wallpaper/WallpaperManagerService;->bindWallpaperComponentLocked(Landroid/content/ComponentName;ZZLcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)Z

    .line 3802
    :cond_7d
    :goto_7d
    monitor-exit v2
    :try_end_7e
    .catchall {:try_start_f .. :try_end_7e} :catchall_51

    .line 3804
    if-nez v1, :cond_a8

    .line 3805
    const-string v2, "WallpaperManagerService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to restore wallpaper: \'"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Lcom/android/server/wallpaper/WallpaperData;->name:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\'"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Slog;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 3806
    const-string v2, ""

    iput-object v2, v0, Lcom/android/server/wallpaper/WallpaperData;->name:Ljava/lang/String;

    .line 3807
    invoke-static {v4}, Lcom/android/server/wallpaper/WallpaperUtils;->getWallpaperDir(I)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 3810
    :cond_a8
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 3811
    :try_start_ab
    invoke-virtual {p0, v4}, Lcom/android/server/wallpaper/WallpaperManagerService;->saveSettingsLocked(I)V

    .line 3812
    monitor-exit v3

    .line 3813
    return-void

    .line 3812
    :catchall_b0
    move-exception v2

    monitor-exit v3
    :try_end_b2
    .catchall {:try_start_ab .. :try_end_b2} :catchall_b0

    throw v2

    .line 3802
    :goto_b3
    :try_start_b3
    monitor-exit v2
    :try_end_b4
    .catchall {:try_start_b3 .. :try_end_b4} :catchall_51

    throw v3

    .line 3759
    .end local v0    # "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v1    # "success":Z
    :cond_b5
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "settingsRestored() can only be called from the system process"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method stopObserver(Lcom/android/server/wallpaper/WallpaperData;)V
    .registers 3
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;

    .line 1689
    if-eqz p1, :cond_e

    .line 1690
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperObserver:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;

    if-eqz v0, :cond_e

    .line 1691
    iget-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperObserver:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;

    invoke-virtual {v0}, Landroid/os/FileObserver;->stopWatching()V

    .line 1692
    const/4 v0, 0x0

    iput-object v0, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperObserver:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;

    .line 1695
    :cond_e
    return-void
.end method

.method stopObserversLocked(I)V
    .registers 3
    .param p1, "userId"    # I

    .line 1698
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    invoke-virtual {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->stopObserver(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 1699
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    invoke-virtual {p0, v0}, Lcom/android/server/wallpaper/WallpaperManagerService;->stopObserver(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 1700
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1701
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperMap:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->remove(I)V

    .line 1702
    return-void
.end method

.method switchUser(ILandroid/os/IRemoteCallback;)V
    .registers 12
    .param p1, "userId"    # I
    .param p2, "reply"    # Landroid/os/IRemoteCallback;

    .line 1806
    new-instance v0, Lcom/android/server/utils/TimingsTraceAndSlog;

    const-string v1, "WallpaperManagerService"

    invoke-direct {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;-><init>(Ljava/lang/String;)V

    .line 1807
    .local v0, "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Wallpaper_switch-user-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/server/utils/TimingsTraceAndSlog;->traceBegin(Ljava/lang/String;)V

    .line 1811
    :try_start_1b
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v1
    :try_end_1e
    .catchall {:try_start_1b .. :try_end_1e} :catchall_a8

    .line 1812
    :try_start_1e
    iget v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    if-ne v2, p1, :cond_2a

    .line 1813
    monitor-exit v1
    :try_end_23
    .catchall {:try_start_1e .. :try_end_23} :catchall_27

    .line 1854
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 1813
    return-void

    .line 1843
    :catchall_27
    move-exception v2

    goto/16 :goto_aa

    .line 1815
    :cond_2a
    :try_start_2a
    iput p1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mCurrentUserId:I

    .line 1816
    const/4 v2, 0x1

    invoke-virtual {p0, p1, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v3

    .line 1817
    .local v3, "systemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    iget v4, v3, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    const/4 v5, 0x3

    if-ne v4, v5, :cond_38

    .line 1818
    move-object v4, v3

    goto :goto_3d

    :cond_38
    const/4 v4, 0x2

    invoke-virtual {p0, p1, v4}, Lcom/android/server/wallpaper/WallpaperManagerService;->getWallpaperSafeLocked(II)Lcom/android/server/wallpaper/WallpaperData;

    move-result-object v4

    .line 1821
    .local v4, "lockWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    :goto_3d
    iget-object v5, v3, Lcom/android/server/wallpaper/WallpaperData;->wallpaperObserver:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;

    if-nez v5, :cond_4d

    .line 1822
    new-instance v5, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;

    invoke-direct {v5, p0, v3}, Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;)V

    iput-object v5, v3, Lcom/android/server/wallpaper/WallpaperData;->wallpaperObserver:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;

    .line 1823
    iget-object v5, v3, Lcom/android/server/wallpaper/WallpaperData;->wallpaperObserver:Lcom/android/server/wallpaper/WallpaperManagerService$WallpaperObserver;

    invoke-virtual {v5}, Landroid/os/FileObserver;->startWatching()V

    .line 1825
    :cond_4d
    invoke-static {}, Landroid/multiuser/Flags;->reorderWallpaperDuringUserSwitch()Z

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    if-eqz v5, :cond_8b

    .line 1826
    iget-object v5, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastLockWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-direct {p0, v5}, Lcom/android/server/wallpaper/WallpaperManagerService;->detachWallpaperLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 1827
    iget-object v5, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLastWallpaper:Lcom/android/server/wallpaper/WallpaperData;

    invoke-direct {p0, v5}, Lcom/android/server/wallpaper/WallpaperManagerService;->detachWallpaperLocked(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 1828
    if-ne v4, v3, :cond_65

    .line 1829
    invoke-virtual {p0, v3, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->switchWallpaper(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)V

    goto :goto_93

    .line 1831
    :cond_65
    iget-object v5, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    const-class v8, Landroid/app/KeyguardManager;

    invoke-virtual {v5, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/app/KeyguardManager;

    .line 1832
    .local v5, "km":Landroid/app/KeyguardManager;
    if-eqz v5, :cond_78

    invoke-virtual {v5, p1}, Landroid/app/KeyguardManager;->isDeviceSecure(I)Z

    move-result v8

    if-eqz v8, :cond_78

    goto :goto_79

    :cond_78
    move v2, v7

    :goto_79
    nop

    .line 1833
    .local v2, "isDeviceSecure":Z
    if-eqz v2, :cond_7e

    move-object v8, v4

    goto :goto_7f

    :cond_7e
    move-object v8, v3

    :goto_7f
    invoke-virtual {p0, v8, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->switchWallpaper(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)V

    .line 1834
    if-eqz v2, :cond_86

    move-object v8, v3

    goto :goto_87

    :cond_86
    move-object v8, v4

    :goto_87
    invoke-virtual {p0, v8, v6}, Lcom/android/server/wallpaper/WallpaperManagerService;->switchWallpaper(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)V

    .line 1835
    .end local v2    # "isDeviceSecure":Z
    .end local v5    # "km":Landroid/app/KeyguardManager;
    goto :goto_93

    .line 1837
    :cond_8b
    if-eq v4, v3, :cond_90

    .line 1838
    invoke-virtual {p0, v4, v6}, Lcom/android/server/wallpaper/WallpaperManagerService;->switchWallpaper(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)V

    .line 1840
    :cond_90
    invoke-virtual {p0, v3, p2}, Lcom/android/server/wallpaper/WallpaperManagerService;->switchWallpaper(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)V

    .line 1842
    :goto_93
    iput-boolean v7, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mInitialUserSwitch:Z

    .line 1843
    monitor-exit v1
    :try_end_96
    .catchall {:try_start_2a .. :try_end_96} :catchall_27

    .line 1847
    :try_start_96
    invoke-static {}, Lcom/android/server/FgThread;->getHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v3, v4}, Lcom/android/server/wallpaper/WallpaperManagerService$$ExternalSyntheticLambda9;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;Lcom/android/server/wallpaper/WallpaperData;Lcom/android/server/wallpaper/WallpaperData;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_a2
    .catchall {:try_start_96 .. :try_end_a2} :catchall_a8

    .line 1854
    nop

    .end local v3    # "systemWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    .end local v4    # "lockWallpaper":Lcom/android/server/wallpaper/WallpaperData;
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 1855
    nop

    .line 1856
    return-void

    .line 1854
    :catchall_a8
    move-exception v1

    goto :goto_ac

    .line 1843
    :goto_aa
    :try_start_aa
    monitor-exit v1
    :try_end_ab
    .catchall {:try_start_aa .. :try_end_ab} :catchall_27

    .end local v0    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .end local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .end local p1    # "userId":I
    .end local p2    # "reply":Landroid/os/IRemoteCallback;
    :try_start_ab
    throw v2
    :try_end_ac
    .catchall {:try_start_ab .. :try_end_ac} :catchall_a8

    .line 1854
    .restart local v0    # "t":Lcom/android/server/utils/TimingsTraceAndSlog;
    .restart local p0    # "this":Lcom/android/server/wallpaper/WallpaperManagerService;
    .restart local p1    # "userId":I
    .restart local p2    # "reply":Landroid/os/IRemoteCallback;
    :goto_ac
    invoke-virtual {v0}, Landroid/util/TimingsTraceLog;->traceEnd()V

    .line 1855
    throw v1
.end method

.method switchWallpaper(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)V
    .registers 11
    .param p1, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p2, "reply"    # Landroid/os/IRemoteCallback;

    .line 1859
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 1860
    :try_start_3
    iget v1, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    and-int/lit8 v1, v1, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_f

    iput-boolean v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mHomeWallpaperWaitingForUnlock:Z

    goto :goto_f

    .line 1877
    :catchall_d
    move-exception v1

    goto :goto_49

    .line 1861
    :cond_f
    :goto_f
    iget v1, p1, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_17

    iput-boolean v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLockWallpaperWaitingForUnlock:Z

    .line 1863
    :cond_17
    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    if-eqz v1, :cond_1e

    .line 1864
    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperData;->wallpaperComponent:Landroid/content/ComponentName;

    goto :goto_20

    :cond_1e
    iget-object v1, p1, Lcom/android/server/wallpaper/WallpaperData;->nextWallpaperComponent:Landroid/content/ComponentName;

    :goto_20
    nop

    .line 1865
    .local v1, "cname":Landroid/content/ComponentName;
    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v2, p0

    move-object v3, v1

    move-object v6, p1

    move-object v7, p2

    invoke-virtual/range {v2 .. v7}, Lcom/android/server/wallpaper/WallpaperManagerService;->bindWallpaperComponentLocked(Landroid/content/ComponentName;ZZLcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;)Z

    move-result v2
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_d

    if-nez v2, :cond_47

    .line 1868
    const/4 v2, 0x0

    .line 1870
    .local v2, "si":Landroid/content/pm/ServiceInfo;
    :try_start_2e
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mIPackageManager:Landroid/content/pm/IPackageManager;

    iget v4, p1, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    const-wide/32 v5, 0x40000

    invoke-interface {v3, v1, v5, v6, v4}, Landroid/content/pm/IPackageManager;->getServiceInfo(Landroid/content/ComponentName;JI)Landroid/content/pm/ServiceInfo;

    move-result-object v3
    :try_end_39
    .catch Landroid/os/RemoteException; {:try_start_2e .. :try_end_39} :catch_3b
    .catchall {:try_start_2e .. :try_end_39} :catchall_d

    move-object v2, v3

    .line 1874
    goto :goto_44

    .line 1872
    :catch_3b
    move-exception v3

    nop

    .line 1873
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_3d
    const-string v4, "WallpaperManagerService"

    const-string v5, "Failure starting previous wallpaper; clearing"

    invoke-static {v4, v5, v3}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1875
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_44
    invoke-direct {p0, p1, p2, v2}, Lcom/android/server/wallpaper/WallpaperManagerService;->onSwitchWallpaperFailLocked(Lcom/android/server/wallpaper/WallpaperData;Landroid/os/IRemoteCallback;Landroid/content/pm/ServiceInfo;)V

    .line 1877
    .end local v1    # "cname":Landroid/content/ComponentName;
    .end local v2    # "si":Landroid/content/pm/ServiceInfo;
    :cond_47
    monitor-exit v0

    .line 1878
    return-void

    .line 1877
    :goto_49
    monitor-exit v0
    :try_end_4a
    .catchall {:try_start_3d .. :try_end_4a} :catchall_d

    throw v1
.end method

.method systemReady()V
    .registers 7

    .line 1609
    invoke-virtual {p0}, Lcom/android/server/wallpaper/WallpaperManagerService;->initialize()V

    .line 1611
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperMap:Landroid/util/SparseArray;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/server/wallpaper/WallpaperData;

    .line 1614
    .local v0, "wallpaper":Lcom/android/server/wallpaper/WallpaperData;
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mImageWallpaper:Landroid/content/ComponentName;

    iget-object v3, v0, Lcom/android/server/wallpaper/WallpaperData;->nextWallpaperComponent:Landroid/content/ComponentName;

    invoke-virtual {v2, v3}, Landroid/content/ComponentName;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    .line 1616
    invoke-virtual {v0}, Lcom/android/server/wallpaper/WallpaperData;->cropExists()Z

    move-result v2

    if-nez v2, :cond_21

    .line 1620
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mWallpaperCropper:Lcom/android/server/wallpaper/WallpaperCropper;

    invoke-virtual {v2, v0}, Lcom/android/server/wallpaper/WallpaperCropper;->generateCrop(Lcom/android/server/wallpaper/WallpaperData;)V

    .line 1623
    :cond_21
    invoke-virtual {v0}, Lcom/android/server/wallpaper/WallpaperData;->cropExists()Z

    move-result v2

    if-nez v2, :cond_2d

    .line 1627
    iget v2, v0, Lcom/android/server/wallpaper/WallpaperData;->mWhich:I

    const/4 v3, 0x0

    invoke-direct {p0, v2, v1, v1, v3}, Lcom/android/server/wallpaper/WallpaperManagerService;->clearWallpaperLocked(IIZLandroid/os/IRemoteCallback;)V

    .line 1635
    :cond_2d
    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    .line 1636
    .local v1, "userFilter":Landroid/content/IntentFilter;
    const-string v2, "android.intent.action.USER_REMOVED"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 1637
    iget-object v2, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    new-instance v3, Lcom/android/server/wallpaper/WallpaperManagerService$3;

    invoke-direct {v3, p0}, Lcom/android/server/wallpaper/WallpaperManagerService$3;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;)V

    invoke-virtual {v2, v3, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1648
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.intent.action.ACTION_SHUTDOWN"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 1649
    .local v2, "shutdownFilter":Landroid/content/IntentFilter;
    iget-object v3, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mContext:Landroid/content/Context;

    new-instance v4, Lcom/android/server/wallpaper/WallpaperManagerService$4;

    invoke-direct {v4, p0}, Lcom/android/server/wallpaper/WallpaperManagerService$4;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;)V

    invoke-virtual {v3, v4, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 1664
    :try_start_52
    invoke-static {}, Landroid/app/ActivityManager;->getService()Landroid/app/IActivityManager;

    move-result-object v3

    new-instance v4, Lcom/android/server/wallpaper/WallpaperManagerService$5;

    invoke-direct {v4, p0}, Lcom/android/server/wallpaper/WallpaperManagerService$5;-><init>(Lcom/android/server/wallpaper/WallpaperManagerService;)V

    const-string v5, "WallpaperManagerService"

    invoke-interface {v3, v4, v5}, Landroid/app/IActivityManager;->registerUserSwitchObserver(Landroid/app/IUserSwitchObserver;Ljava/lang/String;)V
    :try_end_60
    .catch Landroid/os/RemoteException; {:try_start_52 .. :try_end_60} :catch_61

    .line 1674
    goto :goto_65

    .line 1672
    :catch_61
    move-exception v3

    .line 1673
    .local v3, "e":Landroid/os/RemoteException;
    invoke-virtual {v3}, Landroid/os/RemoteException;->rethrowAsRuntimeException()Ljava/lang/RuntimeException;

    .line 1675
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_65
    return-void
.end method

.method public unregisterWallpaperColorsCallback(Landroid/app/IWallpaperManagerCallback;II)V
    .registers 11
    .param p1, "cb"    # Landroid/app/IWallpaperManagerCallback;
    .param p2, "userId"    # I
    .param p3, "displayId"    # I

    .line 2425
    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v0

    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v1

    const-string v5, "unregisterWallpaperColorsCallback"

    const/4 v6, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    move v2, p2

    invoke-static/range {v0 .. v6}, Landroid/app/ActivityManager;->handleIncomingUser(IIIZZLjava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 2427
    iget-object v0, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 2429
    :try_start_15
    iget-object v1, p0, Lcom/android/server/wallpaper/WallpaperManagerService;->mColorsChangedListeners:Landroid/util/SparseArray;

    invoke-virtual {v1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/SparseArray;

    .line 2430
    .local v1, "userDisplayColorsChangedListeners":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;>;"
    if-eqz v1, :cond_2e

    .line 2431
    nop

    .line 2432
    invoke-virtual {v1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/RemoteCallbackList;

    .line 2433
    .local v2, "displayChangedListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    if-eqz v2, :cond_2e

    .line 2434
    invoke-virtual {v2, p1}, Landroid/os/RemoteCallbackList;->unregister(Landroid/os/IInterface;)Z

    goto :goto_2e

    .line 2437
    .end local v1    # "userDisplayColorsChangedListeners":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;>;"
    .end local v2    # "displayChangedListeners":Landroid/os/RemoteCallbackList;, "Landroid/os/RemoteCallbackList<Landroid/app/IWallpaperManagerCallback;>;"
    :catchall_2c
    move-exception v1

    goto :goto_30

    :cond_2e
    :goto_2e
    monitor-exit v0

    .line 2438
    return-void

    .line 2437
    :goto_30
    monitor-exit v0
    :try_end_31
    .catchall {:try_start_15 .. :try_end_31} :catchall_2c

    throw v1
.end method

.method updateWallpaperBitmapLocked(Ljava/lang/String;Lcom/android/server/wallpaper/WallpaperData;Landroid/os/Bundle;)Landroid/os/ParcelFileDescriptor;
    .registers 10
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "wallpaper"    # Lcom/android/server/wallpaper/WallpaperData;
    .param p3, "extras"    # Landroid/os/Bundle;

    .line 3054
    const-string v0, "WallpaperManagerService"

    if-nez p1, :cond_6

    const-string p1, ""

    .line 3056
    :cond_6
    const/4 v1, 0x0

    :try_start_7
    iget v2, p2, Lcom/android/server/wallpaper/WallpaperData;->userId:I

    invoke-static {v2}, Lcom/android/server/wallpaper/WallpaperUtils;->getWallpaperDir(I)Ljava/io/File;

    move-result-object v2

    .line 3057
    .local v2, "dir":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_24

    .line 3058
    invoke-virtual {v2}, Ljava/io/File;->mkdir()Z

    .line 3059
    nop

    .line 3060
    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 3059
    const/4 v4, -0x1

    const/16 v5, 0x1f9

    invoke-static {v3, v5, v4, v4}, Landroid/os/FileUtils;->setPermissions(Ljava/lang/String;III)I

    goto :goto_24

    .line 3081
    .end local v2    # "dir":Ljava/io/File;
    :catch_22
    move-exception v2

    goto :goto_97

    .line 3064
    .restart local v2    # "dir":Ljava/io/File;
    :cond_24
    :goto_24
    invoke-virtual {p2}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v3

    const/high16 v4, 0x3c000000    # 0.0078125f

    invoke-static {v3, v4}, Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;

    move-result-object v3

    .line 3066
    .local v3, "fd":Landroid/os/ParcelFileDescriptor;
    invoke-virtual {p2}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v4

    invoke-static {v4}, Landroid/os/SELinux;->restorecon(Ljava/io/File;)Z

    move-result v4

    if-nez v4, :cond_55

    .line 3067
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "restorecon failed for wallpaper file: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3068
    invoke-virtual {p2}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3067
    invoke-static {v0, v4}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 3069
    return-object v1

    .line 3071
    :cond_55
    iput-object p1, p2, Lcom/android/server/wallpaper/WallpaperData;->name:Ljava/lang/String;

    .line 3072
    invoke-static {}, Lcom/android/server/wallpaper/WallpaperUtils;->makeWallpaperIdLocked()I

    move-result v4

    iput v4, p2, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    .line 3073
    if-eqz p3, :cond_66

    .line 3074
    const-string v4, "android.service.wallpaper.extra.ID"

    iget v5, p2, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    invoke-virtual {p3, v4, v5}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 3077
    :cond_66
    iput-object v1, p2, Lcom/android/server/wallpaper/WallpaperData;->primaryColors:Landroid/app/WallpaperColors;

    .line 3078
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "updateWallpaperBitmapLocked() : id="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p2, Lcom/android/server/wallpaper/WallpaperData;->wallpaperId:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " name="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " file="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3079
    invoke-virtual {p2}, Lcom/android/server/wallpaper/WallpaperData;->getWallpaperFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 3078
    invoke-static {v0, v4}, Landroid/util/Slog;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_96
    .catch Ljava/io/FileNotFoundException; {:try_start_7 .. :try_end_96} :catch_22

    .line 3080
    return-object v3

    .line 3081
    .end local v2    # "dir":Ljava/io/File;
    .end local v3    # "fd":Landroid/os/ParcelFileDescriptor;
    :goto_97
    nop

    .line 3082
    .local v2, "e":Ljava/io/FileNotFoundException;
    const-string v3, "Error setting wallpaper"

    invoke-static {v0, v3, v2}, Landroid/util/Slog;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3084
    .end local v2    # "e":Ljava/io/FileNotFoundException;
    return-object v1
.end method
