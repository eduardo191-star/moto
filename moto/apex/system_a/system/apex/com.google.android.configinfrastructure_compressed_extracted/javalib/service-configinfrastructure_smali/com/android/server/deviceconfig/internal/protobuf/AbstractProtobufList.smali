.class abstract Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;
.super Ljava/util/AbstractList;
.source "AbstractProtobufList.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/Internal$ProtobufList;


# instance fields
.field private isMutable:Z


# direct methods
.method constructor <init>()V
    .registers 2

    const/4 v0, 0x1

    .line 32
    invoke-direct {p0, v0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;-><init>(Z)V

    return-void
.end method

.method constructor <init>(Z)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 37
    iput-boolean p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->isMutable:Z

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/Object;)Z
    .registers 2

    .line 80
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 81
    invoke-super {p0, p1}, Ljava/util/AbstractList;->add(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public addAll(ILjava/util/Collection;)Z
    .registers 3

    .line 98
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 99
    invoke-super {p0, p1, p2}, Ljava/util/AbstractList;->addAll(ILjava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .registers 2

    .line 92
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 93
    invoke-super {p0, p1}, Ljava/util/AbstractList;->addAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public clear()V
    .registers 1

    .line 104
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 105
    invoke-super {p0}, Ljava/util/AbstractList;->clear()V

    return-void
.end method

.method protected ensureIsMutable()V
    .registers 1

    .line 160
    iget-boolean p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->isMutable:Z

    if-eqz p0, :cond_5

    return-void

    .line 161
    :cond_5
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    .line 45
    :cond_4
    instance-of v1, p1, Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 51
    :cond_a
    instance-of v1, p1, Ljava/util/RandomAccess;

    if-nez v1, :cond_13

    .line 52
    invoke-super {p0, p1}, Ljava/util/AbstractList;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 55
    :cond_13
    check-cast p1, Ljava/util/List;

    .line 56
    invoke-virtual {p0}, Ljava/util/AbstractList;->size()I

    move-result v1

    .line 57
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v1, v3, :cond_20

    return v2

    :cond_20
    move v3, v2

    :goto_21
    if-ge v3, v1, :cond_35

    .line 61
    invoke-virtual {p0, v3}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_32

    return v2

    :cond_32
    add-int/lit8 v3, v3, 0x1

    goto :goto_21

    :cond_35
    return v0
.end method

.method public hashCode()I
    .registers 5

    .line 70
    invoke-virtual {p0}, Ljava/util/AbstractList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_16

    mul-int/lit8 v1, v1, 0x1f

    .line 73
    invoke-virtual {p0, v2}, Ljava/util/AbstractList;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v1, v3

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_16
    return v1
.end method

.method public isModifiable()Z
    .registers 1

    .line 110
    iget-boolean p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->isMutable:Z

    return p0
.end method

.method public final makeImmutable()V
    .registers 2

    .line 115
    iget-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->isMutable:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    .line 116
    iput-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->isMutable:Z

    :cond_7
    return-void
.end method

.method public abstract remove(I)Ljava/lang/Object;
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 3

    .line 128
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 129
    invoke-virtual {p0, p1}, Ljava/util/AbstractList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 133
    :cond_c
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->remove(I)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .registers 2

    .line 139
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 140
    invoke-super {p0, p1}, Ljava/util/AbstractList;->removeAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .registers 2

    .line 145
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 146
    invoke-super {p0, p1}, Ljava/util/AbstractList;->retainAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method
