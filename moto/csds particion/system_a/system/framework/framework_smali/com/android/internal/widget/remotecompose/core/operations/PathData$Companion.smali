.class public Lcom/android/internal/widget/remotecompose/core/operations/PathData$Companion;
.super Ljava/lang/Object;
.source "PathData.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/CompanionOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/widget/remotecompose/core/operations/PathData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Companion"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/widget/remotecompose/core/operations/PathData$Companion-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/operations/PathData$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I[F)V
    .registers 6
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .param p2, "id"    # I
    .param p3, "data"    # [F

    .line 132
    const/16 v0, 0x7b

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->start(I)V

    .line 133
    invoke-virtual {p1, p2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 134
    array-length v0, p3

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 135
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_d
    array-length v1, p3

    if-ge v0, v1, :cond_18

    .line 136
    aget v1, p3, v0

    invoke-virtual {p1, v1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 135
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 138
    .end local v0    # "i":I
    :cond_18
    return-void
.end method

.method public blacklist id()I
    .registers 2

    .line 128
    const/16 v0, 0x7b

    return v0
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 123
    const-string v0, "BitmapData"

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

    .line 142
    .local p2, "operations":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v0

    .line 143
    .local v0, "imageId":I
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v1

    .line 144
    .local v1, "len":I
    new-array v2, v1, [F

    .line 145
    .local v2, "data":[F
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_b
    array-length v4, v2

    if-ge v3, v4, :cond_17

    .line 146
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v4

    aput v4, v2, v3

    .line 145
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    .line 148
    .end local v3    # "i":I
    :cond_17
    new-instance v3, Lcom/android/internal/widget/remotecompose/core/operations/PathData;

    invoke-direct {v3, v0, v2}, Lcom/android/internal/widget/remotecompose/core/operations/PathData;-><init>(I[F)V

    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    return-void
.end method
