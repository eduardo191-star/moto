.class abstract Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;
.super Ljava/lang/Object;
.source "ExtensionSchema.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method abstract extensionNumber(Ljava/util/Map$Entry;)I
.end method

.method abstract findExtensionByNumber(Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;I)Ljava/lang/Object;
.end method

.method abstract getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;
.end method

.method abstract getMutableExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;
.end method

.method abstract hasExtensions(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)Z
.end method

.method abstract makeImmutable(Ljava/lang/Object;)V
.end method

.method abstract parseExtension(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;)Ljava/lang/Object;
.end method

.method abstract parseLengthPrefixedMessageSetItem(Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;)V
.end method

.method abstract parseMessageSetItem(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;)V
.end method

.method abstract serializeExtension(Lcom/android/server/art/jarjar/com/google/protobuf/Writer;Ljava/util/Map$Entry;)V
.end method
