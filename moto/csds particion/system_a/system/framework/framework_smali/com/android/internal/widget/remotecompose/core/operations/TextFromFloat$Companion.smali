.class public Lcom/android/internal/widget/remotecompose/core/operations/TextFromFloat$Companion;
.super Ljava/lang/Object;
.source "TextFromFloat.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/CompanionOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/widget/remotecompose/core/operations/TextFromFloat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Companion"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/widget/remotecompose/core/operations/TextFromFloat$Companion-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/operations/TextFromFloat$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;IFSSI)V
    .registers 8
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .param p2, "textId"    # I
    .param p3, "value"    # F
    .param p4, "digitsBefore"    # S
    .param p5, "digitsAfter"    # S
    .param p6, "flags"    # I

    .line 139
    const/16 v0, 0x87

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->start(I)V

    .line 140
    invoke-virtual {p1, p2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 141
    invoke-virtual {p1, p3}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 142
    shl-int/lit8 v0, p4, 0x10

    or-int/2addr v0, p5

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 143
    invoke-virtual {p1, p6}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 145
    return-void
.end method

.method public blacklist id()I
    .registers 2

    .line 124
    const/16 v0, 0x87

    return v0
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 119
    const-string v0, "TextData"

    return-object v0
.end method

.method public blacklist read(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Ljava/util/List;)V
    .registers 16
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

    .line 149
    .local p2, "operations":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v6

    .line 150
    .local v6, "textId":I
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v7

    .line 151
    .local v7, "value":F
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v8

    .line 152
    .local v8, "tmp":I
    const v0, 0xffff

    and-int v1, v8, v0

    int-to-short v9, v1

    .line 153
    .local v9, "post":S
    shr-int/lit8 v1, v8, 0x10

    and-int/2addr v0, v1

    int-to-short v10, v0

    .line 155
    .local v10, "pre":S
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v11

    .line 156
    .local v11, "flags":I
    new-instance v12, Lcom/android/internal/widget/remotecompose/core/operations/TextFromFloat;

    move-object v0, v12

    move v1, v6

    move v2, v7

    move v3, v10

    move v4, v9

    move v5, v11

    invoke-direct/range {v0 .. v5}, Lcom/android/internal/widget/remotecompose/core/operations/TextFromFloat;-><init>(IFSSI)V

    invoke-interface {p2, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    return-void
.end method
