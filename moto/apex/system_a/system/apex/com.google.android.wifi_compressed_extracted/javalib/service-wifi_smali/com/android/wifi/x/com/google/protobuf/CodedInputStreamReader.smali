.class final Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;
.super Ljava/lang/Object;
.source "CodedInputStreamReader.java"

# interfaces
.implements Lcom/android/wifi/x/com/google/protobuf/Reader;


# instance fields
.field private endGroupTag:I

.field private final input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

.field private nextTag:I

.field private tag:I


# direct methods
.method private constructor <init>(Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;)V
    .registers 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 34
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    .line 44
    const-string v0, "input"

    invoke-static {p1, v0}, Lcom/android/wifi/x/com/google/protobuf/Internal;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    iput-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    .line 45
    iput-object p0, p1, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->wrapper:Ljava/lang/Object;

    return-void
.end method

.method public static forCodedInput(Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;)Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;
    .registers 2

    .line 37
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->wrapper:Ljava/lang/Object;

    if-eqz v0, :cond_7

    .line 38
    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;

    return-object v0

    .line 40
    :cond_7
    new-instance v0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;

    invoke-direct {v0, p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;-><init>(Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;)V

    return-object v0
.end method

.method private mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 7

    .line 217
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 218
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->makeTag(II)I

    move-result v1

    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 221
    :try_start_f
    invoke-interface {p2, p1, p0, p3}, Lcom/android/wifi/x/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Reader;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V

    .line 222
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    iget p2, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I
    :try_end_16
    .catchall {:try_start_f .. :try_end_16} :catchall_20

    if-ne p1, p2, :cond_1b

    .line 227
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    return-void

    .line 223
    :cond_1b
    :try_start_1b
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p1

    throw p1
    :try_end_20
    .catchall {:try_start_1b .. :try_end_20} :catchall_20

    :catchall_20
    move-exception p1

    .line 227
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 228
    throw p1
.end method

.method private mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 7

    .line 186
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 187
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->checkRecursionLimit()V

    .line 190
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->pushLimit(I)I

    move-result v0

    .line 191
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    iget v2, v1, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->messageDepth:I

    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->messageDepth:I

    .line 192
    invoke-interface {p2, p1, p0, p3}, Lcom/android/wifi/x/com/google/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Reader;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V

    .line 193
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->checkLastTagWas(I)V

    .line 194
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->messageDepth:I

    add-int/lit8 p1, p1, -0x1

    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->messageDepth:I

    .line 196
    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->popLimit(I)V

    return-void
.end method

.method private readGroup(Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4

    .line 233
    invoke-interface {p1}, Lcom/android/wifi/x/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 234
    invoke-direct {p0, v0, p1, p2}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V

    .line 235
    invoke-interface {p1, v0}, Lcom/android/wifi/x/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    return-object v0
.end method

.method private readMessage(Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 4

    .line 202
    invoke-interface {p1}, Lcom/android/wifi/x/com/google/protobuf/Schema;->newInstance()Ljava/lang/Object;

    move-result-object v0

    .line 203
    invoke-direct {p0, v0, p1, p2}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V

    .line 204
    invoke-interface {p1, v0}, Lcom/android/wifi/x/com/google/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    return-object v0
.end method

.method private requirePosition(I)V
    .registers 2

    .line 1327
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p0

    if-ne p0, p1, :cond_9

    return-void

    .line 1328
    :cond_9
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private requireWireType(I)V
    .registers 2

    .line 81
    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p0

    if-ne p0, p1, :cond_9

    return-void

    .line 82
    :cond_9
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method private verifyPackedFixed32Length(I)V
    .registers 2

    and-int/lit8 p0, p1, 0x3

    if-nez p0, :cond_5

    return-void

    .line 1322
    :cond_5
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method

.method private verifyPackedFixed64Length(I)V
    .registers 2

    and-int/lit8 p0, p1, 0x7

    if-nez p0, :cond_5

    return-void

    .line 1223
    :cond_5
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;

    move-result-object p0

    throw p0
.end method


# virtual methods
.method public getFieldNumber()I
    .registers 2

    .line 55
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    if-eqz v0, :cond_a

    .line 56
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    const/4 v0, 0x0

    .line 57
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    goto :goto_12

    .line 59
    :cond_a
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    .line 61
    :goto_12
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eqz v0, :cond_20

    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    if-ne v0, p0, :cond_1b

    goto :goto_20

    .line 64
    :cond_1b
    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagFieldNumber(I)I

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
    iget p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    return p0
.end method

.method public mergeGroupField(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5

    const/4 v0, 0x3

    .line 211
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 212
    invoke-direct {p0, p1, p2, p3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V

    return-void
.end method

.method public mergeMessageField(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 5

    const/4 v0, 0x2

    .line 180
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 181
    invoke-direct {p0, p1, p2, p3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V

    return-void
.end method

.method public readBool()Z
    .registers 2

    const/4 v0, 0x0

    .line 130
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 131
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result p0

    return p0
.end method

.method public readBoolList(Ljava/util/List;)V
    .registers 4

    .line 689
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/BooleanArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 690
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/BooleanArrayList;

    .line 691
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 693
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 694
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 696
    :cond_1f
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 697
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 698
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 714
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 702
    :cond_39
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 703
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 706
    :cond_4b
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 707
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 709
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 717
    :cond_58
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 719
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 720
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 722
    :cond_6f
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 723
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 724
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 740
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 728
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readBool()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 729
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 732
    :cond_a3
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 733
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 735
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readBytes()Lcom/android/wifi/x/com/google/protobuf/ByteString;
    .registers 2

    const/4 v0, 0x2

    .line 241
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 242
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readBytes()Lcom/android/wifi/x/com/google/protobuf/ByteString;

    move-result-object p0

    return-object p0
.end method

.method public readBytesList(Ljava/util/List;)V
    .registers 4

    .line 854
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_26

    .line 859
    :cond_9
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/wifi/x/com/google/protobuf/ByteString;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 860
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_19

    return-void

    .line 863
    :cond_19
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 864
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_9

    .line 866
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 855
    :cond_26
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method public readDouble()D
    .registers 3

    const/4 v0, 0x1

    .line 88
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 89
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public readDoubleList(Ljava/util/List;)V
    .registers 6

    .line 283
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_59

    .line 284
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;

    .line 285
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_3a

    if-ne p1, v1, :cond_35

    .line 287
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 288
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 289
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 291
    :cond_23
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    .line 292
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_23

    goto :goto_a3

    .line 308
    :cond_35
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 296
    :cond_3a
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/DoubleArrayList;->addDouble(D)V

    .line 297
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4c

    goto :goto_a3

    .line 300
    :cond_4c
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 301
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_3a

    .line 303
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 311
    :cond_59
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8e

    if-ne v0, v1, :cond_89

    .line 313
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 314
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 315
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 317
    :cond_73
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 318
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_73

    goto :goto_a3

    .line 334
    :cond_89
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 322
    :cond_8e
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readDouble()D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 323
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a4

    :goto_a3
    return-void

    .line 326
    :cond_a4
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 327
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8e

    .line 329
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readEnum()I
    .registers 2

    const/4 v0, 0x0

    .line 253
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 254
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result p0

    return p0
.end method

.method public readEnumList(Ljava/util/List;)V
    .registers 4

    .line 932
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 933
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    .line 934
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 936
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 937
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 939
    :cond_1f
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 940
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 941
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 957
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 945
    :cond_39
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 946
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 949
    :cond_4b
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 950
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 952
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 960
    :cond_58
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 962
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 963
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 965
    :cond_6f
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 966
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 967
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 983
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 971
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readEnum()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 972
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 975
    :cond_a3
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 976
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 978
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readFixed32()I
    .registers 2

    const/4 v0, 0x5

    .line 124
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 125
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result p0

    return p0
.end method

.method public readFixed32List(Ljava/util/List;)V
    .registers 6

    .line 631
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    const/4 v1, 0x5

    const/4 v2, 0x2

    if-eqz v0, :cond_5b

    .line 632
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    .line 633
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_38

    if-ne p1, v1, :cond_33

    .line 644
    :cond_13
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 645
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_26

    goto/16 :goto_b2

    .line 648
    :cond_26
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 649
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_13

    .line 651
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 656
    :cond_33
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 635
    :cond_38
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 636
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 637
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int v3, v1, p1

    .line 639
    :cond_49
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 640
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v3, :cond_49

    goto :goto_b2

    .line 659
    :cond_5b
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8d

    if-ne v0, v1, :cond_88

    .line 670
    :cond_65
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 671
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_7b

    goto :goto_b2

    .line 674
    :cond_7b
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 675
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_65

    .line 677
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 682
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 661
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 662
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 663
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 665
    :cond_9d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 666
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_9d

    :goto_b2
    return-void
.end method

.method public readFixed64()J
    .registers 3

    const/4 v0, 0x1

    .line 118
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 119
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readFixed64List(Ljava/util/List;)V
    .registers 6

    .line 573
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_59

    .line 574
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    .line 575
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_3a

    if-ne p1, v1, :cond_35

    .line 577
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 578
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 579
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 581
    :cond_23
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 582
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_23

    goto :goto_a3

    .line 598
    :cond_35
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 586
    :cond_3a
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 587
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4c

    goto :goto_a3

    .line 590
    :cond_4c
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 591
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_3a

    .line 593
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 601
    :cond_59
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8e

    if-ne v0, v1, :cond_89

    .line 603
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 604
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 605
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 607
    :cond_73
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 608
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_73

    goto :goto_a3

    .line 624
    :cond_89
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 612
    :cond_8e
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFixed64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 613
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a4

    :goto_a3
    return-void

    .line 616
    :cond_a4
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 617
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8e

    .line 619
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readFloat()F
    .registers 2

    const/4 v0, 0x5

    .line 94
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 95
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result p0

    return p0
.end method

.method public readFloatList(Ljava/util/List;)V
    .registers 6

    .line 341
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/FloatArrayList;

    const/4 v1, 0x5

    const/4 v2, 0x2

    if-eqz v0, :cond_5b

    .line 342
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/FloatArrayList;

    .line 343
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_38

    if-ne p1, v1, :cond_33

    .line 354
    :cond_13
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/FloatArrayList;->addFloat(F)V

    .line 355
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_26

    goto/16 :goto_b2

    .line 358
    :cond_26
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 359
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_13

    .line 361
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 366
    :cond_33
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 345
    :cond_38
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 346
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 347
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int v3, v1, p1

    .line 349
    :cond_49
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/FloatArrayList;->addFloat(F)V

    .line 350
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v3, :cond_49

    goto :goto_b2

    .line 369
    :cond_5b
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8d

    if-ne v0, v1, :cond_88

    .line 380
    :cond_65
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 381
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_7b

    goto :goto_b2

    .line 384
    :cond_7b
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 385
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_65

    .line 387
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 392
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 371
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 372
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 373
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 375
    :cond_9d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readFloat()F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 376
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_9d

    :goto_b2
    return-void
.end method

.method public readGroupList(Ljava/util/List;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 6

    .line 834
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2a

    .line 837
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    .line 839
    :cond_b
    invoke-direct {p0, p2, p3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->readGroup(Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 840
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v1

    if-nez v1, :cond_29

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    if-eqz v1, :cond_1f

    goto :goto_29

    .line 843
    :cond_1f
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v1

    if-eq v1, v0, :cond_b

    .line 846
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    :cond_29
    :goto_29
    return-void

    .line 835
    :cond_2a
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method public readInt32()I
    .registers 2

    const/4 v0, 0x0

    .line 112
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 113
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result p0

    return p0
.end method

.method public readInt32List(Ljava/util/List;)V
    .registers 4

    .line 515
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 516
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    .line 517
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 519
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 520
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 522
    :cond_1f
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 523
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 524
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 540
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 528
    :cond_39
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 529
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 532
    :cond_4b
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 533
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 535
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 543
    :cond_58
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 545
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 546
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 548
    :cond_6f
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 549
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 550
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 566
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 554
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 555
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 558
    :cond_a3
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 559
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 561
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readInt64()J
    .registers 3

    const/4 v0, 0x0

    .line 106
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 107
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readInt64List(Ljava/util/List;)V
    .registers 6

    .line 457
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 458
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    .line 459
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 461
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 462
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 464
    :cond_1f
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 465
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 466
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 482
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 470
    :cond_39
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 471
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 474
    :cond_4b
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 475
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 477
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 485
    :cond_58
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 487
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 488
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 490
    :cond_6f
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 491
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 492
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 508
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 496
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 497
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 500
    :cond_a3
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 501
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 503
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readMap(Ljava/util/Map;Lcom/android/wifi/x/com/google/protobuf/MapEntryLite$Metadata;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 4

    const/4 p1, 0x2

    .line 1234
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 1235
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 1236
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->pushLimit(I)I

    const/4 p0, 0x0

    .line 1237
    throw p0
.end method

.method public readMessageList(Ljava/util/List;Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)V
    .registers 6

    .line 802
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2a

    .line 805
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    .line 807
    :cond_b
    invoke-direct {p0, p2, p3}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->readMessage(Lcom/android/wifi/x/com/google/protobuf/Schema;Lcom/android/wifi/x/com/google/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 808
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v1

    if-nez v1, :cond_29

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    if-eqz v1, :cond_1f

    goto :goto_29

    .line 811
    :cond_1f
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v1

    if-eq v1, v0, :cond_b

    .line 814
    iput v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    :cond_29
    :goto_29
    return-void

    .line 803
    :cond_2a
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method public readSFixed32()I
    .registers 2

    const/4 v0, 0x5

    .line 259
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 260
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result p0

    return p0
.end method

.method public readSFixed32List(Ljava/util/List;)V
    .registers 6

    .line 990
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    const/4 v1, 0x5

    const/4 v2, 0x2

    if-eqz v0, :cond_5b

    .line 991
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    .line 992
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_38

    if-ne p1, v1, :cond_33

    .line 1003
    :cond_13
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1004
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_26

    goto/16 :goto_b2

    .line 1007
    :cond_26
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 1008
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_13

    .line 1010
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1015
    :cond_33
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 994
    :cond_38
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 995
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 996
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int v3, v1, p1

    .line 998
    :cond_49
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 999
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v3, :cond_49

    goto :goto_b2

    .line 1018
    :cond_5b
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8d

    if-ne v0, v1, :cond_88

    .line 1029
    :cond_65
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1030
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_7b

    goto :goto_b2

    .line 1033
    :cond_7b
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 1034
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_65

    .line 1036
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1041
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1020
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 1021
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 1022
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 1024
    :cond_9d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1025
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_9d

    :goto_b2
    return-void
.end method

.method public readSFixed64()J
    .registers 3

    const/4 v0, 0x1

    .line 265
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 266
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readSFixed64List(Ljava/util/List;)V
    .registers 6

    .line 1048
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_59

    .line 1049
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    .line 1050
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eq p1, v2, :cond_3a

    if-ne p1, v1, :cond_35

    .line 1052
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 1053
    invoke-direct {p0, p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 1054
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 1056
    :cond_23
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1057
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_23

    goto :goto_a3

    .line 1073
    :cond_35
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1061
    :cond_3a
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1062
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4c

    goto :goto_a3

    .line 1065
    :cond_4c
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 1066
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_3a

    .line 1068
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1076
    :cond_59
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eq v0, v2, :cond_8e

    if-ne v0, v1, :cond_89

    .line 1078
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 1079
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 1080
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 1082
    :cond_73
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1083
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_73

    goto :goto_a3

    .line 1099
    :cond_89
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1087
    :cond_8e
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSFixed64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1088
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a4

    :goto_a3
    return-void

    .line 1091
    :cond_a4
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 1092
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8e

    .line 1094
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readSInt32()I
    .registers 2

    const/4 v0, 0x0

    .line 271
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 272
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result p0

    return p0
.end method

.method public readSInt32List(Ljava/util/List;)V
    .registers 4

    .line 1106
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 1107
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    .line 1108
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 1110
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 1111
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 1113
    :cond_1f
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1114
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 1115
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 1131
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1119
    :cond_39
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 1120
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 1123
    :cond_4b
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 1124
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 1126
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1134
    :cond_58
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 1136
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 1137
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 1139
    :cond_6f
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1140
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 1141
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 1157
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1145
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1146
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 1149
    :cond_a3
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 1150
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 1152
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readSInt64()J
    .registers 3

    const/4 v0, 0x0

    .line 277
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 278
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readSInt64List(Ljava/util/List;)V
    .registers 6

    .line 1164
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 1165
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    .line 1166
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 1168
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 1169
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 1171
    :cond_1f
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1172
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 1173
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 1189
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1177
    :cond_39
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 1178
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 1181
    :cond_4b
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 1182
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 1184
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 1192
    :cond_58
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 1194
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 1195
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 1197
    :cond_6f
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1198
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 1199
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 1215
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 1203
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readSInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1204
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 1207
    :cond_a3
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 1208
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 1210
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readString()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x2

    .line 136
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 137
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readStringList(Ljava/util/List;)V
    .registers 3

    const/4 v0, 0x0

    .line 747
    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->readStringListInternal(Ljava/util/List;Z)V

    return-void
.end method

.method public readStringListInternal(Ljava/util/List;Z)V
    .registers 5

    .line 756
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2d

    :cond_9
    if-eqz p2, :cond_10

    .line 776
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->readStringRequireUtf8()Ljava/lang/String;

    move-result-object v0

    goto :goto_14

    :cond_10
    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->readString()Ljava/lang/String;

    move-result-object v0

    :goto_14
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 777
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_20

    return-void

    .line 780
    :cond_20
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 781
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_9

    .line 783
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 757
    :cond_2d
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0
.end method

.method public readStringListRequireUtf8(Ljava/util/List;)V
    .registers 3

    const/4 v0, 0x1

    .line 752
    invoke-virtual {p0, p1, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->readStringListInternal(Ljava/util/List;Z)V

    return-void
.end method

.method public readStringRequireUtf8()Ljava/lang/String;
    .registers 2

    const/4 v0, 0x2

    .line 142
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 143
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readStringRequireUtf8()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public readUInt32()I
    .registers 2

    const/4 v0, 0x0

    .line 247
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 248
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p0

    return p0
.end method

.method public readUInt32List(Ljava/util/List;)V
    .registers 4

    .line 874
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 875
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;

    .line 876
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 878
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 879
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 881
    :cond_1f
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 882
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 883
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 899
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 887
    :cond_39
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    invoke-virtual {v0, p1}, Lcom/android/wifi/x/com/google/protobuf/IntArrayList;->addInt(I)V

    .line 888
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 891
    :cond_4b
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 892
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 894
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 902
    :cond_58
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 904
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 905
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 907
    :cond_6f
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 908
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 909
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 925
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 913
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 914
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 917
    :cond_a3
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 918
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 920
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public readUInt64()J
    .registers 3

    const/4 v0, 0x0

    .line 100
    invoke-direct {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 101
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v0

    return-wide v0
.end method

.method public readUInt64List(Ljava/util/List;)V
    .registers 6

    .line 399
    instance-of v0, p1, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    const/4 v1, 0x2

    if-eqz v0, :cond_58

    .line 400
    move-object v0, p1

    check-cast v0, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;

    .line 401
    iget p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {p1}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result p1

    if-eqz p1, :cond_39

    if-ne p1, v1, :cond_34

    .line 403
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result p1

    .line 404
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, p1

    .line 406
    :cond_1f
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 407
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result p1

    if-lt p1, v1, :cond_1f

    .line 408
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 424
    :cond_34
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 412
    :cond_39
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/android/wifi/x/com/google/protobuf/LongArrayList;->addLong(J)V

    .line 413
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result p1

    if-eqz p1, :cond_4b

    goto :goto_a2

    .line 416
    :cond_4b
    iget-object p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result p1

    .line 417
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq p1, v1, :cond_39

    .line 419
    iput p1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void

    .line 427
    :cond_58
    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    invoke-static {v0}, Lcom/android/wifi/x/com/google/protobuf/WireFormat;->getTagWireType(I)I

    move-result v0

    if-eqz v0, :cond_8d

    if-ne v0, v1, :cond_88

    .line 429
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt32()I

    move-result v0

    .line 430
    iget-object v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v1

    add-int/2addr v1, v0

    .line 432
    :cond_6f
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 433
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->getTotalBytesRead()I

    move-result v0

    if-lt v0, v1, :cond_6f

    .line 434
    invoke-direct {p0, v1}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->requirePosition(I)V

    return-void

    .line 450
    :cond_88
    invoke-static {}, Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/wifi/x/com/google/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    move-result-object p0

    throw p0

    .line 438
    :cond_8d
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readUInt64()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 439
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-eqz v0, :cond_a3

    :goto_a2
    return-void

    .line 442
    :cond_a3
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->readTag()I

    move-result v0

    .line 443
    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    if-eq v0, v1, :cond_8d

    .line 445
    iput v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->nextTag:I

    return-void
.end method

.method public skipField()Z
    .registers 3

    .line 74
    iget-object v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->isAtEnd()Z

    move-result v0

    if-nez v0, :cond_16

    iget v0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->tag:I

    iget v1, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->endGroupTag:I

    if-ne v0, v1, :cond_f

    goto :goto_16

    .line 77
    :cond_f
    iget-object p0, p0, Lcom/android/wifi/x/com/google/protobuf/CodedInputStreamReader;->input:Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;

    invoke-virtual {p0, v0}, Lcom/android/wifi/x/com/google/protobuf/CodedInputStream;->skipField(I)Z

    move-result p0

    return p0

    :cond_16
    :goto_16
    const/4 p0, 0x0

    return p0
.end method
