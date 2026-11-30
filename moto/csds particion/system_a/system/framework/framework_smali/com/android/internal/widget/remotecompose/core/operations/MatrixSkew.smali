.class public Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;
.super Lcom/android/internal/widget/remotecompose/core/PaintOperation;
.source "MatrixSkew.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion;
    }
.end annotation


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion;


# instance fields
.field blacklist mSkewX:F

.field blacklist mSkewY:F


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 28
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion-IA;)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion;

    return-void
.end method

.method public constructor blacklist <init>(FF)V
    .registers 3
    .param p1, "skewX"    # F
    .param p2, "skewY"    # F

    .line 31
    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/PaintOperation;-><init>()V

    .line 32
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->mSkewX:F

    .line 33
    iput p2, p0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->mSkewY:F

    .line 34
    return-void
.end method


# virtual methods
.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/PaintContext;)V
    .registers 4
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;

    .line 77
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->mSkewX:F

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->mSkewY:F

    invoke-virtual {p1, v0, v1}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->matrixSkew(FF)V

    .line 78
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 3

    .line 43
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DrawArc "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->mSkewY:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->mSkewY:F

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public blacklist write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V
    .registers 5
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 38
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion;

    iget v1, p0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->mSkewX:F

    iget v2, p0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew;->mSkewY:F

    invoke-virtual {v0, p1, v1, v2}, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSkew$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FF)V

    .line 39
    return-void
.end method
