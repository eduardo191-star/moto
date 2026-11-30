.class final Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchemaLite;
.super Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;
.source "ExtensionSchemaLite.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 18
    invoke-direct {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;-><init>()V

    return-void
.end method


# virtual methods
.method extensionNumber(Ljava/util/Map$Entry;)I
    .registers 2

    .line 308
    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 309
    throw p0
.end method

.method findExtensionByNumber(Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;I)Ljava/lang/Object;
    .registers 4

    .line 518
    invoke-virtual {p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;->findLiteExtensionByNumber(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;I)Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite$GeneratedExtension;

    const/4 p0, 0x0

    return-object p0
.end method

.method getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;
    .registers 2

    .line 27
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method getMutableExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;
    .registers 2

    .line 37
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    throw p0
.end method

.method hasExtensions(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)Z
    .registers 2

    .line 0
    const/4 p0, 0x0

    return p0
.end method

.method makeImmutable(Ljava/lang/Object;)V
    .registers 2

    .line 42
    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchemaLite;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->makeImmutable()V

    return-void
.end method

.method parseExtension(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
    .registers 8

    .line 55
    invoke-static {p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 57
    throw p0
.end method

.method parseLengthPrefixedMessageSetItem(Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;)V
    .registers 5

    .line 528
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 531
    throw p0
.end method

.method parseMessageSetItem(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;)V
    .registers 5

    .line 542
    invoke-static {p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 545
    throw p0
.end method

.method serializeExtension(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V
    .registers 3

    .line 315
    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 316
    throw p0
.end method
