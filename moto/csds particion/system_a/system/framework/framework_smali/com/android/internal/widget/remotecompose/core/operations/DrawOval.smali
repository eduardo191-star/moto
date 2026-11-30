.class public Lcom/android/internal/widget/remotecompose/core/operations/DrawOval;
.super Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;
.source "DrawOval.java"


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 23
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawOval$1;

    const/16 v1, 0x38

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/DrawOval$1;-><init>(I)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawOval;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;

    return-void
.end method

.method public constructor blacklist <init>(FFFF)V
    .registers 6
    .param p1, "left"    # F
    .param p2, "top"    # F
    .param p3, "right"    # F
    .param p4, "bottom"    # F

    .line 39
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;-><init>(FFFF)V

    .line 40
    const-string v0, "DrawOval"

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawOval;->mName:Ljava/lang/String;

    .line 41
    return-void
.end method


# virtual methods
.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/PaintContext;)V
    .registers 6
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;

    .line 45
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawOval;->mX1:F

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawOval;->mY1:F

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawOval;->mX2:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawOval;->mY2:F

    invoke-virtual {p1, v0, v1, v2, v3}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->drawOval(FFFF)V

    .line 46
    return-void
.end method
