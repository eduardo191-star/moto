.class final Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchemaLite;
.super Ljava/lang/Object;
.source "MapFieldSchemaLite.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchema;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getSerializedSizeLite(ILjava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 73
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    .line 74
    invoke-static {p2}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    .line 76
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    const/4 p2, 0x0

    if-eqz p0, :cond_d

    return p2

    .line 80
    :cond_d
    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-nez p1, :cond_1c

    return p2

    :cond_1c
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map$Entry;

    .line 81
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    invoke-interface {p0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    const/4 p0, 0x0

    throw p0
.end method

.method private static mergeFromLite(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;
    .registers 3

    .line 54
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    .line 55
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    .line 56
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    .line 57
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_14

    .line 58
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;->mutableCopy()Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    move-result-object p0

    .line 60
    :cond_14
    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;->mergeFrom(Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;)V

    :cond_17
    return-object p0
.end method


# virtual methods
.method public forMapData(Ljava/lang/Object;)Ljava/util/Map;
    .registers 2

    .line 28
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    return-object p1
.end method

.method public forMapMetadata(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/MapEntryLite$Metadata;
    .registers 2

    .line 23
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;
    .registers 2

    .line 18
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    return-object p1
.end method

.method public getSerializedSize(ILjava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .line 67
    invoke-static {p1, p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchemaLite;->getSerializedSizeLite(ILjava/lang/Object;Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method public isImmutable(Ljava/lang/Object;)Z
    .registers 2

    .line 33
    check-cast p1, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    invoke-virtual {p1}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;->isMutable()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 49
    invoke-static {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldSchemaLite;->mergeFromLite(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    move-result-object p0

    return-object p0
.end method

.method public newMapField(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 44
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;->emptyMapField()Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;->mutableCopy()Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    move-result-object p0

    return-object p0
.end method

.method public toImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 38
    move-object p0, p1

    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MapFieldLite;->makeImmutable()V

    return-object p1
.end method
