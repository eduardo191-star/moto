.class abstract Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;
.super Ljava/util/AbstractList;
.source "AbstractProtobufList.java"

# interfaces
.implements Landroid/net/connectivity/com/google/protobuf/Internal$ProtobufList;


# instance fields
.field private isMutable:Z


# direct methods
.method constructor <init>(Z)V
    .registers 2

    .line 36
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 37
    iput-boolean p1, p0, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    return-void
.end method


# virtual methods
.method public addAll(ILjava/util/Collection;)Z
    .registers 3

    .line 99
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 100
    invoke-super {p0, p1, p2}, Ljava/util/AbstractList;->addAll(ILjava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public addAll(Ljava/util/Collection;)Z
    .registers 2

    .line 93
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 94
    invoke-super {p0, p1}, Ljava/util/AbstractList;->addAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public clear()V
    .registers 1

    .line 105
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 106
    invoke-super {p0}, Ljava/util/AbstractList;->clear()V

    return-void
.end method

.method protected ensureIsMutable()V
    .registers 1

    .line 161
    iget-boolean p0, p0, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    if-eqz p0, :cond_5

    return-void

    .line 162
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

    .line 46
    :cond_4
    instance-of v1, p1, Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 52
    :cond_a
    instance-of v1, p1, Ljava/util/RandomAccess;

    if-nez v1, :cond_13

    .line 53
    invoke-super {p0, p1}, Ljava/util/AbstractList;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 56
    :cond_13
    check-cast p1, Ljava/util/List;

    .line 57
    invoke-virtual {p0}, Ljava/util/AbstractList;->size()I

    move-result v1

    .line 58
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v1, v3, :cond_20

    return v2

    :cond_20
    move v3, v2

    :goto_21
    if-ge v3, v1, :cond_35

    .line 62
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

    .line 71
    invoke-virtual {p0}, Ljava/util/AbstractList;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_16

    mul-int/lit8 v1, v1, 0x1f

    .line 74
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

    .line 111
    iget-boolean p0, p0, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    return p0
.end method

.method public final makeImmutable()V
    .registers 2

    .line 116
    iget-boolean v0, p0, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    .line 117
    iput-boolean v0, p0, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    :cond_7
    return-void
.end method

.method public abstract remove(I)Ljava/lang/Object;
.end method

.method public remove(Ljava/lang/Object;)Z
    .registers 3

    .line 129
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 130
    invoke-virtual {p0, p1}, Ljava/util/AbstractList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_c

    const/4 p0, 0x0

    return p0

    .line 134
    :cond_c
    invoke-virtual {p0, p1}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->remove(I)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method public removeAll(Ljava/util/Collection;)Z
    .registers 2

    .line 140
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 141
    invoke-super {p0, p1}, Ljava/util/AbstractList;->removeAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method

.method public retainAll(Ljava/util/Collection;)Z
    .registers 2

    .line 146
    invoke-virtual {p0}, Landroid/net/connectivity/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 147
    invoke-super {p0, p1}, Ljava/util/AbstractList;->retainAll(Ljava/util/Collection;)Z

    move-result p0

    return p0
.end method
