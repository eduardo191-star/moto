.class final Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;
.super Ljava/lang/Object;
.source "CodedInputStreamReader.java"

# interfaces
.implements Lcom/android/server/art/jarjar/com/google/protobuf/Reader;


# instance fields
.field private endGroupTag:I

.field private final input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

.field private nextTag:I

.field private tag:I


# direct methods
.method private constructor <init>(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    .line 44
    const-string v0, "input"

    invoke-static {p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    iput-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    .line 45
    iput-object p0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->wrapper:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;

    return-void
.end method

.method public static forCodedInput(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;)Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->wrapper:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;

    if-eqz v0, :cond_5

    return-object v0

    .line 40
    :cond_5
    new-instance v0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;

    invoke-direct {v0, p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;-><init>(Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;)V

    return-object v0
.end method

.method private mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 7

    .line 219
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 220
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v1

    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 223
    :try_start_f
    invoke-interface {p2, p1, p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    .line 224
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    iget p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_20

    if-ne p1, p2, :cond_1b

    .line 229
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    return-void

    .line 225
    :cond_1b
    :try_start_1b
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_20

    :catchall_20
    move-exception p1

    .line 229
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 230
    throw p1
.end method

.method private mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 8

    .line 186
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 187
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    iget v2, v1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    iget v3, v1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionLimit:I

    if-ge v2, v3, :cond_2f

    .line 192
    invoke-virtual {v1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->pushLimit(I)I

    move-result v0

    .line 193
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    iget v2, v1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    .line 194
    invoke-interface {p2, p1, p0, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Reader;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    .line 195
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V

    .line 196
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->recursionDepth:I

    .line 198
    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->popLimit(I)V

    return-void

    .line 188
    :cond_2f
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->recursionLimitExceeded()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private readGroup(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4

    .line 235
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 236
    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    .line 237
    invoke-interface {p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    return-object v0
.end method

.method private readMessage(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4

    .line 204
    invoke-interface {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 205
    invoke-direct {p0, v0, p1, p2}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    .line 206
    invoke-interface {p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    return-object v0
.end method

.method private requirePosition(I)V
    .registers 2

    .line 1329
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p0

    if-ne p0, p1, :cond_9

    return-void

    .line 1330
    :cond_9
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private requireWireType(I)V
    .registers 2

    .line 81
    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p0

    if-ne p0, p1, :cond_9

    return-void

    .line 82
    :cond_9
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method private verifyPackedFixed32Length(I)V
    .registers 2

    and-int/lit8 p0, p1, 0x3

    if-nez p0, :cond_5

    return-void

    .line 1324
    :cond_5
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private verifyPackedFixed64Length(I)V
    .registers 2

    and-int/lit8 p0, p1, 0x7

    if-nez p0, :cond_5

    return-void

    .line 1225
    :cond_5
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method


# virtual methods
.method public getFieldNumber()I
    .registers 2

    .line 55
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    if-eqz v0, :cond_a

    .line 56
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    goto :goto_12

    .line 59
    :cond_a
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    .line 61
    :goto_12
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eqz v0, :cond_20

    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    if-ne v0, p0, :cond_1b

    goto :goto_20

    .line 64
    :cond_1b
    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result p0

    return p0

    :cond_20
    :goto_20
    const p0, 0x7fffffff

    return p0
.end method

.method public getTag()I
    .registers 1

    .line 69
    iget p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    return p0
.end method

.method public mergeGroupField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5

    const/4 v0, 0x3

    .line 213
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 214
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    return-void
.end method

.method public mergeMessageField(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5

    const/4 v0, 0x2

    .line 180
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 181
    invoke-direct {p0, p1, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V

    return-void
.end method

.method public readBool()Z
    .registers 2

    const/4 v0, 0x0

    .line 130
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 131
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result p0

    return p0
.end method

.method public readBoolList(Ljava/util/List;)V
    .registers 4

    .line 691
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/BooleanArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 692
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/BooleanArrayList;

    .line 693
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 695
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 696
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 698
    :cond_1f
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 699
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 700
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 716
    :cond_34
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 704
    :cond_39
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 705
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 708
    :cond_4b
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 709
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 711
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 719
    :cond_58
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 721
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 722
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 724
    :cond_6f
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 725
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 726
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 742
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 730
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 731
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 734
    :cond_a3
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 735
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 737
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;
    .registers 2

    const/4 v0, 0x2

    .line 243
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 244
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public readBytesList(Ljava/util/List;)V
    .registers 4

    .line 856
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_26

    .line 861
    :cond_9
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 862
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_19

    return-void

    .line 865
    :cond_19
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 866
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_9

    .line 868
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 857
    :cond_26
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method public readDouble()D
    .registers 3

    const/4 v0, 0x1

    .line 88
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 89
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public readDoubleList(Ljava/util/List;)V
    .registers 6

    .line 285
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/DoubleArrayList;

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_59

    .line 286
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/DoubleArrayList;

    .line 287
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_3a

    if-ne p1, v1, :cond_35

    .line 289
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 290
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 291
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 293
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    .line 294
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_23

    goto :goto_a3

    .line 310
    :cond_35
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 298
    :cond_3a
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    .line 299
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4c

    goto :goto_a3

    .line 302
    :cond_4c
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 303
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_3a

    .line 305
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 313
    :cond_59
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8e

    if-ne v0, v1, :cond_89

    .line 315
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 316
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 317
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 319
    :cond_73
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 320
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_73

    goto :goto_a3

    .line 336
    :cond_89
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 324
    :cond_8e
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 325
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a4

    :goto_a3
    return-void

    .line 328
    :cond_a4
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 329
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8e

    .line 331
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readEnum()I
    .registers 2

    const/4 v0, 0x0

    .line 255
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 256
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result p0

    return p0
.end method

.method public readEnumList(Ljava/util/List;)V
    .registers 4

    .line 934
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 935
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    .line 936
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 938
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 939
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 941
    :cond_1f
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 942
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 943
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 959
    :cond_34
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 947
    :cond_39
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 948
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 951
    :cond_4b
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 952
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 954
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 962
    :cond_58
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 964
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 965
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 967
    :cond_6f
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 968
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 969
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 985
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 973
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 974
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 977
    :cond_a3
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 978
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 980
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readFixed32()I
    .registers 2

    const/4 v0, 0x5

    .line 124
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 125
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result p0

    return p0
.end method

.method public readFixed32List(Ljava/util/List;)V
    .registers 6

    .line 633
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    const/4 v1, 0x5

    const/4 v2, 0x2

    if-eqz v0, :cond_5b

    .line 634
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    .line 635
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_38

    if-ne p1, v1, :cond_33

    .line 646
    :cond_13
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 647
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_26

    goto/16 :goto_b2

    .line 650
    :cond_26
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 651
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_13

    .line 653
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 658
    :cond_33
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 637
    :cond_38
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 638
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 639
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int v3, v1, p1

    .line 641
    :cond_49
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 642
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v3, :cond_49

    goto :goto_b2

    .line 661
    :cond_5b
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8d

    if-ne v0, v1, :cond_88

    .line 672
    :cond_65
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 673
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_7b

    goto :goto_b2

    .line 676
    :cond_7b
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 677
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_65

    .line 679
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 684
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 663
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 664
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 665
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 667
    :cond_9d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 668
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_9d

    :goto_b2
    return-void
.end method

.method public readFixed64()J
    .registers 3

    const/4 v0, 0x1

    .line 118
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 119
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readFixed64List(Ljava/util/List;)V
    .registers 6

    .line 575
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_59

    .line 576
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    .line 577
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_3a

    if-ne p1, v1, :cond_35

    .line 579
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 580
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 581
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 583
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 584
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_23

    goto :goto_a3

    .line 600
    :cond_35
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 588
    :cond_3a
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 589
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4c

    goto :goto_a3

    .line 592
    :cond_4c
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 593
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_3a

    .line 595
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 603
    :cond_59
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8e

    if-ne v0, v1, :cond_89

    .line 605
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 606
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 607
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 609
    :cond_73
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 610
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_73

    goto :goto_a3

    .line 626
    :cond_89
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 614
    :cond_8e
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 615
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a4

    :goto_a3
    return-void

    .line 618
    :cond_a4
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 619
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8e

    .line 621
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readFloat()F
    .registers 2

    const/4 v0, 0x5

    .line 94
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 95
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result p0

    return p0
.end method

.method public readFloatList(Ljava/util/List;)V
    .registers 6

    .line 343
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/FloatArrayList;

    const/4 v1, 0x5

    const/4 v2, 0x2

    if-eqz v0, :cond_5b

    .line 344
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/FloatArrayList;

    .line 345
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_38

    if-ne p1, v1, :cond_33

    .line 356
    :cond_13
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/FloatArrayList;->addFloat(F)V

    .line 357
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_26

    goto/16 :goto_b2

    .line 360
    :cond_26
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 361
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_13

    .line 363
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 368
    :cond_33
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 347
    :cond_38
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 348
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 349
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int v3, v1, p1

    .line 351
    :cond_49
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/FloatArrayList;->addFloat(F)V

    .line 352
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v3, :cond_49

    goto :goto_b2

    .line 371
    :cond_5b
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8d

    if-ne v0, v1, :cond_88

    .line 382
    :cond_65
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 383
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_7b

    goto :goto_b2

    .line 386
    :cond_7b
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 387
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_65

    .line 389
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 394
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 373
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 374
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 375
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 377
    :cond_9d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 378
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_9d

    :goto_b2
    return-void
.end method

.method public readGroupList(Ljava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 6

    .line 836
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2a

    .line 839
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    .line 841
    :cond_b
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->readGroup(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 842
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v1

    if-nez v1, :cond_29

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    if-eqz v1, :cond_1f

    goto :goto_29

    .line 845
    :cond_1f
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v1

    if-eq v1, v0, :cond_b

    .line 848
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    :cond_29
    :goto_29
    return-void

    .line 837
    :cond_2a
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method public readInt32()I
    .registers 2

    const/4 v0, 0x0

    .line 112
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 113
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result p0

    return p0
.end method

.method public readInt32List(Ljava/util/List;)V
    .registers 4

    .line 517
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 518
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    .line 519
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 521
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 522
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 524
    :cond_1f
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 525
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 526
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 542
    :cond_34
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 530
    :cond_39
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 531
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 534
    :cond_4b
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 535
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 537
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 545
    :cond_58
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 547
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 548
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 550
    :cond_6f
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 551
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 552
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 568
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 556
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 557
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 560
    :cond_a3
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 561
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 563
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readInt64()J
    .registers 3

    const/4 v0, 0x0

    .line 106
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 107
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readInt64List(Ljava/util/List;)V
    .registers 6

    .line 459
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 460
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    .line 461
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 463
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 464
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 466
    :cond_1f
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 467
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 468
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 484
    :cond_34
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 472
    :cond_39
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 473
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 476
    :cond_4b
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 477
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 479
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 487
    :cond_58
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 489
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 490
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 492
    :cond_6f
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 493
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 494
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 510
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 498
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 499
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 502
    :cond_a3
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 503
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 505
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readMap(Ljava/util/Map;Lcom/android/server/art/jarjar/com/google/protobuf/MapEntryLite$Metadata;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 4

    const/4 p1, 0x2

    .line 1236
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 1237
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 1238
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->pushLimit(I)I

    const/4 p0, 0x0

    .line 1239
    throw p0
.end method

.method public readMessageList(Ljava/util/List;Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 6

    .line 804
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2a

    .line 807
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    .line 809
    :cond_b
    invoke-direct {p0, p2, p3}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->readMessage(Lcom/android/server/art/jarjar/com/google/protobuf/Schema;Lcom/android/server/art/jarjar/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 810
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v1

    if-nez v1, :cond_29

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    if-eqz v1, :cond_1f

    goto :goto_29

    .line 813
    :cond_1f
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v1

    if-eq v1, v0, :cond_b

    .line 816
    iput v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    :cond_29
    :goto_29
    return-void

    .line 805
    :cond_2a
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method public readSFixed32()I
    .registers 2

    const/4 v0, 0x5

    .line 261
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 262
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result p0

    return p0
.end method

.method public readSFixed32List(Ljava/util/List;)V
    .registers 6

    .line 992
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    const/4 v1, 0x5

    const/4 v2, 0x2

    if-eqz v0, :cond_5b

    .line 993
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    .line 994
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_38

    if-ne p1, v1, :cond_33

    .line 1005
    :cond_13
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1006
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_26

    goto/16 :goto_b2

    .line 1009
    :cond_26
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 1010
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_13

    .line 1012
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1017
    :cond_33
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 996
    :cond_38
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 997
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 998
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int v3, v1, p1

    .line 1000
    :cond_49
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1001
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v3, :cond_49

    goto :goto_b2

    .line 1020
    :cond_5b
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8d

    if-ne v0, v1, :cond_88

    .line 1031
    :cond_65
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1032
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_7b

    goto :goto_b2

    .line 1035
    :cond_7b
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 1036
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_65

    .line 1038
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1043
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1022
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 1023
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 1024
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 1026
    :cond_9d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1027
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_9d

    :goto_b2
    return-void
.end method

.method public readSFixed64()J
    .registers 3

    const/4 v0, 0x1

    .line 267
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 268
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readSFixed64List(Ljava/util/List;)V
    .registers 6

    .line 1050
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_59

    .line 1051
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    .line 1052
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_3a

    if-ne p1, v1, :cond_35

    .line 1054
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 1055
    invoke-direct {p0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 1056
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 1058
    :cond_23
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1059
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_23

    goto :goto_a3

    .line 1075
    :cond_35
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1063
    :cond_3a
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1064
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4c

    goto :goto_a3

    .line 1067
    :cond_4c
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 1068
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_3a

    .line 1070
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1078
    :cond_59
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8e

    if-ne v0, v1, :cond_89

    .line 1080
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 1081
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 1082
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 1084
    :cond_73
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1085
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_73

    goto :goto_a3

    .line 1101
    :cond_89
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1089
    :cond_8e
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1090
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a4

    :goto_a3
    return-void

    .line 1093
    :cond_a4
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 1094
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8e

    .line 1096
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readSInt32()I
    .registers 2

    const/4 v0, 0x0

    .line 273
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 274
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result p0

    return p0
.end method

.method public readSInt32List(Ljava/util/List;)V
    .registers 4

    .line 1108
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 1109
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    .line 1110
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 1112
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 1113
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 1115
    :cond_1f
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1116
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 1117
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 1133
    :cond_34
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1121
    :cond_39
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1122
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 1125
    :cond_4b
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 1126
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 1128
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1136
    :cond_58
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 1138
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 1139
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 1141
    :cond_6f
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1142
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 1143
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 1159
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1147
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1148
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 1151
    :cond_a3
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 1152
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 1154
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readSInt64()J
    .registers 3

    const/4 v0, 0x0

    .line 279
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 280
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readSInt64List(Ljava/util/List;)V
    .registers 6

    .line 1166
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 1167
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    .line 1168
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 1170
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 1171
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 1173
    :cond_1f
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1174
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 1175
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 1191
    :cond_34
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1179
    :cond_39
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1180
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 1183
    :cond_4b
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 1184
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 1186
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1194
    :cond_58
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 1196
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 1197
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 1199
    :cond_6f
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1200
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 1201
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 1217
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1205
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1206
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 1209
    :cond_a3
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 1210
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 1212
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readString()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x2

    .line 136
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 137
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readStringList(Ljava/util/List;)V
    .registers 3

    const/4 v0, 0x0

    .line 749
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->readStringListInternal(Ljava/util/List;Z)V

    return-void
.end method

.method public readStringListInternal(Ljava/util/List;Z)V
    .registers 5

    .line 758
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_53

    .line 762
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    if-eqz v0, :cond_2f

    if-nez p2, :cond_2f

    .line 763
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;

    .line 765
    :cond_12
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;

    move-result-object p1

    invoke-interface {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/LazyStringList;->add(Lcom/android/server/art/jarjar/com/google/protobuf/ByteString;)V

    .line 766
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_22

    goto :goto_45

    .line 769
    :cond_22
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 770
    iget p2, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, p2, :cond_12

    .line 772
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    :cond_2f
    if-eqz p2, :cond_36

    .line 778
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->readStringRequireUtf8()Ljava/lang/String;

    move-result-object v0

    goto :goto_3a

    :cond_36
    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->readString()Ljava/lang/String;

    move-result-object v0

    :goto_3a
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 779
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_46

    :goto_45
    return-void

    .line 782
    :cond_46
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 783
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_2f

    .line 785
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 759
    :cond_53
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method public readStringListRequireUtf8(Ljava/util/List;)V
    .registers 3

    const/4 v0, 0x1

    .line 754
    invoke-virtual {p0, p1, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->readStringListInternal(Ljava/util/List;Z)V

    return-void
.end method

.method public readStringRequireUtf8()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x2

    .line 142
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 143
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readStringRequireUtf8()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readUInt32()I
    .registers 2

    const/4 v0, 0x0

    .line 249
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 250
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p0

    return p0
.end method

.method public readUInt32List(Ljava/util/List;)V
    .registers 4

    .line 876
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 877
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;

    .line 878
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 880
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 881
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 883
    :cond_1f
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 884
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 885
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 901
    :cond_34
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 889
    :cond_39
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/server/art/jarjar/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 890
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 893
    :cond_4b
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 894
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 896
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 904
    :cond_58
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 906
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 907
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 909
    :cond_6f
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 910
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 911
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 927
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 915
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 916
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 919
    :cond_a3
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 920
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 922
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readUInt64()J
    .registers 3

    const/4 v0, 0x0

    .line 100
    invoke-direct {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 101
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readUInt64List(Ljava/util/List;)V
    .registers 6

    .line 401
    instance-of v0, p1, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 402
    move-object v0, p1

    check-cast v0, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;

    .line 403
    iget p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 405
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 406
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 408
    :cond_1f
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 409
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 410
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 426
    :cond_34
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 414
    :cond_39
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/server/art/jarjar/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 415
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 418
    :cond_4b
    iget-object p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 419
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 421
    iput p1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 429
    :cond_58
    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 431
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 432
    iget-object v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 434
    :cond_6f
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 435
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 436
    invoke-direct {p0, v1}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 452
    :cond_88
    invoke-static {}, Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/art/jarjar/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 440
    :cond_8d
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 441
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 444
    :cond_a3
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 445
    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 447
    iput v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public skipField()Z
    .registers 3

    .line 74
    iget-object v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-nez v0, :cond_16

    iget v0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->tag:I

    iget v1, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    if-ne v0, v1, :cond_f

    goto :goto_16

    .line 77
    :cond_f
    iget-object p0, p0, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0, v0}, Lcom/android/server/art/jarjar/com/google/protobuf/CodedInputStream;->skipField(I)Z

    move-result p0

    return p0

    :cond_16
    :goto_16
    const/4 p0, 0x0

    return p0
.end method
