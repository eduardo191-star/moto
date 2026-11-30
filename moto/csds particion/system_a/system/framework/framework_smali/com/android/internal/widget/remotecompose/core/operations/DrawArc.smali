.class public Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;
.super Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;
.source "DrawArc.java"


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 23
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc$1;

    const/16 v1, 0x34

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc$1;-><init>(I)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6$Companion;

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

    .line 42
    invoke-direct/range {p0 .. p6}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase6;-><init>(FFFFFF)V

    .line 43
    const-string v0, "DrawArc"

    iput-object v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;->mName:Ljava/lang/String;

    .line 44
    return-void
.end method


# virtual methods
.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/PaintContext;)V
    .registers 9
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;

    .line 48
    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;->mV1:F

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;->mV2:F

    iget v3, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;->mV3:F

    iget v4, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;->mV4:F

    iget v5, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;->mV5:F

    iget v6, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawArc;->mV6:F

    move-object v0, p1

    invoke-virtual/range {v0 .. v6}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->drawArc(FFFFFF)V

    .line 49
    return-void
.end method
