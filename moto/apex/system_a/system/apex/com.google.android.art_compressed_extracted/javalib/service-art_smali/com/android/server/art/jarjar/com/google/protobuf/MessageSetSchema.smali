.class final Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;
.super Ljava/lang/Object;
.source "MessageSetSchema.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/Schema;


# instance fields
.field private final defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

.field private final extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

.field private final hasExtensions:Z

.field private final unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;


# direct methods
.method private constructor <init>(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V
    .registers 4

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    .line 27
    invoke-virtual {p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->hasExtensions(Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    .line 28
    iput-object p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    .line 29
    iput-object p3, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    return-void
.end method

.method private getUnknownFieldsSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I
    .registers 3

    .line 377
    invoke-virtual {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 378
    invoke-virtual {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getSerializedSizeAsMessageSet(Ljava/lang/Object;)I

    move-result p0

    return p0
.end method

.method private mergeFromHelper(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 13

    .line 230
    invoke-virtual {p1, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    .line 231
    invoke-virtual {p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getMutableExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object v4

    .line 234
    :goto_8
    :try_start_8
    invoke-interface {p4}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->getFieldNumber()I

    move-result v0
    :try_end_c
    .catchall {:try_start_8 .. :try_end_c} :catchall_2d

    const v1, 0x7fffffff

    if-ne v0, v1, :cond_15

    .line 251
    invoke-virtual {p1, p3, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :cond_15
    move-object v0, p0

    move-object v5, p1

    move-object v3, p2

    move-object v1, p4

    move-object v2, p5

    .line 238
    :try_start_1a
    invoke-direct/range {v0 .. v6}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->parseMessageSetItemOrUnknownField(Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Z

    move-result p0
    :try_end_1e
    .catchall {:try_start_1a .. :try_end_1e} :catchall_2a

    if-eqz p0, :cond_26

    move-object p0, v0

    move-object p4, v1

    move-object p5, v2

    move-object p2, v3

    move-object p1, v5

    goto :goto_8

    .line 251
    :cond_26
    invoke-virtual {v5, p3, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void

    :catchall_2a
    move-exception v0

    :goto_2b
    move-object p0, v0

    goto :goto_30

    :catchall_2d
    move-exception v0

    move-object v5, p1

    goto :goto_2b

    :goto_30
    invoke-virtual {v5, p3, v6}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->setBuilderToMessage(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 252
    throw p0
.end method

.method static newSchema(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;
    .registers 4

    .line 36
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;

    invoke-direct {v0, p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;)V

    return-object v0
.end method

.method private parseMessageSetItemOrUnknownField(Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)Z
    .registers 13

    .line 270
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->getTag()I

    move-result v0

    .line 271
    sget v1, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->MESSAGE_SET_ITEM_TAG:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_2b

    .line 272
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v1

    const/4 v4, 0x2

    if-ne v1, v4, :cond_26

    .line 273
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    .line 275
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v0

    .line 274
    invoke-virtual {p3, p2, p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->findExtensionByNumber(Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;I)Ljava/lang/Object;

    move-result-object p0

    if-eqz p0, :cond_21

    .line 277
    invoke-virtual {p3, p1, p0, p2, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->parseLengthPrefixedMessageSetItem(Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;)V

    return v3

    .line 281
    :cond_21
    invoke-virtual {p5, p6, p1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->mergeOneFieldFrom(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;I)Z

    move-result p0

    return p0

    .line 284
    :cond_26
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->skipField()Z

    move-result p0

    return p0

    :cond_2b
    const/4 v0, 0x0

    move-object v1, v0

    .line 312
    :cond_2d
    :goto_2d
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->getFieldNumber()I

    move-result v4

    const v5, 0x7fffffff

    if-ne v4, v5, :cond_37

    goto :goto_5f

    .line 317
    :cond_37
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->getTag()I

    move-result v4

    .line 318
    sget v5, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->MESSAGE_SET_TYPE_ID_TAG:I

    if-ne v4, v5, :cond_4a

    .line 319
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readUInt32()I

    move-result v2

    .line 320
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    .line 321
    invoke-virtual {p3, p2, v0, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->findExtensionByNumber(Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;I)Ljava/lang/Object;

    move-result-object v0

    goto :goto_2d

    .line 323
    :cond_4a
    sget v5, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->MESSAGE_SET_MESSAGE_TAG:I

    if-ne v4, v5, :cond_59

    if-eqz v0, :cond_54

    .line 325
    invoke-virtual {p3, p1, v0, p2, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->parseLengthPrefixedMessageSetItem(Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;)V

    goto :goto_2d

    .line 330
    :cond_54
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object v1

    goto :goto_2d

    .line 333
    :cond_59
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->skipField()Z

    move-result v4

    if-nez v4, :cond_2d

    .line 339
    :goto_5f
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Reader;->getTag()I

    move-result p0

    sget p1, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->MESSAGE_SET_ITEM_END_TAG:I

    if-ne p0, p1, :cond_73

    if-eqz v1, :cond_72

    if-eqz v0, :cond_6f

    .line 348
    invoke-virtual {p3, v1, v0, p2, p4}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->parseMessageSetItem(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;)V

    goto :goto_72

    .line 350
    :cond_6f
    invoke-virtual {p5, p6, v2, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->addLengthDelimited(Ljava/lang/Object;ILcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    :cond_72
    :goto_72
    return v3

    .line 340
    :cond_73
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidEndTag()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private writeUnknownFieldsHelper(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 4

    .line 111
    invoke-virtual {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {p1, p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->writeAsMessageSetTo(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 5

    .line 53
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 54
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    const/4 p0, 0x0

    return p0

    .line 58
    :cond_14
    iget-boolean v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    if-eqz v0, :cond_29

    .line 59
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p1

    .line 60
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    .line 61
    invoke-virtual {p1, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_29
    const/4 p0, 0x1

    return p0
.end method

.method public getSerializedSize(Ljava/lang/Object;)I
    .registers 4

    .line 366
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {p0, v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->getUnknownFieldsSerializedSize(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;)I

    move-result v0

    .line 368
    iget-boolean v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    if-eqz v1, :cond_15

    .line 369
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->getMessageSetSerializedSize()I

    move-result p0

    add-int/2addr v0, p0

    :cond_15
    return v0
.end method

.method public hashCode(Ljava/lang/Object;)I
    .registers 4

    .line 68
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->getFromMessage(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    .line 69
    iget-boolean v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    if-eqz v1, :cond_1b

    .line 70
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    mul-int/lit8 v0, v0, 0x35

    .line 71
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->hashCode()I

    move-result p0

    add-int/2addr v0, p0

    :cond_1b
    return v0
.end method

.method public final isInitialized(Ljava/lang/Object;)Z
    .registers 2

    .line 358
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object p0

    .line 359
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->isInitialized()Z

    move-result p0

    return p0
.end method

.method public makeImmutable(Ljava/lang/Object;)V
    .registers 3

    .line 257
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;->makeImmutable(Ljava/lang/Object;)V

    .line 258
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->makeImmutable(Ljava/lang/Object;)V

    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 10

    .line 216
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    iget-object v2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    move-object v0, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->mergeFromHelper(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    .line 78
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-static {v0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->mergeUnknownFields(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 79
    iget-boolean v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->hasExtensions:Z

    if-eqz v0, :cond_e

    .line 80
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-static {p0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/SchemaUtil;->mergeExtensions(Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_e
    return-void
.end method

.method public mergeFrom(Ljava/lang/Object;[BIILcom/android/server/art/jarjar/com/google/protobuf/ArrayDecoders$Registers;)V
    .registers 6

    .line 121
    move-object p0, p1

    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    iget-object p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    .line 122
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->getDefaultInstance()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p3

    if-ne p2, p3, :cond_11

    .line 123
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    move-result-object p2

    .line 124
    iput-object p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSetLite;

    .line 126
    :cond_11
    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 127
    throw p0
.end method

.method public newInstance()Ljava/lang/Object;
    .registers 2

    .line 44
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    instance-of v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    if-eqz v0, :cond_d

    .line 45
    check-cast p0, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;->newMutableInstance()Lcom/android/server/art/jarjar/com/google/protobuf/GeneratedMessageLite;

    move-result-object p0

    return-object p0

    .line 47
    :cond_d
    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;->newBuilderForType()Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite$Builder;

    move-result-object p0

    invoke-interface {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite$Builder;->buildPartial()Lcom/android/server/art/jarjar/com/google/protobuf/MessageLite;

    move-result-object p0

    return-object p0
.end method

.method public writeTo(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V
    .registers 5

    .line 87
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionSchema;->getExtensions(Ljava/lang/Object;)Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;

    move-result-object v0

    .line 88
    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/FieldSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 89
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_16

    .line 102
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;

    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/MessageSetSchema;->writeUnknownFieldsHelper(Lcom/android/server/art/jarjar/com/google/protobuf/UnknownFieldSchema;Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Writer;)V

    return-void

    .line 90
    :cond_16
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Map$Entry;

    .line 91
    invoke-interface {p0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite$$ExternalSyntheticThrowCCEIfNotNull0;->m(Ljava/lang/Object;)V

    const/4 p0, 0x0

    .line 92
    throw p0
.end method
