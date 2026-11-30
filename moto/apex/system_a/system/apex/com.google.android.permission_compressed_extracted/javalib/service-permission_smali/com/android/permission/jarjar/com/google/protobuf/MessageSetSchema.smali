.class final Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;
.super Ljava/lang/Object;
.source "MessageSetSchema.java"

# interfaces
.implements Lcom/android/permission/jarjar/com/google/protobuf/Schema;


# instance fields
.field private final defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

.field private final extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

.field private final hasExtensions:Z

.field private final unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;


# direct methods
.method private constructor <init>(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V
    .registers 4

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    .line 27
    invoke-virtual {p2, p3}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->hasExtensions(Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    .line 28
    iput-object p2, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    .line 29
    iput-object p3, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    return-void
.end method

.method private getUnknownFieldsSerializedSize(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I
    .registers 3

    .line 379
    invoke-virtual {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 380
    invoke-virtual {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getSerializedSizeAsMessageSet(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method static newSchema(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;
    .registers 4

    .line 36
    new-instance v0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;-><init>(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;)V

    return-object v0
.end method

.method private writeUnknownFieldsHelper(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    .line 111
    invoke-virtual {p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0, p3}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->writeAsMessageSetTo(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 5

    .line 53
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 54
    iget-object v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    const/4 p0, 0x0

    return p0

    .line 58
    :cond_14
    iget-boolean v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    if-eqz v0, :cond_29

    .line 59
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p1

    .line 60
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p2}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    .line 61
    invoke-virtual {p1, p0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_29
    const/4 p0, 0x1

    return p0
.end method

.method public getSerializedSize(Ljava/lang/Object;)I
    .registers 4

    .line 368
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {p0, v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->getUnknownFieldsSerializedSize(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I

    move-result v0

    .line 370
    iget-boolean v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    if-eqz v1, :cond_15

    .line 371
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->getMessageSetSerializedSize()I

    move-result p0

    add-int/2addr v0, p0

    :cond_15
    return v0
.end method

.method public hashCode(Ljava/lang/Object;)I
    .registers 4

    .line 68
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 69
    iget-boolean v1, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    if-eqz v1, :cond_1b

    .line 70
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    mul-int/lit8 v0, v0, 0x35

    .line 71
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    :cond_1b
    return v0
.end method

.method public final isInitialized(Ljava/lang/Object;)Z
    .registers 2

    .line 360
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    .line 361
    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->isInitialized()Z

    move-result p0

    return p0
.end method

.method public makeImmutable(Ljava/lang/Object;)V
    .registers 3

    .line 257
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;->makeImmutable(Ljava/lang/Object;)V

    .line 258
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->makeImmutable(Ljava/lang/Object;)V

    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 78
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-static {v0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->mergeUnknownFields(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 79
    iget-boolean v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    if-eqz v0, :cond_e

    .line 80
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-static {p0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/SchemaUtil;->mergeExtensions(Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_e
    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;[BIILcom/android/permission/jarjar/com/google/protobuf/ArrayDecoders$Registers;)V
    .registers 6

    .line 121
    move-object p0, p1

    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    iget-object p2, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    .line 122
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p3

    if-ne p2, p3, :cond_11

    .line 123
    invoke-static {}, Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p2

    .line 124
    iput-object p2, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSetLite;

    .line 126
    :cond_11
    invoke-static {p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 127
    throw p0
.end method

.method public newInstance()Ljava/lang/Object;
    .registers 2

    .line 44
    iget-object p0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    instance-of v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_d

    .line 45
    check-cast p0, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/permission/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0

    .line 47
    :cond_d
    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;->newBuilderForType()Lcom/android/permission/jarjar/com/google/protobuf/MessageLite$Builder;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/permission/jarjar/com/google/protobuf/MessageLite$Builder;->buildPartial()Lcom/android/permission/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    return-object p0
.end method

.method public writeTo(Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V
    .registers 5

    .line 87
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, p1}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Lcom/android/permission/jarjar/com/google/protobuf/FieldSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 89
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_16

    .line 102
    iget-object v0, p0, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {p0, v0, p1, p2}, Lcom/android/permission/jarjar/com/google/protobuf/MessageSetSchema;->writeUnknownFieldsHelper(Lcom/android/permission/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/permission/jarjar/com/google/protobuf/Writer;)V

    return-void

    .line 90
    :cond_16
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map$Entry;

    .line 91
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/permission/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 92
    throw p0
.end method
