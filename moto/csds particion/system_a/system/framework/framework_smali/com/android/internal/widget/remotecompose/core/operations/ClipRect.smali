.class public Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;
.super Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;
.source "ClipRect.java"


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 26
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect$1;

    const/16 v1, 0x27

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect$1;-><init>(I)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    return-void
.end method

.method public constructor blacklist <init>(FFFF)V
    .registers 6
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F

    .line 42
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;-><init>(FFFF)V

    .line 43
    const-string v0, "ClipRect"

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;->mName:Ljava/lang/String;

    .line 44
    return-void
.end method


# virtual methods
.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/PaintContext;)V
    .registers 6
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;

    .line 48
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;->mX1:F

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;->mY1:F

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;->mX2:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;->mY2:F

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->clipRect(FFFF)V

    .line 49
    return-void
.end method
