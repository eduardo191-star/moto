.class public Lcom/mediatek/server/wm/WindowManagerDebugger;
.super Ljava/lang/Object;
.source "WindowManagerDebugger.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "WindowManagerDebugger"

.field public static WMS_DEBUG_ENG:Z

.field public static WMS_DEBUG_LOG_OFF:Z

.field public static WMS_DEBUG_USER:Z

.field public static WMS_DEBUG_USER_DEBUG:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 49
    const/4 v0, 0x0

    sput-boolean v0, Lcom/mediatek/server/wm/WindowManagerDebugger;->WMS_DEBUG_ENG:Z

    .line 50
    sput-boolean v0, Lcom/mediatek/server/wm/WindowManagerDebugger;->WMS_DEBUG_USER_DEBUG:Z

    .line 51
    sput-boolean v0, Lcom/mediatek/server/wm/WindowManagerDebugger;->WMS_DEBUG_USER:Z

    .line 52
    sput-boolean v0, Lcom/mediatek/server/wm/WindowManagerDebugger;->WMS_DEBUG_LOG_OFF:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public debugApplyPostLayoutPolicyLw(Ljava/lang/String;Lcom/android/server/wm/WindowState;Landroid/view/WindowManager$LayoutParams;Lcom/android/server/wm/WindowState;Lcom/android/server/wm/WindowState;Lcom/android/server/wm/WindowState;ZZ)V
    .registers 9
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "win"    # Lcom/android/server/wm/WindowState;
    .param p3, "attrs"    # Landroid/view/WindowManager$LayoutParams;
    .param p4, "mTopFullscreenOpaqueWindowState"    # Lcom/android/server/wm/WindowState;
    .param p5, "attached"    # Lcom/android/server/wm/WindowState;
    .param p6, "imeTarget"    # Lcom/android/server/wm/WindowState;
    .param p7, "dreamingLockscreen"    # Z
    .param p8, "showingDream"    # Z

    .line 66
    return-void
.end method

.method public debugGetOrientation(Ljava/lang/String;ZII)V
    .registers 5
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "displayFrozen"    # Z
    .param p3, "lastWindowForcedOrientation"    # I
    .param p4, "lastKeyguardForcedOrientation"    # I

    .line 72
    return-void
.end method

.method public debugGetOrientingWindow(Ljava/lang/String;Lcom/android/server/wm/WindowState;Landroid/view/WindowManager$LayoutParams;ZZIZ)V
    .registers 8
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "w"    # Lcom/android/server/wm/WindowState;
    .param p3, "attrs"    # Landroid/view/WindowManager$LayoutParams;
    .param p4, "isVisible"    # Z
    .param p5, "policyVisibilityAfterAnim"    # Z
    .param p6, "policyVisibility"    # I
    .param p7, "destroying"    # Z

    .line 76
    return-void
.end method

.method public debugInputAttr(Ljava/lang/String;Landroid/view/WindowManager$LayoutParams;)V
    .registers 3
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "attrs"    # Landroid/view/WindowManager$LayoutParams;

    .line 85
    return-void
.end method

.method public debugInterceptKeyBeforeQueueing(Ljava/lang/String;IZZIZZZIZZ)V
    .registers 12
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "keycode"    # I
    .param p3, "interactive"    # Z
    .param p4, "keyguardActive"    # Z
    .param p5, "policyFlags"    # I
    .param p6, "down"    # Z
    .param p7, "canceled"    # Z
    .param p8, "isWakeKey"    # Z
    .param p9, "result"    # I
    .param p10, "useHapticFeedback"    # Z
    .param p11, "isInjected"    # Z

    .line 61
    return-void
.end method

.method public debugLayoutWindowLw(Ljava/lang/String;IIIZI)V
    .registers 7
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "adjust"    # I
    .param p3, "type"    # I
    .param p4, "fl"    # I
    .param p5, "canHideNavigationBar"    # Z
    .param p6, "sysUiFl"    # I

    .line 69
    return-void
.end method

.method public debugPrepareSurfaceLocked(Ljava/lang/String;ZLcom/android/server/wm/WindowState;ZZIZZZ)V
    .registers 10
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "isWallpaper"    # Z
    .param p3, "win"    # Lcom/android/server/wm/WindowState;
    .param p4, "isParentWindowHidden"    # Z
    .param p5, "isOnScreen"    # Z
    .param p6, "policyVisibility"    # I
    .param p7, "hasSurface"    # Z
    .param p8, "destroying"    # Z
    .param p9, "lastHidden"    # Z

    .line 80
    return-void
.end method

.method public debugRelayoutWindow(Ljava/lang/String;Lcom/android/server/wm/WindowState;II)V
    .registers 5
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "win"    # Lcom/android/server/wm/WindowState;
    .param p3, "originType"    # I
    .param p4, "changeType"    # I

    .line 83
    return-void
.end method

.method public debugViewVisibility(Ljava/lang/String;Lcom/android/server/wm/WindowState;IIZIILandroid/window/ClientWindowFrames;Landroid/view/SurfaceControl;)V
    .registers 10
    .param p1, "tag"    # Ljava/lang/String;
    .param p2, "win"    # Lcom/android/server/wm/WindowState;
    .param p3, "viewVisibility"    # I
    .param p4, "oldVisibility"    # I
    .param p5, "focusMayChange"    # Z
    .param p6, "requestedWidth"    # I
    .param p7, "requestedHeight"    # I
    .param p8, "outFrames"    # Landroid/window/ClientWindowFrames;
    .param p9, "outSurfaceControl"    # Landroid/view/SurfaceControl;

    .line 90
    return-void
.end method

.method public runDebug(Ljava/io/PrintWriter;[Ljava/lang/String;I)I
    .registers 5
    .param p1, "pw"    # Ljava/io/PrintWriter;
    .param p2, "args"    # [Ljava/lang/String;
    .param p3, "opti"    # I

    .line 55
    const/4 v0, -0x1

    return v0
.end method
