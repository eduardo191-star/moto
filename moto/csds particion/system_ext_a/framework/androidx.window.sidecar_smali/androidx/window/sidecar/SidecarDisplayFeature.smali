.class public final Landroidx/window/sidecar/SidecarDisplayFeature;
.super Ljava/lang/Object;
.source "SidecarDisplayFeature.java"


# annotations
.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final TYPE_FOLD:I = 0x1

.field public static final TYPE_HINGE:I = 0x2


# instance fields
.field private mRect:Landroid/graphics/Rect;

.field private mType:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Landroidx/window/sidecar/SidecarDisplayFeature;->mRect:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method public getRect()Landroid/graphics/Rect;
    .registers 2

    .line 66
    iget-object v0, p0, Landroidx/window/sidecar/SidecarDisplayFeature;->mRect:Landroid/graphics/Rect;

    return-object v0
.end method

.method public getType()I
    .registers 2

    .line 76
    iget v0, p0, Landroidx/window/sidecar/SidecarDisplayFeature;->mType:I

    return v0
.end method

.method public setRect(Landroid/graphics/Rect;)V
    .registers 3
    .param p1, "rect"    # Landroid/graphics/Rect;
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "rect"
        }
    .end annotation

    .line 71
    iget-object v0, p0, Landroidx/window/sidecar/SidecarDisplayFeature;->mRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    .line 72
    return-void
.end method

.method public setType(I)V
    .registers 2
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "type"
        }
    .end annotation

    .line 81
    iput p1, p0, Landroidx/window/sidecar/SidecarDisplayFeature;->mType:I

    .line 82
    return-void
.end method
