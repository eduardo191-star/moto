.class Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchemaLite;
.super Ljava/lang/Object;
.source "MapFieldSchemaLite.java"

# interfaces
.implements Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchema;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static mergeFromLite(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;
    .registers 3

    .line 54
    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    .line 55
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    .line 56
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    .line 57
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->isMutable()Z

    move-result v0

    if-nez v0, :cond_14

    .line 58
    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    move-result-object p0

    .line 60
    :cond_14
    invoke-virtual {p0, p1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->mergeFrom(Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;)V

    :cond_17
    return-object p0
.end method


# virtual methods
.method public forMapData(Ljava/lang/Object;)Ljava/util/Map;
    .registers 2

    .line 28
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    return-object p1
.end method

.method public forMapMetadata(Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/MapEntryLite$Metadata;
    .registers 2

    .line 23
    invoke-static {p1}, Lcom/android/server/deviceconfig/internal/common/collect/MapMakerInternalMap$1$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public forMutableMapData(Ljava/lang/Object;)Ljava/util/Map;
    .registers 2

    .line 18
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    return-object p1
.end method

.method public isImmutable(Ljava/lang/Object;)Z
    .registers 2

    .line 33
    check-cast p1, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    invoke-virtual {p1}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->isMutable()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 49
    invoke-static {p1, p2}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldSchemaLite;->mergeFromLite(Ljava/lang/Object;Ljava/lang/Object;)Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    move-result-object p0

    return-object p0
.end method

.method public newMapField(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 44
    invoke-static {}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->emptyMapField()Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->mutableCopy()Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    move-result-object p0

    return-object p0
.end method

.method public toImmutable(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 38
    move-object p0, p1

    check-cast p0, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;

    invoke-virtual {p0}, Lcom/android/server/deviceconfig/internal/protobuf/MapFieldLite;->makeImmutable()V

    return-object p1
.end method
