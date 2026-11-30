.class public Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression$Companion;
.super Ljava/lang/Object;
.source "FloatExpression.java"

# interfaces
.implements Lcom/android/internal/widget/remotecompose/core/CompanionOperation;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Companion"
.end annotation


# direct methods
.method private constructor blacklist <init>()V
    .registers 1

    .line 136
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 137
    return-void
.end method

.method synthetic constructor blacklist <init>(Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression$Companion-IA;)V
    .registers 2

    invoke-direct {p0}, Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public blacklist apply(Lcom/android/internal/widget/remotecompose/core/WireBuffer;I[F[F)V
    .registers 8
    .param p1, "buffer"    # Lcom/android/internal/widget/remotecompose/core/WireBuffer;
    .param p2, "id"    # I
    .param p3, "value"    # [F
    .param p4, "animation"    # [F

    .line 157
    const/16 v0, 0x51

    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->start(I)V

    .line 158
    invoke-virtual {p1, p2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 160
    array-length v0, p3

    .line 161
    .local v0, "len":I
    if-eqz p4, :cond_f

    .line 162
    array-length v1, p4

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    .line 164
    :cond_f
    invoke-virtual {p1, v0}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeInt(I)V

    .line 166
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_13
    array-length v2, p3

    if-ge v1, v2, :cond_1e

    .line 167
    aget v2, p3, v1

    invoke-virtual {p1, v2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 166
    add-int/lit8 v1, v1, 0x1

    goto :goto_13

    .line 169
    .end local v1    # "i":I
    :cond_1e
    if-eqz p4, :cond_2c

    .line 170
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_21
    array-length v2, p4

    if-ge v1, v2, :cond_2c

    .line 171
    aget v2, p4, v1

    invoke-virtual {p1, v2}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->writeFloat(F)V

    .line 170
    add-int/lit8 v1, v1, 0x1

    goto :goto_21

    .line 175
    .end local v1    # "i":I
    :cond_2c
    return-void
.end method

.method public blacklist id()I
    .registers 2

    .line 146
    const/16 v0, 0x51

    return v0
.end method

.method public blacklist name()Ljava/lang/String;
    .registers 2

    .line 141
    const-string v0, "FloatExpression"

    return-object v0
.end method

.method public blacklist read(Lcom/android/internal/widget/remotecompose/core/WireBuffer;Ljava/util/List;)V
    .registers 11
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

    .line 179
    .local p2, "operations":Ljava/util/List;, "Ljava/util/List<Lcom/android/internal/widget/remotecompose/core/Operation;>;"
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v0

    .line 180
    .local v0, "id":I
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readInt()I

    move-result v1

    .line 181
    .local v1, "len":I
    const v2, 0xffff

    and-int v3, v1, v2

    .line 182
    .local v3, "valueLen":I
    shr-int/lit8 v4, v1, 0x10

    and-int/2addr v2, v4

    .line 183
    .local v2, "animLen":I
    new-array v4, v3, [F

    .line 184
    .local v4, "values":[F
    const/4 v5, 0x0

    .local v5, "i":I
    :goto_13
    array-length v6, v4

    if-ge v5, v6, :cond_1f

    .line 185
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v6

    aput v6, v4, v5

    .line 184
    add-int/lit8 v5, v5, 0x1

    goto :goto_13

    .line 189
    .end local v5    # "i":I
    :cond_1f
    if-eqz v2, :cond_31

    .line 190
    new-array v5, v2, [F

    .line 191
    .local v5, "animation":[F
    const/4 v6, 0x0

    .local v6, "i":I
    :goto_24
    array-length v7, v5

    if-ge v6, v7, :cond_30

    .line 192
    invoke-virtual {p1}, Lcom/android/internal/widget/remotecompose/core/WireBuffer;->readFloat()F

    move-result v7

    aput v7, v5, v6

    .line 191
    add-int/lit8 v6, v6, 0x1

    goto :goto_24

    .end local v6    # "i":I
    :cond_30
    goto :goto_32

    .line 195
    .end local v5    # "animation":[F
    :cond_31
    const/4 v5, 0x0

    .line 197
    .restart local v5    # "animation":[F
    :goto_32
    new-instance v6, Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression;

    invoke-direct {v6, v0, v4, v5}, Lcom/android/internal/widget/remotecompose/core/operations/FloatExpression;-><init>(I[F[F)V

    invoke-interface {p2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    return-void
.end method
