.class public Lcom/android/internal/widget/remotecompose/core/operations/PaintData$Companion;
.super Ljava/lang/Object;
.source "PaintData.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/CompanionOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/widget/remotecompose/core/operations/PaintData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Companion"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/widget/remotecompose/core/operations/PaintData$Companion-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/operations/PaintData$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;)V
    .registers 4
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .param p2, "paintBundle"    # Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;

    .line 73
    const/16 v0, 0x28

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->start(I)V

    .line 74
    invoke-virtual {p2, p1}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->writeBundle(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 75
    return-void
.end method

.method public blacklist id()I
    .registers 2

    .line 69
    const/16 v0, 0x28

    return v0
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 64
    const-string v0, "TextData"

    return-object v0
.end method

.method public blacklist read(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Ljava/util/List;)V
    .registers 5
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/internal/widget/remotecompose/core/WireBuffer;",
            "Ljava/util/List<",
            "Lcom/android/internal/widget/remotecompose/core/Operation;",
            ">;)V"
        }
    .end annotation

    .line 79
    .local p2, "operations":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    new-instance v0, Lcom/android/internal/widget/remotecompose/core/operations/PaintData;

    invoke-direct {v0}, Lcom/android/internal/widget/remotecompose/core/operations/PaintData;-><init>()V

    .line 80
    .local v0, "data":Lcom/android/internal/widget/remotecompose/core/operations/PaintData;
    iget-object v1, v0, Lcom/android/internal/widget/remotecompose/core/operations/PaintData;->mPaintData:Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;

    invoke-virtual {v1, p1}, Lcom/android/internal/widget/remotecompose/core/operations/paint/PaintBundle;->readBundle(Lcom/android/internal/widget/remotecompose/core/WireBuffer;)V

    .line 81
    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 82
    return-void
.end method
