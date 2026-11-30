.class public final Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"

# interfaces
.implements Lcom/android/server/healthconnect/jarjar/protobuf/Schema;


# instance fields
.field public defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

.field public extensionSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

.field public unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;


# virtual methods
.method public final equals(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)Z
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iget-object p1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    iget-object p0, p2, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 14
    .line 15
    invoke-virtual {p1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    if-nez p0, :cond_16

    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return p0

    .line 23
    :cond_16
    const/4 p0, 0x1

    .line 24
    return p0
.end method

.method public final getSerializedSize(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I
    .registers 8

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 9
    .line 10
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->memoizedSerializedSize:I

    .line 11
    .line 12
    const/4 v0, -0x1

    .line 13
    if-eq p1, v0, :cond_f

    .line 14
    .line 15
    return p1

    .line 16
    :cond_f
    const/4 p1, 0x0

    .line 17
    move v0, p1

    .line 18
    :goto_11
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->count:I

    .line 19
    .line 20
    if-ge p1, v1, :cond_3b

    .line 21
    .line 22
    iget-object v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->tags:[I

    .line 23
    .line 24
    aget v1, v1, p1

    .line 25
    .line 26
    const/4 v2, 0x3

    .line 27
    ushr-int/2addr v1, v2

    .line 28
    iget-object v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->objects:[Ljava/lang/Object;

    .line 29
    .line 30
    aget-object v3, v3, p1

    .line 31
    .line 32
    check-cast v3, Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 33
    .line 34
    const/4 v4, 0x1

    .line 35
    invoke-static {v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    const/4 v5, 0x2

    .line 40
    mul-int/2addr v4, v5

    .line 41
    invoke-static {v5}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeTagSize(I)I

    .line 42
    .line 43
    .line 44
    move-result v5

    .line 45
    invoke-static {v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeUInt32SizeNoTag(I)I

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    add-int/2addr v1, v5

    .line 50
    add-int/2addr v1, v4

    .line 51
    invoke-static {v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStream$ArrayEncoder;->computeBytesSize(ILcom/android/server/healthconnect/jarjar/protobuf/ByteString;)I

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    add-int/2addr v2, v1

    .line 56
    add-int/2addr v0, v2

    .line 57
    add-int/lit8 p1, p1, 0x1

    .line 58
    .line 59
    goto :goto_11

    .line 60
    :cond_3b
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->memoizedSerializedSize:I

    .line 61
    .line 62
    return v0
.end method

.method public final hashCode(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;)I
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 2
    .line 3
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    iget-object p0, p1, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->hashCode()I

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    return p0
.end method

.method public final isInitialized(Ljava/lang/Object;)Z
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    .line 7
    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    throw p0
.end method

.method public final makeImmutable(Ljava/lang/Object;)V
    .registers 4

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    .line 2
    .line 3
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLiteSchema;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    move-object v0, p1

    .line 9
    check-cast v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 10
    .line 11
    iget-object v0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 12
    .line 13
    iget-boolean v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 14
    .line 15
    if-eqz v1, :cond_13

    .line 16
    .line 17
    const/4 v1, 0x0

    .line 18
    iput-boolean v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->isMutable:Z

    .line 19
    .line 20
    :cond_13
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    const/4 p0, 0x0

    .line 29
    throw p0
.end method

.method public final mergeFrom(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V
    .registers 4

    .line 26
    iget-object p2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 27
    invoke-virtual {p2, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;->getBuilderFromMessage(Ljava/lang/Object;)Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Ljava/lang/ClassCastException;

    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    throw p0
.end method

.method public final mergeFrom(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    .line 25
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->unknownFieldSchema:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;

    invoke-static {p0, p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/SchemaUtil;->mergeUnknownFields(Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSchema;Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public final mergeFrom(Ljava/lang/Object;[BIILcom/android/server/healthconnect/jarjar/protobuf/ArrayDecoders$Registers;)V
    .registers 6

    .line 1
    move-object p0, p1

    .line 2
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 3
    .line 4
    iget-object p2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 5
    .line 6
    sget-object p3, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->DEFAULT_INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 7
    .line 8
    if-ne p2, p3, :cond_f

    .line 9
    .line 10
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 11
    .line 12
    .line 13
    move-result-object p2

    .line 14
    iput-object p2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->unknownFields:Lcom/android/server/healthconnect/jarjar/protobuf/UnknownFieldSetLite;

    .line 15
    .line 16
    :cond_f
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    new-instance p0, Ljava/lang/ClassCastException;

    .line 20
    .line 21
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 22
    .line 23
    .line 24
    throw p0
.end method

.method public final newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->defaultInstance:Lcom/android/server/healthconnect/jarjar/protobuf/MessageLite;

    .line 2
    .line 3
    instance-of v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 4
    .line 5
    if-eqz v0, :cond_d

    .line 6
    .line 7
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 8
    .line 9
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->newMutableInstance$1()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0

    .line 14
    :cond_d
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 15
    .line 16
    sget-object v0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;->NEW_BUILDER:Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;->dynamicMethod(Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$MethodToInvoke;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    check-cast p0, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;

    .line 23
    .line 24
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite$Builder;->buildPartial()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method

.method public final writeTo(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedOutputStreamWriter;)V
    .registers 3

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/MessageSetSchema;->extensionSchema:Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionSchemaLite;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/AbstractMessageLite$$ExternalSyntheticOutline0;->m(Ljava/lang/Object;)V

    .line 7
    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    throw p0
.end method
