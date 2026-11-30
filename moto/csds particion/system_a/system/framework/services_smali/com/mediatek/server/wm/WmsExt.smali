.class public Lcom/mediatek/server/wm/WmsExt;
.super Ljava/lang/Object;
.source "WmsExt.java"


# static fields
.field public static final TAG:Ljava/lang/String; = "WindowManager"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public dump(Ljava/io/PrintWriter;)V
    .registers 2
    .param p1, "pw"    # Ljava/io/PrintWriter;

    .line 47
    return-void
.end method

.method public getWindowScaleForAI(Ljava/lang/String;)F
    .registers 3
    .param p1, "packageName"    # Ljava/lang/String;

    .line 59
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public isAppResolutionTunerAISupport()Z
    .registers 2

    .line 55
    const/4 v0, 0x0

    return v0
.end method

.method public isAppResolutionTunerSupport()Z
    .registers 2

    .line 51
    const/4 v0, 0x0

    return v0
.end method

.method public loadResolutionTunerAppList()V
    .registers 1

    .line 63
    return-void
.end method

.method public removeMwcWindow(Lcom/android/server/wm/WindowState;)V
    .registers 2
    .param p1, "win"    # Lcom/android/server/wm/WindowState;

    .line 77
    return-void
.end method

.method public reportFocusChangedMwcFeature(Lcom/android/server/wm/WindowState;)V
    .registers 2
    .param p1, "win"    # Lcom/android/server/wm/WindowState;

    .line 80
    return-void
.end method

.method public setWindowScaleByWL(Lcom/android/server/wm/WindowState;Landroid/view/DisplayInfo;Landroid/view/WindowManager$LayoutParams;II)V
    .registers 6
    .param p1, "win"    # Lcom/android/server/wm/WindowState;
    .param p2, "displayInfo"    # Landroid/view/DisplayInfo;
    .param p3, "attrs"    # Landroid/view/WindowManager$LayoutParams;
    .param p4, "requestedWidth"    # I
    .param p5, "requestedHeight"    # I

    .line 67
    return-void
.end method

.method public updateWindowForMwcFeature(Lcom/android/server/wm/WindowState;I)V
    .registers 3
    .param p1, "win"    # Lcom/android/server/wm/WindowState;
    .param p2, "viewVisibility"    # I

    .line 74
    return-void
.end method
