.class public Lcom/mediatek/view/SurfaceExt;
.super Ljava/lang/Object;
.source "SurfaceExt.java"


# direct methods
.method public constructor blacklist <init>()V
    .registers 1

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist getXScale()F
    .registers 2

    .line 21
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public blacklist getYScale()F
    .registers 2

    .line 25
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public blacklist initResolutionTunner()V
    .registers 1

    .line 10
    return-void
.end method

.method public blacklist isInWhiteList()Z
    .registers 2

    .line 6
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isResolutionTuningPackage()Z
    .registers 2

    .line 13
    const/4 v0, 0x0

    return v0
.end method

.method public blacklist isScaledByGameMode()Z
    .registers 2

    .line 17
    const/4 v0, 0x0

    return v0
.end method
