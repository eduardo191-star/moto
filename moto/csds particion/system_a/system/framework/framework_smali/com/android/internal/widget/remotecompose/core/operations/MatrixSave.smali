.class public Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave;
.super Lcom/android/internal/widget/remotecompose/core/PaintOperation;
.source "MatrixSave.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion;
    }
.end annotation


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 28
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion-IA;)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/PaintOperation;-><init>()V

    .line 32
    return-void
.end method


# virtual methods
.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/PaintContext;)V
    .registers 2
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;

    .line 72
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->matrixSave()V

    .line 73
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 41
    const-string v0, "MatrixSave;"

    return-object v0
.end method

.method public blacklist write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V
    .registers 3
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 36
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/MatrixSave$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 37
    return-void
.end method
