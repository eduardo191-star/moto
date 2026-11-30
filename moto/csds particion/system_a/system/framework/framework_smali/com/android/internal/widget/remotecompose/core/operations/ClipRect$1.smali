.class Lcom/android/internal/widget/remotecompose/core/operations/ClipRect$1;
.super Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;
.source "ClipRect.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor blacklist <init>(I)V
    .registers 2
    .param p1, "code"    # I

    .line 27
    invoke-direct {p0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;-><init>(I)V

    return-void
.end method


# virtual methods
.method public blacklist construct(FFFF)Lcom/android/internal/widget/remotecompose/core/Operation;
    .registers 6
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F

    .line 33
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/android/internal/widget/remotecompose/core/operations/ClipRect;-><init>(FFFF)V

    return-object v0
.end method
