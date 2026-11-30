.class abstract Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;
.super Ljava/util/AbstractList;
.source "AbstractProtobufList.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractList<",
        "TE;>;",
        "Landroid/net/http/internal/com/google/protobuf/Internal$ProtobufList<",
        "TE;>;"
    }
.end annotation


# static fields
.field protected static final blacklist DEFAULT_CAPACITY:I = 0xa


# instance fields
.field private blacklist isMutable:Z


# direct methods
.method constructor blacklist <init>()V
    .registers 2

    .line 32
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;-><init>(Z)V

    .line 33
    return-void
.end method

.method constructor blacklist <init>(Z)V
    .registers 2
    .param p1, "isMutable"    # Z

    .line 36
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 37
    iput-boolean p1, p0, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    .line 38
    return-void
.end method


# virtual methods
.method public whitelist test-api add(ILjava/lang/Object;)V
    .registers 3
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    .line 87
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    .local p2, "element":Ljava/lang/Object;, "TE;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 88
    invoke-super {p0, p1, p2}, Ljava/util/AbstractList;->add(ILjava/lang/Object;)V

    .line 89
    return-void
.end method

.method public whitelist test-api add(Ljava/lang/Object;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    .line 81
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    .local p1, "e":Ljava/lang/Object;, "TE;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 82
    invoke-super {p0, p1}, Ljava/util/AbstractList;->add(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api addAll(ILjava/util/Collection;)Z
    .registers 4
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    .line 99
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    .local p2, "c":Ljava/util/Collection;, "Ljava/util/Collection<+TE;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 100
    invoke-super {p0, p1, p2}, Ljava/util/AbstractList;->addAll(ILjava/util/Collection;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api addAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    .line 93
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    .local p1, "c":Ljava/util/Collection;, "Ljava/util/Collection<+TE;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 94
    invoke-super {p0, p1}, Ljava/util/AbstractList;->addAll(Ljava/util/Collection;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api clear()V
    .registers 1

    .line 105
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 106
    invoke-super {p0}, Ljava/util/AbstractList;->clear()V

    .line 107
    return-void
.end method

.method protected blacklist ensureIsMutable()V
    .registers 2

    .line 161
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    if-eqz v0, :cond_5

    .line 164
    return-void

    .line 162
    :cond_5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public whitelist test-api equals(Ljava/lang/Object;)Z
    .registers 9
    .param p1, "o"    # Ljava/lang/Object;

    .line 43
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    .line 44
    return v0

    .line 46
    :cond_4
    instance-of v1, p1, Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    .line 47
    return v2

    .line 52
    :cond_a
    instance-of v1, p1, Ljava/util/RandomAccess;

    if-nez v1, :cond_13

    .line 53
    invoke-super {p0, p1}, Ljava/util/AbstractList;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 56
    :cond_13
    move-object v1, p1

    check-cast v1, Ljava/util/List;

    .line 57
    .local v1, "other":Ljava/util/List;, "Ljava/util/List<*>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->size()I

    move-result v3

    .line 58
    .local v3, "size":I
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    if-eq v3, v4, :cond_21

    .line 59
    return v2

    .line 61
    :cond_21
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_22
    if-ge v4, v3, :cond_36

    .line 62
    invoke-virtual {p0, v4}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_33

    .line 63
    return v2

    .line 61
    :cond_33
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 66
    .end local v4    # "i":I
    :cond_36
    return v0
.end method

.method public whitelist test-api hashCode()I
    .registers 6

    .line 71
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->size()I

    move-result v0

    .line 72
    .local v0, "size":I
    const/4 v1, 0x1

    .line 73
    .local v1, "hashCode":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_6
    if-ge v2, v0, :cond_17

    .line 74
    mul-int/lit8 v3, v1, 0x1f

    invoke-virtual {p0, v2}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v4

    add-int v1, v3, v4

    .line 73
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    .line 76
    .end local v2    # "i":I
    :cond_17
    return v1
.end method

.method public blacklist isModifiable()Z
    .registers 2

    .line 111
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    return v0
.end method

.method public final blacklist makeImmutable()V
    .registers 2

    .line 116
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    iget-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    if-eqz v0, :cond_7

    .line 117
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->isMutable:Z

    .line 119
    :cond_7
    return-void
.end method

.method public whitelist test-api remove(I)Ljava/lang/Object;
    .registers 3
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    .line 123
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 124
    invoke-super {p0, p1}, Ljava/util/AbstractList;->remove(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public whitelist test-api remove(Ljava/lang/Object;)Z
    .registers 4
    .param p1, "o"    # Ljava/lang/Object;

    .line 129
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 130
    invoke-virtual {p0, p1}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    .line 131
    .local v0, "index":I
    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    .line 132
    const/4 v1, 0x0

    return v1

    .line 134
    :cond_c
    invoke-virtual {p0, v0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->remove(I)Ljava/lang/Object;

    .line 135
    const/4 v1, 0x1

    return v1
.end method

.method public whitelist test-api removeAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 140
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    .local p1, "c":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 141
    invoke-super {p0, p1}, Ljava/util/AbstractList;->removeAll(Ljava/util/Collection;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api retainAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    .line 146
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    .local p1, "c":Ljava/util/Collection;, "Ljava/util/Collection<*>;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 147
    invoke-super {p0, p1}, Ljava/util/AbstractList;->retainAll(Ljava/util/Collection;)Z

    move-result v0

    return v0
.end method

.method public whitelist test-api set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .param p1, "index"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)TE;"
        }
    .end annotation

    .line 152
    .local p0, "this":Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;, "Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList<TE;>;"
    .local p2, "element":Ljava/lang/Object;, "TE;"
    invoke-virtual {p0}, Landroid/net/http/internal/com/google/protobuf/AbstractProtobufList;->ensureIsMutable()V

    .line 153
    invoke-super {p0, p1, p2}, Ljava/util/AbstractList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
