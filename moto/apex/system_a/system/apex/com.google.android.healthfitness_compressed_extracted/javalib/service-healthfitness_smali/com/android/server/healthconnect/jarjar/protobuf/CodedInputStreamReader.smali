.class public final Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;
.super Ljava/lang/Object;
.source "go/retraceme da2168fe893261b2a0352a4251d1c9f63d09f5414192be8321a60b6eb998b00a"


# instance fields
.field public endGroupTag:I

.field public input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

.field public nextTag:I

.field public tag:I


# direct methods
.method public static forCodedInput(Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;)Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->wrapper:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_5
    new-instance v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    iput v1, v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 13
    .line 14
    sget-object v1, Lcom/android/server/healthconnect/jarjar/protobuf/Internal;->UTF_8:Ljava/nio/charset/Charset;

    .line 15
    .line 16
    iput-object p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 17
    .line 18
    iput-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->wrapper:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;

    .line 19
    .line 20
    invoke-static {}, Ljava/lang/invoke/VarHandle;->storeStoreFence()V

    .line 21
    .line 22
    .line 23
    return-object v0
.end method

.method public static verifyPackedFixed32Length(I)V
    .registers 1

    .line 1
    and-int/lit8 p0, p0, 0x3

    .line 2
    .line 3
    if-nez p0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    throw p0
.end method

.method public static verifyPackedFixed64Length(I)V
    .registers 1

    .line 1
    and-int/lit8 p0, p0, 0x7

    .line 2
    .line 3
    if-nez p0, :cond_5

    .line 4
    .line 5
    return-void

    .line 6
    :cond_5
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    throw p0
.end method


# virtual methods
.method public final getFieldNumber()I
    .registers 2

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 2
    .line 3
    if-eqz v0, :cond_a

    .line 4
    .line 5
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 9
    .line 10
    goto :goto_12

    .line 11
    :cond_a
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 18
    .line 19
    :goto_12
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 20
    .line 21
    if-eqz v0, :cond_1e

    .line 22
    .line 23
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 24
    .line 25
    if-ne v0, p0, :cond_1b

    .line 26
    .line 27
    goto :goto_1e

    .line 28
    :cond_1b
    ushr-int/lit8 p0, v0, 0x3

    .line 29
    .line 30
    return p0

    .line 31
    :cond_1e
    :goto_1e
    const p0, 0x7fffffff

    .line 32
    .line 33
    .line 34
    return p0
.end method

.method public final mergeGroupFieldInternal(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V
    .registers 6

    .line 1
    iget v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 4
    .line 5
    ushr-int/lit8 v1, v1, 0x3

    .line 6
    .line 7
    shl-int/lit8 v1, v1, 0x3

    .line 8
    .line 9
    or-int/lit8 v1, v1, 0x4

    .line 10
    .line 11
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 12
    .line 13
    :try_start_c
    invoke-interface {p2, p1, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 14
    .line 15
    .line 16
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 17
    .line 18
    iget p2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->endGroupTag:I
    :try_end_13
    .catchall {:try_start_c .. :try_end_13} :catchall_1d

    .line 19
    .line 20
    if-ne p1, p2, :cond_18

    .line 21
    .line 22
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 23
    .line 24
    return-void

    .line 25
    :cond_18
    :try_start_18
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->parseFailure()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    throw p1
    :try_end_1d
    .catchall {:try_start_18 .. :try_end_1d} :catchall_1d

    .line 30
    :catchall_1d
    move-exception p1

    .line 31
    iput v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 32
    .line 33
    throw p1
.end method

.method public final mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V
    .registers 8

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    iget v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->messageDepth:I

    .line 8
    .line 9
    iget v3, v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->groupDepth:I

    .line 10
    .line 11
    add-int/2addr v2, v3

    .line 12
    const/16 v3, 0x64

    .line 13
    .line 14
    if-ge v2, v3, :cond_2a

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->pushLimit(I)I

    .line 17
    .line 18
    .line 19
    move-result v1

    .line 20
    iget v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->messageDepth:I

    .line 21
    .line 22
    add-int/lit8 v2, v2, 0x1

    .line 23
    .line 24
    iput v2, v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->messageDepth:I

    .line 25
    .line 26
    invoke-interface {p2, p1, p0, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->mergeFrom(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 27
    .line 28
    .line 29
    const/4 p0, 0x0

    .line 30
    invoke-virtual {v0, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->checkLastTagWas(I)V

    .line 31
    .line 32
    .line 33
    iget p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->messageDepth:I

    .line 34
    .line 35
    add-int/lit8 p0, p0, -0x1

    .line 36
    .line 37
    iput p0, v0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->messageDepth:I

    .line 38
    .line 39
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->popLimit(I)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_2a
    new-instance p0, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 44
    .line 45
    const-string p1, "Protocol message had too many levels of nesting.  May be malicious.  Use setRecursionLimit() to increase the recursion depth limit."

    .line 46
    .line 47
    invoke-direct {p0, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;-><init>(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    throw p0
.end method

.method public final readBoolList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    if-eqz v1, :cond_4a

    .line 7
    .line 8
    move-object v1, p1

    .line 9
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;

    .line 10
    .line 11
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 12
    .line 13
    and-int/lit8 p1, p1, 0x7

    .line 14
    .line 15
    if-eqz p1, :cond_31

    .line 16
    .line 17
    if-ne p1, v2, :cond_2c

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    add-int/2addr v2, p1

    .line 28
    :cond_1b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readBool()Z

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-lt p1, v2, :cond_1b

    .line 40
    .line 41
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    throw p0

    .line 50
    :cond_31
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readBool()Z

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/BooleanArrayList;->addBoolean(Z)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_3f

    .line 62
    .line 63
    goto :goto_86

    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 69
    .line 70
    if-eq p1, v2, :cond_31

    .line 71
    .line 72
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 73
    .line 74
    return-void

    .line 75
    :cond_4a
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 76
    .line 77
    and-int/lit8 v1, v1, 0x7

    .line 78
    .line 79
    if-eqz v1, :cond_75

    .line 80
    .line 81
    if-ne v1, v2, :cond_70

    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    add-int/2addr v2, v1

    .line 92
    :cond_5b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readBool()Z

    .line 93
    .line 94
    .line 95
    move-result v1

    .line 96
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-lt v1, v2, :cond_5b

    .line 108
    .line 109
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_70
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    throw p0

    .line 118
    :cond_75
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readBool()Z

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    if-eqz v1, :cond_87

    .line 134
    .line 135
    :goto_86
    return-void

    .line 136
    :cond_87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 141
    .line 142
    if-eq v1, v2, :cond_75

    .line 143
    .line 144
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 145
    .line 146
    return-void
.end method

.method public final readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;
    .registers 2

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-virtual {p0, v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 3
    .line 4
    .line 5
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 6
    .line 7
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final readBytesList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 4
    .line 5
    and-int/lit8 v1, v1, 0x7

    .line 6
    .line 7
    const/4 v2, 0x2

    .line 8
    if-ne v1, v2, :cond_22

    .line 9
    .line 10
    :cond_9
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-eqz v1, :cond_17

    .line 22
    .line 23
    return-void

    .line 24
    :cond_17
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 29
    .line 30
    if-eq v1, v2, :cond_9

    .line 31
    .line 32
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 33
    .line 34
    return-void

    .line 35
    :cond_22
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    throw p0
.end method

.method public final readDoubleList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v1, :cond_4b

    .line 8
    .line 9
    move-object v1, p1

    .line 10
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;

    .line 11
    .line 12
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 13
    .line 14
    and-int/lit8 p1, p1, 0x7

    .line 15
    .line 16
    if-eq p1, v3, :cond_32

    .line 17
    .line 18
    if-ne p1, v2, :cond_2d

    .line 19
    .line 20
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    add-int/2addr p1, p0

    .line 32
    :cond_1f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readDouble()D

    .line 33
    .line 34
    .line 35
    move-result-wide v2

    .line 36
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->addDouble(D)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    if-lt p0, p1, :cond_1f

    .line 44
    .line 45
    goto :goto_87

    .line 46
    :cond_2d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    throw p0

    .line 51
    :cond_32
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readDouble()D

    .line 52
    .line 53
    .line 54
    move-result-wide v2

    .line 55
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/DoubleArrayList;->addDouble(D)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    if-eqz p1, :cond_40

    .line 63
    .line 64
    goto :goto_87

    .line 65
    :cond_40
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 66
    .line 67
    .line 68
    move-result p1

    .line 69
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 70
    .line 71
    if-eq p1, v2, :cond_32

    .line 72
    .line 73
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 74
    .line 75
    return-void

    .line 76
    :cond_4b
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 77
    .line 78
    and-int/lit8 v1, v1, 0x7

    .line 79
    .line 80
    if-eq v1, v3, :cond_76

    .line 81
    .line 82
    if-ne v1, v2, :cond_71

    .line 83
    .line 84
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 85
    .line 86
    .line 87
    move-result p0

    .line 88
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 92
    .line 93
    .line 94
    move-result v1

    .line 95
    add-int/2addr v1, p0

    .line 96
    :cond_5f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readDouble()D

    .line 97
    .line 98
    .line 99
    move-result-wide v2

    .line 100
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 108
    .line 109
    .line 110
    move-result p0

    .line 111
    if-lt p0, v1, :cond_5f

    .line 112
    .line 113
    goto :goto_87

    .line 114
    :cond_71
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    throw p0

    .line 119
    :cond_76
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readDouble()D

    .line 120
    .line 121
    .line 122
    move-result-wide v1

    .line 123
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 124
    .line 125
    .line 126
    move-result-object v1

    .line 127
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 131
    .line 132
    .line 133
    move-result v1

    .line 134
    if-eqz v1, :cond_88

    .line 135
    .line 136
    :goto_87
    return-void

    .line 137
    :cond_88
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 138
    .line 139
    .line 140
    move-result v1

    .line 141
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 142
    .line 143
    if-eq v1, v2, :cond_76

    .line 144
    .line 145
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 146
    .line 147
    return-void
.end method

.method public final readEnumList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    if-eqz v1, :cond_4a

    .line 7
    .line 8
    move-object v1, p1

    .line 9
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 10
    .line 11
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 12
    .line 13
    and-int/lit8 p1, p1, 0x7

    .line 14
    .line 15
    if-eqz p1, :cond_31

    .line 16
    .line 17
    if-ne p1, v2, :cond_2c

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    add-int/2addr v2, p1

    .line 28
    :cond_1b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readEnum()I

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-lt p1, v2, :cond_1b

    .line 40
    .line 41
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    throw p0

    .line 50
    :cond_31
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readEnum()I

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_3f

    .line 62
    .line 63
    goto :goto_86

    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 69
    .line 70
    if-eq p1, v2, :cond_31

    .line 71
    .line 72
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 73
    .line 74
    return-void

    .line 75
    :cond_4a
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 76
    .line 77
    and-int/lit8 v1, v1, 0x7

    .line 78
    .line 79
    if-eqz v1, :cond_75

    .line 80
    .line 81
    if-ne v1, v2, :cond_70

    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    add-int/2addr v2, v1

    .line 92
    :cond_5b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readEnum()I

    .line 93
    .line 94
    .line 95
    move-result v1

    .line 96
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-lt v1, v2, :cond_5b

    .line 108
    .line 109
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_70
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    throw p0

    .line 118
    :cond_75
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readEnum()I

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    if-eqz v1, :cond_87

    .line 134
    .line 135
    :goto_86
    return-void

    .line 136
    :cond_87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 141
    .line 142
    if-eq v1, v2, :cond_75

    .line 143
    .line 144
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 145
    .line 146
    return-void
.end method

.method public final readField(Lcom/android/server/healthconnect/jarjar/protobuf/WireFormat$FieldType;Ljava/lang/Class;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)Ljava/lang/Object;
    .registers 9

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    const/4 v1, 0x2

    .line 8
    const/4 v2, 0x5

    .line 9
    const/4 v3, 0x1

    .line 10
    const/4 v4, 0x0

    .line 11
    packed-switch p1, :pswitch_data_de

    .line 12
    .line 13
    .line 14
    :pswitch_d
    const-string p0, "unsupported field type."

    .line 15
    .line 16
    invoke-static {p0}, Lcom/android/server/healthconnect/proto/Kind$$ExternalSyntheticBUOutline0;->m(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    return-object p0

    .line 21
    :pswitch_14
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt64()J

    .line 25
    .line 26
    .line 27
    move-result-wide p0

    .line 28
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0

    .line 33
    :pswitch_20
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt32()I

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0

    .line 45
    :pswitch_2c
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed64()J

    .line 49
    .line 50
    .line 51
    move-result-wide p0

    .line 52
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0

    .line 57
    :pswitch_38
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed32()I

    .line 61
    .line 62
    .line 63
    move-result p0

    .line 64
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    return-object p0

    .line 69
    :pswitch_44
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readEnum()I

    .line 73
    .line 74
    .line 75
    move-result p0

    .line 76
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    return-object p0

    .line 81
    :pswitch_50
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 85
    .line 86
    .line 87
    move-result p0

    .line 88
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    return-object p0

    .line 93
    :pswitch_5c
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->readBytes()Lcom/android/server/healthconnect/jarjar/protobuf/ByteString;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    return-object p0

    .line 98
    :pswitch_61
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 99
    .line 100
    .line 101
    sget-object p1, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->INSTANCE:Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;

    .line 102
    .line 103
    invoke-virtual {p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/Protobuf;->schemaFor(Ljava/lang/Class;)Lcom/android/server/healthconnect/jarjar/protobuf/Schema;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    invoke-interface {p1}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->newInstance()Lcom/android/server/healthconnect/jarjar/protobuf/GeneratedMessageLite;

    .line 108
    .line 109
    .line 110
    move-result-object p2

    .line 111
    invoke-virtual {p0, p2, p1, p3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->mergeMessageFieldInternal(Ljava/lang/Object;Lcom/android/server/healthconnect/jarjar/protobuf/Schema;Lcom/android/server/healthconnect/jarjar/protobuf/ExtensionRegistryLite;)V

    .line 112
    .line 113
    .line 114
    invoke-interface {p1, p2}, Lcom/android/server/healthconnect/jarjar/protobuf/Schema;->makeImmutable(Ljava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    return-object p2

    .line 118
    :pswitch_75
    invoke-virtual {p0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 119
    .line 120
    .line 121
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readStringRequireUtf8()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    return-object p0

    .line 126
    :pswitch_7d
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readBool()Z

    .line 130
    .line 131
    .line 132
    move-result p0

    .line 133
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    return-object p0

    .line 138
    :pswitch_89
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed32()I

    .line 142
    .line 143
    .line 144
    move-result p0

    .line 145
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    return-object p0

    .line 150
    :pswitch_95
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed64()J

    .line 154
    .line 155
    .line 156
    move-result-wide p0

    .line 157
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 158
    .line 159
    .line 160
    move-result-object p0

    .line 161
    return-object p0

    .line 162
    :pswitch_a1
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt32()I

    .line 166
    .line 167
    .line 168
    move-result p0

    .line 169
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 170
    .line 171
    .line 172
    move-result-object p0

    .line 173
    return-object p0

    .line 174
    :pswitch_ad
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt64()J

    .line 178
    .line 179
    .line 180
    move-result-wide p0

    .line 181
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 182
    .line 183
    .line 184
    move-result-object p0

    .line 185
    return-object p0

    .line 186
    :pswitch_b9
    invoke-virtual {p0, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt64()J

    .line 190
    .line 191
    .line 192
    move-result-wide p0

    .line 193
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 194
    .line 195
    .line 196
    move-result-object p0

    .line 197
    return-object p0

    .line 198
    :pswitch_c5
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 199
    .line 200
    .line 201
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFloat()F

    .line 202
    .line 203
    .line 204
    move-result p0

    .line 205
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 206
    .line 207
    .line 208
    move-result-object p0

    .line 209
    return-object p0

    .line 210
    :pswitch_d1
    invoke-virtual {p0, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 211
    .line 212
    .line 213
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readDouble()D

    .line 214
    .line 215
    .line 216
    move-result-wide p0

    .line 217
    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 218
    .line 219
    .line 220
    move-result-object p0

    .line 221
    return-object p0

    .line 222
    nop

    .line 223
    :pswitch_data_de
    .packed-switch 0x0
        :pswitch_d1
        :pswitch_c5
        :pswitch_b9
        :pswitch_ad
        :pswitch_a1
        :pswitch_95
        :pswitch_89
        :pswitch_7d
        :pswitch_75
        :pswitch_d
        :pswitch_61
        :pswitch_5c
        :pswitch_50
        :pswitch_44
        :pswitch_38
        :pswitch_2c
        :pswitch_20
        :pswitch_14
    .end packed-switch
.end method

.method public final readFixed32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 4
    .line 5
    const/4 v2, 0x5

    .line 6
    const/4 v3, 0x2

    .line 7
    if-eqz v1, :cond_4d

    .line 8
    .line 9
    move-object v1, p1

    .line 10
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 11
    .line 12
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 13
    .line 14
    and-int/lit8 p1, p1, 0x7

    .line 15
    .line 16
    if-eq p1, v3, :cond_32

    .line 17
    .line 18
    if-ne p1, v2, :cond_2d

    .line 19
    .line 20
    :cond_13
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed32()I

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    if-eqz p1, :cond_22

    .line 32
    .line 33
    goto/16 :goto_94

    .line 34
    .line 35
    :cond_22
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 40
    .line 41
    if-eq p1, v2, :cond_13

    .line 42
    .line 43
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 44
    .line 45
    return-void

    .line 46
    :cond_2d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    throw p0

    .line 51
    :cond_32
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    add-int v4, p1, p0

    .line 63
    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed32()I

    .line 65
    .line 66
    .line 67
    move-result p0

    .line 68
    invoke-virtual {v1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 72
    .line 73
    .line 74
    move-result p0

    .line 75
    if-lt p0, v4, :cond_3f

    .line 76
    .line 77
    goto :goto_94

    .line 78
    :cond_4d
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 79
    .line 80
    and-int/lit8 v1, v1, 0x7

    .line 81
    .line 82
    if-eq v1, v3, :cond_77

    .line 83
    .line 84
    if-ne v1, v2, :cond_72

    .line 85
    .line 86
    :cond_55
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed32()I

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 98
    .line 99
    .line 100
    move-result v1

    .line 101
    if-eqz v1, :cond_67

    .line 102
    .line 103
    goto :goto_94

    .line 104
    :cond_67
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 105
    .line 106
    .line 107
    move-result v1

    .line 108
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 109
    .line 110
    if-eq v1, v2, :cond_55

    .line 111
    .line 112
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 113
    .line 114
    return-void

    .line 115
    :cond_72
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    throw p0

    .line 120
    :cond_77
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 121
    .line 122
    .line 123
    move-result p0

    .line 124
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 128
    .line 129
    .line 130
    move-result v1

    .line 131
    add-int/2addr v1, p0

    .line 132
    :cond_83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed32()I

    .line 133
    .line 134
    .line 135
    move-result p0

    .line 136
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 137
    .line 138
    .line 139
    move-result-object p0

    .line 140
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 144
    .line 145
    .line 146
    move-result p0

    .line 147
    if-lt p0, v1, :cond_83

    .line 148
    .line 149
    :goto_94
    return-void
.end method

.method public final readFixed64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v1, :cond_4b

    .line 8
    .line 9
    move-object v1, p1

    .line 10
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 11
    .line 12
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 13
    .line 14
    and-int/lit8 p1, p1, 0x7

    .line 15
    .line 16
    if-eq p1, v3, :cond_32

    .line 17
    .line 18
    if-ne p1, v2, :cond_2d

    .line 19
    .line 20
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    add-int/2addr p1, p0

    .line 32
    :cond_1f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed64()J

    .line 33
    .line 34
    .line 35
    move-result-wide v2

    .line 36
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    if-lt p0, p1, :cond_1f

    .line 44
    .line 45
    goto :goto_87

    .line 46
    :cond_2d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    throw p0

    .line 51
    :cond_32
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed64()J

    .line 52
    .line 53
    .line 54
    move-result-wide v2

    .line 55
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    if-eqz p1, :cond_40

    .line 63
    .line 64
    goto :goto_87

    .line 65
    :cond_40
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 66
    .line 67
    .line 68
    move-result p1

    .line 69
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 70
    .line 71
    if-eq p1, v2, :cond_32

    .line 72
    .line 73
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 74
    .line 75
    return-void

    .line 76
    :cond_4b
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 77
    .line 78
    and-int/lit8 v1, v1, 0x7

    .line 79
    .line 80
    if-eq v1, v3, :cond_76

    .line 81
    .line 82
    if-ne v1, v2, :cond_71

    .line 83
    .line 84
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 85
    .line 86
    .line 87
    move-result p0

    .line 88
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 92
    .line 93
    .line 94
    move-result v1

    .line 95
    add-int/2addr v1, p0

    .line 96
    :cond_5f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed64()J

    .line 97
    .line 98
    .line 99
    move-result-wide v2

    .line 100
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 108
    .line 109
    .line 110
    move-result p0

    .line 111
    if-lt p0, v1, :cond_5f

    .line 112
    .line 113
    goto :goto_87

    .line 114
    :cond_71
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    throw p0

    .line 119
    :cond_76
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFixed64()J

    .line 120
    .line 121
    .line 122
    move-result-wide v1

    .line 123
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 124
    .line 125
    .line 126
    move-result-object v1

    .line 127
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 131
    .line 132
    .line 133
    move-result v1

    .line 134
    if-eqz v1, :cond_88

    .line 135
    .line 136
    :goto_87
    return-void

    .line 137
    :cond_88
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 138
    .line 139
    .line 140
    move-result v1

    .line 141
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 142
    .line 143
    if-eq v1, v2, :cond_76

    .line 144
    .line 145
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 146
    .line 147
    return-void
.end method

.method public final readFloatList(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;

    .line 4
    .line 5
    const/4 v2, 0x5

    .line 6
    const/4 v3, 0x2

    .line 7
    if-eqz v1, :cond_4d

    .line 8
    .line 9
    move-object v1, p1

    .line 10
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;

    .line 11
    .line 12
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 13
    .line 14
    and-int/lit8 p1, p1, 0x7

    .line 15
    .line 16
    if-eq p1, v3, :cond_32

    .line 17
    .line 18
    if-ne p1, v2, :cond_2d

    .line 19
    .line 20
    :cond_13
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFloat()F

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->addFloat(F)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    if-eqz p1, :cond_22

    .line 32
    .line 33
    goto/16 :goto_94

    .line 34
    .line 35
    :cond_22
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 40
    .line 41
    if-eq p1, v2, :cond_13

    .line 42
    .line 43
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 44
    .line 45
    return-void

    .line 46
    :cond_2d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    throw p0

    .line 51
    :cond_32
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    add-int v4, p1, p0

    .line 63
    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFloat()F

    .line 65
    .line 66
    .line 67
    move-result p0

    .line 68
    invoke-virtual {v1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/FloatArrayList;->addFloat(F)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 72
    .line 73
    .line 74
    move-result p0

    .line 75
    if-lt p0, v4, :cond_3f

    .line 76
    .line 77
    goto :goto_94

    .line 78
    :cond_4d
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 79
    .line 80
    and-int/lit8 v1, v1, 0x7

    .line 81
    .line 82
    if-eq v1, v3, :cond_77

    .line 83
    .line 84
    if-ne v1, v2, :cond_72

    .line 85
    .line 86
    :cond_55
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFloat()F

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 98
    .line 99
    .line 100
    move-result v1

    .line 101
    if-eqz v1, :cond_67

    .line 102
    .line 103
    goto :goto_94

    .line 104
    :cond_67
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 105
    .line 106
    .line 107
    move-result v1

    .line 108
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 109
    .line 110
    if-eq v1, v2, :cond_55

    .line 111
    .line 112
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 113
    .line 114
    return-void

    .line 115
    :cond_72
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    throw p0

    .line 120
    :cond_77
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 121
    .line 122
    .line 123
    move-result p0

    .line 124
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 128
    .line 129
    .line 130
    move-result v1

    .line 131
    add-int/2addr v1, p0

    .line 132
    :cond_83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readFloat()F

    .line 133
    .line 134
    .line 135
    move-result p0

    .line 136
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 137
    .line 138
    .line 139
    move-result-object p0

    .line 140
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 144
    .line 145
    .line 146
    move-result p0

    .line 147
    if-lt p0, v1, :cond_83

    .line 148
    .line 149
    :goto_94
    return-void
.end method

.method public final readInt32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    if-eqz v1, :cond_4a

    .line 7
    .line 8
    move-object v1, p1

    .line 9
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 10
    .line 11
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 12
    .line 13
    and-int/lit8 p1, p1, 0x7

    .line 14
    .line 15
    if-eqz p1, :cond_31

    .line 16
    .line 17
    if-ne p1, v2, :cond_2c

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    add-int/2addr v2, p1

    .line 28
    :cond_1b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt32()I

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-lt p1, v2, :cond_1b

    .line 40
    .line 41
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    throw p0

    .line 50
    :cond_31
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt32()I

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_3f

    .line 62
    .line 63
    goto :goto_86

    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 69
    .line 70
    if-eq p1, v2, :cond_31

    .line 71
    .line 72
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 73
    .line 74
    return-void

    .line 75
    :cond_4a
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 76
    .line 77
    and-int/lit8 v1, v1, 0x7

    .line 78
    .line 79
    if-eqz v1, :cond_75

    .line 80
    .line 81
    if-ne v1, v2, :cond_70

    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    add-int/2addr v2, v1

    .line 92
    :cond_5b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt32()I

    .line 93
    .line 94
    .line 95
    move-result v1

    .line 96
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-lt v1, v2, :cond_5b

    .line 108
    .line 109
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_70
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    throw p0

    .line 118
    :cond_75
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt32()I

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    if-eqz v1, :cond_87

    .line 134
    .line 135
    :goto_86
    return-void

    .line 136
    :cond_87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 141
    .line 142
    if-eq v1, v2, :cond_75

    .line 143
    .line 144
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 145
    .line 146
    return-void
.end method

.method public final readInt64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    if-eqz v1, :cond_4a

    .line 7
    .line 8
    move-object v1, p1

    .line 9
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 10
    .line 11
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 12
    .line 13
    and-int/lit8 p1, p1, 0x7

    .line 14
    .line 15
    if-eqz p1, :cond_31

    .line 16
    .line 17
    if-ne p1, v2, :cond_2c

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    add-int/2addr v2, p1

    .line 28
    :cond_1b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt64()J

    .line 29
    .line 30
    .line 31
    move-result-wide v3

    .line 32
    invoke-virtual {v1, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-lt p1, v2, :cond_1b

    .line 40
    .line 41
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    throw p0

    .line 50
    :cond_31
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt64()J

    .line 51
    .line 52
    .line 53
    move-result-wide v2

    .line 54
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_3f

    .line 62
    .line 63
    goto :goto_86

    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 69
    .line 70
    if-eq p1, v2, :cond_31

    .line 71
    .line 72
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 73
    .line 74
    return-void

    .line 75
    :cond_4a
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 76
    .line 77
    and-int/lit8 v1, v1, 0x7

    .line 78
    .line 79
    if-eqz v1, :cond_75

    .line 80
    .line 81
    if-ne v1, v2, :cond_70

    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    add-int/2addr v2, v1

    .line 92
    :cond_5b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt64()J

    .line 93
    .line 94
    .line 95
    move-result-wide v3

    .line 96
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-lt v1, v2, :cond_5b

    .line 108
    .line 109
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_70
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    throw p0

    .line 118
    :cond_75
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readInt64()J

    .line 119
    .line 120
    .line 121
    move-result-wide v1

    .line 122
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    if-eqz v1, :cond_87

    .line 134
    .line 135
    :goto_86
    return-void

    .line 136
    :cond_87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 141
    .line 142
    if-eq v1, v2, :cond_75

    .line 143
    .line 144
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 145
    .line 146
    return-void
.end method

.method public final readSFixed32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 4
    .line 5
    const/4 v2, 0x5

    .line 6
    const/4 v3, 0x2

    .line 7
    if-eqz v1, :cond_4d

    .line 8
    .line 9
    move-object v1, p1

    .line 10
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 11
    .line 12
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 13
    .line 14
    and-int/lit8 p1, p1, 0x7

    .line 15
    .line 16
    if-eq p1, v3, :cond_32

    .line 17
    .line 18
    if-ne p1, v2, :cond_2d

    .line 19
    .line 20
    :cond_13
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed32()I

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    if-eqz p1, :cond_22

    .line 32
    .line 33
    goto/16 :goto_94

    .line 34
    .line 35
    :cond_22
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 40
    .line 41
    if-eq p1, v2, :cond_13

    .line 42
    .line 43
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 44
    .line 45
    return-void

    .line 46
    :cond_2d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    throw p0

    .line 51
    :cond_32
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    add-int v4, p1, p0

    .line 63
    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed32()I

    .line 65
    .line 66
    .line 67
    move-result p0

    .line 68
    invoke-virtual {v1, p0}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 72
    .line 73
    .line 74
    move-result p0

    .line 75
    if-lt p0, v4, :cond_3f

    .line 76
    .line 77
    goto :goto_94

    .line 78
    :cond_4d
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 79
    .line 80
    and-int/lit8 v1, v1, 0x7

    .line 81
    .line 82
    if-eq v1, v3, :cond_77

    .line 83
    .line 84
    if-ne v1, v2, :cond_72

    .line 85
    .line 86
    :cond_55
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed32()I

    .line 87
    .line 88
    .line 89
    move-result v1

    .line 90
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 98
    .line 99
    .line 100
    move-result v1

    .line 101
    if-eqz v1, :cond_67

    .line 102
    .line 103
    goto :goto_94

    .line 104
    :cond_67
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 105
    .line 106
    .line 107
    move-result v1

    .line 108
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 109
    .line 110
    if-eq v1, v2, :cond_55

    .line 111
    .line 112
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 113
    .line 114
    return-void

    .line 115
    :cond_72
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    throw p0

    .line 120
    :cond_77
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 121
    .line 122
    .line 123
    move-result p0

    .line 124
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed32Length(I)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 128
    .line 129
    .line 130
    move-result v1

    .line 131
    add-int/2addr v1, p0

    .line 132
    :cond_83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed32()I

    .line 133
    .line 134
    .line 135
    move-result p0

    .line 136
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 137
    .line 138
    .line 139
    move-result-object p0

    .line 140
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    .line 142
    .line 143
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 144
    .line 145
    .line 146
    move-result p0

    .line 147
    if-lt p0, v1, :cond_83

    .line 148
    .line 149
    :goto_94
    return-void
.end method

.method public final readSFixed64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 6

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    const/4 v3, 0x1

    .line 7
    if-eqz v1, :cond_4b

    .line 8
    .line 9
    move-object v1, p1

    .line 10
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 11
    .line 12
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 13
    .line 14
    and-int/lit8 p1, p1, 0x7

    .line 15
    .line 16
    if-eq p1, v3, :cond_32

    .line 17
    .line 18
    if-ne p1, v2, :cond_2d

    .line 19
    .line 20
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 28
    .line 29
    .line 30
    move-result p1

    .line 31
    add-int/2addr p1, p0

    .line 32
    :cond_1f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed64()J

    .line 33
    .line 34
    .line 35
    move-result-wide v2

    .line 36
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    if-lt p0, p1, :cond_1f

    .line 44
    .line 45
    goto :goto_87

    .line 46
    :cond_2d
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    throw p0

    .line 51
    :cond_32
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed64()J

    .line 52
    .line 53
    .line 54
    move-result-wide v2

    .line 55
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    if-eqz p1, :cond_40

    .line 63
    .line 64
    goto :goto_87

    .line 65
    :cond_40
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 66
    .line 67
    .line 68
    move-result p1

    .line 69
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 70
    .line 71
    if-eq p1, v2, :cond_32

    .line 72
    .line 73
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 74
    .line 75
    return-void

    .line 76
    :cond_4b
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 77
    .line 78
    and-int/lit8 v1, v1, 0x7

    .line 79
    .line 80
    if-eq v1, v3, :cond_76

    .line 81
    .line 82
    if-ne v1, v2, :cond_71

    .line 83
    .line 84
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 85
    .line 86
    .line 87
    move-result p0

    .line 88
    invoke-static {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->verifyPackedFixed64Length(I)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 92
    .line 93
    .line 94
    move-result v1

    .line 95
    add-int/2addr v1, p0

    .line 96
    :cond_5f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed64()J

    .line 97
    .line 98
    .line 99
    move-result-wide v2

    .line 100
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-interface {p1, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 108
    .line 109
    .line 110
    move-result p0

    .line 111
    if-lt p0, v1, :cond_5f

    .line 112
    .line 113
    goto :goto_87

    .line 114
    :cond_71
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    throw p0

    .line 119
    :cond_76
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSFixed64()J

    .line 120
    .line 121
    .line 122
    move-result-wide v1

    .line 123
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 124
    .line 125
    .line 126
    move-result-object v1

    .line 127
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 131
    .line 132
    .line 133
    move-result v1

    .line 134
    if-eqz v1, :cond_88

    .line 135
    .line 136
    :goto_87
    return-void

    .line 137
    :cond_88
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 138
    .line 139
    .line 140
    move-result v1

    .line 141
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 142
    .line 143
    if-eq v1, v2, :cond_76

    .line 144
    .line 145
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 146
    .line 147
    return-void
.end method

.method public final readSInt32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    if-eqz v1, :cond_4a

    .line 7
    .line 8
    move-object v1, p1

    .line 9
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 10
    .line 11
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 12
    .line 13
    and-int/lit8 p1, p1, 0x7

    .line 14
    .line 15
    if-eqz p1, :cond_31

    .line 16
    .line 17
    if-ne p1, v2, :cond_2c

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    add-int/2addr v2, p1

    .line 28
    :cond_1b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt32()I

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-lt p1, v2, :cond_1b

    .line 40
    .line 41
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    throw p0

    .line 50
    :cond_31
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt32()I

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_3f

    .line 62
    .line 63
    goto :goto_86

    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 69
    .line 70
    if-eq p1, v2, :cond_31

    .line 71
    .line 72
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 73
    .line 74
    return-void

    .line 75
    :cond_4a
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 76
    .line 77
    and-int/lit8 v1, v1, 0x7

    .line 78
    .line 79
    if-eqz v1, :cond_75

    .line 80
    .line 81
    if-ne v1, v2, :cond_70

    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    add-int/2addr v2, v1

    .line 92
    :cond_5b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt32()I

    .line 93
    .line 94
    .line 95
    move-result v1

    .line 96
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-lt v1, v2, :cond_5b

    .line 108
    .line 109
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_70
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    throw p0

    .line 118
    :cond_75
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt32()I

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    if-eqz v1, :cond_87

    .line 134
    .line 135
    :goto_86
    return-void

    .line 136
    :cond_87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 141
    .line 142
    if-eq v1, v2, :cond_75

    .line 143
    .line 144
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 145
    .line 146
    return-void
.end method

.method public final readSInt64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    if-eqz v1, :cond_4a

    .line 7
    .line 8
    move-object v1, p1

    .line 9
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 10
    .line 11
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 12
    .line 13
    and-int/lit8 p1, p1, 0x7

    .line 14
    .line 15
    if-eqz p1, :cond_31

    .line 16
    .line 17
    if-ne p1, v2, :cond_2c

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    add-int/2addr v2, p1

    .line 28
    :cond_1b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt64()J

    .line 29
    .line 30
    .line 31
    move-result-wide v3

    .line 32
    invoke-virtual {v1, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-lt p1, v2, :cond_1b

    .line 40
    .line 41
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    throw p0

    .line 50
    :cond_31
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt64()J

    .line 51
    .line 52
    .line 53
    move-result-wide v2

    .line 54
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_3f

    .line 62
    .line 63
    goto :goto_86

    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 69
    .line 70
    if-eq p1, v2, :cond_31

    .line 71
    .line 72
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 73
    .line 74
    return-void

    .line 75
    :cond_4a
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 76
    .line 77
    and-int/lit8 v1, v1, 0x7

    .line 78
    .line 79
    if-eqz v1, :cond_75

    .line 80
    .line 81
    if-ne v1, v2, :cond_70

    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    add-int/2addr v2, v1

    .line 92
    :cond_5b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt64()J

    .line 93
    .line 94
    .line 95
    move-result-wide v3

    .line 96
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-lt v1, v2, :cond_5b

    .line 108
    .line 109
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_70
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    throw p0

    .line 118
    :cond_75
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readSInt64()J

    .line 119
    .line 120
    .line 121
    move-result-wide v1

    .line 122
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    if-eqz v1, :cond_87

    .line 134
    .line 135
    :goto_86
    return-void

    .line 136
    :cond_87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 141
    .line 142
    if-eq v1, v2, :cond_75

    .line 143
    .line 144
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 145
    .line 146
    return-void
.end method

.method public final readStringListInternal(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;Z)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 4
    .line 5
    and-int/lit8 v1, v1, 0x7

    .line 6
    .line 7
    const/4 v2, 0x2

    .line 8
    if-ne v1, v2, :cond_2f

    .line 9
    .line 10
    :cond_9
    if-eqz p2, :cond_13

    .line 11
    .line 12
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readStringRequireUtf8()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    goto :goto_1a

    .line 20
    :cond_13
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requireWireType(I)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    :goto_1a
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    if-eqz v1, :cond_24

    .line 35
    .line 36
    return-void

    .line 37
    :cond_24
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    iget v3, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 42
    .line 43
    if-eq v1, v3, :cond_9

    .line 44
    .line 45
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 46
    .line 47
    return-void

    .line 48
    :cond_2f
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    throw p0
.end method

.method public final readUInt32List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 5

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    if-eqz v1, :cond_4a

    .line 7
    .line 8
    move-object v1, p1

    .line 9
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;

    .line 10
    .line 11
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 12
    .line 13
    and-int/lit8 p1, p1, 0x7

    .line 14
    .line 15
    if-eqz p1, :cond_31

    .line 16
    .line 17
    if-ne p1, v2, :cond_2c

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    add-int/2addr v2, p1

    .line 28
    :cond_1b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-lt p1, v2, :cond_1b

    .line 40
    .line 41
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    throw p0

    .line 50
    :cond_31
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    invoke-virtual {v1, p1}, Lcom/android/server/healthconnect/jarjar/protobuf/IntArrayList;->addInt(I)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_3f

    .line 62
    .line 63
    goto :goto_86

    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 69
    .line 70
    if-eq p1, v2, :cond_31

    .line 71
    .line 72
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 73
    .line 74
    return-void

    .line 75
    :cond_4a
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 76
    .line 77
    and-int/lit8 v1, v1, 0x7

    .line 78
    .line 79
    if-eqz v1, :cond_75

    .line 80
    .line 81
    if-ne v1, v2, :cond_70

    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    add-int/2addr v2, v1

    .line 92
    :cond_5b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 93
    .line 94
    .line 95
    move-result v1

    .line 96
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-lt v1, v2, :cond_5b

    .line 108
    .line 109
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_70
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    throw p0

    .line 118
    :cond_75
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    if-eqz v1, :cond_87

    .line 134
    .line 135
    :goto_86
    return-void

    .line 136
    :cond_87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 141
    .line 142
    if-eq v1, v2, :cond_75

    .line 143
    .line 144
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 145
    .line 146
    return-void
.end method

.method public final readUInt64List(Lcom/android/server/healthconnect/jarjar/protobuf/Internal$ProtobufList;)V
    .registers 7

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    instance-of v1, p1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 4
    .line 5
    const/4 v2, 0x2

    .line 6
    if-eqz v1, :cond_4a

    .line 7
    .line 8
    move-object v1, p1

    .line 9
    check-cast v1, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;

    .line 10
    .line 11
    iget p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 12
    .line 13
    and-int/lit8 p1, p1, 0x7

    .line 14
    .line 15
    if-eqz p1, :cond_31

    .line 16
    .line 17
    if-ne p1, v2, :cond_2c

    .line 18
    .line 19
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    add-int/2addr v2, p1

    .line 28
    :cond_1b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt64()J

    .line 29
    .line 30
    .line 31
    move-result-wide v3

    .line 32
    invoke-virtual {v1, v3, v4}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-lt p1, v2, :cond_1b

    .line 40
    .line 41
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2c
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    throw p0

    .line 50
    :cond_31
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt64()J

    .line 51
    .line 52
    .line 53
    move-result-wide v2

    .line 54
    invoke-virtual {v1, v2, v3}, Lcom/android/server/healthconnect/jarjar/protobuf/LongArrayList;->addLong(J)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_3f

    .line 62
    .line 63
    goto :goto_86

    .line 64
    :cond_3f
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 65
    .line 66
    .line 67
    move-result p1

    .line 68
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 69
    .line 70
    if-eq p1, v2, :cond_31

    .line 71
    .line 72
    iput p1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 73
    .line 74
    return-void

    .line 75
    :cond_4a
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 76
    .line 77
    and-int/lit8 v1, v1, 0x7

    .line 78
    .line 79
    if-eqz v1, :cond_75

    .line 80
    .line 81
    if-ne v1, v2, :cond_70

    .line 82
    .line 83
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt32()I

    .line 84
    .line 85
    .line 86
    move-result v1

    .line 87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    add-int/2addr v2, v1

    .line 92
    :cond_5b
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt64()J

    .line 93
    .line 94
    .line 95
    move-result-wide v3

    .line 96
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-lt v1, v2, :cond_5b

    .line 108
    .line 109
    invoke-virtual {p0, v2}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->requirePosition(I)V

    .line 110
    .line 111
    .line 112
    return-void

    .line 113
    :cond_70
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 114
    .line 115
    .line 116
    move-result-object p0

    .line 117
    throw p0

    .line 118
    :cond_75
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readUInt64()J

    .line 119
    .line 120
    .line 121
    move-result-wide v1

    .line 122
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 127
    .line 128
    .line 129
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 130
    .line 131
    .line 132
    move-result v1

    .line 133
    if-eqz v1, :cond_87

    .line 134
    .line 135
    :goto_86
    return-void

    .line 136
    :cond_87
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->readTag()I

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    iget v2, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 141
    .line 142
    if-eq v1, v2, :cond_75

    .line 143
    .line 144
    iput v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->nextTag:I

    .line 145
    .line 146
    return-void
.end method

.method public final requirePosition(I)V
    .registers 2

    .line 1
    iget-object p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->getTotalBytesRead()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-ne p0, p1, :cond_9

    .line 8
    .line 9
    return-void

    .line 10
    :cond_9
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->truncatedMessage()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    throw p0
.end method

.method public final requireWireType(I)V
    .registers 2

    .line 1
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 2
    .line 3
    and-int/lit8 p0, p0, 0x7

    .line 4
    .line 5
    if-ne p0, p1, :cond_7

    .line 6
    .line 7
    return-void

    .line 8
    :cond_7
    invoke-static {}, Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException;->invalidWireType()Lcom/android/server/healthconnect/jarjar/protobuf/InvalidProtocolBufferException$InvalidWireTypeException;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    throw p0
.end method

.method public final skipField()Z
    .registers 3

    .line 1
    iget-object v0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->input:Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->isAtEnd()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-nez v1, :cond_14

    .line 8
    .line 9
    iget v1, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->tag:I

    .line 10
    .line 11
    iget p0, p0, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStreamReader;->endGroupTag:I

    .line 12
    .line 13
    if-ne v1, p0, :cond_f

    .line 14
    .line 15
    goto :goto_14

    .line 16
    :cond_f
    invoke-virtual {v0, v1}, Lcom/android/server/healthconnect/jarjar/protobuf/CodedInputStream;->skipField(I)Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    return p0

    .line 21
    :cond_14
    :goto_14
    const/4 p0, 0x0

    .line 22
    return p0
.end method
