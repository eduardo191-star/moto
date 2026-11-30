.class public Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore;
.super Lcom/android/internal/widget/remotecompose/core/PaintOperation;
.source "MatrixRestore.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion;
    }
.end annotation


# static fields
.field public static final blacklist COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion;


# direct methods
.method static constructor blacklist <clinit>()V
    .registers 2

    .line 28
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion;-><init>(Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion-IA;)V

    sput-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion;

    return-void
.end method

.method public constructor blacklist <init>()V
    .registers 1

    .line 30
    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/PaintOperation;-><init>()V

    .line 31
    return-void
.end method


# virtual methods
.method public blacklist paint(Lcom/android/internal/widget/remotecompose/core/PaintContext;)V
    .registers 2
    .param p1, "context"    # Lcom/android/internal/widget/remotecompose/core/PaintContext;

    .line 71
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/PaintContext;->matrixRestore()V

    .line 72
    return-void
.end method

.method public whitelist test-api toString()Ljava/lang/String;
    .registers 2

    .line 40
    const-string v0, "MatrixRestore"

    return-object v0
.end method

.method public blacklist write(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V
    .registers 3
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;

    .line 35
    sget-object v0, Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore;->COMPANION:Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion;

    invoke-virtual {v0, p1}, Lcom/android/internal/widget/remotecompose/core/operations/MatrixRestore$Companion;->apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 36
    return-void
.end method
