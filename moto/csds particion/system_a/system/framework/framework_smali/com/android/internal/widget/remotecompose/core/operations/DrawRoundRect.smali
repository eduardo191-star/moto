.class public Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;
.super Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;
.source "DrawRoundRect.java"


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 26
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect$1;

    const/16 v1, 0x33

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect$1;-><init>(I)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;

    return-void
.end method

.method public constructor blacklist <init>(FFFFFF)V
    .registers 8
    .param p1, "v1"    # F
    .param p2, "v2"    # F
    .param p3, "v3"    # F
    .param p4, "v4"    # F
    .param p5, "v5"    # F
    .param p6, "v6"    # F

    .line 45
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;-><init>(FFFFFF)V

    .line 46
    const-string v0, "ClipRect"

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;->mName:Ljava/lang/String;

    .line 47
    return-void
.end method


# virtual methods
.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/PaintContext;)V
    .registers 9
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;

    .line 51
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;->mV1:F

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;->mV2:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;->mV3:F

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;->mV4:F

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;->mV5:F

    iget v6, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawRoundRect;->mV6:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->drawRoundRect(FFFFFF)V

    .line 53
    return-void
.end method
