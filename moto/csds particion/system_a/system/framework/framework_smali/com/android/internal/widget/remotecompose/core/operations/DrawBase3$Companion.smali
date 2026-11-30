.class public Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3$Companion;
.super Ljava/lang/Object;
.source "DrawBase3.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/CompanionOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Companion"
.end annotation


# instance fields
.field public final blacklist OP_CODE:I


# direct methods
.method protected constructor blacklist <init>(I)V
    .registers 2
    .param p1, "code"    # I

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 102
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3$Companion;->OP_CODE:I

    .line 103
    return-void
.end method


# virtual methods
.method public blacklist apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFF)V
    .registers 6
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .param p2, "x1"    # F
    .param p3, "y1"    # F
    .param p4, "x2"    # F

    .line 150
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3$Companion;->OP_CODE:I

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->start(I)V

    .line 151
    invoke-virtual {p1, p2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 152
    invoke-virtual {p1, p3}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 153
    invoke-virtual {p1, p4}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 155
    return-void
.end method

.method public blacklist construct(FFF)Lcom/android/internal/widget/remotecompose/core/Operation;
    .registers 5
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F

    .line 126
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist id()I
    .registers 2

    .line 136
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3$Companion;->OP_CODE:I

    return v0
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 131
    const-string v0, "DrawRect"

    return-object v0
.end method

.method public blacklist read(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Ljava/util/List;)V
    .registers 7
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

    .line 107
    .local p2, "operations":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v0

    .line 108
    .local v0, "v1":F
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v1

    .line 109
    .local v1, "v2":F
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v2

    .line 111
    .local v2, "v3":F
    invoke-virtual {p0, v0, v1, v2}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase3$Companion;->construct(FFF)Lcom/android/internal/widget/remotecompose/core/Operation;

    move-result-object v3

    .line 112
    .local v3, "op":Lcom/android/internal/widget/remotecompose/core/Operation;
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    return-void
.end method
