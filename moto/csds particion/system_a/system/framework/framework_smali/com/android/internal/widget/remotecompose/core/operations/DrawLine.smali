.class public Lcom/android/internal/widget/remotecompose/core/operations/DrawLine;
.super Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;
.source "DrawLine.java"


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 23
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawLine$1;

    const/16 v1, 0x2f

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/DrawLine$1;-><init>(I)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawLine;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    return-void
.end method

.method public constructor blacklist <init>(FFFF)V
    .registers 6
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F

    .line 38
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;-><init>(FFFF)V

    .line 39
    const-string v0, "DrawLine"

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawLine;->mName:Ljava/lang/String;

    .line 40
    return-void
.end method


# virtual methods
.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/PaintContext;)V
    .registers 6
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;

    .line 44
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawLine;->mX1:F

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawLine;->mY1:F

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawLine;->mX2:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawLine;->mY2:F

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->drawLine(FFFF)V

    .line 48
    return-void
.end method
