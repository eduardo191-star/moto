.class final Landroid/net/http/internal/com/google/protobuf/MapFieldSchemaLite;
.super Ljava/lang/Object;
.source "MapFieldSchemaLite.java"

# interfaces
.implements Landroid/net/http/internal/com/google/protobuf/MapFieldSchema;


# annotations
.annotation runtime Landroid/net/http/internal/com/google/protobuf/CheckReturnValue;
.end annotation


# direct methods
.method constructor blacklist <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static blacklist getSerializedSizeLite(ILjava/lang/Object;Ljava/lang/Object;)I
    .registers 10
    .param p0, "fieldNumber"    # I
    .param p1, "mapField"    # Ljava/lang/Object;
    .param p2, "defaultEntry"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(I",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")I"
        }
    .end annotation

    .line 73
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    .line 74
    .local v0, "mapFieldLite":Landroid/net/http/internal/com/google/protobuf/MapFieldLite;, "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<TK;TV;>;"
    move-object v1, p2

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;

    .line 76
    .local v1, "defaultEntryLite":Landroid/net/http/internal/com/google/protobuf/MapEntryLite;, "Landroid/net/http/internal/com/google/protobuf/MapEntryLite<TK;TV;>;"
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 77
    const/4 v2, 0x0

    return v2

    .line 79
    :cond_e
    const/4 v2, 0x0

    .line 80
    .local v2, "size":I
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_17
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_31

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 81
    .local v4, "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, p0, v5, v6}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->computeMessageSize(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v5

    add-int/2addr v2, v5

    .line 82
    .end local v4    # "entry":Ljava/util/Map$Entry;, "Ljava/util/Map$Entry<TK;TV;>;"
    goto :goto_17

    .line 83
    :cond_31
    return v2
.end method

.method private static blacklist mergeFromLite(Ljava/lang/Object;Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapFieldLite;
    .registers 5
    .param p0, "destMapField"    # Ljava/lang/Object;
    .param p1, "srcMapField"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<",
            "TK;TV;>;"
        }
    .end annotation

    .line 54
    move-object v0, p0

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    .line 55
    .local v0, "mine":Landroid/net/http/internal/com/google/protobuf/MapFieldLite;, "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<TK;TV;>;"
    move-object v1, p1

    check-cast v1, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    .line 56
    .local v1, "other":Landroid/net/http/internal/com/google/protobuf/MapFieldLite;, "Landroid/net/http/internal/com/google/protobuf/MapFieldLite<TK;TV;>;"
    invoke-virtual {v1}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_19

    .line 57
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->isMutable()Z

    move-result v2

    if-nez v2, :cond_16

    .line 58
    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->mutableCopy()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    .line 60
    :cond_16
    invoke-virtual {v0, v1}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->mergeFrom(Landroid/net/http/internal/com/google/protobuf/MapFieldLite;)V

    .line 62
    :cond_19
    return-object v0
.end method


# virtual methods
.method public blacklist forMapData(Ljava/lang/Object;)Ljava/util/Map;
    .registers 3
    .param p1, "mapField"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "**>;"
        }
    .end annotation

    .line 28
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    return-object v0
.end method

.method public blacklist forMapMetadata(Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;
    .registers 3
    .param p1, "mapDefaultEntry"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata<",
            "**>;"
        }
    .end annotation

    .line 23
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapEntryLite;->getMetadata()Landroid/net/http/internal/com/google/protobuf/MapEntryLite$Metadata;

    move-result-object v0

    return-object v0
.end method

.method public blacklist forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;
    .registers 3
    .param p1, "mapField"    # Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Ljava/util/Map<",
            "**>;"
        }
    .end annotation

    .line 18
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    return-object v0
.end method

.method public blacklist getSerializedSize(ILjava/lang/Object;Ljava/lang/Object;)I
    .registers 5
    .param p1, "fieldNumber"    # I
    .param p2, "mapField"    # Ljava/lang/Object;
    .param p3, "mapDefaultEntry"    # Ljava/lang/Object;

    .line 67
    invoke-static {p1, p2, p3}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchemaLite;->getSerializedSizeLite(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public blacklist isImmutable(Ljava/lang/Object;)Z
    .registers 3
    .param p1, "mapField"    # Ljava/lang/Object;

    .line 33
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->isMutable()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public blacklist mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .param p1, "destMapField"    # Ljava/lang/Object;
    .param p2, "srcMapField"    # Ljava/lang/Object;

    .line 49
    invoke-static {p1, p2}, Landroid/net/http/internal/com/google/protobuf/MapFieldSchemaLite;->mergeFromLite(Ljava/lang/Object;Ljava/lang/Object;)Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist newMapField(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1, "unused"    # Ljava/lang/Object;

    .line 44
    invoke-static {}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->emptyMapField()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->mutableCopy()Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    move-result-object v0

    return-object v0
.end method

.method public blacklist toImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1, "mapField"    # Ljava/lang/Object;

    .line 38
    move-object v0, p1

    check-cast v0, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;

    invoke-virtual {v0}, Landroid/net/http/internal/com/google/protobuf/MapFieldLite;->makeImmutable()V

    .line 39
    return-object p1
.end method
