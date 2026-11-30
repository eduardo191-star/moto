.class public final Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;
.super Ljava/util/LinkedHashMap;
.source "MapFieldLite.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/LinkedHashMap<",
        "TK;TV;>;"
    }
.end annotation


# static fields
.field private static final EMPTY_MAP_FIELD:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;


# instance fields
.field private isMutable:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 37
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    invoke-direct {v0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;-><init>()V

    sput-object v0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    .line 40
    invoke-virtual {v0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->makeImmutable()V

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    .line 28
    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v0, 0x1

    .line 29
    iput-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->isMutable:Z

    return-void
.end method

.method private constructor <init>(Ljava/util/Map;)V
    .registers 2

    .line 33
    invoke-direct {p0, p1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    const/4 p1, 0x1

    .line 34
    iput-boolean p1, p0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->isMutable:Z

    return-void
.end method

.method static calculateHashCodeForMap(Ljava/util/Map;)I
    .registers 4

    .line 153
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 155
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->calculateHashCodeForObject(Ljava/lang/Object;)I

    move-result v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->calculateHashCodeForObject(Ljava/lang/Object;)I

    move-result v1

    xor-int/2addr v1, v2

    add-int/2addr v0, v1

    goto :goto_9

    :cond_28
    return v0
.end method

.method private static calculateHashCodeForObject(Ljava/lang/Object;)I
    .registers 2

    .line 137
    instance-of v0, p0, [B

    if-eqz v0, :cond_b

    .line 138
    check-cast p0, [B

    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->hashCode([B)I

    move-result p0

    return p0

    .line 141
    :cond_b
    instance-of v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/Internal$EnumLite;

    if-nez v0, :cond_14

    .line 144
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    return p0

    .line 142
    :cond_14
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method private static checkForNullKeysAndValues(Ljava/util/Map;)V
    .registers 3

    .line 94
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 95
    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    invoke-interface {p0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8

    :cond_1d
    return-void
.end method

.method public static emptyMapField()Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;
    .registers 1

    .line 46
    sget-object v0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->EMPTY_MAP_FIELD:Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    return-object v0
.end method

.method private ensureMutable()V
    .registers 1

    .line 206
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->isMutable()Z

    move-result p0

    if-eqz p0, :cond_7

    return-void

    .line 207
    :cond_7
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p0
.end method

.method private static equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 3

    .line 101
    instance-of v0, p0, [B

    if-eqz v0, :cond_11

    instance-of v0, p1, [B

    if-eqz v0, :cond_11

    .line 102
    check-cast p0, [B

    check-cast p1, [B

    invoke-static {p0, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p0

    return p0

    .line 104
    :cond_11
    invoke-virtual {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method static equals(Ljava/util/Map;Ljava/util/Map;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 115
    :cond_4
    invoke-interface {p0}, Ljava/util/Map;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v2

    const/4 v3, 0x0

    if-eq v1, v2, :cond_10

    return v3

    .line 118
    :cond_10
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_18
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 119
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2f

    return v3

    .line 122
    :cond_2f
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    return v3

    :cond_42
    return v0
.end method


# virtual methods
.method public clear()V
    .registers 1

    .line 63
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->ensureMutable()V

    .line 64
    invoke-super {p0}, Ljava/util/LinkedHashMap;->clear()V

    return-void
.end method

.method public entrySet()Ljava/util/Set;
    .registers 2

    .line 58
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object p0

    :cond_9
    invoke-super {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    .line 133
    instance-of v0, p1, Ljava/util/Map;

    if-eqz v0, :cond_e

    check-cast p1, Ljava/util/Map;

    invoke-static {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->equals(Ljava/util/Map;Ljava/util/Map;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public hashCode()I
    .registers 1

    .line 162
    invoke-static {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->calculateHashCodeForMap(Ljava/util/Map;)I

    move-result p0

    return p0
.end method

.method public isMutable()Z
    .registers 1

    .line 202
    iget-boolean p0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->isMutable:Z

    return p0
.end method

.method public makeImmutable()V
    .registers 2

    const/4 v0, 0x0

    .line 197
    iput-boolean v0, p0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->isMutable:Z

    return-void
.end method

.method public mergeFrom(Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;)V
    .registers 3

    .line 50
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->ensureMutable()V

    .line 51
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    .line 52
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->putAll(Ljava/util/Map;)V

    :cond_c
    return-void
.end method

.method public mutableCopy()Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;
    .registers 2

    .line 189
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    new-instance p0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;-><init>()V

    return-object p0

    :cond_c
    new-instance v0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    invoke-direct {v0, p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;-><init>(Ljava/util/Map;)V

    return-object v0
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 69
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->ensureMutable()V

    .line 70
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    invoke-static {p2}, Lcom/android/server/deviceconfig/internal/protobuf/Internal;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    invoke-super {p0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public putAll(Ljava/util/Map;)V
    .registers 2

    .line 82
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->ensureMutable()V

    .line 83
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->checkForNullKeysAndValues(Ljava/util/Map;)V

    .line 84
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->putAll(Ljava/util/Map;)V

    return-void
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 89
    invoke-direct {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->ensureMutable()V

    .line 90
    invoke-super {p0, p1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
