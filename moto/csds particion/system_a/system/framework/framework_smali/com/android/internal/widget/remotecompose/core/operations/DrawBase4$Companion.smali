.class public Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;
.super Ljava/lang/Object;
.source "DrawBase4.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/CompanionOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4;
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

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput p1, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->OP_CODE:I

    .line 113
    return-void
.end method


# virtual methods
.method public blacklist apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;FFFF)V
    .registers 7
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .param p2, "x1"    # F
    .param p3, "y1"    # F
    .param p4, "x2"    # F
    .param p5, "y2"    # F

    .line 164
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->OP_CODE:I

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->start(I)V

    .line 165
    invoke-virtual {p1, p2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 166
    invoke-virtual {p1, p3}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 167
    invoke-virtual {p1, p4}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 168
    invoke-virtual {p1, p5}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 169
    return-void
.end method

.method public blacklist construct(FFFF)Lcom/android/internal/widget/remotecompose/core/Operation;
    .registers 6
    .param p1, "x1"    # F
    .param p2, "y1"    # F
    .param p3, "x2"    # F
    .param p4, "y2"    # F

    .line 138
    const/4 v0, 0x0

    return-object v0
.end method

.method public blacklist id()I
    .registers 2

    .line 148
    iget v0, p0, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->OP_CODE:I

    return v0
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 143
    const-string v0, "DrawRect"

    return-object v0
.end method

.method public blacklist read(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Ljava/util/List;)V
    .registers 8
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

    .line 117
    .local p2, "operations":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v0

    .line 118
    .local v0, "sLeft":F
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v1

    .line 119
    .local v1, "srcTop":F
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v2

    .line 120
    .local v2, "srcRight":F
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v3

    .line 122
    .local v3, "srcBottom":F
    invoke-virtual {p0, v0, v1, v2, v3}, Lcom/android/internal/widget/remotecompose/core/operations/DrawBase4$Companion;->construct(FFFF)Lcom/android/internal/widget/remotecompose/core/Operation;

    move-result-object v4

    .line 123
    .local v4, "op":Lcom/android/internal/widget/remotecompose/core/Operation;
    invoke-interface {p2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 124
    return-void
.end method
